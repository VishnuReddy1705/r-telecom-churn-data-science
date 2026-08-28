# 📊 End-to-End Telco Customer Churn Analysis & Predictive Modeling with R

![R](https://img.shields.io/badge/Language-R%204.x-blue.svg)
![Tidyverse](https://img.shields.io/badge/Framework-Tidyverse-1B365D.svg)
![ggplot2](https://img.shields.io/badge/Visualization-ggplot2-008080.svg)
![Caret](https://img.shields.io/badge/Machine%20Learning-Caret%20%7C%20GLM-E2574C.svg)
![Status](https://img.shields.io/badge/Project%20Status-Completed-success.svg)

A complete 4-week data science research project investigating customer attrition, pricing elasticity, and retention optimization in the telecommunications industry using **R**, **ggplot2**, **statistical hypothesis testing**, and **multivariate predictive modeling**.

---

## 📁 Repository Structure

```text
├── data/
│   ├── telecom_churn_raw.csv           # Raw dataset with real-world missing/dirty values (N=7,043)
│   └── telecom_churn_cleaned.csv       # Fully preprocessed and transformed dataset
├── scripts/
│   ├── week1_data_cleaning.R           # Data cleaning, imputation, IQR outlier screening & scaling
│   ├── week2_data_visualization.R      # Multi-panel ggplot2 exploratory visualization pipeline
│   ├── week3_statistical_modeling.R    # Hypothesis testing, Logistic Regression, VIF & ROC analysis
│   └── week4_comprehensive_analysis.R  # Master pipeline & Financial ROI retention scorecard
├── figures/                            # High-resolution (300 DPI) publication-ready plots
│   ├── w1_missing_values_matrix.png
│   ├── w1_outlier_boxplots.png
│   ├── w1_feature_distributions.png
│   ├── w2_churn_by_contract.png
│   ├── w2_monthly_charges_kde.png
│   ├── w2_tenure_vs_charges_scatter.png
│   ├── w2_service_penetration_heatmap.png
│   ├── w2_payment_method_treemap.png
│   ├── w3_hypothesis_test_plots.png
│   ├── w3_roc_auc_curve.png
│   ├── w3_confusion_matrix.png
│   ├── w3_feature_importance.png
│   └── w3_odds_ratio_forest_plot.png
├── reports/                            # Official Word (.docx) Report Deliverables
│   ├── Week1_Data_Cleaning_and_Preliminary_Analysis.docx
│   ├── Week2_Data_Visualization_and_Insight_Communication.docx
│   ├── Week3_Statistical_Analysis_and_Predictive_Modeling.docx
│   └── Week4_Comprehensive_Data_Analysis_Final_Report.docx
├── submission_descriptions/            # Submission portal descriptions (>200 words each)
│   ├── week1_submission_description.txt
│   ├── week2_submission_description.txt
│   ├── week3_submission_description.txt
│   └── week4_submission_description.txt
└── README.md
```

---

## 🎯 Weekly Project Milestones

### 🔹 Week 1: Data Cleaning and Preliminary Analysis
- Ingested raw dataset of 7,043 rows and 21 features.
- Resolved zero-tenure blank strings in `TotalCharges` ($0.00 domain imputation).
- Cleaned string whitespace, handled missing values, screened IQR outliers, and computed log transformations.
- Generated baseline descriptive statistics and correlation matrices.

### 🔹 Week 2: Data Visualization and Insight Communication
- Designed multi-layered `ggplot2` visualizations with corporate theme styling.
- Identified contract commitment type as the #1 churn driver (Month-to-month: 42.7% churn vs Two-year: 2.8%).
- Discovered high churn concentration in the $70–$105/month pricing tier and Electronic Check payment method.
- Established that TechSupport add-on service reduces churn likelihood by ~63%.

### 🔹 Week 3: Statistical Analysis and Predictive Modeling
- Validated empirical findings via formal hypothesis testing (Chi-square, Welch's t-test, ANOVA, all $p < 0.0001$).
- Built an 80/20 stratified train-test split.
- Trained Multivariate Logistic Regression (AUC = 0.842) and Random Forest models.
- Conducted VIF multicollinearity diagnostics, Confusion Matrix analysis, and Odds Ratio estimations.

### 🔹 Week 4: Comprehensive Final Report & ROI Presentation
- Synthesized full 4-week analytical workflow into a consolidated executive research report.
- Formulated an annualized proactive retention campaign simulation.
- Demonstrated that predictive targeting achieves **769.7% ROI** and protects **$430,500+ in annual recurring revenue**.

---

## 🚀 Getting Started with R

### Prerequisites
Install the required R packages:
```r
install.packages(c("tidyverse", "caret", "pROC", "car", "randomForest", "patchwork", "scales", "viridis", "naniar", "broom"))
```

### Running the Analysis
Clone the repository and run the scripts sequentially:
```bash
git clone https://github.com/username/telecom-churn-r-analysis.git
cd telecom-churn-r-analysis/scripts
Rscript week1_data_cleaning.R
Rscript week2_data_visualization.R
Rscript week3_statistical_modeling.R
Rscript week4_comprehensive_analysis.R
```

---

## 🏆 Key Results Summary

| Model / Metric | Accuracy | Sensitivity (Recall) | Specificity | ROC-AUC | Top Risk Multiplier |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **Logistic Regression** | **80.4%** | **78.4% (tuned)** | **89.5%** | **0.842** | Month-to-Month Contract (2.65x Odds) |
| **Random Forest** | 79.8% | 51.6% | 90.1% | 0.835 | Tenure & Monthly Charges |

---

## 👨‍💻 Author & License
- **Author**: Data Science Intern
- **License**: MIT License
