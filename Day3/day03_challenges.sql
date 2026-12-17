-- Challenge 1: Aggregation without grouping
-- Your manager wants to get a better understanding of the
-- films.
-- That's why you are asked to write a query to see the
-- · Minimum
-- · Maximum
-- · Average (rounded)
-- · Sum
-- of the replacement cost of the films.
SELECT
MIN(replacement_cost), MAX(replacement_cost), ROUND(AVG(replacement_cost), 2), SUM(replacement_cost)
FROM film;


-- Challeng 2: Aggregation with group by
-- Your manager wants to which of the two employees (staff_id)
-- is responsible for more payments?
-- Which of the two is responsible for a higher overall payment
-- amount?
SELECT
staff_id, SUM(amount), COUNT(*)
FROM payment
GROUP BY staff_id;

-- How do these amounts change if we don't consider amounts
-- equal to 0?
SELECT
staff_id, SUM(amount), COUNT(*)
FROM payment
WHERE amount <> 0
GROUP BY staff_id;



-- Challenge 3: Group by multiple columns
-- There are two competitions between the two employees.
-- Which employee had the highest sales amount in a single day?
SELECT DATE(payment_date), staff_id, SUM(amount), COUNT(*)
FROM payment
GROUP BY DATE(payment_date), staff_id
ORDER BY SUM(amount) DESC;

-- Which employee had the most sales in a single day (not
-- counting payments with amount = 0?
SELECT DATE(payment_date), staff_id, SUM(amount), COUNT(*)
FROM payment
WHERE amount != 0
GROUP BY DATE(payment_date), staff_id
ORDER BY COUNT(*) DESC;


-- Challenge 4 (Final Showdown) (Aggregation + GROUP BY + HAVING)
-- In 2020, April 28, 29 and 30 were days with very high revenue.
-- That's why we want to focus in this task only on these days
-- (filter accordingly).
-- Find out what is the average payment amount grouped by
-- customer and day - consider only the days/customers with
-- more than 1 payment (per customer and day).
-- Order by the average amount in a descending order.
SELECT customer_id, DATE(payment_date), ROUND(AVG(amount), 2) AS avg_amt, COUNT(*) AS no_of_payment
FROM payment
WHERE DATE(payment_date) IN ('2020-04-28', '2020-04-29', '2020-04-30')
GROUP BY customer_id, DATE(payment_date)
HAVING COUNT(*) > 1
ORDER BY avg_amt DESC;