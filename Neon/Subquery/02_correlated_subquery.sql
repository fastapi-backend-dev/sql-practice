SELECT
	film_id,
	title,
	rating,
	length
FROM
	film f
WHERE length > 
	(
		SELECT
			AVG(length)
		FROM
			film
		WHERE
			rating = f.rating
	);



SELECT
	film_id, title, length, rating
FROM
	film
WHERE
	rating = 'G';