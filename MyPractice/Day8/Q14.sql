-- Bonus question 14:
-- Level: Extremely difficult
-- Topic: Correlated and uncorrelated subqueries (nested)
-- Task: Create a list with the top overall revenue of a film title (sum of amount per title) for each category (name).
-- Question: Which is the top-performing film in the animation category?
SELECT
title, name, SUM(amount) AS total_revenue
FROM payment p
LEFT JOIN rental r ON p.rental_id = r.rental_id
LEFT JOIN inventory i ON r.inventory_id = i.inventory_id
LEFT JOIN film f ON i.film_id = f.film_id
LEFT JOIN film_category fc ON f.film_id = fc.film_id
LEFT JOIN category c ON fc.category_id = c.category_id
WHERE name = 'Animation'
GROUP BY title, name
ORDER BY total_revenue DESC;



-- Video Solution
SELECT
title, name, SUM(amount) AS total_revenue
FROM payment p
LEFT JOIN rental r ON p.rental_id = r.rental_id
LEFT JOIN inventory i ON r.inventory_id = i.inventory_id
LEFT JOIN film f ON i.film_id = f.film_id
LEFT JOIN film_category fc ON f.film_id = fc.film_id
LEFT JOIN category c ON fc.category_id = c.category_id
GROUP BY name, title
HAVING SUM(amount) =
(
	SELECT
	MAX(total_revenue)
	FROM
	(
		SELECT
		title, name, SUM(amount) AS total_revenue
		FROM payment p
		LEFT JOIN rental r ON p.rental_id = r.rental_id
		LEFT JOIN inventory i ON r.inventory_id = i.inventory_id
		LEFT JOIN film f ON i.film_id = f.film_id
		LEFT JOIN film_category fc ON f.film_id = fc.film_id
		LEFT JOIN category c ON fc.category_id = c.category_id
		GROUP BY name, title
	) sub
	WHERE c.name = sub.name
);

-- Answer: DOGMA FAMILY with 178.70.