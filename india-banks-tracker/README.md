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

## Outcome / conclusion

Bottom line: it was not a PSU-vs-private story. Six of the eight banks beat NIFTY BANK's +6.2% over 1 year. PNB led, ICICI was close behind, and HDFC Bank was the clear laggard. The index return hides a wide spread: +21.4% at the top to -11.8% at the bottom.

Winners: PNB +21.4% in 1 year (+32.4% in 6 months) and ICICI +20.8% did the heavy lifting. Kotak +18.3% and IndusInd +17.1% were next. ICICI looks the cleanest of the lot on this data: only 3.1% below its 52-week high, lowest volatility among the banks at 22.6%, and the smallest max drawdown at -16.1%.

Laggards: HDFC Bank -11.8% in 1 year, about 18 percentage points behind the index and the only red name here. Bank of Baroda +4.0% also lagged the index over 1 year, even though it jumped +24.4% in the last 3 months — so most of its move is recent, not a full-year trend.

Recent momentum: the last 3 months were much stronger than the full year. Seven of eight banks beat the index's +11.4%, led by Bank of Baroda +24.4%, Kotak +23.6% and ICICI +21.8%. HDFC's +17.3% bounce is real, but it is recovering from a weak year, not leading it. Shorter term, PNB -4.8% and SBI -3.6% in 1 month say the leaders cooled a bit into December.

Risk notes: higher return came with a rougher ride in the PSU names. IndusInd was the most volatile at 31.8% (beta 1.13), then Bank of Baroda 30.3% (beta 1.17, highest here) and PNB 29.5%. HDFC had the deepest fall from peak, -31.0% max drawdown, despite a beta near 1. Kotak was the calmer one: beta 0.78, the lowest here.

What to watch next:
1. Does HDFC hold the 3-month bounce and close the gap to its 52-week high (still 12.2% below it)?
2. Do ICICI and Kotak, both within about 3-4% of their 52-week highs, break out or stall there?
3. Does Bank of Baroda's 3-month run sustain, or fade like a one-off move?
4. Do PNB and SBI pick up again after a soft month?

Next update, I want earnings and valuation next to these prices before drawing any stronger view.

Limitations: price/momentum/risk only. No P/B, ROE, NIM, GNPA, credit cost or earnings in this tracker, so this says who moved, not who is cheap or well run. Only 8 large banks, one 1-year window, Yahoo Finance data. Past return is not a recommendation.

Files:
- `India_Banks_Tracker.xlsx` — summary, conclusion, 1Y prices, rebased-to-100 sheet with chart, sources/method
- `bank_summary.csv` — the summary table
- `bank_prices.csv` — raw daily data, ~2 years, 8 banks + index

Returns use adjusted close. Volatility is daily log returns, last 365 days, annualised. Beta is vs NIFTY BANK over the same window. Price work only for now, no P/B or earnings in this one. Not investment advice, just my tracker. Cross-check on NSE if you need official prices.

One data note: Yahoo's daily bar for 23 Dec was not populated when I pulled this, so that day's close is the regularMarketPrice field, timestamped 23 Dec 3:39pm IST after market close. Everything before that is normal daily bars.

Source: query1.finance.yahoo.com/v8/finance/chart/HDFCBANK.NS — same format for ICICIBANK.NS, SBIN.NS, KOTAKBANK.NS, AXISBANK.NS, INDUSINDBK.NS, BANKBARODA.NS, PNB.NS, ^NSEBANK

LinkedIn: linkedin.com/in/manojkannale
