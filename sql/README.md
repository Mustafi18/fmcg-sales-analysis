# MySQL FMCG Sales & Operations Analytics

## Project Overview

A relational database and SQL analytics solution for Nova Consumer Foods, a fictional FMCG company, covering January 2024 to December 2025.

The project transforms synthetic transactional data into actionable commercial and operational insights using MySQL.

## Database Overview

| Metric | Details |
|---|---:|
| Database | fmcg_sales_analysis |
| Data Tables | 11 |
| Dimension Tables | 5 |
| Fact Tables | 6 |
| Total Records | 278,175 |
| Sales Transaction Lines | 100,000 |
| Sales Employees | 60 |
| Product SKUs | 30 |
| Retail Outlets | 2,000 |
| Distributors | 40 |
| Reporting Views | 3 |

## Tools & SQL Techniques

- MySQL 8.0
- MySQL Workbench
- Relational Database Design
- Primary and Foreign Keys
- Bulk CSV Data Import
- Data Quality Validation
- Common Table Expressions (CTEs)
- JOIN Operations
- Aggregate Functions
- Window Functions
- LAG(), ROW_NUMBER() and DENSE_RANK()
- Conditional Aggregation
- GROUP BY WITH ROLLUP
- SQL Views
- Date Range Variables

## Data Quality Validation

Nine data quality checks were performed, covering duplicates, missing references, invalid PJP references and inventory balance reconciliation.

All nine checks returned zero issues.

![Data Validation](../screenshots/SQL_Data_Validation.PNG)

## Executive Sales Performance - 2025

| KPI | Result |
|---|---:|
| Total Target | BDT 76,124,901.26 |
| Total Sales | BDT 84,076,093.34 |
| Target Achievement | 110.44% |
| Total Return | BDT 2,308,016.19 |
| Net Sales | BDT 81,768,077.15 |
| YoY Sales Growth | 13.17% |
| Return Rate | 2.75% |
| Total Invoices | 22,731 |
| Total Quantity Sold | 1,754,592 |

The executive sales KPIs were cross-validated against the Excel Power Pivot dashboard.

![Executive Sales KPIs](../screenshots/SQL_Executive_KPI.PNG)

## Regional & Channel Performance

Sales, targets, achievement and return performance across eight regions and two sales channels.

![Regional and Channel Performance](../screenshots/SQL_Regional_Channel.PNG)

## Monthly Sales Trend

Monthly sales and operational KPIs, including month-over-month and year-over-year growth.

![Monthly Sales Trend](../screenshots/SQL_Monthly_Sales_Trend.PNG)

## Product & Category Analysis

- Top 10 products by sales revenue
- Category-level sales contribution
- Sales quantity and product ranking

## Employee Performance Ranking

Achievement-based ranking of 60 sales employees, including sales productivity and invoice metrics.

![Employee Ranking](../screenshots/SQL_Employee_Ranking.PNG)

## PJP Compliance Analysis

Employee-wise and regional planned visit performance for the Modern Trade channel.

![PJP Compliance](../screenshots/SQL_PJP_Compliance.PNG)

## Outlet Coverage Analysis

Analysis of billed outlets, unbilled outlets, visited outlets, billing coverage and visit coverage.

## Inventory & Stock Alert Analysis

Distributor-level inventory monitoring, stockout detection, reorder-level analysis and replenishment gaps.

![Stock Alert](../screenshots/SQL_Stock_Alert.PNG)

## Reusable Reporting Views

| View | Purpose |
|---|---|
| vw_sales_detail | Detailed sales reporting |
| vw_monthly_sales_kpi | Monthly executive KPI reporting |
| vw_inventory_stock_status | Inventory and stock alert monitoring |

![Reporting Views](../screenshots/SQL_Reporting_Views.PNG)

## SQL Scripts

| Script | Purpose |
|---|---|
| [01](01_create_dimension_tables.sql) | Create dimension tables |
| [02](02_create_fact_tables.sql) | Create fact tables |
| [03a](03a_import_calendar.sql) | Import calendar data |
| [03b](03b_import_remaining_tables.sql) | Import remaining datasets |
| [04](04_data_validation.sql) | Data quality validation |
| [05](05_sales_kpi_analysis.sql) | Executive sales KPIs |
| [06](06_regional_channel_analysis.sql) | Regional and channel analysis |
| [07](07_monthly_sales_trend.sql) | Monthly sales trends |
| [08](08_product_category_analysis.sql) | Product and category analysis |
| [09](09_employee_performance_ranking.sql) | Employee performance and ranking |
| [10](10_pjp_compliance_analysis.sql) | PJP compliance |
| [11](11_outlet_coverage_analysis.sql) | Outlet coverage |
| [12](12_inventory_stock_alert.sql) | Inventory and stock alerts |
| [13](13_create_reporting_views.sql) | Reusable reporting views |

## How to Run

1. Install MySQL Server 8.0 and MySQL Workbench.
2. Download the CSV datasets from the repository's data folder.
3. Check the MySQL secure_file_priv import directory.
4. Copy the CSV files into the permitted directory and adjust import paths if necessary.
5. Execute scripts 01 and 02.
6. Execute scripts 03a and 03b once on empty tables.
7. Execute script 04 to validate the imported data.
8. Execute scripts 05 through 13 for analysis and reporting.

Do not rerun the import scripts on already populated tables.

## Analysis Notes

- PJP and visit data are available for the MT channel.
- Annual outlet coverage and monthly outlet coverage should be interpreted separately.
- Inventory balances are evaluated for a selected month.
- Monetary values are expressed in Bangladeshi Taka (BDT).

## Data Privacy

All datasets are synthetic and intended for portfolio and analytical demonstration purposes.

## Author

**Mustafi**

Business Development | Sales Operations | Data Analytics
