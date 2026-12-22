-- Question 1:
-- Level: Simple
-- Topic: DISTINCT
-- Task: Create a list of all the different (distinct) replacement costs of the films.
-- Question: What's the lowest replacement cost?
-- Answer: 9.99
SELECT DISTINCT replacement_cost
FROM film
ORDER BY replacement_cost;



-- Question 2:
-- Level: Moderate
-- Topic: CASE + GROUP BY
-- Task: Write a query that gives an overview of how many films have replacements costs in the following cost ranges
-- 1. low: 9.99 - 19.99
-- 2. medium: 20.00 - 24.99
-- 3. high: 25.00 - 29.99
-- Question: How many films have a replacement cost in the "low" group?
-- Answer: 514
SELECT
	CASE
		WHEN replacement_cost <= 19.99 THEN 'low'
		WHEN  replacement_cost <= 24.99 THEN 'medium'
		ELSE 'high'
	END AS replacement_cost_category,
	COUNT(*) AS count_category
FROM
	film
GROUP BY replacement_cost_category;

