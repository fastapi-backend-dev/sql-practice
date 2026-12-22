SELECT
	first_name,
	last_name,
	SUM(amount)
FROM
	customer
		NATURAL INNER JOIN
	payment
GROUP BY first_name, last_name
HAVING SUM(amount) > 130;



SELECT
	customer.*,
	address.*
FROM
	customer
		NATURAL INNER JOIN
	address;