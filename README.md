# Strategic Customer Segmentation (RFM Analysis)

## Project Overview
**Goal:** Optimize marketing strategy by segmenting customers based on purchasing behavior.
**Role:** Data Analyst
**Tools:** R (Tidyverse), SQL, Data Visualization

## Business Problem
A UK-based online retailer with over 500,000 transactions lacked visibility into their customer base. They needed to identify:
1.  **Who are the most valuable customers?** (To reward them)
2.  **Who is about to churn?** (To re-engage them)
3.  **How can marketing budget be allocated more effectively?**

## The Solution: RFM Modeling
I analyzed 2 years of sales data using the **RFM** technique:
* **Recency (R):** Days since last purchase.
* **Frequency (F):** Total number of transactions.
* **Monetary (M):** Total revenue contributed.

### Key Insights Discovered
* **Champions (15%):** A small group of customers contributes to **40% of total revenue**.
* **At Risk:** A significant segment of high-spenders has not purchased in over 6 months.

## Visualizing the Segments
Below is the distribution of our customer base. The "Champions" bar represents our highest priority targets.

![RFM Chart](RFM_Chart.png)

## Technical Implementation
I performed this analysis using both **R** and **SQL** to demonstrate cross-platform proficiency.

**1. Data Cleaning (R & SQL)**
* Removed 140,000+ records of invalid data (missing IDs, cancellations).
* Converted messy date strings into proper Date Objects.

**2. The SQL Logic**
I used advanced aggregation to calculate the metrics directly from the database:
```sql
SELECT 
    `Customer ID`, 
    MAX(InvoiceDate) as Last_Purchase_Date, 
    COUNT(DISTINCT Invoice) as Frequency, 
    SUM(Quantity * Price) as Monetary 
FROM online_retail_II 
GROUP BY `Customer ID`;
