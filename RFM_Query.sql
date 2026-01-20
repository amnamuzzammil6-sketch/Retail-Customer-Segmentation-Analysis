/*
  Project: RFM Customer Segmentation
  Goal: Identify high-value customers and recency of purchase
  Platform: SQL (Compatible with MySQL/PostgreSQL/BigQuery)
*/

SELECT 
    `Customer ID`, 
    -- RECENCY: Find the most recent date the customer shopped
    MAX(InvoiceDate) as Last_Purchase_Date, 
    
    -- FREQUENCY: Count how many distinct orders they placed
    COUNT(DISTINCT Invoice) as Frequency, 
    
    -- MONETARY: Sum up their total spend
    SUM(Quantity * Price) as Total_Sales
FROM 
    online_retail_II
WHERE 
    `Customer ID` IS NOT NULL
    AND Invoice NOT LIKE 'C%'  -- Exclude cancellations
GROUP BY 
    `Customer ID`
ORDER BY 
    Total_Sales DESC;