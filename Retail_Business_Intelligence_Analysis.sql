USE Retail_KPI_Analysis;
select* from kpi;
--------------------------------------------------
-- QUERY 1 : Report KPI
-- Purpose : Database Validation and Duplicate Check
--------------------------------------------------

SELECT Order_ID, COUNT(*) AS Duplicate_Count
FROM kpi
GROUP BY Order_ID
HAVING COUNT(*) > 1;

--------------------------------------------------
-- QUERY 2 : Risk Analysis
-- Purpose : High Discount + Negative Profit Risk
--------------------------------------------------

SELECT
    Order_ID,
    Product_Name,
    Discount,
    Profit
FROM kpi
WHERE Discount > 0.30
AND Profit < 0
ORDER BY Discount DESC;

--------------------------------------------------
-- QUERY 3 : Profit Efficiency Analysis
-- Purpose : Profit Efficiency by Category
--------------------------------------------------

SELECT
    Category,
    SUM(Profit) / SUM(Quantity) AS Profit_Per_Unit
FROM kpi
GROUP BY Category
ORDER BY Profit_Per_Unit DESC;

--------------------------------------------------
-- QUERY 4 : Customer Dependency Risk
-- Purpose : Revenue Concentration Analysis
--------------------------------------------------

SELECT TOP 5
    Customer_Name,
    SUM(Sales) AS Revenue
FROM kpi
GROUP BY Customer_Name
ORDER BY Revenue DESC;

--------------------------------------------------
-- QUERY 5 : Geographical Loss Hotspot
-- Purpose : Regional Loss Detection
--------------------------------------------------

SELECT TOP 10
    State,
    SUM(Profit) AS Total_Loss
FROM kpi
GROUP BY State
ORDER BY Total_Loss ASC;

--------------------------------------------------
-- QUERY 6 : Order Value Segmentation
-- Purpose : Transaction Value Classification
--------------------------------------------------

SELECT
CASE
    WHEN Sales < 100 THEN 'Low Value'
    WHEN Sales BETWEEN 100 AND 500 THEN 'Medium Value'
    ELSE 'High Value'
END AS Order_Type,
COUNT(*) AS Orders_Count
FROM kpi
GROUP BY
CASE
    WHEN Sales < 100 THEN 'Low Value'
    WHEN Sales BETWEEN 100 AND 500 THEN 'Medium Value'
    ELSE 'High Value'
END;

--------------------------------------------------
-- QUERY 7 : Loss Product Frequency
-- Purpose : Repeated Loss Product Detection
--------------------------------------------------

SELECT TOP 10
    Product_Name,
    COUNT(*) AS Loss_Transactions
FROM kpi
WHERE Profit < 0
GROUP BY Product_Name
ORDER BY Loss_Transactions DESC;

--------------------------------------------------
-- QUERY 8 : Customer Segment Profitability Risk
-- Purpose : Segment Profitability Analysis
--------------------------------------------------

SELECT
    Segment,
    AVG(Profit) AS Avg_Profit
FROM kpi
GROUP BY Segment
ORDER BY Avg_Profit ASC;


SELECT k.Category, k.Region, 
       SUM(k.Sales) AS Total_Sales,
       SUM(k.Profit) AS Total_Profit
FROM kpi k
JOIN kpi k2 ON k.Order_ID = k2.Order_ID
GROUP BY k.Category, k.Region
ORDER BY Total_Profit DESC;






------------END------------------------------------