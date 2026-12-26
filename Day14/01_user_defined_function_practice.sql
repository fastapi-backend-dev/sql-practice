CREATE FUNCTION count_rr(min_rr DECIMAL(4, 2), max_rr DECIMAL(4, 2))
RETURNS INT
LANGUAGE plpgsql
AS
$$
DECLARE
movie_count INT;
BEGIN
SELECT COUNT(*)
INTO movie_count
FROM film
WHERE rental_rate BETWEEN min_rr AND max_rr;
RETURN movie_count;
END;
$$

SELECT count_rr(3, 6);

SELECT COUNT(*)
FROM film
WHERE rental_rate BETWEEN 3 AND 6;