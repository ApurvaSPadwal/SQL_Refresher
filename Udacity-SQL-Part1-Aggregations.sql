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

--When was the earliest order ever placed? You only need to return the date.
SELECT MIN(occurred_at) AS earliest_order
FROM orders;

--Try performing the same query as in question 1 without using an aggregation function.
SELECT occurred_at AS earliest_order
FROM orders
ORDER BY occurred_at
LIMIT 1;

--When did the most recent (latest) web_event occur?
SELECT MAX(occurred_at) AS latest_event
FROM web_events;

--Try to perform the result of the previous query without using an aggregation function.
SELECT occurred_at AS latest_event
FROM web_events
ORDER BY occurred_at DESC
LIMIT 1;

--Find the mean (AVERAGE) amount spent per order on each paper type, as well as the mean amount of each paper type purchased per order. Your final answer should have 6 values - one for each paper type for the average number of sales, as well as the average amount.
SELECT AVG(standard_qty) avg_standard,
       AVG(gloss_qty) avg_gloss,
       AVG(poster_qty) avg_poster,
       AVG(standard_amt_usd) avg_standard_usd,
       AVG(gloss_amt_usd) avg_gloss_usd,
       AVG(poster_amt_usd) avg_poster_usd,
FROM orders;

--Which account (by name) placed the earliest order? Your solution should have the account name and the date of the order.
SELECT a.name, o.occurred_at
FROM accounts a
JOIN orders o
ON a.id = o.account_id
ORDER BY o.occurred_at
LIMIT 1;

OR

SELECT a.name,
MIN(o.occurred_at)
FROM accounts a
JOIN orders o
ON a.id = o.account_id
GROUP BY a.name
ORDER BY MIN(o.occurred_at)
LIMIT 1;

--Find the total sales in usd for each account. You should include two columns - the total sales for each company's orders in usd and the company name.
SELECT a.name, SUM(o.total_amt_usd) total_sales
FROM accounts a
JOIN orders o
ON a.id = o.account_id
GROUP BY a.name;

--Via what channel did the most recent (latest) web_event occur, which account was associated with this web_event? Your query should return only three values - the date, channel, and account name.
SELECT w.occurred_at, w.channel, a.name
FROM accounts a
JOIN web_events w
ON a.id = w.account_id
ORDER BY w.occurred_at DESC
LIMIT 1;

--Find the total number of times each type of channel from the web_events was used. Your final table should have two columns - the channel and the number of times the channel was used.
SELECT channel, COUNT(*) channel_used
FROM web_events
GROUP BY channel;

--Who was the primary contact associated with the earliest web_event?
SELECT a.primary_poc
FROM accounts a
JOIN web_events w
ON a.id = w.account_id
ORDER BY w.occurred_at
LIMIT 1;

--What was the smallest order placed by each account in terms of total usd. Provide only two columns - the account name and the total usd. Order from smallest dollar amounts to largest.
SELECT a.name, MIN(o.total_amt_usd) smallest_order
FROM accounts a
JOIN orders o
ON a.id = o.account_id
GROUP BY a.name
ORDER BY smallest_order;

--Find the number of sales reps in each region. Your final table should have two columns - the region and the number of sales_reps. Order from fewest reps to most reps.
SELECT r.name, COUNT(s.name)
FROM region r
JOIN Sales_reps s
ON r.id = s.region_id
GROUP BY r.name
ORDER BY COUNT(s.name);

--For each account, determine the average amount of each type of paper they purchased across their orders. Your result should have four columns - one for the account name and one for the average quantity purchased for each of the paper types for each account.
SELECT a.name, AVG(standard_qty) standard_avg_qty,AVG(poster_qty) poster_avg_qty,AVG(gloss_qty) gloss_avg_qty
FROM accounts a
JOIN orders o
ON a.id = o.account_id
GROUP BY a.name;

--For each account, determine the average amount spent per order on each paper type. Your result should have four columns - one for the account name and one for the average amount spent on each paper type.
SELECT a.name, AVG(standard_amt_usd) standard_avg_spend, AVG(gloss_amt_usd) gloss_avg_spend, AVG(poster_amt_usd) poster_avg_spend
FROM accounts a
JOIN orders o
ON a.id = o.account_id
GROUP BY a.name;

--Determine the number of times a particular channel was used in the web_events table for each sales rep. Your final table should have three columns - the name of the sales rep, the channel, and the number of occurrences. Order your table with the highest number of occurrences first.
SELECT s.name sales_rep, w.channel, COUNT(*) occurrences
FROM accounts a
JOIN sales_reps s
ON s.id = a.sales_rep_id
JOIN web_events w
ON a.id = w.account_id
GROUP BY sales_rep, w.channel
ORDER BY occurrences DESC;

--Determine the number of times a particular channel was used in the web_events table for each region. Your final table should have three columns - the region name, the channel, and the number of occurrences. Order your table with the highest number of occurrences first.
SELECT r.name region, w.channel, COUNT(*) occurrences
FROM web_events w
JOIN accounts a
ON a.id = w.account_id
JOIN sales_Reps s
ON a.sales_rep_id = s.id
JOIN region r
ON r.id = s.region_id
GROUP BY region, w.channel
ORDER BY occurrences DESC;

--Use DISTINCT to test if there are any accounts associated with more than one region.
SELECT account, COUNT(*) count
FROM
       (
       SELECT DISTINCT a.name account, r.name region
       FROM accounts a
       JOIN sales_reps s
       ON a.sales_rep_id = s.id
       JOIN region r
       ON s.region_id = r.id
       ORDER BY account
       )
GROUP BY account
ORDER BY count DESC;

--Have any sales reps worked on more than one account?
SELECT DISTINCT s.name sales_rep, a.name account
FROM sales_reps s
JOIN accounts a
ON a.sales_rep_id = s.id
ORDER BY sales_rep;
