# ==============================================================================
# Project: R Data Science Internship - Week 1
# Title: Data Cleaning and Preliminary Analysis with R
# Dataset: IBM Telco Customer Churn
# ==============================================================================

# 1. Load Required Libraries
suppressPackageStartupMessages({
  library(tidyverse)
  library(naniar)
  library(skimr)
  library(corrplot)
  library(caret)
})

cat(">>> Step 1: Ingesting Raw Dataset...\n")
raw_data_path <- "../data/telecom_churn_raw.csv"
telecom_raw <- read.csv(raw_data_path, stringsAsFactors = FALSE, na.strings = c("NA", "", " ", "null", "NULL"))

# Initial Inspection
cat("Raw Data Dimensions:", dim(telecom_raw), "\n")
str(telecom_raw)
summary(telecom_raw)

# 2. Inspecting Missing Values & Anomaly Diagnostics
cat("\n>>> Step 2: Missing Data Diagnostic Summary\n")
missing_summary <- colSums(is.na(telecom_raw))
print(missing_summary[missing_summary > 0])

# 3. Data Cleaning & Preprocessing Pipeline
cat("\n>>> Step 3: Executing Cleaning & Transformation Pipeline...\n")
telecom_cleaned <- telecom_raw %>%
  # Trim whitespace across all character columns
  mutate(across(where(is.character), str_trim)) %>%
  
  # Type coercion for TotalCharges and MonthlyCharges
  mutate(
    TotalCharges = as.numeric(TotalCharges),
    MonthlyCharges = as.numeric(MonthlyCharges),
    tenure = as.numeric(tenure)
  ) %>%
  
  # Address tenure anomalies (negative or extreme values)
  mutate(tenure = ifelse(tenure < 0 | tenure > 72, NA, tenure)) %>%
  
  # Impute TotalCharges for 0-tenure accounts ($0) and median for other NAs
  mutate(
    TotalCharges = case_when(
      !is.na(tenure) & tenure == 0 ~ 0.0,
      is.na(TotalCharges) ~ median(TotalCharges, na.rm = TRUE),
      TRUE ~ TotalCharges
    ),
    MonthlyCharges = ifelse(is.na(MonthlyCharges), median(MonthlyCharges, na.rm = TRUE), MonthlyCharges),
    tenure = ifelse(is.na(tenure), round(median(tenure, na.rm = TRUE)), tenure)
  ) %>%
  
  # Standardize factor levels
  mutate(
    SeniorCitizen = factor(SeniorCitizen, levels = c(0, 1), labels = c("No", "Yes")),
    gender = as.factor(gender),
    Partner = as.factor(Partner),
    Dependents = as.factor(Dependents),
    PhoneService = as.factor(PhoneService),
    MultipleLines = as.factor(MultipleLines),
    InternetService = as.factor(InternetService),
    OnlineSecurity = as.factor(OnlineSecurity),
    OnlineBackup = as.factor(OnlineBackup),
    DeviceProtection = as.factor(DeviceProtection),
    TechSupport = as.factor(TechSupport),
    StreamingTV = as.factor(StreamingTV),
    StreamingMovies = as.factor(StreamingMovies),
    Contract = as.factor(Contract),
    PaperlessBilling = as.factor(PaperlessBilling),
    PaymentMethod = as.factor(PaymentMethod),
    Churn = as.factor(Churn)
  )

# 4. Outlier Detection using IQR Method
detect_iqr_outliers <- function(x) {
  q1 <- quantile(x, 0.25, na.rm = TRUE)
  q3 <- quantile(x, 0.75, na.rm = TRUE)
  iqr_val <- q3 - q1
  lower <- q1 - 1.5 * iqr_val
  upper <- q3 + 1.5 * iqr_val
  sum(x < lower | x > upper, na.rm = TRUE)
}

cat("Monthly Charges Outliers (IQR):", detect_iqr_outliers(telecom_cleaned$MonthlyCharges), "\n")
cat("Total Charges Outliers (IQR):", detect_iqr_outliers(telecom_cleaned$TotalCharges), "\n")

# 5. Normalization & Feature Engineering
telecom_cleaned <- telecom_cleaned %>%
  mutate(
    log_TotalCharges = log1p(TotalCharges),
    scaled_MonthlyCharges = scale(MonthlyCharges),
    scaled_tenure = scale(tenure)
  )

# Save Cleaned Data
write.csv(telecom_cleaned, "../data/telecom_churn_cleaned.csv", row.names = FALSE)
cat("\nCleaned dataset successfully saved to ../data/telecom_churn_cleaned.csv\n")
