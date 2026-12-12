# Trade-Decoded
Data-driven analysis of India's trade and currency developments. Weekly editions of Trade Decoded with charts built in Excel, Python and R using official data.
india international-trade economics data-visualization python r ggplot2 matplotlib excel exports trade-policy linkedin-newsletter.

**India's trade and currency developments: what changed, who it affects, what to watch.**

Trade Decoded is a LinkedIn series that explains India's trade and currency developments through data. Each edition pairs a short, plain-language analysis with charts built from official government data. This repository holds the data and the code behind every chart, so the work can be checked and reused.

## About the author

**Abhish Binu**
MBA (International Transportation and Logistics Management), IMU.
I decode India's trade and currency moves every week.

## Editions

| # | Edition | Topic | Charts built with |
|---|---------|-------|-------------------|
| 1 | [India's Trade Scorecard, FY 2025-26](./edition-01-india-trade-scorecard) | Why India's trade deficit widened despite record exports | Excel, Python, R |
| 2 | Coming soon | How the rupee moves exporters and importers | |

## Edition 1 at a glance

Six charts on India's FY 2025-26 trade performance:

1. Goods and services trade, FY25 vs FY26 (bar)
2. Share of total exports: goods vs services (pie)
3. Goods deficit vs services surplus (bar)
4. Goods imports by category: crude oil, gold and the rest (pie)
5. Goods exports by destination, April to June 2026 (pie)
6. Monthly goods exports, April 2025 to June 2026 (line)

## What is in each edition folder

- `*.py`: Python script (matplotlib) that draws the charts
- `*.R`: R script (ggplot2) that draws the charts
- `*.xlsx`: Excel workbook with the source data and native Excel charts. Blue cells are inputs and black cells are formulas, so editing the data updates the charts
- `charts/`: the finished chart images

## How to run

**Python**
```bash
pip install matplotlib
python trade_decoded_charts.py
```
Charts are saved to a `charts/` folder.

**R**
```r
install.packages(c("ggplot2", "dplyr", "tidyr"))
source("trade_decoded_charts.R")
```
Charts are saved to a `charts_r/` folder.

## Data sources

- Ministry of Commerce & Industry, Government of India: trade press releases
- Directorate General of Commercial Intelligence and Statistics (DGCI&S): monthly and quarterly trade data

Figures are taken from official releases and may be revised later. Values marked "computed" in the code comments, such as balances and percentage shares, are my own calculations from the official totals.

## Tools

Excel, Python (matplotlib), R (ggplot2), PowerPoint

## Follow the series

Find the full editions and carousels on LinkedIn: www.linkedin.com/in/abhish-binu-2832b1299
