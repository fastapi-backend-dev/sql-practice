-- Challenge 1
-- Find all the pairs of films with the same length!
SELECT
	f1.title AS film_title1,
	f2.title AS film_title2,
	f1.length
FROM
	film f1
		LEFT JOIN
	film f2 ON f1.length = f2.length AND f1.title != f2.title
ORDER BY f1.length DESC;
