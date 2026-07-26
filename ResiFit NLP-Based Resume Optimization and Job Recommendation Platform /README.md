# Quantitative Portfolio Construction and Risk-Adjusted Performance Analysis

A comparative portfolio-management project covering passive index replication, unconstrained active allocation, and a research-driven academic portfolio in the Pakistan Stock Exchange. The work combines Excel Solver, technical and fundamental analysis, benchmark tracking, and risk-adjusted performance evaluation.

## Project scope

Three PKR-denominated portfolios were constructed and observed over a short investment horizon beginning on **19 November 2025**. Each portfolio started with a total fund size of **PKR 10 million**, with approximately PKR 0.5 million reserved for transaction costs and PKR 9.5 million invested.

The **KSE-30 Index** was used as the primary benchmark, and KIBOR documentation was included to support the risk-free-rate assumption.

## Portfolio 1 - Passive KSE-30 tracker

### Objective

Replicate the KSE-30 using free-float market-capitalisation weights while minimising active-management bias and transaction costs.

### Approach

- allocate across the 30 KSE-30 constituents
- use free-float market-cap weights
- prioritise liquid securities
- compare daily portfolio returns with the benchmark
- monitor raw alpha and Jensen's alpha

### Result

The passive portfolio closely followed the benchmark. Alpha remained near zero, which is consistent with the objective of index tracking. The report recorded a small positive Jensen's alpha of approximately **0.0794%** and raw alpha close to zero over the observation period.

## Portfolio 2 - Wild active portfolio

### Objective

Pursue short-term alpha through discretionary security selection supported by fundamental, technical, narrative, and market information. Excel Solver was used to maximise the expected Sharpe ratio without additional allocation constraints.

### Selected securities

ENGROH, MEBL, OGDC, PSO, KML, UBL, HUBC, and FFL.

### Result

The portfolio experienced a substantial drawdown and did not convert its aggressive market exposure into adequate return:

| Metric | Reported result |
|---|---:|
| Beta | approximately **1.55** |
| Sharpe ratio | **-1.39** |
| Sortino ratio | **-1.03** |
| Maximum drawdown | **21.2%** |
| Average drawdown | **8.3%** |

The analysis concludes that the portfolio had high volatility, weak downside resilience, and inconsistent alpha.

## Portfolio 3 - Academic portfolio

### Objective

Build a disciplined active portfolio using a top-down macro and sector view followed by bottom-up fundamental and technical analysis of liquid Pakistani equities.

### Approach

- macroeconomic and sector screening
- liquidity and investability filters
- fundamental analysis of profitability, leverage, valuation, cash flow, and dividends
- technical analysis using moving averages, RSI, support, and resistance
- risk-aware allocations across sectors
- performance assessment against KSE-30 and the risk-free rate

### Result

The academic portfolio recovered from an initial decline, rose above **PKR 10.5 million**, and ended above its starting value. The report describes positive ending alpha, moderate volatility, relatively shallow drawdowns, and strong downside-risk ratios. It outperformed the wild portfolio on both absolute and risk-adjusted terms during the observation window.

## Performance measures used

- arithmetic and geometric returns
- standard deviation and semivariance
- beta
- raw alpha and Jensen's alpha
- Sharpe and Sortino ratios
- Treynor ratio
- maximum and average drawdown
- Calmar, Sterling, and Martin ratios
- Ulcer Index

## Repository contents

| File | Description |
|---|---|
| [`Portfolio Project Report.pdf`](<Portfolio Project Report.pdf>) | Full analysis of all three portfolios, holdings, rationale, charts, and conclusions |
| [`Passive Portfolio Allocation working.xls`](<Passive Portfolio Allocation working.xls>) | Passive KSE-30 allocation workbook |
| [`Wild Portfolio Allocation Working.xlsx`](<Wild Portfolio Allocation Working.xlsx>) | Active wild-portfolio allocation and Solver work |
| [`Academic Portfolio Allocation Working.xlsx`](<Academic Portfolio Allocation Working.xlsx>) | Academic portfolio construction and allocation |
| [`Post Observation_3_Portfolios_Ratios Working Final.xlsx`](<Post Observation_3_Portfolios_Ratios Working Final.xlsx>) | Post-observation return and risk-ratio calculations |
| [`Log of daily portfolio values.docx`](<Log of daily portfolio values.docx>) | Daily portfolio-value record |
| [`Kibor-03-Dec-25.pdf`](Kibor-03-Dec-25.pdf) | Supporting risk-free-rate document |

## How to review the analysis

1. Begin with `Portfolio Project Report.pdf` for the strategy and conclusions.
2. Review each allocation workbook for holdings, weights, and Solver inputs.
3. Open `Post Observation_3_Portfolios_Ratios Working Final.xlsx` for performance calculations.
4. Use the daily-value log to trace the observation-period returns.
5. Confirm the risk-free rate and benchmark assumptions before updating the analysis.

## Reproducing or extending the project

- Update price histories and KSE-30 constituent data.
- Replace the risk-free rate with the rate applicable to the new observation period.
- Recalculate returns and covariance matrices.
- Re-run Solver for active allocations.
- Add practical constraints such as long-only weights, position caps, sector limits, turnover, and transaction costs.
- Evaluate performance over a longer horizon and against multiple benchmarks.

## Limitations

- The observation period is very short and includes substantial annualisation risk.
- Solver optimisation can overfit historical estimates.
- The unconstrained wild portfolio permits concentrated or unstable weights.
- Transaction costs and slippage may not be fully captured.
- Results should not be interpreted as investment advice.

## Author

**Abdur Rehman Ahmed**  
[LinkedIn](https://www.linkedin.com/in/abdur-rehman-ahmed/) | [GitHub](https://github.com/abdur-reh-man)

## Disclaimer

This project is for academic and portfolio demonstration purposes only and is not financial advice.
