-- Question 7:
-- Level: Moderate
-- Topic: JOIN & GROUP BY
-- Task: Create the overview of the sales  to determine the from which city (we are interested in the city in
-- which the customer lives, not where the store is) most sales occur.
-- Question: What city is that and how much is the amount?

SELECT
city, SUM(amount) AS total_sales
FROM payment p
LEFT JOIN customer c ON p.customer_id = c.customer_id
LEFT JOIN address a ON c.address_id = a.address_id
LEFT JOIN city ct ON a.city_id = ct.city_id
GROUP BY city
ORDER BY total_sales DESC;

-- SELECT * FROM staff;

-- SELECT
-- city, SUM(amount) AS total_sales
-- FROM payment p
-- JOIN staff s ON p.staff_id = s.staff_id
-- JOIN store st ON s.store_id = st.store_id
-- JOIN address a ON st.address_id = a.address_id
-- JOIN city ct ON a.city_id = ct.city_id
-- GROUP BY city
-- ORDER BY total_sales DESC;

-- Answer: Cape Coral with a total amount of 221.55



-- Question 8:
-- Level: Moderate to difficult
-- Topic: JOIN & GROUP BY
-- Task: Create an overview of the revenue (sum of amount) grouped by a column in the format "country, city".
-- Question: Which country, city has the least sales?
SELECT country || ', ' || city AS country_city, SUM(amount) AS revenue
FROM payment p
LEFT JOIN customer c ON p.customer_id = c.customer_id
LEFT JOIN address a ON c.address_id = a.address_id
LEFT JOIN city ct ON a.city_id = ct.city_id
LEFT JOIN country cntry ON ct.country_id = cntry.country_id
GROUP BY country, city
ORDER BY revenue;


-- Answer: United States, Tallahassee with a total amount of 50.85.