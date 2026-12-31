-- ==========================================
-- DAY 4: SUBQUERIES AND CTEs
-- ==========================================

-- Query 1: Find sales above the average sales amount
SELECT *
FROM sales
WHERE amount > (
    SELECT AVG(amount)
    FROM sales
);


-- Query 2: Find the top sales performer in each region
SELECT
    s1.id,
    s1.product,
    s1.region,
    s1.amount
FROM sales s1
WHERE s1.amount = (
    SELECT MAX(s2.amount)
    FROM sales s2
    WHERE s2.region = s1.region
);


-- ==========================================
-- Query 3: Find above-average sales using CTE
-- ==========================================
WITH AverageSales AS (
    SELECT AVG(amount) AS avg_amount
    FROM sales
)

SELECT *
FROM sales
WHERE amount > (
    SELECT avg_amount
    FROM AverageSales
);


-- ==========================================
-- Query 4: Chain Two CTEs
-- Find regions with above-average total sales
-- ==========================================
WITH RegionSales AS (
    SELECT
        region,
        SUM(amount) AS total_sales
    FROM sales
    GROUP BY region
),

AverageRegionSales AS (
    SELECT
        AVG(total_sales) AS avg_region_sales
    FROM RegionSales
)

SELECT
    region,
    total_sales
FROM RegionSales
WHERE total_sales > (
    SELECT avg_region_sales
    FROM AverageRegionSales
);