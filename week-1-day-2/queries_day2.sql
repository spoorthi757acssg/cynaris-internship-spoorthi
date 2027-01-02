-- Week 1 - Day 2: SQL Joins
-- Deliverable: queries_day2.sql

-- 1. CREATE PAYMENT MODES TABLE

CREATE TABLE IF NOT EXISTS PaymentModes (
    payment_mode TEXT PRIMARY KEY,
    payment_description TEXT
);

INSERT INTO PaymentModes
(payment_mode, payment_description)
VALUES
('UPI', 'Digital payment'),
('Cash', 'Cash payment'),
('Card', 'Debit or credit card'),
('Wallet', 'Digital wallet');

-- 2. INNER JOIN
-- Returns only matching records from both tables.

SELECT
    s.sale_id,
    s.product_name,
    s.payment_mode,
    p.payment_description
FROM Sales AS s
INNER JOIN PaymentModes AS p
ON s.payment_mode = p.payment_mode
ORDER BY s.sale_id;


-- 3. LEFT JOIN
-- Returns all records from PaymentModes
-- and matching records from Sales.

SELECT
    p.payment_mode,
    p.payment_description,
    s.sale_id,
    s.product_name
FROM PaymentModes AS p
LEFT JOIN Sales AS s
ON p.payment_mode = s.payment_mode
ORDER BY p.payment_mode, s.sale_id;


-- 4. RIGHT JOIN
-- Returns all records from Sales
-- and matching records from PaymentModes.

SELECT
    p.payment_mode,
    p.payment_description,
    s.sale_id,
    s.product_name
FROM PaymentModes AS p
RIGHT JOIN Sales AS s
ON p.payment_mode = s.payment_mode
ORDER BY s.sale_id;


-- 5. FULL OUTER JOIN
-- Returns matching and non-matching records
-- from both tables.

SELECT
    p.payment_mode,
    p.payment_description,
    s.sale_id,
    s.product_name
FROM PaymentModes AS p
FULL OUTER JOIN Sales AS s
ON p.payment_mode = s.payment_mode
ORDER BY p.payment_mode, s.sale_id;


-- 6. DUPLICATE ROW ANALYSIS
-- Counts sales associated with each payment mode.
-- Demonstrates one-to-many relationships.

SELECT
    p.payment_mode,
    COUNT(s.sale_id) AS total_sales
FROM PaymentModes AS p
LEFT JOIN Sales AS s
ON p.payment_mode = s.payment_mode
GROUP BY p.payment_mode
ORDER BY p.payment_mode;


-- 7. SELF JOIN
-- Finds different sales transactions
-- using the same payment method.
-- The condition prevents self-matching
-- and reversed duplicate pairs.

SELECT
    s1.sale_id AS first_sale,
    s1.product_name AS first_product,
    s2.sale_id AS second_sale,
    s2.product_name AS second_product,
    s1.payment_mode
FROM Sales AS s1
INNER JOIN Sales AS s2
ON s1.payment_mode = s2.payment_mode
AND s1.sale_id < s2.sale_id
ORDER BY s1.sale_id, s2.sale_id;
