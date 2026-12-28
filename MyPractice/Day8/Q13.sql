-- Question 13:
-- Level: Very difficult
-- Topic: Correlated query
-- Task: Create a list that shows all payments including the payment_id, amount, and the film category (name)
-- plus the total amount that was made in this category. Order the results ascendingly by the category (name)
-- and as second order criterion by the payment_id ascendingly.
-- Question: What is the total revenue of the category 'Action' and what is the lowest payment_id in that category 'Action'?
SELECT
payment_id, amount, name,
(
	SELECT SUM(amount)
	FROM payment p1
	LEFT JOIN rental r1 ON p1.rental_id = r1.rental_id
	LEFT JOIN inventory i1 ON r1.inventory_id = i1.inventory_id
	LEFT JOIN film f1 ON i1.film_id = f1.film_id
	LEFT JOIN film_category fc1 ON f1.film_id = fc1.film_id
	LEFT JOIN category c1 ON fc1.category_id = c1.category_id
	WHERE c1.name = c.name
)
FROM payment p
LEFT JOIN rental r ON p.rental_id = r.rental_id
LEFT JOIN inventory i ON r.inventory_id = i.inventory_id
LEFT JOIN film f ON i.film_id = f.film_id
LEFT JOIN film_category fc ON f.film_id = fc.film_id
LEFT JOIN category c ON fc.category_id = c.category_id
WHERE name = 'Action'
ORDER BY name, payment_id;

-- Answer: Total revenue in the category 'Action' is 4375.85 and the lowest payment_id in that category is 16055.