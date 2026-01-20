# ==========================================
# Project: Customer Segmentation (RFM Analysis)
# Author: [Amna Muzzammil]
# Date: Jan 2026
# ==========================================

# --- Step 1: Load Libraries ---
library(tidyverse)
library(lubridate)
library(readxl)

# --- Step 2: Load Data ---
# Make sure your Working Directory is set to your project folder first!
# Session > Set Working Directory > Choose Directory...
retail_data <- read_csv("online_retail_II.csv")

# --- Step 3: Data Cleaning ---
clean_data <- retail_data %>%
  filter(!is.na(`Customer ID`)) %>%      # Remove missing IDs
  filter(!str_detect(Invoice, "^C")) %>% # Remove cancellations
  filter(Quantity > 0) %>%               # Remove negative quantities
  mutate(TotalSales = Quantity * Price)  # Calculate total spend

# Fix date format
clean_data$InvoiceDate <- mdy_hm(clean_data$InvoiceDate)

# --- Step 4: RFM Calculation ---
analysis_date <- max(clean_data$InvoiceDate) + days(1)

rfm_table <- clean_data %>%
  group_by(`Customer ID`) %>%
  summarise(
    Recency = as.numeric(difftime(analysis_date, max(InvoiceDate), units = "days")),
    Frequency = n_distinct(Invoice),
    Monetary = sum(TotalSales)
  )

# --- Step 5: Scoring & Segmentation ---
rfm_scores <- rfm_table %>%
  mutate(
    R_Score = 6 - ntile(Recency, 5),
    F_Score = ntile(Frequency, 5),
    M_Score = ntile(Monetary, 5),
    RFM_Score = R_Score + F_Score + M_Score
  ) %>%
  mutate(Segment = case_when(
    RFM_Score >= 13 ~ "Champions",
    RFM_Score >= 10 ~ "Loyal Customers",
    RFM_Score >= 7  ~ "Potential Loyalists",
    RFM_Score >= 5  ~ "At Risk",
    TRUE            ~ "Lost"
  ))

# --- Step 6: Visualization ---
# This will generate the chart in the bottom-right window
ggplot(rfm_scores, aes(x = reorder(Segment, n), y = n, fill = Segment)) +
  geom_bar() +
  coord_flip() +
  labs(
    title = "Customer Segmentation Analysis",
    x = "Segment",
    y = "Number of Customers"
  ) +
  theme_minimal()