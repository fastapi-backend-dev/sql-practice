SELECT
	staff_id,
	SUM(amount)
FROM
	payment
GROUP BY staff_id;


SELECT
	TO_CHAR(payment_date, 'Month') AS month,
	SUM(amount)
FROM
	payment
GROUP BY month;


SELECT
	TO_CHAR(payment_date, 'Month') AS month,
	staff_id,
	SUM(amount)
FROM
	payment
GROUP BY month, staff_id;




SELECT
	NULL AS month,
	staff_id,
	SUM(amount)
FROM
	payment
GROUP BY staff_id
UNION
SELECT
	TO_CHAR(payment_date, 'Month') AS month,
	NULL AS staff_id,
	SUM(amount)
FROM
	payment
GROUP BY month
UNION
SELECT
	TO_CHAR(payment_date, 'Month') AS month,
	staff_id,
	SUM(amount)
FROM
	payment
GROUP BY month, staff_id
ORDER BY month;




-- GROUPING SETS
SELECT
	TO_CHAR(payment_date, 'Month') AS month,
	staff_id,
	SUM(amount)
FROM
	payment
GROUP BY
	GROUPING SETS(
		(staff_id),
		(month),
		(staff_id, month)
	)
ORDER BY 1, 2;
