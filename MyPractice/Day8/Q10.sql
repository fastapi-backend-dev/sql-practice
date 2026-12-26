-- Question 10:
-- Level: Difficult to very difficult
-- Topic: EXTRACT + Uncorrelated subquery
-- Task: Create a query that shows average daily revenue of all Sundays.
-- Question: What is the daily average revenue of all Sundays?
-- SELECT
-- ROUND(AVG(daily_sunday_revenue), 2) AS avg_daily_sunday_revenue
-- FROM
-- (
-- 	SELECT
-- 	DATE(payment_date) AS pay_day, SUM(amount) AS daily_sunday_revenue
-- 	FROM payment
-- 	WHERE EXTRACT(DOW FROM payment_date) = 0
-- 	GROUP BY pay_day
-- );

-- Updated Solution
SELECT
ROUND(AVG(daily_sunday_revenue), 2) AS avg_daily_sunday_revenue
FROM
(
	SELECT
	DATE(payment_date) AS pay_day, EXTRACT(DOW FROM payment_date) AS day_of_week, SUM(amount) AS daily_sunday_revenue
	FROM payment
	WHERE EXTRACT(DOW FROM payment_date) = 0
	GROUP BY pay_day, day_of_week
);

-- Answer: 1410.65 (Updated  Correct  Result: 1817.04)