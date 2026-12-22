-- ROLLUP
SELECT
	'Q' || TO_CHAR(payment_date, 'Q') AS quarter,
	EXTRACT(MONTH from payment_date) AS month,
	DATE(payment_date) AS date,
	SUM(amount)
FROM
	payment
GROUP BY
	ROLLUP(
		quarter,
		month,
		date
	)
ORDER BY 1, 2, 3;