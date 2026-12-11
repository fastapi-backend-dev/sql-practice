-- Challenge 1: LENGTH, LOWER, UPPER Functions
-- In the email system there was a problem with names where
-- either the first name or the last name is more than 10 characters
-- long.
-- Find these customers and output the list of these first and last
-- names in all lower case.
SELECT LOWER(first_name), LOWER(last_name), LOWER(email)
FROM customer
WHERE LENGTH(first_name) > 10 OR LENGTH(last_name) > 10;



-- Challenge 2: LEFT and RIGHT Functions
-- Extract the last 5 characters of the email address first.
SELECT RIGHT(email, 5) FROM customer;

-- The email address always ends with '.org'.
-- How can you extract just the dot '.' from the email address?
SELECT LEFT(RIGHT(email, 4), 1) FROM customer;


-- Challenge 3: Concatenate (||) Operator
-- You need to create an anonymized version of the email addresses
-- MARY.SMITH@sakilacustomer.org		M *** @sakilacustomer.org
-- It should be the first character followed by ' *** ' and then the last
-- part starting with '@'.
-- Note the email address always ends with '@sakilacustomer.org'.
SELECT LEFT(email, 1) || ' *** ' || RIGHT(email, 19) FROM customer;



-- Challenge 4: POSITION Function
-- In this challenge you have only the email address and the last
-- name of the customers.
-- You need to extract the first name from the email address and
-- concatenate it with the last name. It should be in the form:
-- "Last name, First name".
SELECT LEFT(email, POSITION('.' IN email)-1) || ', ' || last_name FROM customer;




-- Challenge 5: SUBSTRING Function
-- You need to create an anonymized form of the email addresses
-- in the following way:
-- M ***.S***@sakilacustomer.org
-- P ***.J***@sakilacustomer.org
SELECT
LEFT(email, 1) || '***' || '.' || SUBSTRING(email FROM POSITION('.' IN email)+1 FOR 1) || '***' || RIGHT(email, 19)
FROM customer;

-- In a second query create an anonymized form of the email
-- addresses in the following way:
-- ***Y.S***@sakilacustomer.org
-- ***A.J***@sakilacustomer.org
SELECT
	'***' || SUBSTRING(email FROM POSITION('.' IN email)-1 FOR 1) || '.' ||
	SUBSTRING(email FROM POSITION('.' IN email)+1 FOR 1) || '***' || RIGHT(email, 19)
FROM customer;



-- Challenge 6: EXTRACT Function
-- You need to analyze the payments and find out the following:
-- What's the month with the highest total payment amount?
SELECT EXTRACT(MONTH from payment_date), SUM(amount)
FROM payment
GROUP BY EXTRACT(MONTH from payment_date)
ORDER BY SUM(amount) DESC;

-- What's the day of week with the highest total payment amount?
-- (0 is Sunday)
SELECT EXTRACT(DOW from payment_date), SUM(amount)
FROM payment
GROUP BY EXTRACT(DOW from payment_date)
ORDER BY SUM(amount) DESC;

-- What's the highest amount one customer has spent in a week?
SELECT customer_id, EXTRACT(WEEK from payment_date), SUM(amount)
FROM payment
GROUP BY customer_id, EXTRACT(WEEK from payment_date)
ORDER BY SUM(amount) DESC;




-- Challenge 7: TO_CHAR Function
-- You need to sum payments and group in the following formats:
-- 1. Fri, 14/02/2020
SELECT SUM(amount), TO_CHAR(payment_date, 'Dy, DD/MM/YYYY')
FROM payment
GROUP BY TO_CHAR(payment_date, 'Dy, DD/MM/YYYY');

-- 2. May, 2020
SELECT SUM(amount), TO_CHAR(payment_date, 'Mon, YYYY')
FROM payment
GROUP BY TO_CHAR(payment_date, 'Mon, YYYY');

-- 3. Wed, 10:06
SELECT SUM(amount), TO_CHAR(payment_date, 'Dy, HH:MI')
FROM payment
GROUP BY TO_CHAR(payment_date, 'Dy, HH:MI');







-- Challenge 8: Interval and Timestamp
-- You need to create a list for the support team of all rental
-- durations of customer with customer_id 35.
SELECT customer_id, return_date - rental_date
FROM rental
WHERE customer_id = 35;

-- Also you need to find out for the support team
-- which customer has the longest average rental duration?
SELECT customer_id, AVG(return_date - rental_date) AS avg_rental_duration
FROM rental
GROUP BY customer_id
ORDER BY avg_rental_duration DESC;
