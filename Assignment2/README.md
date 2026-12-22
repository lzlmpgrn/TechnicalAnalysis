# Technical Analysis Using R – Assignment 2

## Student Information
- **Name:** Liezel Maglangit
- **Course:** BDA400 – Data Science Tools and Techniques
- **Assignment:** Assignment 2 – Technical Analysis Using R, Preliminary Stage

## Project Overview

This project demonstrates the preliminary stage of stock market technical analysis using R and RStudio. It involves retrieving historical stock market data, calculating descriptive statistics, and creating visualizations to identify stock price trends.

## Portfolio

The analysis covers five companies from different industries:

| Symbol | Company | Sector |
|---|---|---|
| AAPL | Apple Inc. | Technology |
| MSFT | Microsoft Corporation | Technology |
| JPM | JPMorgan Chase & Co. | Financial Services |
| KO | The Coca-Cola Company | Consumer Staples |
| XOM | Exxon Mobil Corporation | Energy |

## Data Source

Historical daily stock market data was retrieved from Yahoo Finance using the quantmod package.

- Analysis period: January 1 to December 31, 2025
- Observations per stock: 250
- Total observations: 1,250
- Currency: USD

## Required R Packages

- quantmod – Historical stock data retrieval
- TTR – Technical analysis and moving averages
- ggplot2 – Data visualization

## Statistical Analysis

The following statistics were calculated for each stock:

- Mean closing price
- Mode
- Median
- Standard deviation
- 20-day simple moving average (SMA)

## Project Files

| File or Folder | Description |
|---|---|
| portfolio.txt | List of stock symbols |
| stock_functions.R | Functions for importing data and calculating statistics |
| stock_analysis.R | Main analysis, data display, and visualization script |
| stock_statistics.csv | Exported statistical summary |
| charts/ | Generated stock analysis visualizations |
| screenshots/ | Evidence of assignment completion |
| README.md | Project documentation |

## How to Run the Project

1. Open RStudio.
2. Set the working directory to the Assignment2 folder.
3. Install the required R packages if necessary.
4. Run the stock_analysis.R script.

```r
install.packages(c("quantmod", "TTR", "ggplot2"))
source("stock_analysis.R")
```

## Visualizations

### Historical Stock Closing Prices
![Closing Prices](charts/01_Closing_Prices.png)

### Stock Prices and Moving Averages
![Moving Averages](charts/02_Moving_Averages.png)

### Mean Closing Price Comparison
![Mean Comparison](charts/03_Mean_Comparison.png)

### Closing Price Standard Deviation
![Standard Deviation](charts/04_Standard_Deviation.png)

## Key Findings

- Microsoft recorded the highest mean closing price at $464.43.
- Coca-Cola recorded the lowest mean closing price at $69.16.
- Microsoft had the highest absolute closing price standard deviation at $50.52.
- Coca-Cola had the lowest absolute closing price standard deviation at $2.84.
- The 20-day moving averages helped smooth daily price fluctuations and identify underlying price trends.

## Limitations

The analysis is based on historical closing prices. Absolute price standard deviation does not directly measure relative investment risk, and historical performance does not guarantee future results.

## Conclusion

This project successfully demonstrates the use of R for importing financial data, computing descriptive statistics, organizing datasets, and generating visualizations. It establishes a foundation for the subsequent stages of the technical analysis project.
