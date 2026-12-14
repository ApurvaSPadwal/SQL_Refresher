-- NULLS i the data
-- find accounts in the data where there are no primary_poc's assigned
SELECT *
FROM accounts
WHERE primary_poc IS NULL;

--COUNT the Number of Rows in a Table
SELECT COUNT(*) AS order_count
from orders;

--Count number of rows in a column (as it does not consider NULL values)
SELECT COUNT(primary_poc) AS primary_poc_count
FROM accounts;

--SUM Function (Only works on Numerical data)
SELECT SUM(standard_qty) AS standard,
       SUM(poster_qty) AS poster
       SUM(gloss_qty) AS gloss
FROM orders;

--Find the total amount of poster_qty paper ordered in the orders table.
SELECT SUM(poster_amt_usd) AS total_poster_amt
FROM orders;

--Find the total amount of standard_qty paper ordered in the orders table.
SELECT SUM(standard_amt_usd) AS total_std_amt
FROM orders;

--Find the total dollar amount of sales using the total_amt_usd in the orders table.
SELECT SUM(total_amt_usd) AS total_std_amt
FROM orders;

--Find the total amount spent on standard_amt_usd and gloss_amt_usd paper for each order in the orders table. This should give a dollar amount for each order in the table.
SELECT standard_amt_usd + gloss_amt_usd AS total_standard_gloss_amt
FROM orders;

--Find the standard_amt_usd per unit of standard_qty paper. Your solution should use both an aggregation and a mathematical operator.
SELECT SUM(standard_amt_usd)/SUM(standard_qty) AS standard_unit_price
FROM orders;
