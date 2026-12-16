-- Total lifetime spending of all customers
SELECT customer_id, SUM(amount)
FROM payment
GROUP BY customer_id;


-- Find average lifetime spending of all customers
SELECT ROUND(AVG(total_amount), 2)
FROM
(SELECT customer_id, SUM(amount) AS total_amount
FROM payment
GROUP BY customer_id);



-- Subquery in select
SELECT *, (SELECT amount FROM payment)
FROM payment;


SELECT * FROM payment;