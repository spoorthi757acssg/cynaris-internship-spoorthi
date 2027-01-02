
-- Week 1 Day 4: SQL Subqueries and CTEs
-- Superstore Sales Analysis

-- Task 1: Non-correlated subquery
-- Find sales records above the average sales value.

SELECT *
FROM Sales
WHERE "Sales" > (
    SELECT AVG("Sales")
    FROM Sales
);


-- Task 2: Correlated subquery
-- Find the highest individual sales transaction in each region.

SELECT
    s1."Region",
    s1."Order ID",
    s1."Sales"
FROM Sales s1
WHERE s1."Sales" = (
    SELECT MAX(s2."Sales")
    FROM Sales s2
    WHERE s2."Region" = s1."Region"
)
ORDER BY s1."Region";


-- Task 3: Rewrite a nested subquery using a CTE
-- Find sales records above average sales using a CTE.

WITH AverageSales AS (
    SELECT AVG("Sales") AS avg_sales
    FROM Sales
)
SELECT
    "Order ID",
    "Region",
    "Sales"
FROM Sales
WHERE "Sales" > (
    SELECT avg_sales
    FROM AverageSales
);


-- Task 4: Chain two CTEs
-- Find regions with total sales above average regional sales.

WITH RegionSales AS (
    SELECT
        "Region",
        SUM("Sales") AS total_sales
    FROM Sales
    GROUP BY "Region"
),
AverageRegionSales AS (
    SELECT AVG(total_sales) AS avg_region_sales
    FROM RegionSales
)
SELECT
    "Region",
    total_sales
FROM RegionSales
WHERE total_sales > (
    SELECT avg_region_sales
    FROM AverageRegionSales
)
ORDER BY total_sales DESC;
