
library(ggplot2)

df <- readRDS("bank_data.rds")



# 1. BAR PLOT - JOB DISTRIBUTION


ggplot(df, aes(x = job)) +
  geom_bar(fill = "steelblue") +
  labs(title = "Job Distribution",
       x = "Job",
       y = "Count") +
  theme_minimal()



# 2. COUNT PLOT - TARGET DISTRIBUTION


ggplot(df, aes(x = y, fill = y)) +
  geom_bar() +
  labs(title = "Target Distribution",
       x = "Subscription",
       y = "Count") +
  theme_minimal()



# 3. HISTOGRAM - AGE DISTRIBUTION


ggplot(df, aes(x = age)) +
  geom_histogram(bins = 30, fill = "skyblue",
                 color = "black") +
  labs(title = "Age Distribution") +
  theme_minimal()



# 4. BOX PLOT - BALANCE


ggplot(df, aes(y = balance)) +
  geom_boxplot(fill = "orange") +
  labs(title = "Balance Outliers") +
  theme_minimal()



# 5. SCATTER PLOT - AGE VS BALANCE


ggplot(df, aes(x = age, y = balance)) +
  geom_point(color = "blue", alpha = 0.3) +
  labs(title = "Age vs Balance") +
  theme_minimal()



# 6. STACKED BAR - HOUSING VS TARGET


ggplot(df, aes(x = housing, fill = y)) +
  geom_bar(position = "fill") +
  labs(title = "Housing vs Subscription",
       x = "Housing Loan",
       y = "Proportion") +
  theme_minimal()



# 7. BOXPLOT - AGE VS TARGET


ggplot(df, aes(x = y, y = age, fill = y)) +
  geom_boxplot() +
  labs(title = "Age vs Subscription") +
  theme_minimal()



# 8. HISTOGRAM - BANK BALANCE


ggplot(df, aes(x = balance)) +
  geom_histogram(bins = 30, fill = "green",
                 color = "black") +
  labs(title = "Bank Balance Distribution") +
  theme_minimal()