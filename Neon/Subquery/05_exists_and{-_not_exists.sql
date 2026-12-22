SELECT
	EXISTS
	(
		SELECT
			1
		FROM
			payment
		WHERE
			amount = 0
	);




SELECT
	first_name,
	last_name
FROM
	customer c
WHERE
	EXISTS
		(
			SELECT
				1
			FROM
				payment p
			WHERE
				p.customer_id = c.customer_id AND p.amount > 11
		)
ORDER BY first_name, last_name;


SELECT customer_id, first_name, last_name FROM customer ORDER BY 2, 3;

SELECT customer_id, amount FROM payment WHERE customer_id = 591 AND amount > 11;


SELECT
	first_name,
	last_name
FROM
	customer c
WHERE
	NOT EXISTS
		(
			SELECT
				1
			FROM
				payment p
			WHERE
				p.customer_id = c.customer_id AND p.amount > 11
		)
ORDER BY first_name, last_name;




SELECT
	first_name,
	last_name
FROM
	customer
WHERE
	EXISTS
		(
			SELECT NULL
		)
ORDER BY first_name, last_name;