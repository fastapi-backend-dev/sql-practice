SELECT * FROM top_rated_films;

SELECT * FROM most_popular_films;



-- INTERSECT
SELECT * FROM top_rated_films
INTERSECT
SELECT * FROM most_popular_films;


-- INTERSECT + ORDER BY
SELECT * FROM top_rated_films
INTERSECT
SELECT * FROM most_popular_films
ORDER BY title;