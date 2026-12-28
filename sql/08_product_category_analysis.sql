USE fmcg_sales_analysis;

-- Query 1: Top 10 Products by Sales Revenue 2025

WITH Product_Sales AS (

    SELECT
        p.sku_id,
        p.product_name,
        p.category,
        SUM(s.sales_bdt) AS total_sales,
        SUM(s.quantity) AS total_quantity

    FROM sales s

    JOIN products p
        ON s.sku_id = p.sku_id

    WHERE YEAR(s.invoice_date) = 2025

    GROUP BY
        p.sku_id,
        p.product_name,
        p.category
)

SELECT
    ROW_NUMBER() OVER (
        ORDER BY total_sales DESC, sku_id
    ) AS Sales_Rank,

    product_name AS Product,
    category AS Category,
    ROUND(total_sales, 2) AS Total_Sales,
    total_quantity AS Total_Quantity,

    ROUND(
        total_sales / NULLIF(SUM(total_sales) OVER (), 0)
        * 100, 2
    ) AS Sales_Contribution_Pct

FROM Product_Sales

ORDER BY Sales_Rank

LIMIT 10;


-- Query 2: Category-wise Sales Contribution 2025

WITH Category_Sales AS (

    SELECT
        p.category,
        SUM(s.sales_bdt) AS total_sales,
        SUM(s.quantity) AS total_quantity

    FROM sales s

    JOIN products p
        ON s.sku_id = p.sku_id

    WHERE YEAR(s.invoice_date) = 2025

    GROUP BY p.category
)

SELECT
    category AS Category,
    ROUND(total_sales, 2) AS Total_Sales,
    total_quantity AS Total_Quantity,

    ROUND(
        total_sales / NULLIF(SUM(total_sales) OVER (), 0)
        * 100, 2
    ) AS Sales_Contribution_Pct

FROM Category_Sales

ORDER BY total_sales DESC;