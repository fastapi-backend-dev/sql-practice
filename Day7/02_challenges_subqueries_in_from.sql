-- Challenge 1
-- What is the average total amount spent per day (average daily revenue)?
SELECT ROUND(AVG(total_amount), 2)
FROM
(SELECT DATE(payment_date), sum(amount) AS total_amount
FROM payment
GROUP BY DATE(payment_date));