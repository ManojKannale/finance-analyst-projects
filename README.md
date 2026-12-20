# Manoj Kannale — Portfolio Projects (Dec 2026)

Personal projects built to support my move into **research / valuation /
investment analysis** (primary) and **risk / compliance / FinCrime**
(secondary), building on ~1 year of private-market data research at
S&P Global Market Intelligence (CRISIL).

> **Honesty note:** All three are personal learning projects created in
> Dec 2026. Companies, deals, customers and inputs are **illustrative /
> synthetic sample data**, clearly labelled in each file. They are not
> client work, not live investment research, and contain no proprietary
> (e.g. Capital IQ) data. I can explain every formula and query — ask me.

---

## 1. DCF + Trading Comps Valuation Model
**File:** `01_DCF_Trading_Comps_Valuation_Model.xlsx`
**Sheets:** Cover · Inputs · DCF · Comps · Sensitivity · Checks

- 5-year forecast for a fictional "Sample Consumer Co" (₹ crore), revenue
  growth fade, EBITDA margin, tax, capex, working capital → Free Cash Flow
- WACC built from CAPM (Rf, beta, ERP) + after-tax cost of debt
- Gordon-growth terminal value, EV → equity bridge (cash/debt), implied
  share price; terminal value as % of EV
- Trading comps: 5 illustrative peers, EV/Revenue, EV/EBITDA, P/E,
  median/mean/min/max, implied valuation vs DCF
- Sensitivity grid: share price across WACC × terminal growth, every cell a
  live formula, colour-scaled
- Checks sheet (WACC > TGR, positive FCF, TV share, sensitivity cross-check)
- **Skills:** financial modelling, forecasting, discounting, multiples,
  sensitivity, model auditing. Change gold inputs only — all else is formulas.

## 2. SQL AML / KYC Transaction Monitoring
**Folder:** `02_SQL_AML_KYC_Transaction_Monitoring/`
(`aml_kyc_monitoring.sql` + its own README)

- Schema: customers (KYC status, risk rating, PEP), accounts, transactions,
  alerts — with synthetic sample data
- 10 alert rules: structuring (cash just below ₹50k), high-value ≥₹10L,
  rapid pass-through (self-join), Pending/Expired KYC activity, PEP/high-risk,
  dormant-account activation, round amounts, velocity, cross-border,
  EDD risk summary
- Alert generation into a queue table + summary
- **Skills:** SQL joins, GROUP BY/HAVING, self-joins, schema design,
  AML typologies, CDD/EDD concepts. Runnable free in SQLite.

## 3. Private Markets / PE-VC Deal Tracker
**File:** `03_Private_Markets_PE_VC_Deal_Tracker.xlsx`
**Sheets:** Dashboard · Deals · How_to_use

- 20 illustrative sample deals across Fintech, Healthcare, Consumer, SaaS,
  Infrastructure, Real Estate, Private Debt, Multi-Asset
- Dashboard KPIs (deal count/value, average & median size, PE vs VC, India
  share, average stake) — all formulas (COUNTIF/SUMIF/MEDIAN)
- Sector / stage / year breakdowns + charts, filters, data validation,
  conditional formatting
- **Skills:** Excel analytics, dashboard design, private-markets vocabulary
  (stage, stake, buyout/growth/credit). Designed to be extended weekly with
  real public deals + cited sources.

---

## How to upload to GitHub
1. Create a free GitHub account, then **New repository** →
   name it `manoj-kannale-finance-portfolio` → Public → Add a README.
2. **Add file → Upload files** → drag in this whole `projects` folder's
   contents (keep the SQL subfolder) → Commit.
3. Edit the repo README to be this file (copy-paste), so visitors land here.
4. Pin the repo on your GitHub profile. Add the GitHub link to LinkedIn
   (Contact info + Featured) and resume header.
5. Optional later: split into 3 repos, add screenshots of Dashboard/
   Sensitivity, and commit weekly improvements (shows consistency).

## LinkedIn Featured section text (copy-paste)
**Title:** Portfolio Projects — Valuation, SQL AML/KYC & PE/VC Deal Tracker
**Description:**
Personal projects (Dec 2026) building on my S&P Global/CRISIL private-market
research experience: (1) DCF + trading comps valuation model with WACC build,
sensitivity and checks; (2) SQL AML/KYC transaction-monitoring rules —
structuring, pass-through, KYC/PEP flags on synthetic data; (3) PE/VC deal
tracker dashboard in Excel. Sample/illustrative inputs, live formulas
throughout. Open to Research / Valuation / Investment Analyst and
Risk / Compliance / FinCrime roles — Hyderabad, Mumbai, Bengaluru.

## Resume bullets (Projects section — truthful wording)
- **Valuation Model (Personal Project, Dec 2026):** Built a 5-year DCF +
  trading-comps model in Excel for an illustrative company — CAPM/WACC,
  terminal value, EV-to-equity bridge, median multiples, WACC × growth
  sensitivity grid and model checks; all outputs formula-driven from inputs.
- **SQL AML/KYC Monitoring (Personal Project, Dec 2026):** Designed a
  customers/accounts/transactions/alerts schema with synthetic data and wrote
  10 SQL alert rules (structuring, rapid pass-through via self-join,
  Pending/Expired KYC, PEP/high-risk, dormant activation, round amounts).
- **PE/VC Deal Tracker (Personal Project, Dec 2026):** Built an Excel deal
  tracker with formula-driven dashboard (COUNTIF/SUMIF/MEDIAN KPIs, sector/
  stage/year charts, validation) covering 20 illustrative private-market deals.

## Interview talking points
- Why TV is a large % of EV, and how sensitivity shows that risk.
- DCF vs comps gap: growth/margin assumptions vs market pricing.
- Structuring vs legitimate cash use; why KYC status changes alert priority.
- False positives: which rule would fire most in a real bank, how you'd tune it.
- What you'd do next: real sourced deals, Python/pandas, SQL windows.
