-- Challenge 3
-- The company wants to run a phone call campaing on all customers in
-- Texas (=district).
-- What are the customers (first_name, last_name, phone number and their
-- district) from Texas?
SELECT first_name, last_name, phone, district
FROM address a
LEFT JOIN
customer c ON a.address_id = c.address_id
WHERE district = 'Texas';



-- Challenge 4
-- Are there any (old) addresses that are not related to any customer?
SELECT a.*
FROM address a
LEFT JOIN
customer c ON a.address_id = c.address_id
WHERE c.customer_id IS NULL;



-- Challenge 7
-- The company wants customize their campaigns to customers depending on
-- the country they are from.
-- Which customers are from Brazil?
-- Write a query to get first_name, last_name, email and the country from all
-- customers from Brazil.
SELECT first_name, last_name, email, country
FROM customer cu
JOIN address a ON cu.address_id = a.address_id
JOIN city ON a.city_id = city.city_id
JOIN country c ON city.country_id = c.country_id
WHERE country = 'Brazil';




-- More Challenges
-- Question 3:
-- Which title has GEORGE LINTON rented the most often?
SELECT title, COUNT(*)
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id AND first_name = 'GEORGE' AND last_name = 'LINTON'
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
GROUP BY title
ORDER BY 2 DESC;
-- Answer: CADDYSHACK JEDI - 3 times.