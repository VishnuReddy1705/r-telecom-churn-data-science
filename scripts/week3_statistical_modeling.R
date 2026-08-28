# ==============================================================================
# Project: R Data Science Internship - Week 3
# Title: Statistical Analysis and Predictive Modeling using R
# Libraries: caret, pROC, car, randomForest, broom
# ==============================================================================

library(tidyverse)
library(caret)
library(pROC)
library(car)
library(randomForest)
library(broom)

# Ingest cleaned data
telecom <- read.csv("../data/telecom_churn_cleaned.csv", stringsAsFactors = TRUE)

cat(">>> Step 1: Formal Statistical Hypothesis Testing\n")

# 1. Chi-Square Test: Contract vs Churn
chi_contract <- chisq.test(table(telecom$Contract, telecom$Churn))
cat("Chi-Square Test (Contract vs Churn): X2 =", chi_contract$statistic, "p-value =", chi_contract$p.value, "\n")

# 2. Welch's Two-Sample t-Test: Monthly Charges for Churn vs Retained
ttest_charges <- t.test(MonthlyCharges ~ Churn, data = telecom, var.equal = FALSE)
cat("Welch's t-test (MonthlyCharges by Churn): t =", ttest_charges$statistic, "p-value =", ttest_charges$p.value, "\n")

# 3. One-Way ANOVA: Tenure across Contract Tiers
anova_tenure <- aov(tenure ~ Contract, data = telecom)
summary(anova_tenure)

# ------------------------------------------------------------------------------
cat("\n>>> Step 2: Stratified Partitioning & Predictive Modeling\n")
set.seed(42)
trainIndex <- createDataPartition(telecom$Churn, p = 0.80, list = FALSE)
train_set <- telecom[trainIndex, ]
test_set <- telecom[-trainIndex, ]

# 1. Multivariate Logistic Regression Model
logit_model <- glm(Churn ~ gender + SeniorCitizen + Partner + Dependents + tenure + 
                     PhoneService + MultipleLines + InternetService + OnlineSecurity + 
                     OnlineBackup + DeviceProtection + TechSupport + StreamingTV + 
                     StreamingMovies + Contract + PaperlessBilling + PaymentMethod + 
                     MonthlyCharges + TotalCharges,
                   data = train_set, family = binomial(link = "logit"))

summary(logit_model)

# Multicollinearity Check via Variance Inflation Factor (VIF)
cat("\n--- Variance Inflation Factor (VIF) Diagnostics ---\n")
print(vif(logit_model))

# 2. Model Evaluation on Independent Test Set
test_prob_logit <- predict(logit_model, newdata = test_set, type = "response")
test_pred_logit <- ifelse(test_prob_logit >= 0.50, "Yes", "No") %>% as.factor()

conf_matrix_logit <- confusionMatrix(test_pred_logit, test_set$Churn, positive = "Yes")
print(conf_matrix_logit)

# ROC Curve and AUC
roc_obj <- roc(test_set$Churn, test_prob_logit, levels = c("No", "Yes"))
cat("\nLogistic Regression Test ROC-AUC:", auc(roc_obj), "\n")

# 3. Random Forest Benchmark Model
rf_fit <- randomForest(Churn ~ gender + SeniorCitizen + Partner + Dependents + tenure + 
                         InternetService + OnlineSecurity + TechSupport + Contract + 
                         PaperlessBilling + PaymentMethod + MonthlyCharges + TotalCharges,
                       data = train_set, ntree = 200, mtry = 3, importance = TRUE)

varImpPlot(rf_fit, main = "Random Forest Variable Importance")
