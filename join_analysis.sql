-- 1. INNER JOIN: Combine sales and product information
SELECT
    s."Order ID",
    s."Order Date",
    s."Product ID",
    p."Product Name",
    p.Category,
    p."Sub-Category",
    s.Region,
    s.Sales,
    s.Quantity,
    s.Profit
FROM sales s
INNER JOIN products p
ON s."Product ID" = p."Product ID";


-- 2. LEFT JOIN: Include all sales records and regions
SELECT
    s."Order ID",
    s.Region,
    s."Product ID",
    p."Product Name",
    p.Category,
    s.Sales,
    s.Quantity,
    s.Profit
FROM sales s
LEFT JOIN products p
ON s."Product ID" = p."Product ID";


-- 3. Check fan-out in products table
SELECT
    "Product ID",
    COUNT(*) AS product_count
FROM products
GROUP BY "Product ID"
HAVING COUNT(*) > 1;


-- 4. Compare original and joined row counts
SELECT
    (SELECT COUNT(*) FROM sales) AS sales_rows,

    (SELECT COUNT(*)
     FROM sales s
     INNER JOIN products p
     ON s."Product ID" = p."Product ID") AS inner_join_rows,

    (SELECT COUNT(*)
     FROM sales s
     LEFT JOIN products p
     ON s."Product ID" = p."Product ID") AS left_join_rows;
     