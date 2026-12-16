-- Challenge 1
-- Show maximum mount per customer
SELECT
*, (SELECT MAX(amount) FROM payment p2 WHERE p1.customer_id = p2.customer_id)
FROM payment p1;



-- Challenge 2
-- Show all the payments plus the total amount for every customer as well as the
-- number of payments of each customer.
SELECT
*,
(SELECT SUM(amount) FROM payment p2 WHERE p1.customer_id = p2.customer_id) AS sum_amount,
(SELECT COUNT(amount) FROM payment p3 WHERE p1.customer_id = p3.customer_id) AS count_amount
FROM payment p1
ORDER BY customer_id;


-- Challenge 3
-- Show only those films with the highest replacement costs in their rating
-- category plus show the average replacement cost in their rating category.
SELECT
title,
replacement_cost,
rating,
(SELECT ROUND(AVG(replacement_cost), 2) FROM film f3 WHERE f1.rating = f3.rating) AS avg_replacement_cost
FROM film f1
WHERE replacement_cost =
(SELECT MAX(replacement_cost) FROM film f2 WHERE f1.rating = f2.rating);