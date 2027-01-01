# FMCG Sales Analysis Project

An end-to-end Sales and Operations Analytics portfolio project using Excel, SQL, Power BI, and Python.

## Project Overview

This project simulates the business operations of Nova Consumer Foods, a fictional FMCG company, covering January 2024 to December 2025.

The objective is to transform transactional business data into actionable insights for commercial performance, sales operations, distribution, and inventory management.

## Executive Dashboard — Power BI

![Power BI Executive Dashboard](screenshots/powerbi_01_executive_dashboard.PNG)

[Explore Power BI Analytics](power-bi/README.md) | [Download Power BI Report](power-bi/FMCG_Sales_Analysis.pbix)

## Executive Dashboard — Excel

![Excel Executive Dashboard](screenshots/01_Executive_Dashboard.PNG)

[Explore Excel Analytics](excel/README.md) | [Download Excel Workbook](excel/FMCG_Sales_Analysis.xlsx)

## Dataset Overview

| Dimension | Details |
|---|---:|
| Analysis Period | 2024–2025 |
| Data Tables | 11 |
| Total Data Records | 278,175 |
| Sales Transaction Lines | 100,000 |
| Sales Employees | 60 |
| Distributors | 40 |
| Retail Outlets | 2,000 |
| Product SKUs | 30 |
| Regions | 8 |
| Sales Channels | GT and MT |

## Key Business Insights — 2025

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
| MT PJP Compliance | 83.03% |
| MT Annual Billing Coverage | 100% |

## Business Analysis

- Sales and Target Achievement
- Regional and Channel Performance
- Product and Category Contribution
- Year-over-Year Growth
- Return Management
- Sales Force Productivity
- PJP Compliance
- Employee Performance Ranking
- Outlet Coverage
- Inventory and Stock Alerts

## Data Model

The project uses five dimension tables and six fact tables to support consistent business analysis across multiple analytical platforms.

![Power BI Data Model](screenshots/powerbi_07_data_model.PNG)

## MySQL Analytics

The MySQL module includes relational database design, bulk CSV import, data quality validation, advanced business analysis, and reusable reporting views.

- 11 relational database tables
- 278,175 imported records
- 14 SQL scripts
- 9 successful data quality checks
- 3 reusable reporting views
- Executive sales KPIs cross-validated against Excel and Power BI

![MySQL Executive KPIs](screenshots/SQL_Executive_KPI.PNG)

[Explore Complete MySQL Analytics](sql/README.md)

## Power BI Analytics

The Power BI module connects to the MySQL database and provides six interactive dashboard pages using Power Query, dimensional data modeling, and DAX measures.

| Dashboard | Analysis |
|---|---|
| Executive Dashboard | Sales, targets, growth and returns |
| Regional & Channel Analysis | Regional performance and GT/MT contribution |
| Product & Category Analysis | Product sales, profitability and category performance |
| Employee Performance | Employee ranking and productivity |
| PJP & Outlet Coverage | MT field execution and outlet coverage |
| Inventory & Stock Alert Analysis | Stock availability and distributor alerts |

![Power BI Inventory Analysis](screenshots/powerbi_06_inventory_stock_analysis.PNG)

[Explore Complete Power BI Analytics](power-bi/README.md)

## Tools & Technologies

| Tool | Application | Status |
|---|---|---|
| Excel | Power Query, Power Pivot, DAX and Dashboards | Completed |
| SQL | MySQL database modeling, advanced queries and reporting views | Completed |
| Power BI | Interactive dashboards, semantic modeling and DAX | Completed |
| Python | Data analysis and reporting automation | Planned |
| GitHub | Version control and documentation | In Progress |

## Repository Structure

- [data](data/) — Synthetic datasets
- [excel](excel/) — Excel analytics workbook and documentation
- [sql](sql/) — MySQL business analysis and reporting views
- [power-bi](power-bi/) — Power BI report and documentation
- [python](python/) — Python analytics and automation
- [screenshots](screenshots/) — Portfolio previews
- [documentation](documentation/) — Methodology and business insights

## Project Roadmap

- [x] GitHub Repository Setup
- [x] Dataset Preparation
- [x] Excel Data Modeling
- [x] Interactive Executive Sales Dashboard
- [x] Advanced Sales Operations Analytics
- [x] Excel Documentation
- [x] MySQL Relational Database Design
- [x] SQL Data Import and Validation
- [x] SQL Business Analysis
- [x] SQL Reporting Views
- [x] SQL Documentation
- [x] Power BI Data Modeling
- [x] Power BI Interactive Dashboards
- [x] Power BI Documentation
- [ ] Python Analytics and Automation
- [ ] Final Business Insights and Recommendations

## Data Privacy

All datasets are synthetic and created for analytical demonstration. No actual company, employee, customer, or confidential business data is used.

## Author

**Mustafi**

Business Development | Sales Operations | Data Analytics

[GitHub Profile](https://github.com/Mustafi18)

## License

This project is licensed under the MIT License.
