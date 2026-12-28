USE fmcg_sales_analysis;

-- View 1: Detailed Sales Analysis

CREATE OR REPLACE VIEW vw_sales_detail AS

SELECT
    s.*,
    e.employee_name,
    e.channel,
    e.region,
    o.outlet_name,
    o.outlet_type,
    d.distributor_name,
    p.product_name,
    p.category,
    p.brand

FROM sales s

JOIN employees e
    ON s.employee_id = e.employee_id

JOIN outlets o
    ON s.outlet_id = o.outlet_id

JOIN distributors d
    ON s.distributor_id = d.distributor_id

JOIN products p
    ON s.sku_id = p.sku_id;


-- View 2: Monthly Sales KPI

CREATE OR REPLACE VIEW vw_monthly_sales_kpi AS

WITH Sales_Data AS (

    SELECT
        c.month_start,
        SUM(s.sales_bdt) AS total_sales,
        SUM(s.quantity) AS total_quantity,
        COUNT(DISTINCT s.invoice_id) AS total_invoices

    FROM sales s

    JOIN calendar c
        ON s.invoice_date = c.`date`

    GROUP BY c.month_start

),

Target_Data AS (

    SELECT
        month_start,
        SUM(target_sales_bdt) AS total_target

    FROM targets
    GROUP BY month_start

),

Return_Data AS (

    SELECT
        c.month_start,
        SUM(r.return_value_bdt) AS total_return

    FROM `returns` r

    JOIN calendar c
        ON r.return_date = c.`date`

    GROUP BY c.month_start

)

SELECT
    s.month_start,
    t.total_target,
    s.total_sales,

    ROUND(
        s.total_sales / NULLIF(t.total_target, 0) * 100,
        2
    ) AS achievement_pct,

    COALESCE(r.total_return, 0) AS total_return,

    ROUND(
        COALESCE(r.total_return, 0) /
        NULLIF(s.total_sales, 0) * 100,
        2
    ) AS return_pct,

    s.total_sales -
    COALESCE(r.total_return, 0) AS net_sales,

    s.total_invoices,
    s.total_quantity

FROM Sales_Data s

LEFT JOIN Target_Data t
    ON s.month_start = t.month_start

LEFT JOIN Return_Data r
    ON s.month_start = r.month_start;


-- View 3: Inventory Stock Status

CREATE OR REPLACE VIEW vw_inventory_stock_status AS

SELECT
    i.month_start,
    d.region,
    d.distributor_name,
    p.product_name,
    p.category,
    i.opening_qty,
    i.received_qty,
    i.sold_qty,
    i.closing_qty,
    i.reorder_level_qty,

    CASE
        WHEN i.closing_qty <= 0 THEN 'Stockout'
        WHEN i.closing_qty <= i.reorder_level_qty
            THEN 'Low Stock'
        ELSE 'Normal'
    END AS stock_status,

    GREATEST(
        i.reorder_level_qty - i.closing_qty, 0
    ) AS reorder_gap_qty

FROM inventory i

JOIN distributors d
    ON i.distributor_id = d.distributor_id

JOIN products p
    ON i.sku_id = p.sku_id;


-- Verify reporting views

SHOW FULL TABLES WHERE Table_type = 'VIEW';


-- Validate row counts

SELECT 'vw_sales_detail' AS View_Name,
COUNT(*) AS Total_Rows
FROM vw_sales_detail

UNION ALL

SELECT 'vw_monthly_sales_kpi', COUNT(*)
FROM vw_monthly_sales_kpi

UNION ALL

SELECT 'vw_inventory_stock_status', COUNT(*)
FROM vw_inventory_stock_status;