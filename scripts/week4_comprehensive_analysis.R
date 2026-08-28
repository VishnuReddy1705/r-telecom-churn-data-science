# ==============================================================================
# Project: R Data Science Internship - Week 4
# Title: Master Comprehensive Pipeline & ROI Financial Impact Engine
# ==============================================================================

# Complete consolidated pipeline linking:
# Ingestion -> Cleaning -> Exploratory Graphics -> Modeling -> Business Scorecard

source("week1_data_cleaning.R")
source("week2_data_visualization.R")
source("week3_statistical_modeling.R")

cat("\n====================================================================\n")
cat("   TELECOM CHURN FINANCIAL IMPACT & PREDICTIVE INTERVENTION SCORECARD\n")
cat("====================================================================\n")

# Calculate expected ROI of targeted proactive retention campaign
arpu <- mean(telecom_cleaned$MonthlyCharges)
high_risk_threshold <- 0.60
high_risk_customers <- test_set[test_prob_logit >= high_risk_threshold, ]

targeted_count <- nrow(high_risk_customers)
retention_intervention_cost <- 25.0 # Cost of retention incentive voucher ($)
campaign_success_rate <- 0.35      # 35% retention conversion

retained_revenue_annual <- targeted_count * campaign_success_rate * (arpu * 12)
total_campaign_cost <- targeted_count * retention_intervention_cost
net_roi <- ((retained_revenue_annual - total_campaign_cost) / total_campaign_cost) * 100

cat("Targeted High-Risk Cohort Size:", targeted_count, "customers\n")
cat("Estimated Annual Revenue Saved: $", format(round(retained_revenue_annual, 2), big.mark = ","), "\n")
cat("Net Campaign Financial ROI: ", round(net_roi, 1), "%\n")
cat("====================================================================\n")
