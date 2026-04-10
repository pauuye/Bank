# Banco de Coco — Bank Transaction Analytics Project

End-to-end data analytics project covering SQL data preparation, Excel dashboard reporting, and Power BI interactive analytics — built on a multi-year bank transaction dataset spanning 2,000 customers across multiple countries and currencies.

---

## Project Structure

```
Banco-de-Coco/
├── README.md                       # This file
│
├── data/ 
│     ├── Customer.csv
│     └── Finance.csv
│
├── MySQL/                          # Data cleaning, preparation & exploratory analysis (MySQL)
│     ├── README.md
│     ├── Bank_SQL_EDA.sql
│     ├── Screenshots/
│          ├── Alter Datetypes.png
│          ├── Average % Rate.png
│          ├── Duplicate.png
│          ├── Monthly Transaction Growth.png
│          └── NewUserJoined.png
│          
├── Excel/                          # Excel dashboard — multi-year transaction insights
│     ├── README.md
│     ├── Bank.xlsx
│     ├── Screenshots/
│          ├── Dashboard.png
│          └── Summary.png
│     
└── PowerBI/                        # Power BI interactive report with anomaly detection
      ├── README.md
      ├── BankTransact_Project_3.pbix
      └──  Screenshots/
          ├── Dashboard.png
          └── Experiment.png
```
---

## Project Workflow

```
Raw Data  →  SQL (Clean + EDA)  →  Excel (Static Dashboard)  →  Power BI (Interactive Report)
```

1. **SQL** — raw `bank` and `customer` tables are cleaned, deduplicated, and analyzed
2. **Excel** — pivot tables and a visual dashboard summarize YoY trends and payment insights
3. **Power BI** — an interactive report enables drill-down filtering, anomaly detection, and geographic analysis

---

## Dataset Overview

The dataset covers bank transactions from **2019 to 2025** across the following dimensions:

| Dimension | Values |
|---|---|
| Customers | 2,000 unique customers |
| Countries | USA, UK, Canada, Australia, France, Germany |
| Currencies | USD, GBP, EUR, AUD, CAD |
| Payment Methods | Credit Card, Debit Card, Bank Transfer |
| Transaction Status | Completed, Pending, Failed |

**Bank table fields:** TransactionID, CustomerID, TransactionDate, Amount, Currency, PaymentMethod, Status

**Customer table fields:** CustomerID, FirstName, LastName, Email, Phone, Country, JoinDate

---

## File Summaries

### `Bank_SQL_EDA.sql`
MySQL script for the full data preparation and EDA pipeline:
- Schema creation (`banking`) and data type corrections
- Duplicate detection using `ROW_NUMBER() OVER(PARTITION BY ...)`
- Data standardization checks (field lengths, distinct values, whitespace)
- Analytical queries covering payment method usage, customer growth trends, MoM/YoY transaction growth, and country/currency performance breakdowns

→ See [README.md](README.md) for full documentation

---

### `Bank.xlsx`
Excel workbook — **Banco de Coco: Multi-Year Transaction Insights by Currency and Country**

Contains 8 sheets including raw data, pivot tables, and a visual dashboard. Key metrics:
- YoY % transaction trend
- Annual payment method usage share
- Total annual amount transacted
- Transaction status rates (Completed, Pending, Failed) by payment method
- Currency circulation distribution

**Key finding:** 2025 transaction volume declined 5.55%; Australia and Germany are the only countries showing growth.

→ See [README.md](README.md) for full documentation

---

### `BankTransact_Project_3.pbix`
Power BI report with 2 pages — Dashboard and Tooltip_Insights.

Features 12 visuals including KPI cards, MoM combo chart, anomaly detection line chart, daily scatter chart, payment method bar chart, and a geographic map. Slicers for Year, Month, Currency, and Country enable cross-filtered drill-down across all visuals.

**Anomaly detection:** Flags days where transaction volume or amount exceeds 1.5× the daily average using DAX measures.

→ See [README.md](README.md) for full documentation

---

## Key Findings Across the Project

| Area | Finding |
|---|---|
| Payment Methods | Debit Card is the most used (34.37%); Credit Card has the highest failure rate (33.20%) but fewest pending cases |
| Geography | USA leads in transaction volume and amount; UK has the highest completion rate; France the lowest |
| Customer Growth | New customer joins hit a minimum in 2022, then spiked sharply in 2023 |
| Currency | USD is the most circulated currency across all transactions |
| 2025 Trend | Overall transaction volume declined 5.55%; only Australia and Germany showed growth |
| Anomalies | Days exceeding 1.5× average daily volume or amount are flagged for fraud/error review |

---

## Tools Used

| Tool | Purpose |
|---|---|
| MySQL 8.0 | Data cleaning, deduplication, EDA |
| Microsoft Excel | Pivot analysis, static dashboard |
| Power BI Desktop | Interactive analytics, DAX measures, anomaly detection |
| DAX | Custom measures for KPIs, anomaly flags, MoM growth |
| Power Query (M) | Data transformation within Power BI |


## Author
hire me, bitte
