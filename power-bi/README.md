# FMCG Sales Analysis — Power BI

An interactive business intelligence solution developed using Microsoft Power BI, MySQL, Power Query, and DAX.

## Project Overview

This project analyzes the sales and operational performance of Nova Consumer Foods, a fictional FMCG company, covering January 2024 to December 2025.

The Power BI solution transforms transactional data into six interactive dashboards for management decision-making.

[Download Power BI Report (.pbix)](FMCG_Sales_Analysis.pbix)

## Project Highlights

- 278,175 source data records
- 11 relational data tables
- 5 dimension tables and 6 fact tables
- Star schema-based semantic model
- 22 dimension-to-fact relationships
- Reusable DAX measures
- 6 interactive dashboard pages
- MySQL database integration
- Dynamic slicers and conditional formatting
- KPI reconciliation across Excel, SQL, and Power BI

## Dashboard 01 — Executive Dashboard

Provides an overview of sales, target achievement, annual growth, returns, product performance, and regional sales.

![Executive Dashboard](../screenshots/powerbi_01_executive_dashboard.PNG)

## Dashboard 02 — Regional & Channel Analysis

Analyzes regional performance, target achievement, and the contribution of General Trade (GT) and Modern Trade (MT).

![Regional and Channel Analysis](../screenshots/powerbi_02_regional_channel_analysis.PNG)

## Dashboard 03 — Product & Category Analysis

Evaluates product revenue, category contribution, gross profit, gross margin, and return rates.

![Product and Category Analysis](../screenshots/powerbi_03_product_category_analysis.PNG)

## Dashboard 04 — Employee Performance

Tracks employee productivity, sales achievement, performance ranking, average invoice value, and billed outlets.

![Employee Performance](../screenshots/powerbi_04_employee_performance.PNG)

## Dashboard 05 — PJP Compliance & Outlet Coverage

Analyzes Modern Trade planned visits, actual visits, completed scheduled visits, missed visits, PJP compliance, and outlet coverage.

![PJP Compliance and Outlet Coverage](../screenshots/powerbi_05_pjp_outlet_coverage.PNG)

## Dashboard 06 — Inventory & Stock Alert Analysis

Monitors monthly closing stock, low stock positions, stockouts, distributor-level alerts, and reorder quantity gaps.

![Inventory and Stock Analysis](../screenshots/powerbi_06_inventory_stock_analysis.PNG)

## Data Model

The semantic model uses five dimension tables and six fact tables connected through one-to-many relationships with single-direction filtering.

![Power BI Data Model](../screenshots/powerbi_07_data_model.PNG)

### Dimension Tables

- Dim_Calendar
- Dim_Distributors
- Dim_Employees
- Dim_Outlets
- Dim_Products

### Fact Tables

- Fact_Sales
- Fact_Targets
- Fact_Returns
- Fact_Inventory
- Fact_PJP
- Fact_Visits

## Key Business Results — 2025

| KPI | Result |
|---|---:|
| Total Sales | BDT 84.08 Million |
| Sales Target | BDT 76.12 Million |
| Target Achievement | 110.44% |
| YoY Sales Growth | 13.17% |
| Net Sales | BDT 81.77 Million |
| Gross Profit | BDT 27.07 Million |
| Gross Margin | 32.20% |
| Return Rate | 2.75% |
| Total Invoices | 22,731 |
| Sales Employees | 60 |
| Employees Achieving Target | 49 |

## Modern Trade Operational Performance — 2025

| KPI | Result |
|---|---:|
| Planned Visits | 25,040 |
| Actual Visits | 22,328 |
| Completed Planned Visits | 20,790 |
| Missed Planned Visits | 4,250 |
| PJP Compliance | 83.03% |
| Registered MT Outlets | 400 |
| Visited Outlets | 400 |
| Billed Outlets | 400 |
| Annual Visit Coverage | 100% |
| Annual Billing Coverage | 100% |

PJP and visit analysis is restricted to Modern Trade because the synthetic dataset contains visit records for that channel.

## Inventory Snapshot — December 2025

| KPI | Result |
|---|---:|
| Closing Stock | 54,709 Units |
| Distributor-SKU Stock Positions | 1,200 |
| Low Stock Positions | 316 |
| Stockout Positions | 0 |
| Stock Alert Rate | 26.33% |
| Reorder Gap | 2,586 Units |

A stock position represents a distributor-SKU combination. Low stock is defined as positive closing stock at or below the reorder level. Closing stock is evaluated for a single monthly snapshot.

## Technical Skills Demonstrated

- MySQL database connectivity
- Power Query transformations
- Data type management
- Dimensional data modeling
- Star schema relationships
- DAX calculations and time intelligence
- Dynamic ranking and Top N analysis
- Context-aware KPI measures
- Conditional formatting
- Interactive dashboard design
- Sales and operational data analysis
- Cross-platform KPI validation

## How to Use

1. Download the PBIX report.
2. Open the file using Microsoft Power BI Desktop.
3. Navigate through the six dashboard pages.
4. Use the available slicers to explore business performance.

The report includes imported data for analysis. To refresh the source data, recreate the MySQL database using the repository's SQL scripts, install the required MySQL connector, and configure the connection using your own database credentials.

## Data Privacy

All datasets are synthetic and created for professional portfolio and analytical demonstration purposes.

## Related Project Modules

- [Excel Analytics](../excel/README.md)
- [MySQL Analytics](../sql/README.md)
- [Source Data](../data/)
- [Main Project](../README.md)

## Author

**Mustafi**

Business Development | Sales Operations | Data Analytics

[GitHub Profile](https://github.com/Mustafi18)
