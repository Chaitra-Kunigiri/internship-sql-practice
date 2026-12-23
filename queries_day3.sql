-- Cynaris Solutions Internship
-- Week 1 - Day 3: SQL Aggregations

-- =========================================
-- PART 1: AGGREGATE FUNCTIONS
-- =========================================

-- Query 1: Count total sales records

SELECT COUNT(*) AS total_sales
FROM sales;


-- Query 2: Calculate total sales revenue

SELECT SUM(amount) AS total_revenue
FROM sales;


-- Query 3: Calculate average sales amount

SELECT AVG(amount) AS average_sales
FROM sales;


-- Query 4: Find highest sales amount

SELECT MAX(amount) AS highest_sale
FROM sales;


-- Query 5: Find lowest sales amount

SELECT MIN(amount) AS lowest_sale
FROM sales;


-- Query 6: Count unique products

SELECT COUNT(DISTINCT product) AS unique_products
FROM sales;


-- Query 7: Calculate total quantity sold

SELECT SUM(quantity) AS total_quantity
FROM sales;


-- Query 8: Calculate average discount

SELECT AVG(discount) AS average_discount
FROM sales;


-- =========================================
-- PART 2: GROUP BY
-- =========================================

-- Query 9: Calculate total revenue by region

SELECT
    region,
    SUM(amount) AS total_revenue
FROM sales
GROUP BY region
ORDER BY total_revenue DESC;


-- Query 10: Calculate total revenue by product

SELECT
    product,
    SUM(amount) AS total_revenue
FROM sales
GROUP BY product
ORDER BY total_revenue DESC;


-- Query 11: Calculate total revenue by category

SELECT
    category,
    SUM(amount) AS total_revenue
FROM sales
GROUP BY category
ORDER BY total_revenue DESC;


-- Query 12: Calculate total revenue by month

SELECT
    strftime('%Y-%m', sale_date) AS sales_month,
    SUM(amount) AS total_revenue
FROM sales
GROUP BY sales_month
ORDER BY sales_month;


-- =========================================
-- PART 3: HAVING
-- =========================================

-- Query 13: Find regions with revenue greater than 100000

SELECT
    region,
    SUM(amount) AS total_revenue
FROM sales
GROUP BY region
HAVING SUM(amount) > 100000
ORDER BY total_revenue DESC;


-- Query 14: Find regions with more than 2 sales

SELECT
    region,
    COUNT(*) AS total_sales
FROM sales
GROUP BY region
HAVING COUNT(*) > 2
ORDER BY total_sales DESC;


-- =========================================
-- PART 4: WINDOW FUNCTION
-- =========================================

-- Query 15: Calculate overall revenue using SUM() OVER()

SELECT
    id,
    product,
    region,
    amount,
    SUM(amount) OVER() AS overall_revenue
FROM sales;