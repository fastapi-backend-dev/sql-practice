-- Challenge 1: Mathematical functions and operators
-- Your manager is thinking about increasing the prices for films
-- that are more expensive to replace.
-- For that reason, you should create a list of the films including the
-- relation of rental rate / replacement cost where the rental rate
-- is less than 4% of the replacement cost.
-- Create a list of that film_ids together with the percentage rounded
-- to 2 decimal places. For example 3.54 (=3.54%).
SELECT film_id, ROUND((rental_rate / replacement_cost) * 100, 2)
FROM film
WHERE ROUND((rental_rate / replacement_cost) * 100, 2) < 4;




-- Challenge 2c: CASE WHEN
-- You want to create a tier list in the following way:
-- Rating is 'PG' or 'PG-13' or length is more then 210 min:
-- 'Great rating or long (tier 1)'
-- Description contains 'Drama' and length is more than 90min:
-- 'Long drama (tier 2)'
-- Description contains 'Drama' and length is not more than 90min:
-- 'Short drama (tier 3)'
-- Rental_rate less than $1:
-- 'Very cheap (tier 4)'
-- If one movie can be in multiple categories it gets the higher tier assigned.
-- How can you filter to only those movies that appear in one of these 4 tiers?
SELECT
title,
CASE
	WHEN rating IN ('PG', 'PG-13') OR length < 210 THEN 'Great rating or long (tier 1)'
	WHEN LOWER(description) LIKE '%drama%' AND length > 90 THEN 'Long drama (tier 2)'
	WHEN LOWER(description) LIKE '%drama%' AND length < 90 THEN 'Short drama (tier 3)'
	WHEN rental_rate < 1  THEN 'Very cheap (tier 4)'
END
FROM film;




-- Challenge 3: CAST and COALESCE
-- Create a list of all rental_date and return_date values ordered by
-- rental_date in descending order. Since return_date is stored as a
-- timestamp with time zone, cast it to a string data type and display
-- "Not returned" whenever it is NULL.
SELECT
	rental_date,
	return_date,
	-- COALESCE(return_date::VARCHAR, 'Not returned')
	COALESCE(CAST(return_date AS VARCHAR), 'Not returned')
FROM
	rental
ORDER BY rental_date DESC;