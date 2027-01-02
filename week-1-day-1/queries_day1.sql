-- Week 1 - Day 1
-- SQL Fundamentals: SELECT, FROM, WHERE

-- Query 1: Display all records from Sales table

SELECT *
FROM Sales;

-- Query 2: Display specific columns

SELECT product_name, category, unit_price
FROM Sales;

-- Query 3: Find products with unit price greater than 10000

SELECT *
FROM Sales
WHERE unit_price > 10000;

-- Query 4: Find Electronics products sold in Bangalore
-- Using AND operator

SELECT *
FROM Sales
WHERE city = 'Bangalore'
AND category = 'Electronics';

-- Query 5: Find sales from Bangalore or Mysore
-- Using OR operator

SELECT *
FROM Sales
WHERE city = 'Bangalore'
OR city = 'Mysore';

-- Query 6: Display products excluding Electronics
-- Using NOT operator

SELECT *
FROM Sales
WHERE NOT category = 'Electronics';

-- Query 7: Find product names starting with M
-- Using LIKE operator

SELECT *
FROM Sales
WHERE product_name LIKE 'M%';

-- Query 8: Find sales from Bangalore and Chennai
-- Using IN operator

SELECT *
FROM Sales
WHERE city IN ('Bangalore', 'Chennai');

-- Query 9: Find products priced between 1000 and 20000
-- Using BETWEEN operator

SELECT *
FROM Sales
WHERE unit_price BETWEEN 1000 AND 20000;

-- Query 10: Find records with missing customer email
-- Using IS NULL operator

SELECT *
FROM Sales
WHERE customer_email IS NULL;