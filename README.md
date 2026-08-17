# NYSE vs. NASDAQ-100: Unit Root & Cointegration Analysis

Time-series econometrics project in **Stata** testing whether the NYSE Composite (^NYA) and NASDAQ-100 (^NDX) indices share a long-run equilibrium relationship, using unit root testing, Engle-Granger cointegration, and an error correction model (ECM).

## Research Question

Do the NYSE Composite and NASDAQ-100 — a broad, diversified index vs. a concentrated tech/growth index — move together in the long run, or can they diverge for extended periods? This matters for portfolio diversification: if the indices are cointegrated, holding both offers less true diversification than their surface-level differences suggest.

## Data

`data/NYSE vs NASDAQ.dta` — 499 daily observations (Feb 2024 – Feb 2026) of NYSE Composite and NASDAQ-100 index values, sourced via Capital IQ Pro (using IBM as a reference security). Both series are log-transformed for analysis (`lgNYSEIndexValueDaily`, `lgNASDAQIndexValueDaily`).

| | NYSE Composite | NASDAQ-100 |
|---|---|---|
| Mean | 16.89 | 28.16 |
| Std Dev | 8.51 | 15.31 |
| Range | 1.35 – 35.89 | 2.98 – 57.88 |

## Methodology

1. **Unit root testing (Augmented Dickey-Fuller):** test each series in levels and first differences to establish order of integration
2. **Cointegration (Engle-Granger two-step):** regress the levels on each other, then test the residuals for stationarity
3. **Error Correction Model (ECM):** if cointegrated, model short-run dynamics while preserving the long-run equilibrium relationship

`scripts/Command file.do` contains the full Stata syntax for every step below, run against the raw index data.

## Key Findings

**Both series are I(1)** — nonstationary in levels, stationary after first differencing. ADF tests fail to reject the unit-root null in levels (p = 0.34–0.95 across specifications) but strongly reject it after differencing (p < 0.001 in all cases) — verified directly against the raw data.

**Cointegrating relationship:** log(NYSE) = -0.214 + 0.911 × log(NASDAQ-100), R² = 0.877 (t = 59.59, p < .001) — NASDAQ-100 explains 87.7% of NYSE's variation, and a 1% move in NASDAQ-100 is associated with a 0.91% move in NYSE.

**Cointegration test is borderline:** the Engle-Granger residual test gives t = -2.647, which clears the 10% critical value (-3.05) but not the 5% value (-3.35) — weak evidence of a stable long-run relationship, not statistically confirmed at conventional significance.

**Error Correction Model:** ΔlogNYSE = 0.804 × ΔlogNASDAQ − 0.036 × ECT₍t-1₎. The error correction term is negative and significant (t = -2.45, p = .015), confirming ~3.6% of any deviation from equilibrium corrects per day — a slow adjustment with a half-life of roughly 19 trading days.

## Interpretation

The weak cointegration and slow error correction are read through Schumpeter's theory of creative destruction: NASDAQ-100's concentrated exposure to AI-era tech disruption vs. NYSE's broader, more traditional composition allows the two indices to drift apart for extended periods during periods of rapid technological change, even though a long-run linkage exists.

## Limitations

- The 2-year sample window may be too short to establish a definitive long-run equilibrium, particularly during an atypical AI-driven boom period
- The bivariate framework excludes macroeconomic controls (interest rates, volatility) that influence both indices — a multivariate VECM would add richer insight
- The borderline cointegration result (t = -2.647) warrants confirmation via an alternative test (e.g., Johansen) beyond the single Engle-Granger approach used here

## Tools

Stata (unit root testing, Engle-Granger cointegration, ECM estimation)

## Repository Contents

- `data/NYSE vs NASDAQ.dta` — the analysis dataset (Stata format)
- `scripts/Command file.do` — full Stata do-file for every test and graph
- `graphs/` — time series, ACF, and PACF plots for both indices (levels and first differences) and the cointegrating regression residuals
- `report/NYSE_NASDAQ_Cointegration_Report_Sameeksha_Mathur.docx` — full write-up: methodology explanations, unit root/cointegration/ECM results, and critical discussion

## Author

**Sameeksha Mathur** — MBA, Business Analytics & AI, Middlesex University Dubai
Module: MGT4889 — Advanced Business Statistics
