library(caret)

# Load Data

train_data <- readRDS("train_scaled.rds")
validation_data <- readRDS("validation_scaled.rds")
test_data <- readRDS("test_scaled.rds")



# 5-FOLD CROSS VALIDATION


set.seed(123)

control_5 <- trainControl(
  method = "cv",
  number = 5
)

model_5 <- train(
  y ~ .,
  data = train_data,
  method = "glm",
  family = binomial(),
  trControl = control_5
)

print(model_5)



#10-FOLD CROSS VALIDATION


set.seed(123)

control_10 <- trainControl(
  method = "cv",
  number = 10
)

model_10 <- train(
  y ~ .,
  data = train_data,
  method = "glm",
  family = binomial(),
  trControl = control_10
)

print(model_10)



#COMPARE CROSS VALIDATION


cat("5 Fold Accuracy:",
    model_5$results$Accuracy, "\n")

cat("10 Fold Accuracy:",
    model_10$results$Accuracy, "\n")



#FINAL LOGISTIC REGRESSION MODEL


final_model <- glm(
  y ~ .,
  data = train_data,
  family = binomial()
)

summary(final_model)



#VALIDATION PREDICTION


validation_probability <- predict(
  final_model,
  newdata = validation_data,
  type = "response"
)

validation_prediction <- ifelse(
  validation_probability >= 0.5,
  "yes",
  "no"
)

validation_prediction <- factor(
  validation_prediction,
  levels = c("no", "yes")
)

confusionMatrix(
  validation_prediction,
  validation_data$y,
  positive = "yes"
)


#TESTING PREDICTION


test_probability <- predict(
  final_model,
  newdata = test_data,
  type = "response"
)

test_prediction <- ifelse(
  test_probability >= 0.5,
  "yes",
  "no"
)

test_prediction <- factor(
  test_prediction,
  levels = c("no", "yes")
)



#CONFUSION MATRIX


result <- confusionMatrix(
  test_prediction,
  test_data$y,
  positive = "yes"
)

print(result)



# MODEL PERFORMANCE


cat("Accuracy:",
    result$overall["Accuracy"], "\n")

cat("Precision:",
    result$byClass["Precision"], "\n")

cat("Recall:",
    result$byClass["Recall"], "\n")

cat("F1 Score:",
    result$byClass["F1"], "\n")



# SAVE MODEL


saveRDS(final_model, "logistic_model.rds")

cat("Logistic Regression Completed")