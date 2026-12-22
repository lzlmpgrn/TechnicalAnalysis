
# BDA400 - Assignment 2
# Technical Analysis using R
# Author: Liezel Maglangit

# Load required packages
library(quantmod)
library(TTR)
library(ggplot2)

# Function to import historical stock data
load_stock_data <- function(file = "portfolio.txt",
                            start_date = "2025-01-01",
                            end_date = "2025-12-31") {
  
  # Read stock symbols from the portfolio file
  symbols <- trimws(readLines(file))
  symbols <- unique(symbols[nzchar(symbols)])
  
  # Create an empty list to store stock data frames
  stock_data <- list()
  
  # Import historical data for each stock
  for (symbol in symbols) {
    
    data <- getSymbols(
      symbol,
      src = "yahoo",
      from = start_date,
      to = as.Date(end_date) + 1,
      auto.assign = FALSE
    )
    
    # Convert stock data into a data frame
    stock_df <- data.frame(
      Date = as.Date(index(data)),
      Open = as.numeric(Op(data)),
      High = as.numeric(Hi(data)),
      Low = as.numeric(Lo(data)),
      Close = as.numeric(Cl(data)),
      Volume = as.numeric(Vo(data)),
      Adjusted = as.numeric(Ad(data))
    )
    
    # Store each stock in the list
    stock_data[[symbol]] <- stock_df
    
    message("Successfully loaded: ", symbol)
  }
  
  return(stock_data)
}
# -----------------------------------------
# Step 6: Statistical Calculation Functions
# -----------------------------------------

# Function to calculate statistical mode
calculate_mode <- function(x) {
  x <- round(x[!is.na(x)], 2)
  
  if (length(x) == 0) {
    return(NA_real_)
  }
  
  frequencies <- table(x)
  
  # Return NA if no value occurs more than once
  if (max(frequencies) == 1) {
    return(NA_real_)
  }
  
  # Return all modes if multiple values are tied
  return(as.numeric(
    names(frequencies)[frequencies == max(frequencies)]
  ))
}

# Function to calculate basic stock statistics
calculate_statistics <- function(stock_df, period = 20) {
  
  # Extract daily closing prices
  prices <- stock_df$Close
  
  # Calculate simple moving average
  moving_average <- TTR::SMA(prices, n = period)
  
  # Store calculated statistics in a list
  statistics <- list(
    Mean = mean(prices, na.rm = TRUE),
    Mode = calculate_mode(prices),
    Median = median(prices, na.rm = TRUE),
    Standard_Deviation = sd(prices, na.rm = TRUE),
    Moving_Average = moving_average,
    Latest_Moving_Average = tail(moving_average, 1)
  )
  
  return(statistics)
}

# Function to create a consolidated statistics table
create_summary_table <- function(stock_statistics) {
  
  summary_table <- do.call(
    rbind,
    lapply(names(stock_statistics), function(symbol) {
      
      stats <- stock_statistics[[symbol]]
      
      data.frame(
        Symbol = symbol,
        Mean = round(stats$Mean, 2),
        Mode = if (all(is.na(stats$Mode))) {
          "No mode"
        } else {
          paste(sprintf("%.2f", stats$Mode),
                collapse = ", ")
        },
        Median = round(stats$Median, 2),
        Standard_Deviation = round(
          stats$Standard_Deviation, 2
        ),
        SMA_20 = round(
          stats$Latest_Moving_Average, 2
        )
      )
    })
  )
  
  rownames(summary_table) <- NULL
  
  return(summary_table)
}

