-- Multiple Row Subquery
-- Returning multiple columns and multiple rows
SELECT *
FROM payment
WHERE (customer_id, amount) IN
(
	SELECT customer_id, MAX(amount)
	FROM payment
	GROUP BY customer_id
)
ORDER BY customer_id;


-- Returning single column and multiple rows
SELECT *
FROM customer
WHERE address_id NOT IN
(
	SELECT address_id
	FROM address
	WHERE district = 'Texas'
);