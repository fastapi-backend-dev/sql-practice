-- Challenge 1
-- Write a query that returns the revenue of the day and the revenue of the
-- previous day.
-- Afterwards calculate also the percentage growth compared to the previous
-- day.
SELECT
	SUM(amount),
	DATE(payment_date) AS day,
	LAG(SUM(amount)) OVER(ORDER BY DATE(payment_date)) AS prev_day_sales,
	SUM(amount) - LAG(SUM(amount)) OVER(ORDER BY DATE(payment_date)) AS difference,
	ROUND(((SUM(amount) - LAG(SUM(amount)) OVER(ORDER BY DATE(payment_date)))
	/LAG(SUM(amount)) OVER(ORDER BY DATE(payment_date))) * 100, 2)
	
FROM
	payment
GROUP BY DATE(payment_date);