--Basics
--Find number of events that occur for each day for each channel
SELECT channel,
DATE_TRUNC('day',occurred_at) AS event_days,
COUNT(*) AS no_of_events
FROM web_events
GROUP BY channel, event_days
ORDER BY event_days;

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

