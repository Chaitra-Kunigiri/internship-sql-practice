-- 1. CTE: Running Total by Month
WITH Monthly_Sales AS
(
    SELECT
        substr("Order Date", 7, 4) || '-' ||
        substr("Order Date", 4, 2) AS Month,

        SUM(Sales) AS Monthly_Revenue

    FROM superstore
    GROUP BY Month
)

SELECT
    Month,
    ROUND(Monthly_Revenue, 2) AS Monthly_Revenue,

    ROUND(
        SUM(Monthly_Revenue) OVER (
            ORDER BY Month
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ), 2
    ) AS Running_Total

FROM Monthly_Sales
ORDER BY Month;


--YoY Revenue Comparison
WITH Yearly_Sales AS
(
    SELECT
        substr("Order Date", 7, 4) AS Year,
        SUM(Sales) AS Total_Revenue
    FROM superstore
    GROUP BY Year
),
YoY_Comparison AS
(
    SELECT
        Year,
        Total_Revenue,
        LAG(Total_Revenue) OVER (
            ORDER BY Year
        ) AS Previous_Year_Revenue
    FROM Yearly_Sales
)
SELECT
    Year,
    ROUND(Total_Revenue, 2) AS Current_Revenue,
    ROUND(Previous_Year_Revenue, 2) AS Previous_Revenue,
    ROUND(
        (Total_Revenue - Previous_Year_Revenue) * 100.0
        / NULLIF(Previous_Year_Revenue, 0), 2
    ) AS YoY_Growth_Percentage
FROM YoY_Comparison
ORDER BY Year;



-- Subquery – Top Product per Region
WITH product_sales AS (
    SELECT
        Region,
        "Product ID",
        SUM(Sales) AS product_revenue
    FROM sales
    GROUP BY Region, "Product ID"
)
SELECT
    ps.Region,
    ps."Product ID",
    ROUND(ps.product_revenue, 2) AS product_revenue
FROM product_sales ps
WHERE ps.product_revenue = (
    SELECT MAX(ps2.product_revenue)
    FROM product_sales ps2
    WHERE ps2.Region = ps.Region
)
ORDER BY ps.Region;



--Rank by region revenue
SELECT
    Region,
    ROUND(SUM(Sales), 2) AS total_revenue,
    RANK() OVER (
        ORDER BY SUM(Sales) DESC
    ) AS revenue_rank
FROM sales
GROUP BY Region
ORDER BY revenue_rank;