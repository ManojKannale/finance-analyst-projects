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

