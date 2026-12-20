--How many of the sales reps have more than 5 accounts that they manage?
SELECT COUNT(*)
FROM
(
  SELECT s.name sales_rep, COUNT(*) accounts
  FROM accounts a
  JOIN sales_reps s
  ON a.sales_rep_id = s.id
  GROUP BY sales_rep
  HAVING COUNT(a.name) > 5
);

--How many accounts have more than 20 orders?
SELECT COUNT(*)
FROM
(
  SELECT a.name accounts, COUNT(o.id) orders
  FROM accounts a
  JOIN orders o
  ON a.id = o.account_id
  GROUP BY accounts
  HAVING COUNT(o.id) > 20
);

--Which account has the most orders?
SELECT a.name accounts, COUNT(o.id) orders
FROM accounts a
JOIN orders o
ON a.id = o.account_id
GROUP BY accounts
ORDER BY orders DESC
LIMIT 1;

--Which accounts spent more than 30,000 usd total across all orders?
SELECT a.name accounts, SUM(o.total_amt_usd) total_sales
FROM accounts a
JOIN orders o
ON a.id = o.account_id
GROUP BY a.name
HAVING SUM(o.total_amt_usd) > 30000;

--Which accounts spent less than 1,000 usd total across all orders?
SELECT a.name accounts, SUM(o.total_amt_usd) total_sales
FROM accounts a
JOIN orders o
ON a.id = o.account_id
GROUP BY a.name
HAVING SUM(o.total_amt_usd) < 1000;

--Which account has spent the most with us?
SELECT a.name account, SUM(o.total_amt_usd) total_sales
FROM accounts a
JOIN orders o
ON a.id = o.account_id
GROUP BY a.name
ORDER BY total_sales DESC
LIMIT 1;

--Which account has spent the least with us?
SELECT a.name account, SUM(o.total_amt_usd) total_sales
FROM accounts a
JOIN orders o
ON a.id = o.account_id
GROUP BY a.name
ORDER BY total_sales
LIMIT 1;

--Which accounts used facebook as a channel to contact customers more than 6 times?
SELECT a.name account, w.channel, COUNT(*) contacted
FROM accounts a
JOIN web_events w
ON a.id = w.account_id
WHERE w.channel = 'facebook'
GROUP BY account, w.channel
HAVING COUNT(w.account_id) > 6;

OR

SELECT a.name account, w.channel, COUNT(*) contacted
FROM accounts a
JOIN web_events w
ON a.id = w.account_id
GROUP BY account, w.channel
HAVING COUNT(w.account_id) > 6 AND w.channel = 'facebook';

--Which account used facebook most as a channel?
SELECT a.name account, w.channel, COUNT(w.account_id) contacted
FROM accounts a
JOIN web_events w
ON a.id = w.account_id
WHERE w.channel = 'facebook'
GROUP BY account, w.channel
ORDER BY contacted DESC
LIMIT 1;

--Which channel was most frequently used by most accounts?
SELECT a.name, w.channel, COUNT(*)
FROM web_events w
JOIN accounts a
ON a.id = w.account_id
GROUP BY w.channel, a.name
ORDER BY COUNT(a.id) DESC
LIMIT 15;

--Find the sales in terms of total dollars for all orders in each year, ordered from greatest to least. Do you notice any trends in the yearly sales totals?
SELECT SUM(total_amt_usd), DATE_PART ('year', occurred_at)
FROM orders
GROUP BY DATE_PART ('year', occurred_at)
ORDER BY SUM(total_amt_usd) DESC;

--Do you notice any trends in the yearly sales totals? Are all months evenly represented by the dataset?
SELECT DATE_TRUNC('month', occurred_at)
FROM orders
GROUP BY DATE_TRUNC('month', occurred_at)
ORDER BY DATE_TRUNC('month', occurred_at);
--If we query like this, we see that 2013 and 2017 only has 1 month of orders, so the years aren't evenly distributed.

--Which month did Parch & Posey have the greatest sales in terms of total dollars? Are all months evenly represented by the dataset?
SELECT DATE_PART('month', occurred_at), sum(total_amt_usd)
FROM orders
GROUP BY DATE_PART('month', occurred_at)
ORDER BY sum(total_amt_usd) DESC;
--To be fair, we should add WHERE clause and choose dates from 2014 to 2016.
--As 2013 & 2017 only has 1 month data and that means those years aren't evenly distributed.

--Which year did Parch & Posey have the greatest sales in terms of total number of orders? Are all years evenly represented by the dataset?
SELECT DATE_PART('year', occurred_at), COUNT(*)
FROM orders
GROUP BY DATE_PART('year', occurred_at)
ORDER BY sum(total_amt_usd) DESC;

--Which month did Parch & Posey have the greatest sales in terms of total number of orders? Are all months evenly represented by the dataset?
SELECT DATE_PART('month', occurred_at), COUNT(*)
FROM orders
GROUP BY DATE_PART('month', occurred_at)
ORDER BY sum(total_amt_usd) DESC;
--To be fair, we should add WHERE clause and choose dates from 2014 to 2016.
--As 2013 & 2017 only has 1 month data and that means those years aren't evenly distributed.

--In which month of which year did Walmart spend the most on gloss paper in terms of dollars?
SELECT DATE_TRUNC('month', o.occurred_at), sum(o.gloss_amt_usd) BY_WALMART
FROM orders o
JOIN accounts a
ON a.id = o.account_id
WHERE a.name = 'Walmart'
GROUP BY DATE_TRUNC('month', o.occurred_at)
ORDER BY sum(o.gloss_amt_usd) DESC
LIMIT 1;

--Write a query to display for each order, the account ID, total amount of the order, and the level of the order - ‘Large’ or ’Small’ - depending on if the order is $3000 or more, or smaller than $3000.
SELECT account_id, total_amt_usd,
       CASE WHEN total_amt_usd > 3000 THEN 'Large'
            ELSE 'Small' END AS level_of_order
FROM orders
GROUP BY account_id;

--Write a query to display the number of orders in each of three categories, based on the total number of items in each order. The three categories are: 'At Least 2000', 'Between 1000 and 2000' and 'Less than 1000'.
SELECT COUNT(*), 
       CASE WHEN total >= 2000 THEN 'At Least 2000'
            WHEN total >= 1000 AND total < 2000 THEN 'Between 1000 and 2000'
            ELSE 'Less than 1000' END AS category
FROM orders
GROUP BY category;

--We would like to understand 3 different levels of customers based on the amount associated with their purchases. The top level includes anyone with a Lifetime Value (total sales of all orders) greater than 200,000 usd. The second level is between 200,000 and 100,000 usd. The lowest level is anyone under 100,000 usd. Provide a table that includes the level associated with each account. You should provide the account name, the total sales of all orders for the customer, and the level. Order with the top spending customers listed first.
SELECT a.name, SUM(o.total_amt_usd),
       CASE WHEN SUM(o.total_amt_usd) > 200000 THEN 'LV greater than 200,000 usd'
            WHEN SUM(o.total_amt_usd) > 100000 AND SUM(o.total_amt_usd) < 200000 THEN 'LV between 200,000 and 100,000 usd'
            ELSE 'LV under 100,000 usd' END AS lifetime_value
FROM accounts a
JOIN orders o
ON a.id = o.account_id
GROUP BY a.name
ORDER BY SUM(o.total_amt_usd);

--We would now like to perform a similar calculation to the first, but we want to obtain the total amount spent by customers only in 2016 and 2017. Keep the same levels as in the previous question. Order with the top spending customers listed first.
SELECT a.name, SUM(o.total_amt_usd),
       CASE WHEN SUM(o.total_amt_usd) > 200000 THEN 'LV greater than 200000'
            WHEN SUM(o.total_amt_usd) >= 100000 AND SUM(o.total_amt_usd) <= 200000 THEN 'LV between 100000 and 200000'
            ELSE 'LV less than 100000' END AS lifetime_value
FROM accounts a
JOIN orders o
ON a.id = o.account_id
WHERE DATE_PART('year', o.occurred_at) = 2016 OR DATE_PART('year', o.occurred_at) = 2017
GROUP BY a.name
ORDER BY SUM(o.total_amt_usd) DESC;

OR

SELECT a.name, SUM(o.total_amt_usd),
       CASE WHEN SUM(o.total_amt_usd) > 200000 THEN 'LV greater than 200000'
            WHEN SUM(o.total_amt_usd) >= 100000 AND SUM(o.total_amt_usd) <= 200000 THEN 'LV between 100000 and 200000'
            ELSE 'LV less than 100000' END AS lifetime_value
FROM accounts a
JOIN orders o
ON a.id = o.account_id
WHERE o.occurred_at > '2015-12-31'
GROUP BY a.name
ORDER BY SUM(o.total_amt_usd) DESC;

--We would like to identify top performing sales reps, which are sales reps associated with more than 200 orders. Create a table with the sales rep name, the total number of orders, and a column with top or not depending on if they have more than 200 orders. Place the top sales people first in your final table.
SELECT s.name, COUNT(*),
       CASE WHEN COUNT(*) > 200 THEN 'top'
       ELSE 'not top' END AS top_performing
FROM sales_reps s
JOIN accounts a
ON a.sales_rep_id = s.id
JOIN orders o
ON a.id = o.account_id
GROUP BY s.name
ORDER BY COUNT(*) DESC;

--The previous didn't account for the middle, nor the dollar amount associated with the sales. Management decides they want to see these characteristics represented as well. We would like to identify top performing sales reps, which are sales reps associated with more than 200 orders or more than 750000 in total sales. The middle group has any rep with more than 150 orders or 500000 in sales. Create a table with the sales rep name, the total number of orders, total sales across all orders, and a column with top, middle, or low depending on this criteria. Place the top sales people based on dollar amount of sales first in your final table. You might see a few upset sales people by this criteria!
SELECT s.name, COUNT(*) total_orders, SUM(total_amt_usd) total_sales,
       CASE WHEN COUNT(*) > 200 OR SUM(total_amt_usd) > 750000 THEN 'top'
       WHEN COUNT(*) > 150 AND COUNT(*) < 200 OR SUM(total_amt_usd) > 50000 AND SUM(total_amt_usd) < 750000 THEN 'middle'
       ELSE 'low' END AS performance
FROM sales_reps s
JOIN accounts a
ON a.sales_rep_id = s.id
JOIN orders o
ON a.id = o.account_id
GROUP BY s.name
ORDER BY SUM(total_amt_usd) DESC;
