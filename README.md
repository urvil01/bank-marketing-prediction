# Bank Marketing Prediction

A Machine Learning project using **R** to predict whether a bank customer will subscribe to a term deposit based on customer information and previous marketing campaign data.

## Project Overview

The objective of this project is to analyze real-world bank marketing data, perform data preprocessing, visualize important patterns, and build a **Logistic Regression classification model**.

## Dataset Information

- **Dataset:** Bank Marketing Dataset
- **Source:** UCI Machine Learning Repository
- **Total Records:** 45,211
- **Total Columns:** 17
- **Problem Type:** Supervised Machine Learning
- **ML Task:** Binary Classification
- **Target Variable:** `y`

### Target Variable

- `yes`: Customer subscribed to a term deposit.
- `no`: Customer did not subscribe to a term deposit.

## Technologies Used

- R Programming
- RStudio
- ggplot2
- dplyr
- caret
- Logistic Regression

## Project Structure

```text
bank-marketing-prediction/
│
├── data_loading.R
├── data_visualization.R
├── encoding_and_scaling.R
├── logistic_regression.R
│
├── images/
│   ├── job_distribution.png
│   ├── target_distribution.png
│   ├── age_distribution.png
│   ├── balance_boxplot.png
│   ├── age_balance_scatter.png
│   ├── housing_target.png
│   ├── age_target_boxplot.png
│   └── balance_distribution.png
│
├── README.md
└── bank-full.csv
```

## Project Workflow

### 1. Data Loading and Exploration

- Load the dataset using R.
- Explore the first six records using `head()`.
- Understand the dataset using `str()` and `summary()`.
- Check dimensions using `dim()`.
- Identify numerical and categorical features.
- Check missing values.

### 2. Data Visualization (EDA)

The following visualizations were performed using ggplot2.

#### 1. Job Distribution

Shows the distribution of customers across different occupations.

![Job Distribution](images/job_distribution.png)

#### 2. Target Distribution

Shows the number of customers who subscribed and did not subscribe.

![Target Distribution](images/target_distribution.png)

#### 3. Age Distribution

Displays the age distribution of bank customers.

![Age Distribution](images/age_distribution.png)

#### 4. Balance Outlier Detection

Uses a box plot to identify outliers in customer bank balances.

![Balance Boxplot](images/balance_boxplot.png)

#### 5. Age vs Balance

Shows the relationship between customer age and bank balance.

![Age vs Balance](images/age_balance_scatter.png)

#### 6. Housing Loan vs Subscription

Compares housing loan status with term deposit subscription.

![Housing vs Target](images/housing_target.png)

#### 7. Age vs Subscription

Compares customer age distributions across subscription categories.

![Age vs Target](images/age_target_boxplot.png)

#### 8. Bank Balance Distribution

Displays the distribution of customer bank balances.

![Balance Distribution](images/balance_distribution.png)

### 3. Data Preprocessing

Performed the following preprocessing steps:

- Target variable encoding.
- One-Hot Encoding for categorical features.
- Removal of the `duration` column to avoid information leakage for pre-call prediction.
- Feature scaling using Standardization.
- Min-Max Normalization comparison.
- Train, Validation, and Test split.

### 4. Data Partitioning

The dataset was divided into three parts:

| Dataset | Percentage |
|---|---:|
| Training | 70% |
| Validation | 15% |
| Testing | 15% |

### 5. Machine Learning Model

**Algorithm: Logistic Regression**

Logistic Regression is used to predict whether a customer will subscribe to a bank term deposit.

Model development includes:

- Model Training
- 5-Fold Cross Validation
- 10-Fold Cross Validation
- Validation Prediction
- Test Prediction

### 6. Model Evaluation

The model is evaluated using the following metrics:

- Accuracy
- Precision
- Recall
- F1-Score
- Confusion Matrix

*Actual evaluation results will be added after model execution.*

## How to Run the Project

1. Clone this repository.

```bash
git clone https://github.com/urvil01/bank-marketing-prediction.git
```

2. Open the project in RStudio.

3. Install the required packages.

```r
install.packages("ggplot2")
install.packages("dplyr")
install.packages("caret")
```

4. Keep `bank-full.csv` in the project folder.

5. Run the R files in the following order:

```text
data_loading.R
data_visualization.R
encoding_and_scaling.R
logistic_regression.R
```

## Learning Outcomes

- Understanding real-world datasets.
- Performing Exploratory Data Analysis.
- Data Encoding and Feature Scaling.
- Training and evaluating classification models.
- Understanding Cross Validation.
- Applying Logistic Regression using R.

## Author

**Urvil Dudakiya**

B.Tech Artificial Intelligence & Data Science

Parul University

---

If you find this project useful, feel free to star the repository.
