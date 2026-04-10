# BankTransact_Project_3.pbix — Power BI Dashboard

## Overview
This Power BI report delivers interactive transaction analytics for the **Banco de Coco** dataset. It provides real-time filtering across payment methods, currencies, countries, and time periods — with built-in anomaly detection and month-over-month trend analysis.

## Report Pages

### Page 1 — Dashboard
The primary analytics page containing 12 visuals:

| Visual | Type | Description |
|---|---|---|
| Total Transaction | KPI Card | Count of all transactions (Finance[Total Transaction]) |
| Customers Joined | KPI Card | Total unique customers (Customer[Customers Joined]) |
| Transaction MoM % & Amount Trend | Line + Column Combo | Month-over-month growth rate alongside total transaction amount across the date hierarchy |
| Unusual Transaction Patterns – Anomaly Detection View | Line Chart | Flags irregular spikes in daily/monthly transaction volume |
| Daily Transaction Volume vs Amount | Scatter Chart | Plots transaction count vs total amount per day — reveals clustering and outliers |
| Payment Method Performance | Clustered Bar Chart | Compares transaction share and status breakdown per payment method |
| Volume of Transaction by Country | Map | Geographic distribution of transaction volume and total amount |
| Year Slicer | Slicer | Filters all visuals by calendar year |
| Month Slicer | Slicer | Drills into a specific month |
| Currency Slicer | Slicer | Isolates by currency (USD, GBP, EUR, AUD, CAD) |
| Country Slicer | Slicer | Focuses on a specific customer country |

### Page 2 — Tooltip_Insights
A tooltip page that surfaces context-aware dynamic insights using the `ChartIdentifier` table. Not intended for direct navigation — triggered automatically on hover over compatible visuals.

---

## Data Model

### Tables

**Finance** (transaction facts)

| Field | Type | Description |
|---|---|---|
| TransactionID | Integer | Unique transaction identifier |
| CustomerID | Integer | Foreign key to Customer table |
| TransactionDate | Date | Date of transaction |
| Amount | Decimal | Transaction value |
| Currency | String | USD, GBP, EUR, AUD, CAD |
| PaymentMethod | String | Credit Card, Debit Card, Bank Transfer |
| Status | String | Completed, Pending, Failed |

**Customer** (customer dimension)

| Field | Type | Description |
|---|---|---|
| CustomerID | Integer | Unique customer identifier |
| FirstName / LastName | String | Customer name |
| Email / Phone | String | Contact details |
| Country | String | Customer's country |
| JoinDate | Date | Date customer joined |

**Date** (date dimension)
- Date, Year, Quarter, Month, Day

**ChartIdentifier**
- Insight Text — dynamic tooltip content per visual

---

## DAX Measures

| Measure | Formula Summary | Purpose |
|---|---|---|
| `Total Transaction` | `COUNTROWS(Finance)` | Count of all transactions |
| `Total Amount` | `SUM(Finance[Amount])` | Total transaction value |
| `Customers Joined` | `DISTINCTCOUNT(Customer[CustomerID])` | Unique customer count |
| `Daily Transaction Count` | `COUNTROWS` in date context | Transactions per day |
| `Avg Daily Amount` | `AVERAGEX(VALUES(Date[Date]), CALCULATE(SUM(...)))` | Average daily transaction value |
| `Is High Volume Day` | `IF(TodayCount > AvgCount × 1.5, "Anomaly", "Normal")` | Anomaly flag for volume spikes |
| `Is High Amount Day` | `IF(TodayAmount > AvgAmount × 1.5, "High Amount", "Normal")` | Anomaly flag for amount spikes |
| `Failed Transactions` | `CALCULATE(COUNTROWS, Status = "Failed")` | Count of failed transactions |
| `Success Rate %` | `DIVIDE(Completed, Total) × 100` | Transaction success percentage |

---

## Anomaly Detection Logic

Anomaly detection works across two visuals — the line chart and scatter chart — using DAX threshold measures:

1. Days where count exceeds **1.5× the daily average** → flagged as `Anomaly`
2. Days where amount exceeds **1.5× the daily average** → flagged as `High Amount`
3. Adding `Is High Volume Day` or `Is High Amount Day` to the Legend field of the scatter chart highlights flagged days in a different color

The multiplier (`1.5`) can be adjusted in the DAX measures to tune sensitivity.

---

## Interactivity
All four slicers (Year, Month, Currency, Country) are cross-filtered and affect every visual on the Dashboard page simultaneously. The Tooltip_Insights page injects chart-specific insight text on hover.

## Tools Used
- Power BI Desktop
- DAX (Data Analysis Expressions)
- Power Query (M Language)
