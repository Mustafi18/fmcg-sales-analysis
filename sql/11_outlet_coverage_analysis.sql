USE fmcg_sales_analysis;

-- Outlet Coverage Analysis

SET @start_date = '2025-01-01';
SET @end_date = '2026-01-01';

WITH Billed_Data AS (

    SELECT
        outlet_id,
        SUM(sales_bdt) AS total_sales

    FROM sales

    WHERE invoice_date >= @start_date
    AND invoice_date < @end_date

    GROUP BY outlet_id

),

Visited_Data AS (

    SELECT DISTINCT outlet_id

    FROM visits

    WHERE visit_date >= @start_date
    AND visit_date < @end_date

)

SELECT

    CASE
        WHEN GROUPING(o.region) = 1 THEN 'Grand Total'
        ELSE o.region
    END AS Region,

    COUNT(*) AS Total_Outlets,

    COUNT(b.outlet_id) AS Billed_Outlets,

    COUNT(*) - COUNT(b.outlet_id)
        AS Unbilled_Outlets,

    ROUND(
        COUNT(b.outlet_id) / NULLIF(COUNT(*), 0) * 100,
        2
    ) AS Billing_Coverage_Pct,

    COUNT(v.outlet_id) AS Visited_Outlets,

    ROUND(
        COUNT(v.outlet_id) / NULLIF(COUNT(*), 0) * 100,
        2
    ) AS Visit_Coverage_Pct,

    ROUND(SUM(COALESCE(b.total_sales, 0)), 2)
        AS Total_Sales

FROM outlets o

LEFT JOIN Billed_Data b
    ON o.outlet_id = b.outlet_id

LEFT JOIN Visited_Data v
    ON o.outlet_id = v.outlet_id

WHERE o.channel = 'MT'

GROUP BY o.region WITH ROLLUP;