-- Question 3:
-- Level: Moderate
-- Topic: JOIN
-- Task: Create a list of the film titles including their title, length, and category name ordered descendingly by length.
-- Filter the results to only the movies in the category 'Drama' or 'Sports'.
-- Question: In which category is the longest film and how long is it?
-- Answer: Sports and 184
SELECT
	title,
	length,
	name
FROM
	film f
		LEFT JOIN
	film_category fa ON f.film_id = fa.film_id
		LEFT JOIN
	category c ON fa.category_id = c.category_id
WHERE
	name IN ('Drama', 'Sports')
ORDER BY length DESC;



-- Question 4:
-- Level: Moderate
-- Topic: JOIN & GROUP BY
-- Task: Create an overview of how many movies (titles) there are in each category (name).
-- Question: Which category (name) is the most common among the films?
-- Answer: Sports with 74 titles
SELECT
	name,
	COUNT(title)
FROM
	film f
		LEFT JOIN
	film_category fa ON f.film_id = fa.film_id
		LEFT JOIN
	category c ON fa.category_id = c.category_id
GROUP BY name
ORDER BY COUNT(title) DESC;