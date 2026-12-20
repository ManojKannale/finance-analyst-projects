# Finance projects

I'm Manoj. BBA Financial Markets, worked in private market research at S&P Global / CRISIL. Building these to practise Excel, SQL and market work.

## India large-cap tracker

8 NSE stocks I follow — Reliance, TCS, HDFC Bank, Infosys, ITC, SBI, L&T, Titan — vs NIFTY 50.

Data pulled 20 Dec 2026 from Yahoo Finance. Last trading day in the file is 18 Dec 2026.

A few numbers from that close:
- NIFTY 50: 25,728.55, roughly flat in 1 year (-0.4%)
- Titan: Rs 4,662.60, +21.6% in 1 year. Best in this list
- SBI: Rs 1,112, +18.0% in 1 year
- Infosys: Rs 1,098.90, -27.5% in 1 year. Worst here
- Reliance: Rs 1,246, -18.6% in 1 year, -8.6% in last month

Files:
- `index.html` — dashboard, table + rebased chart
- `India_LargeCap_Market_Tracker.xlsx` — summary, 1Y prices, rebased sheet, chart
- `market_data.csv` — raw daily data, ~2 years

Returns use adjusted close. Volatility is daily log returns, last 252 days, annualised. Not investment advice, just my tracker. Cross-check on NSE if you need official prices.

Source: query1.finance.yahoo.com/v8/finance/chart/RELIANCE.NS — same format for TCS.NS, HDFCBANK.NS, INFY.NS, ITC.NS, SBIN.NS, LT.NS, TITAN.NS, ^NSEI

## SQL AML / KYC

In `02_SQL_AML_KYC_Transaction_Monitoring/`. Schema + queries for structuring, pass-through, pending KYC, PEP flags. Test data is made up for this one, real customer data obviously isn't public.

## Older Excel work

DCF/comps model and PE/VC tracker are also in this folder. Inputs there are sample numbers, kept for modelling practice. The market tracker above is the real-data one.

LinkedIn: linkedin.com/in/manojkannale
