USE fmcg_sales_analysis;

-- Employee Performance and Ranking 2025

WITH Sales_Data AS (

    SELECT
        employee_id,
        SUM(sales_bdt) AS total_sales,
        COUNT(DISTINCT invoice_id) AS total_invoices,
        COUNT(DISTINCT outlet_id) AS billed_outlets

    FROM sales
    WHERE YEAR(invoice_date) = 2025
    GROUP BY employee_id

),

Previous_Sales AS (

    SELECT
        employee_id,
        SUM(sales_bdt) AS previous_sales

    FROM sales
    WHERE YEAR(invoice_date) = 2024
    GROUP BY employee_id

),

Target_Data AS (

    SELECT
        employee_id,
        SUM(target_sales_bdt) AS total_target

    FROM targets
    WHERE YEAR(month_start) = 2025
    GROUP BY employee_id

),

Return_Data AS (

    SELECT
        employee_id,
        SUM(return_value_bdt) AS total_return

    FROM `returns`
    WHERE YEAR(return_date) = 2025
    GROUP BY employee_id

),

Visit_Data AS (

    SELECT
        employee_id,
        COUNT(DISTINCT outlet_id) AS visited_outlets

    FROM visits
    WHERE YEAR(visit_date) = 2025
    GROUP BY employee_id

)

SELECT
    DENSE_RANK() OVER (
        ORDER BY
        s.total_sales / NULLIF(t.total_target, 0) DESC
    ) AS Achievement_Rank,

    e.employee_name AS Employee,
    e.region AS Region,
    e.channel AS Channel,

    ROUND(t.total_target, 2) AS Total_Target,
    ROUND(s.total_sales, 2) AS Total_Sales,

    ROUND(
        s.total_sales / NULLIF(t.total_target, 0) * 100,
        2
    ) AS Achievement_Pct,

    ROUND(
        (s.total_sales - ps.previous_sales) /
        NULLIF(ps.previous_sales, 0) * 100,
        2
    ) AS YoY_Growth_Pct,

    ROUND(
        COALESCE(r.total_return, 0) /
        NULLIF(s.total_sales, 0) * 100,
        2
    ) AS Return_Pct,

    s.total_invoices AS Total_Invoices,

    ROUND(
        s.total_sales / NULLIF(s.total_invoices, 0),
        2
    ) AS Average_Invoice_Value,

    s.billed_outlets AS Billed_Outlets,

    COALESCE(v.visited_outlets, 0) AS Visited_Outlets

FROM employees e

LEFT JOIN Sales_Data s
    ON e.employee_id = s.employee_id

LEFT JOIN Previous_Sales ps
    ON e.employee_id = ps.employee_id

LEFT JOIN Target_Data t
    ON e.employee_id = t.employee_id

LEFT JOIN Return_Data r
    ON e.employee_id = r.employee_id

LEFT JOIN Visit_Data v
    ON e.employee_id = v.employee_id

ORDER BY Achievement_Rank, e.employee_id;