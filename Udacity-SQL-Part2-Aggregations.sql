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
