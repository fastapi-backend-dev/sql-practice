SELECT
*, SUM(amount) OVER(ORDER BY payment_id)
FROM payment;


SELECT
*, SUM(amount) OVER(PARTITION BY customer_id ORDER BY payment_id)
FROM payment;


SELECT
*, SUM(amount) OVER(PARTITION BY customer_id ORDER BY payment_date, payment_id)
FROM payment;