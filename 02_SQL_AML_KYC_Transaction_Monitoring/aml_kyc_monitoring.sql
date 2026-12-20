-- ============================================================
-- SQL AML / KYC Transaction Monitoring — Personal Project
-- Manoj Kannale, Dec 2026
-- SYNTHETIC sample data only. No real customers, no real bank data.
-- Dialect: standard SQL, tested on SQLite. Adapt DATE functions
-- (e.g. DATE('now','-30 days')) for MySQL/Postgres as needed.
-- ============================================================

DROP TABLE IF EXISTS alerts;
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS accounts;
DROP TABLE IF EXISTS customers;

-- ---------- SCHEMA ----------
CREATE TABLE customers (
    customer_id      INTEGER PRIMARY KEY,
    full_name        TEXT NOT NULL,              -- synthetic names
    country          TEXT NOT NULL,
    customer_type    TEXT NOT NULL,              -- Individual / Company
    kyc_status       TEXT NOT NULL,              -- Verified / Pending / Expired
    risk_rating      TEXT NOT NULL,              -- Low / Medium / High
    is_pep           INTEGER NOT NULL DEFAULT 0,  -- 1 = politically exposed person
    onboarded_on     DATE NOT NULL
);

CREATE TABLE accounts (
    account_id       INTEGER PRIMARY KEY,
    customer_id      INTEGER NOT NULL REFERENCES customers(customer_id),
    account_type     TEXT NOT NULL,              -- Savings / Current / Business
    opened_on        DATE NOT NULL,
    status           TEXT NOT NULL               -- Active / Dormant / Closed
);

CREATE TABLE transactions (
    txn_id           INTEGER PRIMARY KEY,
    account_id       INTEGER NOT NULL REFERENCES accounts(account_id),
    txn_date         DATE NOT NULL,
    amount           REAL NOT NULL,              -- INR, synthetic
    direction        TEXT NOT NULL,              -- Credit / Debit
    channel          TEXT NOT NULL,              -- NEFT / IMPS / UPI / Cash / SWIFT
    counterparty     TEXT,
    counterparty_country TEXT
);

CREATE TABLE alerts (
    alert_id         INTEGER PRIMARY KEY,
    customer_id      INTEGER NOT NULL REFERENCES customers(customer_id),
    rule_name        TEXT NOT NULL,
    alert_date       DATE NOT NULL,
    severity         TEXT NOT NULL,              -- Low / Medium / High
    status           TEXT NOT NULL DEFAULT 'Open'-- Open / Closed / Escalated
);

-- ---------- SYNTHETIC SAMPLE DATA ----------
INSERT INTO customers VALUES
(1,'Sample Customer A','India','Individual','Verified','Low',0,'2024-01-15'),
(2,'Sample Customer B','India','Individual','Verified','Medium',0,'2024-03-02'),
(3,'Sample Trading Co','India','Company','Pending','High',0,'2025-11-20'),
(4,'Sample Customer D','UAE','Individual','Verified','High',1,'2023-06-10'),
(5,'Sample Customer E','India','Individual','Expired','Medium',0,'2022-09-01'),
(6,'Sample Imports Ltd','Singapore','Company','Verified','High',0,'2025-01-05');

INSERT INTO accounts VALUES
(101,1,'Savings','2024-01-15','Active'),
(102,2,'Savings','2024-03-02','Active'),
(103,3,'Business','2025-11-20','Active'),
(104,4,'Current','2023-06-10','Active'),
(105,5,'Savings','2022-09-01','Dormant'),
(106,6,'Business','2025-01-05','Active');

-- Dates are fixed sample dates in Dec 2026 for reproducibility.
INSERT INTO transactions VALUES
(1001,101,'2026-12-01', 45000,'Credit','NEFT','Employer Sample','India'),
(1002,101,'2026-12-03', 12000,'Debit','UPI','Sample Merchant','India'),
-- Structuring pattern: repeated just-below-50,000 cash credits (Customer B)
(1003,102,'2026-12-05', 49500,'Credit','Cash',NULL,'India'),
(1004,102,'2026-12-06', 49000,'Credit','Cash',NULL,'India'),
(1005,102,'2026-12-07', 49800,'Credit','Cash',NULL,'India'),
(1006,102,'2026-12-08', 48500,'Credit','Cash',NULL,'India'),
-- High-value + cross-border (PEP customer D)
(1007,104,'2026-12-10',2500000,'Credit','SWIFT','Sample Offshore Co','UAE'),
(1008,104,'2026-12-11',2400000,'Debit','SWIFT','Sample Shell Co','Panama'),
-- Rapid movement / pass-through (Trading Co, KYC pending)
(1009,103,'2026-12-12', 900000,'Credit','NEFT','Sample Buyer','India'),
(1010,103,'2026-12-12', 895000,'Debit','NEFT','Sample Supplier','India'),
(1011,103,'2026-12-13', 850000,'Credit','NEFT','Sample Buyer 2','India'),
(1012,103,'2026-12-13', 845000,'Debit','IMPS','Sample Supplier 2','India'),
-- Dormant account suddenly active, KYC expired (Customer E)
(1013,105,'2026-12-14', 300000,'Credit','Cash',NULL,'India'),
-- Round-amount transactions (Imports Ltd)
(1014,106,'2026-12-15',1000000,'Credit','SWIFT','Sample Exporter','Singapore'),
(1015,106,'2026-12-16',1000000,'Debit','SWIFT','Sample Importer','Singapore'),
(1016,106,'2026-12-17', 500000,'Credit','SWIFT','Sample Exporter','Singapore'),
-- Normal activity for contrast
(1017,101,'2026-12-18',  8000,'Debit','UPI','Sample Store','India'),
(1018,101,'2026-12-19', 15000,'Debit','NEFT','Sample Landlord','India');

-- ============================================================
-- MONITORING QUERIES (each = one alert rule)
-- ============================================================

-- Q1. Structuring: 3+ cash credits just below ₹50,000 within 7 days
SELECT c.customer_id, c.full_name, COUNT(*) AS cash_credits,
       SUM(t.amount) AS total_amount
FROM transactions t
JOIN accounts a  ON a.account_id = t.account_id
JOIN customers c ON c.customer_id = a.customer_id
WHERE t.channel = 'Cash' AND t.direction = 'Credit'
  AND t.amount BETWEEN 40000 AND 49999
GROUP BY c.customer_id, c.full_name
HAVING COUNT(*) >= 3;

-- Q2. High-value transactions (>= ₹10 lakh)
SELECT t.txn_id, c.full_name, t.txn_date, t.amount, t.channel,
       t.counterparty, t.counterparty_country
FROM transactions t
JOIN accounts a  ON a.account_id = t.account_id
JOIN customers c ON c.customer_id = a.customer_id
WHERE t.amount >= 1000000
ORDER BY t.amount DESC;

-- Q3. Rapid movement / pass-through: credit and near-equal debit same day
SELECT c.full_name, cr.txn_date, cr.amount AS credit_amount,
       dr.amount AS debit_amount
FROM transactions cr
JOIN transactions dr
  ON dr.account_id = cr.account_id
 AND dr.txn_date   = cr.txn_date
 AND dr.direction  = 'Debit'
JOIN accounts a  ON a.account_id = cr.account_id
JOIN customers c ON c.customer_id = a.customer_id
WHERE cr.direction = 'Credit'
  AND ABS(cr.amount - dr.amount) <= 0.02 * cr.amount;  -- within 2%

-- Q4. KYC risk: transacting while KYC Pending/Expired
SELECT c.customer_id, c.full_name, c.kyc_status, c.risk_rating,
       COUNT(t.txn_id) AS txn_count, SUM(t.amount) AS total_amount
FROM customers c
JOIN accounts a     ON a.customer_id = c.customer_id
JOIN transactions t ON t.account_id = a.account_id
WHERE c.kyc_status IN ('Pending','Expired')
GROUP BY c.customer_id, c.full_name, c.kyc_status, c.risk_rating;

-- Q5. PEP / high-risk customer activity
SELECT c.full_name, c.is_pep, c.risk_rating, COUNT(*) AS txn_count,
       SUM(t.amount) AS total_amount
FROM customers c
JOIN accounts a     ON a.customer_id = c.customer_id
JOIN transactions t ON t.account_id = a.account_id
WHERE c.is_pep = 1 OR c.risk_rating = 'High'
GROUP BY c.full_name, c.is_pep, c.risk_rating
ORDER BY total_amount DESC;

-- Q6. Dormant account suddenly active (>= ₹1 lakh)
SELECT c.full_name, a.account_id, a.status, t.txn_date, t.amount
FROM transactions t
JOIN accounts a  ON a.account_id = t.account_id
JOIN customers c ON c.customer_id = a.customer_id
WHERE a.status = 'Dormant' AND t.amount >= 100000;

-- Q7. Round-amount transactions (possible layering indicator)
SELECT t.txn_id, c.full_name, t.txn_date, t.amount, t.channel
FROM transactions t
JOIN accounts a  ON a.account_id = t.account_id
JOIN customers c ON c.customer_id = a.customer_id
WHERE CAST(t.amount AS INTEGER) % 100000 = 0 AND t.amount >= 500000;

-- Q8. Velocity: customers with 4+ transactions in any single day
-- (sample data is small; rule shown for scale-up)
SELECT c.full_name, t.txn_date, COUNT(*) AS txn_count,
       SUM(t.amount) AS day_total
FROM transactions t
JOIN accounts a  ON a.account_id = t.account_id
JOIN customers c ON c.customer_id = a.customer_id
GROUP BY c.full_name, t.txn_date
HAVING COUNT(*) >= 4;

-- Q9. Cross-border transactions to/from non-India counterparties
SELECT c.full_name, t.txn_date, t.amount, t.direction,
       t.counterparty, t.counterparty_country
FROM transactions t
JOIN accounts a  ON a.account_id = t.account_id
JOIN customers c ON c.customer_id = a.customer_id
WHERE t.counterparty_country IS NOT NULL
  AND t.counterparty_country <> 'India'
ORDER BY t.amount DESC;

-- Q10. Customer risk summary (for EDD prioritisation)
SELECT c.customer_id, c.full_name, c.kyc_status, c.risk_rating, c.is_pep,
       COUNT(t.txn_id) AS txn_count,
       COALESCE(SUM(t.amount),0) AS total_value,
       COALESCE(MAX(t.amount),0) AS largest_txn
FROM customers c
LEFT JOIN accounts a     ON a.customer_id = c.customer_id
LEFT JOIN transactions t ON t.account_id = a.account_id
GROUP BY c.customer_id, c.full_name, c.kyc_status, c.risk_rating, c.is_pep
ORDER BY total_value DESC;

-- ---------- ALERT GENERATION EXAMPLE ----------
-- Populate alerts from Q1 (structuring) and Q4 (KYC) rules:
INSERT INTO alerts (customer_id, rule_name, alert_date, severity)
SELECT c.customer_id, 'Structuring - cash below 50k', '2026-12-20', 'High'
FROM transactions t
JOIN accounts a  ON a.account_id = t.account_id
JOIN customers c ON c.customer_id = a.customer_id
WHERE t.channel='Cash' AND t.direction='Credit'
  AND t.amount BETWEEN 40000 AND 49999
GROUP BY c.customer_id HAVING COUNT(*) >= 3;

INSERT INTO alerts (customer_id, rule_name, alert_date, severity)
SELECT DISTINCT c.customer_id, 'Transacting with Pending/Expired KYC',
       '2026-12-20', 'Medium'
FROM customers c
JOIN accounts a     ON a.customer_id = c.customer_id
JOIN transactions t ON t.account_id = a.account_id
WHERE c.kyc_status IN ('Pending','Expired');

-- Alert queue summary
SELECT rule_name, severity, status, COUNT(*) AS alert_count
FROM alerts
GROUP BY rule_name, severity, status;
