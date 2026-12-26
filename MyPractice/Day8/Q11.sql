-- Question 11:
-- Level: Difficult to very difficult
-- Topic: Correlated subquery
-- Task: Create a list of movies - with their length and their replacement cost - that are longer than the average length in each
-- replacement cost group.
-- Question: Which two movies are the shortest on that list and how long are they?
SELECT
film_id, title, length, replacement_cost
FROM film f1
WHERE length >
(
	SELECT AVG(length)
	FROM film f2
	WHERE f1.replacement_cost = f2.replacement_cost
)
ORDER BY length;

-- SELECT
-- ROUND(AVG(length), 2)
-- FROM film
-- WHERE replacement_cost = 12.99;
-- 108.76

-- Answer: CELEBRITY HORN and SEATTLE EXPECTATIONS with 110 minutes.