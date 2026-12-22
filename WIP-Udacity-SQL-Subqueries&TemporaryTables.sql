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


--For the region with the largest (sum) of sales total_amt_usd, how many total (count) orders were placed?


--How many accounts had more total purchases than the account name which has bought the most standard_qty paper throughout their lifetime as a customer?


--For the customer that spent the most (in total over their lifetime as a customer) total_amt_usd, how many web_events did they have for each channel?


--What is the lifetime average amount spent in terms of total_amt_usd for the top 10 total spending accounts?


--What is the lifetime average amount spent in terms of total_amt_usd, including only the companies that spent more per order, on average, than the average of all orders.
