
# Load Dataset
df <- read.csv("bank-full.csv", sep = ";")

# First 6 Rows
head(df)

# Structure
str(df)

# Summary
summary(df)

# Dimensions
dim(df)

# Number of Rows
nrow(df)

# Number of Columns
ncol(df)

# Column Names
colnames(df)



#IDENTIFY FEATURES


# Numerical Features
numerical_features <- names(df)[
  sapply(df, is.numeric)
]

print(numerical_features)


# Categorical Features
categorical_features <- names(df)[
  sapply(df, function(x) is.character(x) || is.factor(x))
]

print(categorical_features)


# Target Variable
target <- "y"

print(target)


# Number of Observations
cat("Total Records:", nrow(df))


# Check Missing Values
colSums(is.na(df))


# Save Dataset
saveRDS(df, "bank_data.rds")