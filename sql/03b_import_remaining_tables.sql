-- FMCG Sales Analytics | MySQL 8.0
-- Run only on empty tables during initial setup.
-- If data is already imported, save this file; DO NOT run it again.

USE fmcg_sales_analysis;

-- Products
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/products.csv'
INTO TABLE products
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(sku_id, product_name, category, brand, pack_size,
 list_price_bdt, unit_cost_bdt, @last)
SET shelf_life_days = TRIM(TRAILING '\r' FROM @last);

-- Employees
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/employees.csv'
INTO TABLE employees
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(employee_id, employee_name, designation, channel,
 region, territory_id, territory_name, @last)
SET joining_date = TRIM(TRAILING '\r' FROM @last);

-- Distributors
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/distributors.csv'
INTO TABLE distributors
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(distributor_id, distributor_name, region,
 territory_id, @last)
SET territory_name = TRIM(TRAILING '\r' FROM @last);

-- Outlets
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/outlets.csv'
INTO TABLE outlets
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(outlet_id, outlet_name, channel, outlet_type, region,
 territory_id, territory_name, distributor_id, employee_id, @last)
SET outlet_tier = TRIM(TRAILING '\r' FROM @last);

-- Pjp
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/pjp.csv'
INTO TABLE pjp
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(plan_id, visit_date, employee_id, outlet_id, @last)
SET `sequence` = TRIM(TRAILING '\r' FROM @last);

-- Visits
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/visits.csv'
INTO TABLE visits
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(visit_id, visit_date, employee_id, outlet_id,
 @plan_id, check_in, check_out, duration_minutes, @last)
SET plan_id = NULLIF(TRIM(@plan_id), ''),
 productive_visit = TRIM(TRAILING '\r' FROM @last);

-- Sales
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/sales.csv'
INTO TABLE sales
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(sales_line_id, invoice_id, invoice_date, employee_id, outlet_id,
 distributor_id, sku_id, quantity, unit_price_bdt, discount_pct,
 gross_sales_bdt, discount_bdt, sales_bdt, cost_bdt, @visit_id)
SET visit_id = NULLIF(TRIM(TRAILING '\r' FROM @visit_id), '');

-- Targets
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/targets.csv'
INTO TABLE targets
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(month_start, employee_id, sku_id, target_qty, @last)
SET target_sales_bdt = TRIM(TRAILING '\r' FROM @last);

-- Returns
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/returns.csv'
INTO TABLE `returns`
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(return_id, return_date, sales_line_id, employee_id, outlet_id,
 distributor_id, sku_id, return_qty, return_value_bdt, return_reason, @last)
SET disposition = TRIM(TRAILING '\r' FROM @last);

-- Inventory
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/inventory.csv'
INTO TABLE inventory
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(month_start, distributor_id, sku_id, opening_qty, received_qty,
 sold_qty, closing_qty, reorder_level_qty, @last)
SET return_qty = TRIM(TRAILING '\r' FROM @last);

