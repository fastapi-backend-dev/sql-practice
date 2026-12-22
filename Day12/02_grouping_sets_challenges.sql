-- Challenge 1A
-- Write a query that return the sum of the amount for each customer (first name
-- and last name) and each staff_id. Also add the overall revenue per customer.
SELECT
	first_name,
	last_name,
	staff_id,
	SUM(amount)
FROM
	customer c
		LEFT JOIN
	payment p ON c.customer_id = p.customer_id
GROUP BY
	GROUPING SETS(
		(first_name, last_name),
		(staff_id),
		(first_name, last_name, staff_id)
	)
ORDER BY 1, 2, 3;


-- Challenge 1B
-- Write a query that calculates now the share of revenue each staff_id makes per
-- customer. The result should look like this:
SELECT
	first_name, last_name, staff_id, total_amount,
	ROUND((total_amount / highest_payment) * 100, 2) AS percentage
FROM
(
	SELECT
		first_name,
		last_name,
		staff_id,
		SUM(amount) AS total_amount,
		FIRST_VALUE(SUM(amount)) OVER(PARTITION BY first_name, last_name ORDER BY SUM(amount) DESC) AS highest_payment
	FROM
		customer c
			LEFT JOIN
		payment p ON c.customer_id = p.customer_id
	GROUP BY
		GROUPING SETS(
			(first_name, last_name),
			(staff_id),
			(first_name, last_name, staff_id)
		)
	ORDER BY 1, 2, 3
);
