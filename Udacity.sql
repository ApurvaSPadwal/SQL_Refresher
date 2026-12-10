--To be used always in all queries--

SELECT *
  FROM demo.orders;

--displaying specific columns from a table--
SELECT id, account_id, occurred_at
  FROM orders;

--Try using LIMIT yourself below by writing a query that displays all the data in the occurred_at, account_id, and channel columns of the web_events table, and limits the output to only the first 15 rows.--
SELECT account_id, occurred_at, channel
  FROM web_events
  LIMIT 15;

