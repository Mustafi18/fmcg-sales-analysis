USE fmcg_sales_analysis;

-- 1. Sales Table
CREATE TABLE IF NOT EXISTS sales (
    sales_line_id VARCHAR(15) PRIMARY KEY,
    invoice_id VARCHAR(20),
    invoice_date DATE,
    employee_id VARCHAR(10),
    outlet_id VARCHAR(10),
    distributor_id VARCHAR(10),
    sku_id VARCHAR(10),
    quantity INT,
    unit_price_bdt DECIMAL(12,2),
    discount_pct DECIMAL(7,4),
    gross_sales_bdt DECIMAL(14,2),
    discount_bdt DECIMAL(14,2),
    sales_bdt DECIMAL(14,2),
    cost_bdt DECIMAL(14,2),
    visit_id VARCHAR(15) NULL,
    FOREIGN KEY (invoice_date) REFERENCES calendar(`date`),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (outlet_id) REFERENCES outlets(outlet_id),
    FOREIGN KEY (distributor_id) REFERENCES distributors(distributor_id),
    FOREIGN KEY (sku_id) REFERENCES products(sku_id)
);

-- 2. Targets Table
CREATE TABLE IF NOT EXISTS targets (
    month_start DATE,
    employee_id VARCHAR(10),
    sku_id VARCHAR(10),
    target_qty INT,
    target_sales_bdt DECIMAL(14,2),
    PRIMARY KEY (month_start, employee_id, sku_id),
    FOREIGN KEY (month_start) REFERENCES calendar(`date`),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (sku_id) REFERENCES products(sku_id)
);

-- 3. Returns Table
CREATE TABLE IF NOT EXISTS `returns` (
    return_id VARCHAR(15) PRIMARY KEY,
    return_date DATE,
    sales_line_id VARCHAR(15),
    employee_id VARCHAR(10),
    outlet_id VARCHAR(10),
    distributor_id VARCHAR(10),
    sku_id VARCHAR(10),
    return_qty INT,
    return_value_bdt DECIMAL(14,2),
    return_reason VARCHAR(50),
    disposition VARCHAR(100),
    FOREIGN KEY (return_date) REFERENCES calendar(`date`),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (outlet_id) REFERENCES outlets(outlet_id),
    FOREIGN KEY (distributor_id) REFERENCES distributors(distributor_id),
    FOREIGN KEY (sku_id) REFERENCES products(sku_id)
);

-- 4. PJP Table
CREATE TABLE IF NOT EXISTS pjp (
    plan_id VARCHAR(15) PRIMARY KEY,
    visit_date DATE,
    employee_id VARCHAR(10),
    outlet_id VARCHAR(10),
    `sequence` INT,
    FOREIGN KEY (visit_date) REFERENCES calendar(`date`),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (outlet_id) REFERENCES outlets(outlet_id)
);

-- 5. Visits Table
CREATE TABLE IF NOT EXISTS visits (
    visit_id VARCHAR(15) PRIMARY KEY,
    visit_date DATE,
    employee_id VARCHAR(10),
    outlet_id VARCHAR(10),
    plan_id VARCHAR(15) NULL,
    check_in TIME,
    check_out TIME,
    duration_minutes INT,
    productive_visit TINYINT,
    FOREIGN KEY (visit_date) REFERENCES calendar(`date`),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
    FOREIGN KEY (outlet_id) REFERENCES outlets(outlet_id)
);

-- 6. Inventory Table
CREATE TABLE IF NOT EXISTS inventory (
    month_start DATE,
    distributor_id VARCHAR(10),
    sku_id VARCHAR(10),
    opening_qty INT,
    received_qty INT,
    sold_qty INT,
    closing_qty INT,
    reorder_level_qty INT,
    return_qty INT,
    PRIMARY KEY (month_start, distributor_id, sku_id),
    FOREIGN KEY (month_start) REFERENCES calendar(`date`),
    FOREIGN KEY (distributor_id) REFERENCES distributors(distributor_id),
    FOREIGN KEY (sku_id) REFERENCES products(sku_id)
);

SHOW TABLES;