-- Q1. Calculate Running Total of Film Replacement Costs
-- Database: Pagila
-- Table: film
-- Write a query to:
-- Display film_id, title, and replacement_cost.
-- Calculate the cumulative replacement cost of films.
-- Arrange films by film_id.
SELECT
	film_id, title, replacement_cost,
	SUM(replacement_cost) OVER(ORDER BY film_id)
FROM film;


-- Q3. Show the Previous Rental Rate

-- Database: Pagila
-- Table: film

-- Write a query to:

-- Display film_id, title, rating, and rental_rate.
-- Show the rental rate of the preceding film within the same rating category.
-- Arrange films alphabetically by title, followed by film_id.
SELECT
film_id, title, rating, rental_rate,
LAG(rental_rate) OVER(PARTITION BY rating)
FROM film;
-- ORDER BY 2, 1;




-- Q5. Find the Average Film Length by Rating

-- Database: Pagila
-- Table: film

-- Write a query to:

-- Display film_id, title, rating, and length.
-- Show the average film length for each rating category.
-- Keep every individual film in the output.
SELECT
film_id, title, rating, length,
AVG(length) OVER(PARTITION BY rating)
FROM film;




-- Q7. Find the Highest Replacement Cost for Each Rating
-- Database: Pagila
-- Table: film
-- Write a query to:
-- Display title, rating, and replacement_cost.
-- Show the highest replacement cost within each rating category.
-- Display this value alongside every film.
SELECT
title, rating, replacement_cost,
MAX(replacement_cost) OVER(PARTITION BY rating)
FROM film;



-- Q9. Calculate Running Count of Payments by Customer
-- Database: Pagila
-- Table: payment
-- Write a query to:
-- Display payment_id, customer_id, and payment_date.
-- Calculate the cumulative number of payments made by each customer.
-- Arrange payments by payment_date and payment_id.
-- Restart the count for each customer.
SELECT
payment_id, customer_id, payment_date, amount,
SUM(amount) OVER(PARTITION BY customer_id ORDER BY payment_date, payment_id)
FROM payment;




-- Q11. Find the Next Payment Amount for Each Staff Member
-- Database: Pagila
-- Table: payment
-- Write a query to:
-- Display payment_id, staff_id, amount, and payment_date.
-- Show the amount of the following payment processed by the same staff member.
-- Arrange payments by payment_date and payment_id.
SELECT
payment_id, staff_id, amount, payment_date,
LEAD(amount) OVER(PARTITION BY staff_id ORDER BY payment_date, payment_id)
FROM payment;




-- Q13. Find the Three Films with the Lowest Rental Rates
-- Database: Pagila
-- Table: film
-- Write a query to:
-- Display film_id, title, and rental_rate.
-- Identify films belonging to the three lowest distinct rental-rate levels.
-- Include all films tied at those rental rates.
SELECT
film_id, title, rental_rate,
DENSE_RANK() OVER(ORDER BY rental_rate)
FROM film;



-- Q15. Calculate Running Total of Film Lengths by Rating
-- Database: Pagila
-- Table: film
-- Write a query to:
-- Display film_id, title, rating, and length.
-- Calculate the cumulative film length within each rating.
-- Arrange films alphabetically by title, followed by film_id.
-- Restart the calculation for every rating category.
SELECT
film_id, title, rating, length,
SUM(length) OVER(PARTITION BY rating ORDER BY title, film_id)
FROM film;