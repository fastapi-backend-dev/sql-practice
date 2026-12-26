SELECT * FROM top_rated_films;

SELECT * FROM most_popular_films;



-- EXCEPT (Films that are top rated but not popular)
SELECT * FROM top_rated_films
EXCEPT
SELECT * FROM most_popular_films;


-- EXCEPT (Films that are popular but not top rated)
SELECT * FROM most_popular_films
EXCEPT
SELECT * FROM top_rated_films;


-- EXCEPT + ORDER BY
SELECT * FROM top_rated_films
EXCEPT
SELECT * FROM most_popular_films
ORDER BY title;