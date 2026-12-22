-- Retrieve all payment info for customer name 'MELISSA KING'
SELECT
customer_id
FROM customer
WHERE first_name = 'MELISSA' AND last_name = 'KING';


SELECT
*
FROM payment
WHERE customer_id = 30
ORDER BY amount DESC;


SELECT
*
FROM payment
WHERE customer_id = 
(
	SELECT
	customer_id
	FROM customer
	WHERE first_name = 'MELISSA' AND last_name = 'KING'
)
ORDER BY amount DESC;



-- Retrieve all films (film_id, title) whose category is 'Horror'
SELECT * FROM category;

SELECT
film_id
FROM film_category fc
JOIN category c ON fc.category_id = c.category_id
WHERE name = 'Horror';


SELECT
film_id, title
FROM film
WHERE film_id IN
(
	SELECT
	film_id
	FROM film_category fc
	JOIN category c ON fc.category_id = c.category_id
	WHERE name = 'Horror'
)
ORDER BY film_id;
