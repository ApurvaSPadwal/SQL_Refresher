--Basics
--Find number of events that occur for each day for each channel
SELECT channel,
DATE_TRUNC('day',occurred_at) AS event_days,
COUNT(*) AS no_of_events
FROM web_events
GROUP BY channel, event_days
ORDER BY event_days;
/*QUIZ
On which day-channel pair did the most events occur.
> January 1, 2017; direct
> December 21, 2017; direct
*/

-- Create a subquery that simply provides all the data from your first query
SELECT *
FROM
    (
    SELECT channel,
    DATE_TRUNC('day',occurred_at) AS event_days,
    COUNT(*) AS no_of_events
    FROM web_events
    GROUP BY channel, event_days
    ORDER BY event_days
    ) subquery;

--Find average number of events for each channel using this subquery
SELECT channel,
AVG(no_of_events) AS events_avg
FROM
    (
    SELECT channel,
    DATE_TRUNC('day',occurred_at) AS event_days,
    COUNT(*) AS no_of_events
    FROM web_events
    GROUP BY channel, event_days
    ) subquery
GROUP BY channel
ORDER BY events_avg DESC;

--Use DATE_TRUC to pull month level information of the first order ever placed in the orders table. Now use the resulf of this query to find only the orders that took place in this month and yearas the first order, and then pull the average for each type of paper qty in this month and year along with total amount spent for all orders in this month and year. 
SELECT DATE_TRUNC('month', occurred_at) initial_month,
       AVG(standard_qty) stan_avg, 
       AVG(poster_qty) post_avg, 
       AVG(gloss_qty) gloss_avg,
       SUM(total_amt_usd) total_amt
FROM orders 
WHERE DATE_TRUNC('month', occurred_at) = 
      (
    SELECT MIN(DATE_TRUNC('month', occurred_at))
    FROM orders
    )
GROUP BY initial_month;

--Provide the name of the sales_rep in each region with the largest amount of total_amt_usd sales.
SELECT ts.sales_rep, ls.region, ls.largest_sales
FROM
	(
	SELECT region, MAX(total_sales) largest_sales
	FROM
		(
		SELECT sr.name sales_rep, r.name region, SUM(o.total_amt_usd) total_sales
		FROM orders o
		JOIN accounts a
		ON o.account_id = a.id
		JOIN sales_reps sr
		ON a.sales_rep_id = sr.id
		JOIN region r
		ON sr.region_id = r.id
		GROUP BY 1, 2
		ORDER BY 3 DESC
		) tr
	GROUP BY 1
	) ls
JOIN
(
	SELECT sr.name sales_rep, r.name region, SUM(o.total_amt_usd) total_sales
	FROM orders o
	JOIN accounts a
	ON o.account_id = a.id
	JOIN sales_reps sr
	ON a.sales_rep_id = sr.id
	JOIN region r
	ON sr.region_id = r.id
	GROUP BY 1, 2
	ORDER BY 3 DESC
	) ts
ON ls.region = ts.region AND ls.largest_sales = ts.total_sales;

--For the region with the largest (sum) of sales total_amt_usd, how many total (count) orders were placed?
--We can find region with largest sales with this query:
	SELECT r.name region, SUM(o.total_amt_usd) total_sales
	FROM orders o
	JOIN accounts a
	ON o.account_id = a.id
	JOIN sales_reps sr
	ON a.sales_rep_id = sr.id
	JOIN region r
	ON sr.region_id = r.id
	GROUP BY 1
	ORDER BY 2 DESC
	LIMIT 1;
--Now to find total orders for this top region (Northeast)
SELECT t1.region, COUNT(*) total_orders
FROM
	(
	SELECT r.name region, o.id
	FROM orders o
	JOIN accounts a
	ON o.account_id = a.id
	JOIN sales_reps sr
	ON a.sales_rep_id = sr.id
	JOIN region r
	ON sr.region_id = r.id
	) t1
WHERE t1.region = 'Northeast'
GROUP BY 1;

--How many accounts had more total purchases than the account name which has bought the most standard_qty paper throughout their lifetime as a customer?
--First, we'll find the account name which has bought the most standard_qty paper throughout their lifetime as a customer
SELECT a.name, SUM(o.standard_qty), SUM(o.total) total_purchase
FROM accounts a
JOIN orders o
ON a.id = o.account_id
GROUP BY 1
ORDER BY 2 DESC
LIMIT 1;
--This gave us Account "Core-Mark Holding" with total_purchase
--Now to find accounts with more purchases than this "Core-Mark Holding" account, let's find purchases made by "Core-Mark Holding"
SELECT COUNT(*) accounts
FROM
	(
	SELECT a.name
	FROM accounts a
	JOIN orders o
	ON a.id = o.account_id
	GROUP BY 1
	HAVING SUM(o.total) >
		(
		SELECT a.name, SUM(o.standard_qty), SUM(o.total) total_purchase
		FROM accounts a
		JOIN orders o
		ON a.id = o.account_id
		GROUP BY 1
		ORDER BY 2 DESC
		LIMIT 1
		)
	)
;

--For the customer that spent the most (in total over their lifetime as a customer) total_amt_usd, how many web_events did they have for each channel?
--Let's find the customer that soent most total_amt_usd
SELECT a.name, SUM(total_amt_usd)
FROM accounts a
JOIN orders o
ON a.id = o.account_id
GROUP BY 1
ORDER BY 2 DESC
LIMIT 1;
--Now, how many web_events did "EOG Resources" have for each channel

SELECT a.name, w.channel, COUNT(*) web_events
FROM web_events w
JOIN accounts a
ON a.id = w.account_id
WHERE a.name = 
	(
	SELECT account
	FROM
		(
			SELECT a.name account, SUM(total_amt_usd)
			FROM accounts a
			JOIN orders o
			ON a.id = o.account_id
			GROUP BY 1
			ORDER BY 2 DESC
			LIMIT 1
			)
	)
GROUP BY 1, 2;

--What is the lifetime average amount spent in terms of total_amt_usd for the top 10 total spending accounts?
SELECT AVG(total_spend) lifetime_average
FROM
	(
	SELECT a.name, SUM(o.total_amt_usd) total_spend
	FROM accounts a
	JOIN orders o
	ON a.id = o.account_id
	GROUP BY 1
	ORDER BY 2 DESC
	LIMIT 10
	);

--What is the lifetime average amount spent in terms of total_amt_usd, including only the companies that spent more per order, on average, than the average of all orders.
SELECT AVG(company_spend) lifetime_average
FROM
	(
	SELECT a.name company, SUM(o.total_amt_usd) company_spend
	FROM orders o
	JOIN accounts a
	ON a.id = o.account_id
	GROUP BY 1
	HAVING AVG(o.total_amt_usd) >
		(
		SELECT AVG(total_amt_usd) avg_all
		FROM orders o
		JOIN accounts a
		ON a.id = o.account_id
		)
	);

--WITH Statements (Used with Common Table Expression or CTEs)
--Find the average number of events for each channel per day.
WITH events_per_day AS
(
SELECT channel, DATE_TRUNC('day', occurred_at) per_day, COUNT(*) events
FROM web_events
GROUP BY 1, 2
ORDER BY 2
)

SELECT channel, AVG(events)
FROM events_per_day
GROUP BY 1;


















