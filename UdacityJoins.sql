--Basic INNER JOIN queries
--All columns from all tables in the JOIN.
SELECT *
  FROM orders
  JOIN accounts
    ON orders.account_id = accounts.id;

--All columns only from one table in the JOIN
SELECT orders.*
FROM orders
JOIN accounts
  ON orders.account_id = accounts.id;

--Specific columns from both tables in the JOIN
SELECT orders.name, orders.occurred_at, accounts.id, accounts.name
FROM orders
JOIN accounts
  ON orders.account_id = accounts.id;

--All the data from the orders table, and all the data from the accounts table.
SELECT orders.*, accounts.*
  FROM orders
  JOIN accounts
    ON orders.account_id = accounts.id;

--Try pulling standard_qty, gloss_qty, and poster_qty from the orders table, and the website and the primary_poc from the accounts table.
SELECT orders.standard_qty, orders.gloss_qty, orders.poster_qty,
accounts.website, accounts.primary_poc
FROM orders
JOIN accounts
ON orders.account_id = accounts.id;

--
