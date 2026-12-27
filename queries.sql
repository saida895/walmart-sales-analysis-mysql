-- Walmart Sales Analysis
-- SQL analysis queries
-- Dataset: Walmart Sales Forecast
-- Source: https://www.kaggle.com/datasets/aslanahmedov/walmart-sales-forecast

USE walmart_sales_analysis;

-- =================================
-- BASIC SQL QUERIES
-- =================================

-- Query 1: Count the total number of stores
-- Business Question: How many stores are included in the dataset?
SELECT COUNT(*) AS Total_Stores
FROM stores;

-- Query 2: Count the total number of sales records
-- Business Question: How many weekly sales records are available?
SELECT COUNT(*) AS Total_Sales_Records
FROM train;

-- Query 3: Calculate total weekly sales
-- Business Question: What is the total sales amount recorded in the dataset?
SELECT SUM(Weekly_Sales) AS Total_Weekly_Sales
FROM train;

-- Query 4: Calculate average weekly sales
-- Business Question: What is the average sales amount per record?
SELECT ROUND(AVG(Weekly_Sales), 2) AS Average_Weekly_Sales
FROM train;

-- Query 5: Find the highest weekly sales
-- Business Question: What is the maximum weekly sales amount recorded?
SELECT MAX(Weekly_Sales) AS Highest_Weekly_Sales
FROM train;

-- Query 6: Find the lowest weekly sales
-- Business Question: What is the minimum weekly sales amount recorded?
SELECT MIN(Weekly_Sales) AS Lowest_Weekly_Sales
FROM train;

-- Query 7: Calculate total weekly sales for each store
-- Business Question: How much sales does each store generate?
SELECT
    Store,
    ROUND(SUM(Weekly_Sales), 2) AS Total_Sales
FROM train
GROUP BY Store
ORDER BY Total_Sales DESC;

-- Query 8: Calculate total weekly sales for each department
-- Business Question: Which departments contribute the most to sales?
SELECT
    Dept,
    ROUND(SUM(Weekly_Sales), 2) AS Total_Sales
FROM train
GROUP BY Dept
ORDER BY Total_Sales DESC;

-- Query 9: Compare sales during holidays and non-holidays
-- Business Question: How do weekly sales differ between holiday and non-holiday weeks?
SELECT
    IsHoliday,
    ROUND(SUM(Weekly_Sales), 2) AS Total_Sales
FROM train
GROUP BY IsHoliday;

-- Query 10: Calculate average weekly sales by store type
-- Business Question: Which store type has higher average weekly sales?
SELECT
    s.Type,
    ROUND(AVG(t.Weekly_Sales), 2) AS Average_Sales
FROM train t
JOIN stores s
    ON t.Store = s.Store
GROUP BY s.Type
ORDER BY Average_Sales DESC;

-- Query 11: Calculate total weekly sales by store type
-- Business Question: Which store type contributes the most to total sales?
SELECT
    s.Type,
    ROUND(SUM(t.Weekly_Sales), 2) AS Total_Sales
FROM train t
JOIN stores s
    ON t.Store = s.Store
GROUP BY s.Type
ORDER BY Total_Sales DESC;

-- Query 12: Calculate total weekly sales by month
-- Business Question: Which month has the highest total sales?
SELECT
    MONTHNAME(Date) AS Sales_Month,
    ROUND(SUM(Weekly_Sales), 2) AS Total_Sales
FROM train
GROUP BY MONTHNAME(Date)
ORDER BY Total_Sales DESC;

-- Query 13: Calculate average weekly sales for each store
-- Business Question: Which store has the highest average weekly sales?
SELECT
    Store,
    ROUND(AVG(Weekly_Sales), 2) AS Average_Sales
FROM train
GROUP BY Store
ORDER BY Average_Sales DESC;

-- Query 14: Categorise sales based on holiday status
-- Business Question: How many sales records belong to holiday and non-holiday weeks?
SELECT
    CASE
        WHEN IsHoliday = 1 THEN 'Holiday'
        ELSE 'Non-Holiday'
    END AS Week_Type,
    COUNT(*) AS Total_Records,
    ROUND(SUM(Weekly_Sales), 2) AS Total_Sales
FROM train
GROUP BY Week_Type;

-- Query 15: Analyse sales and temperature by store type
-- Business Question: How do sales and average temperatures differ across store types?
SELECT
    s.Type AS Store_Type,
    ROUND(SUM(t.Weekly_Sales), 2) AS Total_Sales,
    ROUND(AVG(f.Temperature), 2) AS Average_Temperature
FROM train t
JOIN stores s
    ON t.Store = s.Store
LEFT JOIN features f
    ON t.Store = f.Store
    AND t.Date = f.Date
GROUP BY s.Type
ORDER BY Total_Sales DESC;

-- Query 16: Find stores with above-average weekly sales
-- Business Question: Which stores perform better than the overall average?
SELECT
    Store,
    ROUND(AVG(Weekly_Sales), 2) AS Average_Sales
FROM train
GROUP BY Store
HAVING AVG(Weekly_Sales) > (
    SELECT AVG(Weekly_Sales)
    FROM train
)
ORDER BY Average_Sales DESC;

-- Query 17: Find the top 5 departments by total sales using a CTE
-- Business Question: Which five departments generate the highest sales?
WITH Department_Sales AS (
    SELECT
        Dept,
        SUM(Weekly_Sales) AS Total_Sales
    FROM train
    GROUP BY Dept
)
SELECT
    Dept,
    ROUND(Total_Sales, 2) AS Total_Sales
FROM Department_Sales
ORDER BY Total_Sales DESC
LIMIT 5;

-- Query 18: Rank stores based on total weekly sales
-- Business Question: Which stores have the highest sales rankings?
SELECT
    Store,
    ROUND(SUM(Weekly_Sales), 2) AS Total_Sales,
    RANK() OVER (ORDER BY SUM(Weekly_Sales) DESC) AS Sales_Rank
FROM train
GROUP BY Store;

-- Query 19: Calculate total weekly sales by year
-- Business Question: How do sales compare across different years?
SELECT
    YEAR(Date) AS Sales_Year,
    ROUND(SUM(Weekly_Sales), 2) AS Total_Sales
FROM train
GROUP BY YEAR(Date)
ORDER BY Sales_Year;

-- Query 20: Compare average sales during holiday and non-holiday weeks
-- Business Question: Are average weekly sales higher during holiday weeks?
SELECT
    CASE
        WHEN IsHoliday = 1 THEN 'Holiday'
        ELSE 'Non-Holiday'
    END AS Week_Type,
    COUNT(*) AS Total_Records,
    ROUND(AVG(Weekly_Sales), 2) AS Average_Weekly_Sales
FROM train
GROUP BY Week_Type;

-- Additional analysis 1: Find the top 5 stores based on total weekly sales
SELECT
    Store,
    ROUND(SUM(Weekly_Sales), 2) AS Total_Sales
FROM train
GROUP BY Store
ORDER BY Total_Sales DESC
LIMIT 5;

-- Additional analysis 2: Analyse total sales by store size
SELECT
    s.Store,
    s.Size,
    ROUND(SUM(t.Weekly_Sales), 2) AS Total_Sales
FROM stores s
JOIN train t
    ON s.Store = t.Store
GROUP BY s.Store, s.Size
ORDER BY Total_Sales DESC;
