-- Challeng 1
-- Select all of the films where the length is longer than the average of all films.
SELECT title, rating, length FROM film
WHERE length > (SELECT AVG(length) FROM film)
ORDER BY 3;


-- Challenge 2
-- Return all the films that are available in the inventory in store 2 more than 3 times.
SELECT film_id, title
FROM film
WHERE title IN
(
	SELECT title
	FROM film f
	LEFT JOIN inventory i ON f.film_id = i.film_id
	WHERE store_id = 2
	GROUP BY title
	HAVING COUNT(store_id) > 3
);

-- Alternative solution
SELECT film_id, title
FROM film
WHERE film_id IN
(
	SELECT film_id
	FROM  inventory
	WHERE store_id = 2
	GROUP BY film_id
	HAVING COUNT(store_id) > 3
);



-- Challenge 3
-- Return all customers' first names and last names that have made a payment
-- on '2020-01-25'.
SELECT first_name, last_name
FROM customer
WHERE customer_id IN
(
	SELECT customer_id
	FROM payment
	WHERE payment_date > '2020-01-25'
);




-- Challenge 4
-- Return all customers' first_names and email addresses that have spent a more than $30.
SELECT first_name, email
FROM customer
WHERE customer_id IN
(
	SELECT customer_id
	FROM payment
	GROUP BY customer_id
	HAVING SUM(amount) > 30
);



-- Chaallenge 5
-- Return all the customers' first and last names that are from California and
-- have spent more than 100 in total.
SELECT first_name, last_name
FROM customer c
JOIN address a ON c.address_id = a.address_id AND district = 'California'
WHERE customer_id IN
(
	SELECT customer_id
	FROM payment
	GROUP BY customer_id
	HAVING SUM(amount) > 100
);