USE fmcg_sales_analysis;

-- Executive Sales KPI Analysis

WITH Sales_Yearly AS (

    SELECT
        YEAR(invoice_date) AS sales_year,
        SUM(sales_bdt) AS total_sales,
        SUM(quantity) AS total_quantity,
        COUNT(DISTINCT invoice_id) AS total_invoices

    FROM sales
    GROUP BY YEAR(invoice_date)

),

Target_Yearly AS (

    SELECT
        YEAR(month_start) AS sales_year,
        SUM(target_sales_bdt) AS total_target

    FROM targets
    GROUP BY YEAR(month_start)

),

Return_Yearly AS (

    SELECT
        YEAR(return_date) AS sales_year,
        SUM(return_value_bdt) AS total_return

    FROM `returns`
    GROUP BY YEAR(return_date)

)

SELECT
    s.sales_year AS Year,
    ROUND(t.total_target, 2) AS Total_Target,
    ROUND(s.total_sales, 2) AS Total_Sales,

    ROUND(
        s.total_sales / NULLIF(t.total_target, 0) * 100,
        2
    ) AS Achievement_Pct,

    ROUND(r.total_return, 2) AS Total_Return,

    ROUND(
        s.total_sales - COALESCE(r.total_return, 0),
        2
    ) AS Net_Sales,

    ROUND(
        COALESCE(r.total_return, 0) /
        NULLIF(s.total_sales, 0) * 100,
        2
    ) AS Return_Pct,

    ROUND(
        (s.total_sales -
        LAG(s.total_sales) OVER (ORDER BY s.sales_year))
        / NULLIF(LAG(s.total_sales) OVER
        (ORDER BY s.sales_year), 0) * 100,
        2
    ) AS YoY_Growth_Pct,

    s.total_invoices AS Total_Invoices,
    s.total_quantity AS Total_Quantity

FROM Sales_Yearly s

LEFT JOIN Target_Yearly t
    ON s.sales_year = t.sales_year

LEFT JOIN Return_Yearly r
    ON s.sales_year = r.sales_year

ORDER BY s.sales_year;