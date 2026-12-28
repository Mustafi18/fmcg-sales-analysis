USE fmcg_sales_analysis;

-- 1. Calendar Table
CREATE TABLE IF NOT EXISTS calendar (
    `date` DATE PRIMARY KEY,
    `year` SMALLINT,
    `quarter` VARCHAR(5),
    month_start DATE,
    month_name VARCHAR(15),
    month_number TINYINT,
    day_name VARCHAR(15),
    is_workday TINYINT
);

-- 2. Products Table
CREATE TABLE IF NOT EXISTS products (
    sku_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    brand VARCHAR(50),
    pack_size VARCHAR(20),
    list_price_bdt DECIMAL(12,2),
    unit_cost_bdt DECIMAL(12,2),
    shelf_life_days INT
);

-- 3. Employees Table
CREATE TABLE IF NOT EXISTS employees (
    employee_id VARCHAR(10) PRIMARY KEY,
    employee_name VARCHAR(100),
    designation VARCHAR(50),
    channel VARCHAR(10),
    region VARCHAR(50),
    territory_id VARCHAR(10),
    territory_name VARCHAR(100),
    joining_date DATE
);

-- 4. Distributors Table
CREATE TABLE IF NOT EXISTS distributors (
    distributor_id VARCHAR(10) PRIMARY KEY,
    distributor_name VARCHAR(100),
    region VARCHAR(50),
    territory_id VARCHAR(10),
    territory_name VARCHAR(100)
);

-- 5. Outlets Table
CREATE TABLE IF NOT EXISTS outlets (
    outlet_id VARCHAR(10) PRIMARY KEY,
    outlet_name VARCHAR(150),
    channel VARCHAR(10),
    outlet_type VARCHAR(50),
    region VARCHAR(50),
    territory_id VARCHAR(10),
    territory_name VARCHAR(100),
    distributor_id VARCHAR(10),
    employee_id VARCHAR(10),
    outlet_tier VARCHAR(10),
    FOREIGN KEY (distributor_id)
        REFERENCES distributors(distributor_id),
    FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id)
);

SHOW TABLES;