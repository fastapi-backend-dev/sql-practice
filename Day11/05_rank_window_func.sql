SELECT
	f.title,
	c.name,
	f.length,
	DENSE_RANK() OVER(PARTITION BY name ORDER BY length DESC)
FROM
	film f
		LEFT JOIN
	film_category fa ON f.film_id = fa.film_id
		LEFT JOIN
	category c ON fa.category_id = c.category_id;


SELECT * FROM
(
	SELECT
		f.title,
		c.name,
		f.length,
		DENSE_RANK() OVER(PARTITION BY name ORDER BY length DESC) AS rnk
	FROM
		film f
			LEFT JOIN
		film_category fa ON f.film_id = fa.film_id
			LEFT JOIN
		category c ON fa.category_id = c.category_id
)
WHERE
	rnk = 1;