USE fmcg_sales_analysis;

SET @stock_month = '2025-12-01';

-- Query 1: Regional and Distributor Inventory Performance

SELECT

    CASE
        WHEN GROUPING(d.region) = 1 THEN 'Grand Total'
        ELSE d.region
    END AS Region,

    CASE
        WHEN GROUPING(d.region) = 1 THEN 'All Distributors'
        WHEN GROUPING(d.distributor_name) = 1
            THEN 'Regional Total'
        ELSE d.distributor_name
    END AS Distributor,

    SUM(i.opening_qty) AS Opening_Stock,
    SUM(i.received_qty) AS Received_Quantity,
    SUM(i.sold_qty) AS Sold_Quantity,
    SUM(i.closing_qty) AS Closing_Stock,

    SUM(
        CASE
            WHEN i.closing_qty > 0
            AND i.closing_qty <= i.reorder_level_qty
            THEN 1 ELSE 0
        END
    ) AS Low_Stock_Count,

    SUM(
        CASE
            WHEN i.closing_qty <= 0
            THEN 1 ELSE 0
        END
    ) AS Stockout_Count,

    SUM(
        CASE
            WHEN i.closing_qty <= 0
            OR i.closing_qty <= i.reorder_level_qty
            THEN 1 ELSE 0
        END
    ) AS Stock_Alert_Count,

    SUM(
        GREATEST(i.reorder_level_qty - i.closing_qty, 0)
    ) AS Reorder_Gap_Qty

FROM inventory i

JOIN distributors d
    ON i.distributor_id = d.distributor_id

WHERE i.month_start = @stock_month

GROUP BY d.region, d.distributor_name WITH ROLLUP;


-- Query 2: Distributor-wise Stock Alert Report

SET @distributor = 'Nova Distribution 18';

SELECT
    d.region AS Region,
    d.distributor_name AS Distributor,
    p.product_name AS Product,

    i.sold_qty AS Sold_Quantity,
    i.closing_qty AS Closing_Stock,
    i.reorder_level_qty AS Reorder_Level,

    CASE
        WHEN i.closing_qty <= 0 THEN 'Stockout'
        WHEN i.closing_qty <= i.reorder_level_qty
            THEN 'Low Stock'
        ELSE 'Normal'
    END AS Stock_Status,

    GREATEST(
        i.reorder_level_qty - i.closing_qty, 0
    ) AS Reorder_Gap_Qty

FROM inventory i

JOIN distributors d
    ON i.distributor_id = d.distributor_id

JOIN products p
    ON i.sku_id = p.sku_id

WHERE i.month_start = @stock_month
AND d.distributor_name = @distributor

AND (
    i.closing_qty <= 0
    OR i.closing_qty <= i.reorder_level_qty
)

ORDER BY Reorder_Gap_Qty DESC, p.product_name;