# Excel FMCG Sales & Operations Analytics

## Project Overview

An interactive Excel-based analytics solution for Nova Consumer Foods, a fictional FMCG company, covering sales and operational performance from January 2024 to December 2025.

This project uses synthetic business data for portfolio and analytical demonstration purposes.

## Tools & Technologies

- Microsoft Excel
- Power Query
- Power Pivot
- DAX Measures
- PivotTables and PivotCharts
- Interactive Slicers
- Conditional Formatting

## Dataset Overview

- 11 interconnected data tables
- 100,000 sales transaction lines
- 60 sales employees
- 40 distributors
- 2,000 retail outlets
- 30 product SKUs
- 8 geographical regions
- GT and MT sales channels

## Executive Sales Dashboard

![Executive Dashboard](../screenshots/01_Executive_Dashboard.webp)

## Data Model

The relational data model consists of five dimension tables and six fact tables connected through one-to-many relationships.

![Data Model](../screenshots/02_Data_Model.webp)

## Key Analytical Features

- Sales vs. Target Analysis
- Year-over-Year Sales Growth
- Regional and Channel Performance
- Product and Category Performance
- PJP Compliance Analysis
- Sales Force Productivity
- Dynamic Employee Ranking
- Outlet Coverage Analysis
- Inventory Performance
- Distributor-wise Stock Alerts

## Key Business Findings - 2025

| KPI | Result |
|---|---:|
| Total Sales | BDT 84.08 Million |
| Total Target | BDT 76.12 Million |
| Target Achievement | 110.44% |
| Net Sales | BDT 81.77 Million |
| YoY Sales Growth | 13.17% |
| Return Rate | 2.75% |
| Total Invoices | 22,731 |
| Total Quantity Sold | 1,754,592 |
| MT PJP Compliance | 83.03% |
| MT Annual Billing Coverage | 100% |

## Additional Report Previews

- [PJP Compliance](../screenshots/03_PJP_Compliance.PNG)
- [Employee Ranking](../screenshots/04_Employee_Ranking.PNG)
- [Outlet Coverage](../screenshots/05_Outlet_Coverage.PNG)
- [Stock Alert Report](../screenshots/06_Stock_Alert.PNG)

## Download the Excel Workbook

[FMCG Sales Analysis Workbook](FMCG_Sales_Analysis.xlsx)

Open the workbook in Microsoft Excel Desktop with Power Pivot support for the full interactive experience.

To refresh the data, update the Power Query source paths to point to the downloaded datasets where necessary.

## Analysis Notes

- PJP and visit analytics are available for the MT channel only.
- Inventory stock balances are evaluated at monthly snapshot level.
- Reorder gaps indicate shortages against defined reorder levels, not final purchase order quantities.
- All business data is synthetic.
