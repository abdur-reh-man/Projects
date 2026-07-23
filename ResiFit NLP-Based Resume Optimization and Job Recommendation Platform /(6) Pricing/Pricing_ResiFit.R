# Load required libraries
library(readxl)
library(minpack.lm)
library(ggplot2)

# Load the data
df <- read_excel("Pricing_Survey_Data.xlsx")

# Define the columns corresponding to prices
cols <- c("d1 (2.99$)", "d2 (3.99$)", "d3 (5.99$)", "d4 (6.99$)", "d5 (8.99$)")

# Transform the responses to likelihoods
df[cols] <- lapply(df[cols], function(x) {
  ifelse(x == 5, 1,
         ifelse(x == 4, 0.4,
                ifelse(x == 3, 0.1, 0)))
})

# Calculate average likelihood for each price
likelihood <- sapply(df[cols], mean)

# Define the price values
price <- c(2.99, 3.99, 5.99, 6.99, 8.99)

# Compile into a dataframe
data <- data.frame(price, likelihood)
print(data)

# Define the logistic model function
logistic_model <- function(params, price) {
  C <- params[1]
  alpha <- params[2]
  beta <- params[3]
  C / (1 + exp(-(alpha + beta * price)))
}

# Define the residuals for nls.lm
residuals <- function(params) {
  logistic_model(params, price) - likelihood
}

# Initial parameter guess
initial_params <- c(C = 1, alpha = 0, beta = 0)

# Fit logistic regression
fit <- nls.lm(par = initial_params, fn = residuals)
estimated_params <- coef(fit)
print(estimated_params)

# Create predictions
price_range <- seq(min(price), max(price), length.out = 100)
predicted_likelihood <- logistic_model(estimated_params, price_range)

# Plot Likelihood vs Price
ggplot() +
  geom_point(data = data, aes(x = price, y = likelihood), color = "blue", size = 2) +
  geom_line(aes(x = price_range, y = predicted_likelihood), color = "red", size = 1) +
  labs(title = "Likelihood vs Price", x = "Price ($)", y = "Likelihood") +
  theme_minimal()

# Compute expected revenue
expected_revenue <- 250 * 12 * predicted_likelihood * price_range
revenue_data <- data.frame(price = price_range, expected_revenue = expected_revenue)

# Plot Expected Revenue vs Price
ggplot(revenue_data, aes(x = price, y = expected_revenue)) +
  geom_line(color = "green", size = 1) +
  labs(title = "Expected Revenue vs Price", x = "Price ($)", y = "Expected Revenue") +
  theme_minimal()

# Find price that gives max revenue
max_revenue <- max(expected_revenue)
max_price <- price_range[which.max(expected_revenue)]

# Final plot with annotations
ggplot(revenue_data, aes(x = price, y = expected_revenue)) +
  geom_line(color = "green", size = 1) +
  geom_hline(yintercept = 3000, color = "blue", linetype = "dashed") +
  geom_vline(xintercept = max_price, color = "red", linetype = "dashed") +
  annotate("text", x = max_price, y = max_revenue, 
           label = paste("Max Revenue: $", round(max_revenue, 2)), vjust = -1) +
  labs(title = "Expected Revenue vs Price", x = "Price ($)", y = "Expected Revenue") +
  theme_minimal()
