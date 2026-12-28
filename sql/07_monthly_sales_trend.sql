USE fmcg_sales_analysis;

-- Monthly Sales Trend Analysis 2024-2025

WITH Monthly_Sales AS (

    SELECT
        c.month_start,
        SUM(s.sales_bdt) AS total_sales,
        COUNT(DISTINCT s.invoice_id) AS total_invoices,
        SUM(s.quantity) AS total_quantity

    FROM sales s
    JOIN calendar c
        ON s.invoice_date = c.`date`

    GROUP BY c.month_start

),

Monthly_Target AS (

    SELECT
        month_start,
        SUM(target_sales_bdt) AS total_target

    FROM targets
    GROUP BY month_start

),

Monthly_Return AS (

    SELECT
        c.month_start,
        SUM(r.return_value_bdt) AS total_return

    FROM `returns` r
    JOIN calendar c
        ON r.return_date = c.`date`

    GROUP BY c.month_start

)

SELECT
    DATE_FORMAT(s.month_start, '%Y-%m') AS Sales_Month,

    ROUND(t.total_target, 2) AS Total_Target,
    ROUND(s.total_sales, 2) AS Total_Sales,

    ROUND(
        s.total_sales / NULLIF(t.total_target, 0) * 100,
        2
    ) AS Achievement_Pct,

    ROUND(COALESCE(r.total_return, 0), 2) AS Total_Return,

    ROUND(
        COALESCE(r.total_return, 0) /
        NULLIF(s.total_sales, 0) * 100,
        2
    ) AS Return_Pct,

    ROUND(
        s.total_sales - COALESCE(r.total_return, 0),
        2
    ) AS Net_Sales,

    ROUND(
        (s.total_sales -
        LAG(s.total_sales) OVER (ORDER BY s.month_start))
        / NULLIF(LAG(s.total_sales) OVER
        (ORDER BY s.month_start), 0) * 100,
        2
    ) AS MoM_Growth_Pct,

    ROUND(
        (s.total_sales -
        LAG(s.total_sales, 12) OVER (ORDER BY s.month_start))
        / NULLIF(LAG(s.total_sales, 12) OVER
        (ORDER BY s.month_start), 0) * 100,
        2
    ) AS YoY_Growth_Pct,

    s.total_invoices AS Total_Invoices,
    s.total_quantity AS Total_Quantity

FROM Monthly_Sales s

LEFT JOIN Monthly_Target t
    ON s.month_start = t.month_start

LEFT JOIN Monthly_Return r
    ON s.month_start = r.month_start

ORDER BY s.month_start;