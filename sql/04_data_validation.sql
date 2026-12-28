-- FMCG Sales Analytics | MySQL 8.0
-- Read-only validation checks. Safe to execute on an existing import.
USE fmcg_sales_analysis;

-- 1. Row count validation | Expected total: 278175
SELECT 'calendar' AS Table_Name, COUNT(*) AS Total_Rows FROM calendar
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'employees', COUNT(*) FROM employees
UNION ALL
SELECT 'distributors', COUNT(*) FROM distributors
UNION ALL
SELECT 'outlets', COUNT(*) FROM outlets
UNION ALL
SELECT 'sales', COUNT(*) FROM sales
UNION ALL
SELECT 'targets', COUNT(*) FROM targets
UNION ALL
SELECT 'returns', COUNT(*) FROM `returns`
UNION ALL
SELECT 'pjp', COUNT(*) FROM pjp
UNION ALL
SELECT 'visits', COUNT(*) FROM visits
UNION ALL
SELECT 'inventory', COUNT(*) FROM inventory;

-- 2. Data quality validation | Expected issues: 0
SELECT 'Duplicate Sales Line ID' AS Validation_Check,
COUNT(*) - COUNT(DISTINCT sales_line_id) AS Issues FROM sales
UNION ALL
SELECT 'Duplicate Visit ID',
COUNT(*) - COUNT(DISTINCT visit_id) FROM visits
UNION ALL
SELECT 'Duplicate PJP ID',
COUNT(*) - COUNT(DISTINCT plan_id) FROM pjp
UNION ALL
SELECT 'Missing Sales Employee', COUNT(*)
FROM sales s LEFT JOIN employees e ON s.employee_id = e.employee_id
WHERE e.employee_id IS NULL
UNION ALL
SELECT 'Missing Sales Outlet', COUNT(*)
FROM sales s LEFT JOIN outlets o ON s.outlet_id = o.outlet_id
WHERE o.outlet_id IS NULL
UNION ALL
SELECT 'Missing Sales Product', COUNT(*)
FROM sales s LEFT JOIN products p ON s.sku_id = p.sku_id
WHERE p.sku_id IS NULL
UNION ALL
SELECT 'Return Without Sales Record', COUNT(*)
FROM `returns` r LEFT JOIN sales s ON r.sales_line_id = s.sales_line_id
WHERE s.sales_line_id IS NULL
UNION ALL
SELECT 'Visit With Invalid PJP ID', COUNT(*)
FROM visits v LEFT JOIN pjp p ON v.plan_id = p.plan_id
WHERE v.plan_id IS NOT NULL AND p.plan_id IS NULL
UNION ALL
SELECT 'Inventory Balance Mismatch', COUNT(*)
FROM inventory
WHERE opening_qty + received_qty - sold_qty <> closing_qty;
