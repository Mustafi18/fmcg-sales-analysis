-- FMCG Sales Analytics | MySQL 8.0
-- Run only on empty tables during initial setup.
-- If data is already imported, save this file; DO NOT run it again.

USE fmcg_sales_analysis;

-- Calendar
LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/calendar.csv'
INTO TABLE calendar
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(`date`, `year`, `quarter`, month_start,
 month_name, month_number, day_name, @is_workday)
SET is_workday = TRIM(TRAILING '\r' FROM @is_workday);

SELECT COUNT(*) AS Total_Rows FROM calendar;
SELECT * FROM calendar LIMIT 10;
