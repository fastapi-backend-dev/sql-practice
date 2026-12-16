-- Question 1:
-- Level: Simple
-- Topic: DISTINCT
-- Task: Create a list of all the different (distinct) replacement costs of the films.
-- Question: What's the lowest replacement cost?
-- Answer: 9.99
SELECT DISTINCT replacement_cost
FROM film
ORDER BY replacement_cost



-- Question 2:
-- Level: Moderate
-- Topic: CASE + GROUP BY
-- Task: Write a query that gives an overview of how many films have replacements costs in the following cost ranges
-- low: 9.99 - 19.99
-- medium: 20.00 - 24.99
-- high: 25.00 - 29.99
-- Question: How many films have a replacement cost in the "low" group?
-- Answer: 514
SELECT
	CASE
		WHEN replacement_cost <= 19.99 THEN 'low'
		WHEN replacement_cost <= 24.99 THEN 'medium'
		ELSE 'high'
	END AS replacement_cost_caategory,
	COUNT(*)
FROM
	film
GROUP BY replacement_cost_caategory;



-- Question 3:
-- Level: Moderate
-- Topic: JOIN
-- Task: Create a list of the film titles including their title, length, and category name ordered descendingly by length.
--       Filter the results to only the movies in the category 'Drama' or 'Sports'.
-- Question: In which category is the longest film and how long is it?
-- Answer: Sports and 184
SELECT title, length, name
FROM film f
LEFT JOIN film_category fc ON f.film_id = fc.film_id
LEFT JOIN category c ON fc.category_id = c.category_id
WHERE name IN ('Drama', 'Sports')
ORDER BY length DESC;



-- Question 4:
-- Level: Moderate
-- Topic: JOIN & GROUP BY
-- Task: Create an overview of how many movies (titles) there are in each category (name).
-- Question: Which category (name) is the most common among the films?
-- Answer: Sports with 74 titles
SELECT name, COUNT(title)
FROM film f
LEFT JOIN film_category fc ON f.film_id = fc.film_id
LEFT JOIN category c ON fc.category_id = c.category_id
GROUP BY name
ORDER BY COUNT(title) DESC;




-- Question 5:
-- Level: Moderate
-- Topic: JOIN & GROUP BY
-- Task: Create an overview of the actors' first and last names and in how many movies they appear in.
-- Question: Which actor is part of most movies??
-- Answer: Susan Davis with 54 movies
SELECT first_name, last_name, COUNT(title)
FROM film f
LEFT JOIN film_actor fa ON f.film_id = fa.film_id
LEFT JOIN actor a ON fa.actor_id = a.actor_id
GROUP BY first_name, last_name
ORDER BY COUNT(title) DESC;


-- Question 6:
-- Level: Moderate
-- Topic: LEFT JOIN & FILTERING
-- Task: Create an overview of the addresses that are not associated to any customer.
-- Question: How many addresses are that?
-- Answer: 4
SELECT a.*, first_name, last_name
FROM address a
LEFT JOIN customer c ON a.address_id = c.address_id
WHERE c.customer_id IS NULL;



-- Question 7:
-- Level: Moderate
-- Topic: JOIN & GROUP BY
-- Task: Create the overview of the sales to determine the from which city (we are interested in the city in
--       which the customer lives, not where the store is) most sales occur.
-- Question: What city is that and how much is the amount?
-- Answer: Cape Coral with a total amount of 221.55
SELECT city, SUM(amount)
FROM payment p
JOIN customer cu ON p.customer_id = cu.customer_id
JOIN address a ON cu.address_id = a.address_id
JOIN city c ON a.city_id = c.city_id
GROUP BY city
ORDER BY 2 DESC;




-- Question 8:
-- Level: Moderate to difficult
-- Topic: JOIN & GROUP BY
-- Task: Create an overview of the revenue (sum of amount) grouped by a column in the format "country, city".
-- Question: Which country, city has the least sales?
-- Answer: United States, Tallahassee with a total amount of 50.85.
SELECT country || ', ' || city AS country_city, SUM(amount)
FROM payment p
JOIN customer cu ON p.customer_id = cu.customer_id
JOIN address a ON cu.address_id = a.address_id
JOIN city c ON a.city_id = c.city_id
JOIN country co ON c.country_id = co.country_id
GROUP BY country_city
ORDER BY 2;