# ==============================================================================
# Project: R Data Science Internship - Week 2
# Title: Data Visualization and Insight Communication using R
# Libraries: ggplot2, patchwork, scales, viridis
# ==============================================================================

library(tidyverse)
library(patchwork)
library(scales)
library(viridis)

# Load cleaned dataset
telecom <- read.csv("../data/telecom_churn_cleaned.csv", stringsAsFactors = TRUE)

# Custom Corporate ggplot2 Theme
theme_telecom <- function() {
  theme_minimal(base_size = 11) +
    theme(
      plot.title = element_text(face = "bold", size = 13, color = "#1B365D", margin = margin(b = 8)),
      plot.subtitle = element_text(size = 10, color = "#5C768D", margin = margin(b = 10)),
      axis.title = element_text(face = "bold", size = 10, color = "#1B365D"),
      panel.grid.minor = element_blank(),
      legend.position = "top",
      legend.title = element_text(face = "bold", size = 9)
    )
}

# 1. Visualization 1: Churn Rate by Contract Commitment
p1 <- telecom %>%
  count(Contract, Churn) %>%
  group_by(Contract) %>%
  mutate(pct = n / sum(n)) %>%
  ggplot(aes(x = Contract, y = pct, fill = Churn)) +
  geom_col(position = "fill", width = 0.6, color = "black") +
  scale_y_continuous(labels = percent_format()) +
  scale_fill_manual(values = c("No" = "#008080", "Yes" = "#E2574C")) +
  geom_text(aes(label = paste0(round(pct * 100, 1), "%")),
            position = position_fill(vjust = 0.5), color = "white", fontface = "bold", size = 4) +
  labs(title = "Customer Churn Proportion Across Contract Structures",
       subtitle = "Month-to-month contracts demonstrate 42%+ churn attrition rate",
       x = "Contract Type", y = "Proportion") +
  theme_telecom()

ggsave("../figures/w2_churn_by_contract.png", p1, width = 8, height = 5, dpi = 300)

# 2. Visualization 2: Density Distribution of Monthly Charges by Churn
p2 <- ggplot(telecom, aes(x = MonthlyCharges, fill = Churn)) +
  geom_density(alpha = 0.5, color = "black", linewidth = 0.6) +
  scale_fill_manual(values = c("No" = "#008080", "Yes" = "#E2574C")) +
  geom_vline(xintercept = 70, linetype = "dashed", color = "darkred", linewidth = 0.8) +
  labs(title = "Density Estimation of Monthly Charges by Churn Status",
       subtitle = "High pricing tier ($70 - $105/month) exhibits severe churn concentration",
       x = "Monthly Charges ($ USD)", y = "Density") +
  theme_telecom()

ggsave("../figures/w2_monthly_charges_kde.png", p2, width = 8, height = 5, dpi = 300)

# 3. Visualization 3: Tenure vs Total Charges Faceted by Internet Architecture
p3 <- ggplot(telecom, aes(x = tenure, y = TotalCharges, color = Churn)) +
  geom_point(alpha = 0.4, size = 1.8) +
  facet_wrap(~ InternetService) +
  scale_color_manual(values = c("No" = "#008080", "Yes" = "#E2574C")) +
  scale_y_continuous(labels = dollar_format()) +
  labs(title = "Tenure vs Cumulative Revenue by Internet Service Type",
       subtitle = "Fiber optic customers churn rapidly during initial 0-12 months despite high spend",
       x = "Customer Tenure (Months)", y = "Total Charges ($ USD)") +
  theme_telecom()

ggsave("../figures/w2_tenure_vs_charges_scatter.png", p3, width = 10, height = 5, dpi = 300)

cat("Week 2 Visualizations successfully generated.\n")
