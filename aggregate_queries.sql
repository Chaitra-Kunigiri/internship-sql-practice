-- 1. Total Revenue by Region
SELECT
    Region,
    ROUND(SUM(Sales), 2) AS Total_Revenue
FROM superstore
GROUP BY Region
ORDER BY Total_Revenue DESC;



-- 2. Top 10 Products by Quantity
SELECT
    "Product ID",
    "Product Name",
    SUM(Quantity) AS Total_Quantity,
    ROUND(SUM(Sales), 2) AS Total_Revenue
FROM superstore
GROUP BY
    "Product ID",
    "Product Name"
ORDER BY Total_Quantity DESC
LIMIT 10;



-- 3. Revenue by Customer Segment
SELECT
    Segment,
    ROUND(SUM(Sales), 2) AS Total_Revenue
FROM superstore
GROUP BY Segment
HAVING SUM(Sales) < 100000
ORDER BY Total_Revenue ASC;


-- 4A. Monthly Revenue
SELECT
    strftime('%Y-%m', "Order Date") AS Month,
    ROUND(SUM(Sales), 2) AS Monthly_Revenue
FROM superstore
GROUP BY Month
ORDER BY Month;



-- 4B. Month-over-Month Revenue Growth
WITH Monthly_Sales AS
(
    SELECT
        strftime('%Y-%m', "Order Date") AS Month,
        SUM(Sales) AS Revenue
    FROM superstore
    GROUP BY Month
),

Revenue_Comparison AS
(
    SELECT
        Month,
        Revenue,
        LAG(Revenue) OVER (ORDER BY Month) AS Previous_Month_Revenue
    FROM Monthly_Sales
)

SELECT
    Month,
    ROUND(Revenue, 2) AS Current_Revenue,
    ROUND(Previous_Month_Revenue, 2) AS Previous_Revenue,

    ROUND(
        (Revenue - Previous_Month_Revenue)
        * 100.0 / NULLIF(Previous_Month_Revenue, 0),
        2
    ) AS MoM_Growth_Percentage

FROM Revenue_Comparison
ORDER BY Month;
