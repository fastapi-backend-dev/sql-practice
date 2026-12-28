-- User Defined Function (UDF)

-- UDF Example 1 (Scalar Functions)
CREATE OR REPLACE FUNCTION add_two_numbers(a INT, b INT)
RETURNS INT
LANGUAGE plpgsql
AS
$$
BEGIN
RETURN a + b;
END;
$$

SELECT add_two_numbers(12, 9);



-- UDF Example 2 (Table-Valued Functions)
-- SELECT all customer first_name, last_name, email and district from a particular district
CREATE OR REPLACE FUNCTION get_customers_from_district(district_name TEXT)
RETURNS TABLE(fname TEXT, lname TEXT, email_addr TEXT, dist_name TEXT)
LANGUAGE plpgsql
AS
$$
BEGIN
RETURN QUERY
SELECT first_name, last_name, email, district
FROM customer c
LEFT JOIN address a ON c.address_id = a.address_id
WHERE district = district_name;
END;
$$


SELECT * FROM get_customers_from_district('Texas');



-- UDF Example 3
-- The following statement creates a function that returns the number of films
-- whose length between the len_from and len_to parameters:
CREATE OR REPLACE FUNCTION get_films_count(length_from INT, length_to INT)
RETURNS INT
LANGUAGE plpgsql
AS
$$
DECLARE
films_count INT;
BEGIN
SELECT COUNT(*)
INTO films_count
FROM film
WHERE length BETWEEN length_from AND length_to;
RETURN films_count;
END;
$$


-- SELECT get_films_count(50, 110);

-- SELECT get_films_count(
-- length_from => 50,
-- length_to => 110
-- );

-- SELECT get_films_count(50, length_to => 110);

-- ERROR:  positional argument cannot follow named argument
SELECT get_films_count(length_to => 50, 110);