# Bank.xlsx — Excel Dashboard Project

## Overview
**Banco de Coco — Multi-Year Transaction Insights by Currency and Country**

This Excel workbook is a self-contained analytics project built on top of the bank transaction dataset. It combines raw data, pivot analysis, and a visual dashboard to surface year-over-year transaction trends, payment method performance, currency circulation, and country-level insights.

## Workbook Structure

| Sheet | Purpose |
|---|---|
| `worksheet` | Working sheet — joined view of transactions and customer data with computed statistics (Mean, Standard Error) |
| `PivotTables` | Source pivot tables powering the dashboard — monthly transaction counts and amounts sliced by Country and Currency |
| `Dashboard` | Main visual dashboard: *Banco de Coco — Multi-Year Transaction Insights by Currency and Country* |
| `Report Sheet` | Narrative summary — top highlights, key insights, and written analysis of trends |
| `financial_transactions_with_cus` | Cleaned and joined transaction table (TransactionID, CustomerID, Date, Amount, Currency, PaymentMethod, Status) |
| `bank` | Raw bank transactions table (source data) |
| `customers_table` | Raw customers table with CustomerID, Name, Email, Phone, City, Country, JoinDate |
| `customers` | Duplicate of customers source for reference |

## Dashboard Highlights

The dashboard (`Dashboard` sheet) covers the following metrics:

- **YoY % Transaction Trend** — year-over-year growth and decline in transaction volume across all countries
- **Annual Payment Method Usage %** — yearly share of Debit Card, Credit Card, and Bank Transfer
- **Total Annual Amount Transacted** — total monetary volume per year
- **Transaction Rate Status by Payment Method** — Completed, Pending, and Failed rates per payment channel
- **Circulated Currency** — USD, GBP, EUR, and other currency distribution

## Key Findings (from Report Sheet)

- In 2025, transaction volume fell by **5.55%** — the cause is unclear from available data alone
- **Debit Card** is the most used payment method overall; by 2024, Credit Card and Bank Transfer surpassed it
- **USD** is the most circulated currency across all transactions
- **USA** records the highest total transacted amount
- **Australia** and **Germany** are the only two countries showing transaction growth in 2025
- **2023** marked the lowest usage of Credit Card and Bank Transfer, followed by the sharpest rebound
- **Debit Card** has the highest completed transaction rate; **Credit Card** has the fewest pending cases despite being second in volume

## Data Fields

**Transactions (`bank` / `financial_transactions_with_cus`)**

| Field | Type | Description |
|---|---|---|
| TransactionID | Integer | Unique transaction identifier |
| CustomerID | Integer | Links to customer record |
| TransactionDate | Date | Date of transaction |
| Amount | Decimal | Transaction value |
| Currency | String | USD, GBP, EUR, AUD, CAD |
| PaymentMethod | String | Credit Card, Debit Card, Bank Transfer |
| Status | String | Completed, Pending, Failed |

**Customers**

| Field | Type | Description |
|---|---|---|
| CustomerID | Integer | Unique customer identifier |
| FirstName / LastName | String | Customer name |
| Email / Phone | String | Contact details |
| Country | String | Customer's country |
| JoinDate | Date | Date customer joined |

## Tools Used
- Microsoft Excel
- Pivot Tables & Pivot Charts
- Excel Dashboard design
