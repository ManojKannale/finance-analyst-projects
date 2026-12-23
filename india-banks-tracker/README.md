# India banks tracker

8 NSE banks vs NIFTY BANK. I wanted to see if the big private banks are actually leading this year, or if PSU banks quietly did better.

Data pulled 24 Dec 2026 from Yahoo Finance. Last close in the file is 23 Dec 2026.

What stood out at that close:
- NIFTY BANK: 62,990.50, +6.2% in 1 year
- PNB: Rs 142.62, +21.4% in 1 year. Best in this list, and +32.4% in 6 months
- ICICI Bank: Rs 1,632.10, +20.8% in 1 year, only 3.1% below its 52-week high
- HDFC Bank: Rs 865, -11.8% in 1 year. Only red one here, 18 points behind the index. It has bounced 17.3% in 3 months though
- Bank of Baroda: +24.4% in 3 months but only +4.0% in 1 year, so most of it is a recent move
- IndusInd is the jumpy one: 31.8% volatility, beta 1.13

Files:
- `India_Banks_Tracker.xlsx` — summary, 1Y prices, rebased-to-100 sheet with chart, sources/method
- `bank_summary.csv` — the summary table
- `bank_prices.csv` — raw daily data, ~2 years, 8 banks + index

Returns use adjusted close. Volatility is daily log returns, last 365 days, annualised. Beta is vs NIFTY BANK over the same window. Price work only for now, no P/B or earnings in this one. Not investment advice, just my tracker. Cross-check on NSE if you need official prices.

One data note: Yahoo's daily bar for 23 Dec was not populated when I pulled this, so that day's close is the regularMarketPrice field, timestamped 23 Dec 3:39pm IST after market close. Everything before that is normal daily bars.

Source: query1.finance.yahoo.com/v8/finance/chart/HDFCBANK.NS — same format for ICICIBANK.NS, SBIN.NS, KOTAKBANK.NS, AXISBANK.NS, INDUSINDBK.NS, BANKBARODA.NS, PNB.NS, ^NSEBANK

LinkedIn: linkedin.com/in/manojkannale
