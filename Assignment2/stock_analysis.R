
# BDA400 - Assignment 2
# Technical Analysis using R
# Author: Liezel Maglangit

# Load previously created utility functions
source("stock_functions.R")

# Import stock data and calculate statistics
stock_data <- load_stock_data()
stock_statistics <- lapply(
  stock_data,
  calculate_statistics
)

summary_table <- create_summary_table(
  stock_statistics
)

# Function to display imported stock data
display_stock_data <- function(stock_data) {
  
  for (symbol in names(stock_data)) {
    
    cat("\nStock Symbol:", symbol, "\n")
    cat("Total observations:",
        nrow(stock_data[[symbol]]), "\n")
    
    print(head(stock_data[[symbol]], 6))
  }
}

# Display all five stock data frames
display_stock_data(stock_data)

# Display calculated statistics
print(summary_table)
View(summary_table)

# Combine stock data for visualization
combined_data <- do.call(
  rbind,
  lapply(names(stock_data), function(symbol) {
    
    df <- stock_data[[symbol]]
    df$Symbol <- symbol
    
    df$SMA_20 <-
      stock_statistics[[symbol]]$Moving_Average
    
    return(df)
  })
)

rownames(combined_data) <- NULL

# Create folder for visualization outputs
dir.create("charts", showWarnings = FALSE)

# Chart 1: Historical closing prices
chart1 <- ggplot(
  combined_data,
  aes(x = Date, y = Close, color = Symbol)
) +
  geom_line(linewidth = 0.7) +
  labs(
    title = "Historical Stock Closing Prices",
    subtitle = "January to December 2025",
    x = "Date",
    y = "Closing Price (USD)",
    color = "Stock"
  ) +
  theme_minimal()

print(chart1)

ggsave(
  "charts/01_Closing_Prices.png",
  chart1, width = 10, height = 6, dpi = 300
)

# Chart 2: Closing prices and moving averages
chart2 <- ggplot(
  combined_data,
  aes(x = Date)
) +
  geom_line(
    aes(y = Close, color = "Closing Price")
  ) +
  geom_line(
    aes(y = SMA_20, color = "20-Day SMA"),
    linewidth = 0.8,
    na.rm = TRUE
  ) +
  facet_wrap(~ Symbol, scales = "free_y") +
  scale_color_manual(
    values = c(
      "Closing Price" = "steelblue",
      "20-Day SMA" = "darkorange"
    )
  ) +
  labs(
    title = "Stock Prices and Moving Averages",
    subtitle = "20-Day Simple Moving Average",
    x = "Date",
    y = "Price (USD)",
    color = "Indicator"
  ) +
  theme_minimal()

print(chart2)

ggsave(
  "charts/02_Moving_Averages.png",
  chart2, width = 12, height = 8, dpi = 300
)

# Chart 3: Mean closing price comparison
chart3 <- ggplot(
  summary_table,
  aes(x = Symbol, y = Mean, fill = Symbol)
) +
  geom_col() +
  geom_text(
    aes(label = Mean),
    vjust = -0.5
  ) +
  labs(
    title = "Mean Closing Price by Stock",
    subtitle = "2025 Annual Comparison",
    x = "Stock Symbol",
    y = "Mean Closing Price (USD)"
  ) +
  scale_y_continuous(
    expand = expansion(mult = c(0, 0.12))
  ) +
  theme_minimal() +
  theme(legend.position = "none")

print(chart3)

ggsave(
  "charts/03_Mean_Comparison.png",
  chart3, width = 10, height = 6, dpi = 300
)

# Chart 4: Standard deviation comparison
chart4 <- ggplot(
  summary_table,
  aes(
    x = Symbol,
    y = Standard_Deviation,
    fill = Symbol
  )
) +
  geom_col() +
  geom_text(
    aes(label = Standard_Deviation),
    vjust = -0.5
  ) +
  labs(
    title = "Closing Price Standard Deviation",
    subtitle = "Absolute Price Dispersion in 2025",
    x = "Stock Symbol",
    y = "Standard Deviation (USD)"
  ) +
  scale_y_continuous(
    expand = expansion(mult = c(0, 0.12))
  ) +
  theme_minimal() +
  theme(legend.position = "none")

print(chart4)

ggsave(
  "charts/04_Standard_Deviation.png",
  chart4, width = 10, height = 6, dpi = 300
)

# Export statistical results
write.csv(
  summary_table,
  "stock_statistics.csv",
  row.names = FALSE
)

message("Stock analysis completed successfully.")
