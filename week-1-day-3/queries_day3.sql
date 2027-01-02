-- Week 1 - Day 3: SQL Aggregations
-- Dataset: Superstore Sales
-- Table: Sales

-- Query 1: Count total sales records
SELECT COUNT(*) AS total_records
FROM Sales;


-- Query 2: Calculate total sales revenue
SELECT SUM(Sales) AS total_sales
FROM Sales;


-- Query 3: Calculate average sales
SELECT AVG(Sales) AS average_sales
FROM Sales;


-- Query 4: Find highest sales value
SELECT MAX(Sales) AS highest_sales
FROM Sales;


-- Query 5: Find lowest sales value
SELECT MIN(Sales) AS lowest_sales
FROM Sales;


-- Query 6: Calculate total quantity sold
SELECT SUM(Quantity) AS total_quantity_sold
FROM Sales;


-- Query 7: Calculate total sales by region
SELECT
    Region,
    SUM(Sales) AS total_sales
FROM Sales
GROUP BY Region;


-- Query 8: Calculate total sales by category
SELECT
    Category,
    SUM(Sales) AS total_sales
FROM Sales
GROUP BY Category
ORDER BY total_sales DESC;

-- Query 9: Calculate total sales by month
SELECT
    SUBSTR("Order Date", 7, 4) || '-' ||
    SUBSTR("Order Date", 4, 2) AS order_month,
    SUM(Sales) AS monthly_sales
FROM Sales
GROUP BY order_month
ORDER BY order_month;

-- Window Function: Regional sales and overall sales
SELECT
    Region,
    SUM(Sales) AS regional_sales,
    SUM(SUM(Sales)) OVER() AS overall_sales
FROM Sales
GROUP BY Region;

-- Additional Query: Filter regions using HAVING
SELECT
    Region,
    SUM(Sales) AS total_sales
FROM Sales
GROUP BY Region
HAVING SUM(Sales) > 500000;