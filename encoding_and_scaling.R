
library(caret)

df <- readRDS("bank_data.rds")



# TARGET ENCODING


df$y <- ifelse(df$y == "yes", "yes", "no")

df$y <- factor(df$y, levels = c("no", "yes"))



# REMOVE DURATION


# Predicting before the marketing call:
# Duration is not available at prediction time.

df$duration <- NULL



# DATA PARTITIONING


set.seed(123)

# 70% Training
train_index <- createDataPartition(
  df$y,
  p = 0.70,
  list = FALSE
)

train_data <- df[train_index, ]

# Remaining 30%
remaining_data <- df[-train_index, ]

# Split remaining 30% into 15% and 15%
val_index <- createDataPartition(
  remaining_data$y,
  p = 0.50,
  list = FALSE
)

validation_data <- remaining_data[val_index, ]

test_data <- remaining_data[-val_index, ]


# Check Dataset Size
cat("Training:", nrow(train_data), "\n")
cat("Validation:", nrow(validation_data), "\n")
cat("Testing:", nrow(test_data), "\n")



# ONE HOT ENCODING


# Convert categorical columns into numerical columns

dummy_model <- dummyVars(
  ~ .,
  data = train_data[, -which(names(train_data) == "y")],
  fullRank = TRUE
)

train_encoded <- as.data.frame(
  predict(dummy_model, newdata = train_data)
)

val_encoded <- as.data.frame(
  predict(dummy_model, newdata = validation_data)
)

test_encoded <- as.data.frame(
  predict(dummy_model, newdata = test_data)
)


# Add Target Variable
train_encoded$y <- train_data$y
val_encoded$y <- validation_data$y
test_encoded$y <- test_data$y



# STANDARDIZATION


# Apply scaling using training data only

scale_model <- preProcess(
  train_encoded[, -ncol(train_encoded)],
  method = c("center", "scale")
)

train_scaled <- predict(
  scale_model,
  train_encoded[, -ncol(train_encoded)]
)

val_scaled <- predict(
  scale_model,
  val_encoded[, -ncol(val_encoded)]
)

test_scaled <- predict(
  scale_model,
  test_encoded[, -ncol(test_encoded)]
)


# Add Target Again
train_scaled$y <- train_encoded$y
val_scaled$y <- val_encoded$y
test_scaled$y <- test_encoded$y



# MIN-MAX NORMALIZATION COMPARISON


# Example using Age

age_min <- min(train_data$age)
age_max <- max(train_data$age)

train_age_minmax <- (train_data$age - age_min) /
  (age_max - age_min)

summary(train_data$age)
summary(train_age_minmax)



# SAVE FINAL DATA


saveRDS(train_scaled, "train_scaled.rds")
saveRDS(val_scaled, "validation_scaled.rds")
saveRDS(test_scaled, "test_scaled.rds")

saveRDS(train_data, "train_raw.rds")

cat("Encoding and Scaling Completed")

