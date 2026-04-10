-- Banco de Coco

create schema banking;
use banking;

-- Altering the TransactionDate and JoinDate datatypes
ALTER TABLE customer
ADD COLUMN JoinDate_tmp DATE;

UPDATE customer
SET JoinDate_tmp = STR_TO_DATE(JoinDate, '%d/%m/%Y');

ALTER TABLE customer
DROP COLUMN JoinDate;

ALTER TABLE customer
CHANGE COLUMN TransactionDate JoinDate DATE;


-- Moving the TransactionDate next to CustomerID
ALTER TABLE bank 
MODIFY COLUMN TransactionDate DATE AFTER CustomerID;

-- Checking for duplicates
-- Bank Table duplicate check
WITH dupli as (SELECT *, ROW_NUMBER() OVER(PARTITION BY TransactionID, 
	CustomerID, TransactionDate, Amount, 
	Currency, PaymentMethod, 
	`Status`) as row_num
FROM bank)
SELECT 
    *
FROM
    dupli
WHERE
    row_num > 1;

-- Customer Table duplicate check
WITH dupli as (
	SELECT *, 
    ROW_NUMBER() OVER(PARTITION BY CustomerID, 
	FirstName, LastName, 
    Email, Phone, 
    Country, JoinDate) as row_num
FROM customer)
SELECT 
	*
FROM dupli
WHERE row_num > 1;

-- END --

-- Double checking if the data is standardized
-- For Bank Table
SELECT *
FROM bank;

SELECT LENGTH(TransactionDate)
FROM bank
WHERE LENGTH(TransactionDate) > 10;

SELECT DISTINCT Currency
FROM bank;

SELECT DISTINCT Currency, LENGTH(Currency)
FROM bank;

SELECT DISTINCT PaymentMethod, LENGTH(PaymentMethod)
FROM bank;

-- END - Bank Table --

-- For Customer Table
describe bank;
describe customer;

-- FirstName & LastName
SELECT 
	DISTINCT LastName
FROM customer
WHERE LastName LIKE '% %';


SELECT 
	LENGTH(Phone)
FROM customer
WHERE LENGTH(Phone) > 14;

SELECT 
	Email
FROM customer
WHERE Email LIKE '% %';

-- City -- Country
SELECT
	DISTINCT Country
FROM customer;

-- Dropping City column as its not match with the country
ALTER table customer 
DROP column City;

-- END - Customer Table --

-- EDA

-- Most PaymentMethod used is Debit Card  with the usage percentage of 34.37%
WITH t_count AS (
	SELECT 
		PaymentMethod, 
		COUNT(TransactionID) as transact_count
	FROM bank
	GROUP BY PaymentMethod
)
SELECT
	PaymentMethod,
    transact_count,
    CONCAT(ROUND(transact_count/total_count * 100 , 2), '%') as UsagePercentage
FROM (
	SELECT
		PaymentMethod,
		transact_count,
		SUM(transact_count) OVER() as total_count
FROM t_count
) t
ORDER BY UsagePercentage DESC;

-- Customer Count 2000
SELECT  
	COUNT(CustomerID) as customer_count
FROM customer;

-- Countries with the most customers - USA
-- Top 3: USA, UK, & France
WITH u_counts AS (
	SELECT 
		Country, 
		COUNT(CustomerID) as UserCount
	FROM customer
	GROUP BY Country
	ORDER BY UserCount DESC
)
SELECT
	Country,
    UserCount,
    SUM(UserCount) OVER(ORDER BY UserCount DESC) as RunningTotals
FROM u_counts;
;


-- The number of new customers reached its minimum in 2022, then spiked upward in 2023 
WITH j_counts AS (
	SELECT 
		YEAR(JoinDate) as `Year`, 
		COUNT(CustomerID) as Join_Count
	FROM customer
	GROUP BY YEAR(JoinDate)
	ORDER BY 1
)
SELECT
	`Year`,
    Join_Count,
    SUM(Join_Count) OVER(ORDER BY Join_Count DESC) as RunningTotals
FROM j_counts;


-- New Users MoM % Growth percentage
WITH monthly AS (
	SELECT 
		DATE_FORMAT(JoinDate, '%Y-%m') as `Month`, 
        COUNT(CustomerID) as JoinCount
	FROM customer
	GROUP BY `Month`
),
p_counts AS (
	SELECT 
		`Month`, 
		JoinCount,
		LAG(JoinCount) OVER(ORDER BY `Month`) as PreviousCount
	FROM monthly
	ORDER by `Month` ASC
)
SELECT
	`Month`,
    JoinCount,
    PreviousCount,
    CONCAT(ROUND(JoinCount/NULLIF(PreviousCount, 0) * 100, 2), '%') as GrowthPercentage
FROM p_counts;


-- Determining the Average Transaction Status Rate by PaymentMethod
-- Credit Card is the most used type of PaymentMethod with 34.74 completion rate and highest failed rate of 33.20
SELECT PaymentMethod,
    CONCAT(ROUND(AVG(CASE WHEN Status = 'Completed' THEN 1 ELSE 0 END)*100, 2), '%') AS completed_rate,
    CONCAT(ROUND(AVG(CASE WHEN Status = 'Pending'   THEN 1 ELSE 0 END)*100, 2), '%') AS pending_rate,
    CONCAT(ROUND(AVG(CASE WHEN Status = 'Failed'    THEN 1 ELSE 0 END)*100, 2), '%') AS failed_rate
FROM bank
GROUP BY PaymentMethod
ORDER BY failed_rate DESC;


-- Daily Transactions Growth Percentage
WITH transacts AS (
SELECT  
	YEAR(TransactionDate) as `Year`, 
    DATE(TransactionDate) as transact_Date,
	COUNT(TransactionID) as transact_count
FROM bank
GROUP BY `Year`, transact_Date
)
SELECT
	`Year`,
    transact_Date,
    transact_count,
    PrevTransact,
    CONCAT(ROUND(transact_count/NULLIF(PrevTransact, 0) * 100 , 2), '%') as GrowthPercent
FROM (
	SELECT
		`Year`,
		transact_Date,
		transact_count,
		LAG(transact_count) OVER(ORDER BY `Year`) as PrevTransact
	FROM transacts
) t;

-- Monthly Transactions Growth Percentage
WITH monthly AS (
	SELECT
		DATE_FORMAT(TransactionDate, '%Y-%m') as Monthly,
		COUNT(TransactionID) as transact_count
	FROM bank
	GROUP BY Monthly
),
g_percent AS (
	SELECT 
		Monthly, 
		transact_count,
		LAG(transact_count) OVER(ORDER BY Monthly ASC) as PreviousTransaction
	FROM monthly
	ORDER BY Monthly ASC
)
SELECT
	Monthly,
    transact_count,
    PreviousTransaction,
    CONCAT(ROUND(transact_count/NULLIF(PreviousTransaction,0) * 100, 2), '%') as GrowthPercent
FROM g_percent;

-- Analyze transaction performance per Country
-- Having the UK have the highest Completion Rate and France have the lowest completion rate
SELECT 
	c2.Country,
    CONCAT(ROUND(AVG(b1.`Status` = 'Completed')*100, 1), "%")  AS completed_rate,
    CONCAT(ROUND(AVG(b1.`Status` = 'Pending')*100, 1), "%")   AS pending_rate,
    CONCAT(ROUND(AVG(b1.`Status` = 'Failed')*100, 1), "%")  AS failed_rate
FROM bank as b1
JOIN customer as c2
ON b1.CustomerID = c2.CustomerID
GROUP BY c2.Country
ORDER BY 1 ASC;

-- Analyze transaction performance per currency (completion, pending, and failure rates)
SELECT 
	Currency,
    CONCAT(ROUND(AVG(`Status` = 'Completed')*100, 2), "%") AS completed_rate,
    CONCAT(ROUND(AVG(`Status` = 'Pending')*100, 2), "%")   AS pending_rate,
    CONCAT(ROUND(AVG(`Status` = 'Failed')*100, 2), "%")  AS failed_rate
FROM bank
GROUP BY Currency
ORDER BY 2 DESC;











