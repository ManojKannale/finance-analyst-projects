# SQL AML / KYC Transaction Monitoring — Personal Project

**Manoj Kannale · Dec 2026 · Synthetic data only**

A small, runnable SQL project that mimics how banks flag suspicious activity:
structuring, rapid pass-through movement, dormant-account activation,
transacting with pending/expired KYC, PEP/high-risk activity, round amounts,
velocity, and cross-border flows.

> Honesty note: this is a learning/portfolio project built in Dec 2026 with
> invented sample data. It is **not** production bank experience and uses no
> real customer data. I built it to learn SQL and AML/KYC concepts (CDD/EDD,
> structuring, layering indicators) alongside my research background.

## Files
- `aml_kyc_monitoring.sql` — schema, synthetic sample data, 10 monitoring
  queries, and alert-generation inserts. Tested on SQLite.

## Schema
- `customers` — KYC status, risk rating, PEP flag, country, type
- `accounts` — type, opened date, Active/Dormant/Closed
- `transactions` — amount, direction, channel (Cash/UPI/NEFT/IMPS/SWIFT),
  counterparty + country
- `alerts` — rule name, severity, Open/Closed/Escalated status

## Alert rules implemented
1. **Structuring** — 3+ cash credits just below ₹50,000
2. **High-value** — transactions ≥ ₹10 lakh
3. **Rapid movement / pass-through** — same-day credit and near-equal debit (within 2%)
4. **KYC risk** — transacting while KYC is Pending/Expired
5. **PEP / high-risk** customer activity summary
6. **Dormant account** suddenly active ≥ ₹1 lakh
7. **Round amounts** ≥ ₹5 lakh (layering indicator)
8. **Velocity** — 4+ transactions in a day
9. **Cross-border** counterparty review
10. **Customer risk summary** for EDD prioritisation

Plus: inserting generated alerts into an `alerts` queue and summarising it —
the start of a case-management workflow.

## How to run
SQLite (free, no setup):
```bash
sqlite3 aml.db < aml_kyc_monitoring.sql
```
Or paste the file into DB Fiddle / SQLiteOnline and run. For MySQL/Postgres,
the joins/grouping work as-is; only date functions would need adapting if you
add rolling-window filters.

## Skills shown
SQL joins, GROUP BY/HAVING, self-joins (pass-through detection), aggregate
risk summaries, schema design, alert-rule thinking, KYC/CDD/EDD concepts,
structuring & layering typologies.

## Next steps I'd add
- Rolling 7/30-day windows, threshold tuning, false-positive review notes
- Beneficial-ownership / adverse-media tables, sanctions-list screening join
- Python (pandas) visualisation of alert volumes by rule/severity
