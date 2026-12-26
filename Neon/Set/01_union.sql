SELECT * FROM top_rated_films;

SELECT * FROM most_popular_films;



-- UNION
SELECT * FROM top_rated_films
UNION
SELECT * FROM most_popular_films;


-- UNION ALL
SELECT * FROM top_rated_films
UNION ALL
SELECT * FROM most_popular_films;


-- UNION ALL + ORDERBY
SELECT * FROM top_rated_films
UNION ALL
SELECT * FROM most_popular_films
ORDER BY title;