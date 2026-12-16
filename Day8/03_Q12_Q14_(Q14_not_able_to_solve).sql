-- Question 12:
-- Level: Very difficult
-- Topic: Uncorrelated subquery
-- Task: Create a list that shows the "average customer lifetime value" grouped by the different districts.
-- Example:
-- If there are two customers in "District 1" where one customer has a total (lifetime) spent of $1000 and the second customer
-- has a total spent of $2000 then the "average customer lifetime spent" in this district is $1500.
-- So, first, you need to calculate the total per customer and then the average of these totals per district.
-- Question: Which district has the highest average customer lifetime value?
-- Answer: Saint-Denis with an average customer lifetime value of 216.54.
SELECT district, ROUND(AVG(total_per_customer), 2) AS avg_customer_lifetime_spent
FROM
(
	SELECT customer_id, SUM(amount) AS total_per_customer
	FROM payment
	GROUP BY customer_id
) p JOIN
customer c ON p.customer_id = c.customer_id
JOIN address a ON c.address_id = a.address_id
GROUP BY district
ORDER BY avg_customer_lifetime_spent DESC;




-- Question 13:
-- Level: Very difficult
-- Topic: Correlated query
-- Task: Create a list that shows all payments including the payment_id, amount, and the film category (name) plus the total amount
-- that was made in this category. Order the results ascendingly by the category (name) and as second order criterion by the
-- payment_id ascendingly.
-- Question: What is the total revenue of the category 'Action' and what is the lowest payment_id in that category 'Action'?
-- Answer: Total revenue in the category 'Action' is 4375.85 and the lowest payment_id in that category is 16055.
SELECT payment_id, amount, name,
(
	SELECT SUM(amount)
	FROM payment p1
	JOIN rental r1 ON p1.rental_id = r1.rental_id
	JOIN inventory i1 ON r1.inventory_id = i1.inventory_id
	JOIN film f1 ON i1.film_id = f1.film_id
	JOIN film_category fa1 ON f1.film_id = fa1.film_id
	JOIN category c1 ON fa1.category_id = c1.category_id
	WHERE c1.name = c2.name
)
FROM payment p2
JOIN rental r2 ON p2.rental_id = r2.rental_id
JOIN inventory i2 ON r2.inventory_id = i2.inventory_id
JOIN film f2 ON i2.film_id = f2.film_id
JOIN film_category fa2 ON f2.film_id = fa2.film_id
JOIN category c2 ON fa2.category_id = c2.category_id
ORDER BY name, payment_id;




-- Bonus question 14:
-- Level: Extremely difficult
-- Topic: Correlated and uncorrelated subqueries (nested)
-- Task: Create a list with the top overall revenue of a film title (sum of amount per title) for each category (name).
-- Question: Which is the top-performing film in the animation category?
-- Answer: DOGMA FAMILY with 178.70.
SELECT title, name, (MAX(total_revenue) AS total_revenue
FROM payment p2
JOIN rental r2 ON p2.rental_id = r2.rental_id
JOIN inventory i2 ON r2.inventory_id = i2.inventory_id
JOIN film f2 ON i2.film_id = f2.film_id
JOIN film_category fa2 ON f2.film_id = fa2.film_id
JOIN category c2 ON fa2.category_id = c2.category_id
GROUP BY title, name
WHERE outer_film.total_revenue = 
(
	SELECT title, name, SUM(amount) AS total_revenue
	FROM payment p1
	JOIN rental r1 ON p1.rental_id = r1.rental_id
	JOIN inventory i1 ON r1.inventory_id = i1.inventory_id
	JOIN film f1 ON i1.film_id = f1.film_id
	JOIN film_category fa1 ON f1.film_id = fa1.film_id
	JOIN category c1 ON fa1.category_id = c1.category_id
	GROUP BY title, name
) AS outer_film
;