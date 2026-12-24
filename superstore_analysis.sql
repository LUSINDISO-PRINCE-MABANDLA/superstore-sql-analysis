-- Superstore Sales Analysis
-- Author: Lusindiso Prince Mabandla
-- Tool: SQLite (DB Browser for SQLite)

-- =========================================
-- Q1: How big is the business, over what period, and is it profitable?
-- =========================================
SELECT
COUNT(*) AS total_orders,
MIN("Order Date") AS start_date,
MAX("Order Date") AS end_date,
ROUND(SUM(Sales), 2) AS total_sales,
ROUND(SUM(Profit), 2) AS total_profit,
ROUND(SUM(Profit) * 100.0 / SUM(Sales), 2) AS profit_margin_percent
FROM superstore;

-- =========================================
-- Q2: How have sales and profit changed by year and category?
-- =========================================
SELECT
strftime('%Y', "Order Date") AS year,
Category,
ROUND(SUM(Sales), 2) AS total_sales,
ROUND(SUM(Profit), 2) AS total_profit,
ROUND(SUM(Profit) * 100.0 / SUM(Sales), 2) AS profit_margin_percent
FROM superstore
GROUP BY year, Category
ORDER BY year, total_profit DESC;

-- =========================================
-- Q3: Which sub-categories generate profit, and which lose money?
-- =========================================
SELECT
Category,
"Sub-Category",
ROUND(SUM(Sales), 2) AS total_sales,
ROUND(SUM(Profit), 2) AS total_profit,
ROUND(SUM(Profit) * 100.0 / SUM(Sales), 2) AS profit_margin_percent
FROM superstore
GROUP BY Category, "Sub-Category"
ORDER BY total_profit DESC;

-- =========================================
-- Q4: How does discount affect profit?
-- =========================================
SELECT
CASE
WHEN Discount = 0 THEN '0% No Discount'
WHEN Discount <= 0.20 THEN '1-20%'
WHEN Discount <= 0.40 THEN '21-40%'
WHEN Discount <= 0.60 THEN '41-60%'
ELSE 'Over 60%'
END AS discount_band,
COUNT(*) AS total_orders,
ROUND(AVG(Discount) * 100, 2) AS avg_discount_percent,
ROUND(SUM(Sales), 2) AS total_sales,
ROUND(SUM(Profit), 2) AS total_profit,
ROUND(SUM(Profit) * 100.0 / SUM(Sales), 2) AS profit_margin_percent
FROM superstore
GROUP BY discount_band
ORDER BY avg_discount_percent;

-- Q4b: Discount impact by category
SELECT
Category,
CASE
WHEN Discount = 0 THEN '0% No Discount'
WHEN Discount <= 0.20 THEN '1-20%'
WHEN Discount <= 0.40 THEN '21-40%'
ELSE 'Over 40%'
END AS discount_band,
COUNT(*) AS total_orders,
ROUND(SUM(Sales), 2) AS total_sales,
ROUND(SUM(Profit), 2) AS total_profit
FROM superstore
GROUP BY Category, discount_band
ORDER BY Category, total_profit DESC;

-- =========================================
-- Q5: Which regions are most and least profitable?
-- =========================================
SELECT
Region,
COUNT(*) AS total_orders,
ROUND(AVG(Discount) * 100, 2) AS avg_discount_percent,
ROUND(SUM(Sales), 2) AS total_sales,
ROUND(SUM(Profit), 2) AS total_profit,
ROUND(SUM(Profit) * 100.0 / SUM(Sales), 2) AS profit_margin_percent
FROM superstore
GROUP BY Region
ORDER BY total_profit DESC;
