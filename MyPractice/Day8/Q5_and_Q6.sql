-- Question 5:
-- Level: Moderate
-- Topic: JOIN & GROUP BY
-- Task: Create an overview of the actors' first and last names and in how many movies they appear in.
-- Question: Which actor is part of most movies??
SELECT
first_name, last_name, COUNT(title) AS movies_list
FROM actor a
LEFT JOIN film_actor fa ON a.actor_id = fa.actor_id
LEFT JOIN film f ON fa.film_id = f.film_id
GROUP BY first_name, last_name
ORDER BY 3 DESC;

-- Answer: Susan Davis with 54 movies



-- Question 6:
-- Level: Moderate
-- Topic: LEFT JOIN & FILTERING
-- Task: Create an overview of the addresses that are not associated to any customer.
-- Question: How many addresses are that?
SELECT
a.*, first_name, last_name
FROM address a
LEFT JOIN customer c ON a.address_id = c.address_id
WHERE customer_id IS NULL;

-- Answer: 4

