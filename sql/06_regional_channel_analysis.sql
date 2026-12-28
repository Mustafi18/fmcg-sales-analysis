USE fmcg_sales_analysis;

-- Regional and Channel Performance Analysis 2025

WITH Sales_Data AS (

    SELECT
        e.region,
        e.channel,
        SUM(s.sales_bdt) AS total_sales,
        COUNT(DISTINCT s.invoice_id) AS total_invoices,
        SUM(s.quantity) AS total_quantity

    FROM sales s
    JOIN employees e
        ON s.employee_id = e.employee_id

    WHERE YEAR(s.invoice_date) = 2025

    GROUP BY e.region, e.channel

),

Target_Data AS (

    SELECT
        e.region,
        e.channel,
        SUM(t.target_sales_bdt) AS total_target

    FROM targets t
    JOIN employees e
        ON t.employee_id = e.employee_id

    WHERE YEAR(t.month_start) = 2025

    GROUP BY e.region, e.channel

),

Return_Data AS (

    SELECT
        e.region,
        e.channel,
        SUM(r.return_value_bdt) AS total_return

    FROM `returns` r
    JOIN employees e
        ON r.employee_id = e.employee_id

    WHERE YEAR(r.return_date) = 2025

    GROUP BY e.region, e.channel

)

SELECT
    s.region AS Region,
    s.channel AS Channel,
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

    s.total_invoices AS Total_Invoices,
    s.total_quantity AS Total_Quantity

FROM Sales_Data s

LEFT JOIN Target_Data t
    ON s.region = t.region
    AND s.channel = t.channel

LEFT JOIN Return_Data r
    ON s.region = r.region
    AND s.channel = r.channel

ORDER BY s.region, s.channel;