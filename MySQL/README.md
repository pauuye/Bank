# Bank_SQL_EDA.sql — SQL Exploratory Data Analysis

## Overview
This SQL script performs full data preparation and exploratory data analysis (EDA) on the **Banco de Coco** banking dataset. It covers schema setup, data type corrections, deduplication, standardization checks, and a series of analytical queries that form the foundation for the Excel and Power BI projects.

## Database
- **Schema:** `banking`
- **Tables:** `bank` (transactions), `customer` (customer profiles)

## Script Sections

### 1. Schema Setup
```sql
CREATE SCHEMA banking;
USE banking;
```

### 2. Data Type Corrections
- Converts `JoinDate` in the `customer` table from `VARCHAR` (`dd/mm/yyyy`) to proper `DATE` type using `STR_TO_DATE`
- Repositions `TransactionDate` in the `bank` table to appear after `CustomerID` for readability

### 3. Duplicate Detection
Checks both tables for duplicate records using `ROW_NUMBER() OVER(PARTITION BY ...)`:
- **Bank table** — partitions by TransactionID, CustomerID, TransactionDate, Amount, Currency, PaymentMethod, Status
- **Customer table** — partitions by CustomerID, FirstName, LastName, Email, Phone, Country, JoinDate

### 4. Data Standardization Checks
Validates field lengths and distinct values to catch formatting issues:
- `TransactionDate` length check (should not exceed 10 characters)
- Distinct `Currency` values and their character lengths
- Distinct `PaymentMethod` values and their character lengths
- `LastName` whitespace check
- `Phone` length check (should not exceed 14 characters)
- `Email` whitespace check
- `Country` distinct values review
- Drops the `City` column from `customer` as it did not match the `Country` values

---

## EDA Queries & Findings

### Payment Method Usage
Most used payment method is **Debit Card** at **34.37%** of all transactions.

```sql
-- Returns: PaymentMethod, transact_count, UsagePercentage
```

### Customer Count
Total of **2,000 unique customers** in the dataset.

### Top Countries by Customer Count
Top 3: **USA, UK, and France** — ranked by customer count with running totals.

### Customer Join Trends (YoY)
- New customer registrations hit their **minimum in 2022**
- A significant **spike occurred in 2023**

### New Customer MoM % Growth
Month-over-month growth rate of new customer joins using `LAG()` window function.

### Transaction Status Rate by Payment Method
```
Credit Card — Completion: 34.74% | Failed: 33.20% (highest failed rate)
```
All payment methods are compared across Completed, Pending, and Failed rates.

### Daily Transaction Growth %
Day-over-day transaction count growth using `LAG()` partitioned by year.

### Monthly Transaction Growth %
Month-over-month transaction count growth across the full date range.

### Transaction Performance by Country
- **UK** has the highest completion rate
- **France** has the lowest completion rate
- All countries compared across Completed, Pending, and Failed rates

### Transaction Performance by Currency
Currencies ranked by completion rate — identifies which currencies have the highest and lowest success rates.

---

## Key SQL Techniques Used

| Technique | Usage |
|---|---|
| `ROW_NUMBER() OVER(PARTITION BY ...)` | Duplicate detection |
| `LAG()` | MoM and YoY growth calculations |
| `SUM() OVER()` | Running totals |
| `STR_TO_DATE()` | Date type conversion |
| `NULLIF()` | Safe division to avoid divide-by-zero |
| `CONCAT() + ROUND()` | Formatted percentage outputs |
| `DATE_FORMAT()` | Monthly grouping |
| CTEs (`WITH`) | Multi-step aggregations |
| `JOIN` | Linking bank and customer tables |
| `ALTER TABLE` | Schema corrections |

## Tools Used
- MySQL (compatible with MySQL 8.0+)
