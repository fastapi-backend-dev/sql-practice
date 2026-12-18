-- Challenge 1
-- Write a query that returns the list of movies including
-- - film_id,
-- - title
-- - length,
-- - category,
-- - average length of movies in that category.
-- Order the results by film_id.
SELECT
	f.film_id,
	title,
	name,
	length,
	ROUND(AVG(length) OVER(PARTITION BY name), 2)
FROM
	film f
		JOIN
	film_category fa ON f.film_id = fa.film_id
		JOIN
	category c ON fa.category_id = c.category_id
ORDER BY 1;




-- Challenge 2
-- Write a query that returns all payment details including
-- - the number of payments that were made by this customer
--   and that amount
-- Order the results by payment_id.
SELECT
	*,
	COUNT(*) OVER(PARTITION BY customer_id, amount)
FROM
	payment
ORDER BY 1;