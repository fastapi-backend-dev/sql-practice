SELECT
*,
(
	SELECT SUM(amount)
	FROM payment p2
	WHERE p1.customer_id = p2.customer_id
	GROUP BY customer_id
)
FROM payment p1
ORDER BY customer_id;


SELECT
*, SUM(amount) OVER(PARTITION BY customer_id)
FROM payment;


SELECT
*, COUNT(*) OVER(PARTITION BY customer_id)
FROM payment
ORDER BY payment_id;



SELECT
*, COUNT(*) OVER(PARTITION BY customer_id, staff_id)
FROM payment
ORDER BY payment_id;


SELECT
*, COUNT(*) OVER()
FROM payment
ORDER BY payment_id;


SELECT
*, ROUND(AVG(amount) OVER(), 2)
FROM payment
ORDER BY payment_id;