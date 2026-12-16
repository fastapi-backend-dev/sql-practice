SELECT first_name, 'actor' AS origin FROM actor
UNION
SELECT first_name, 'customer' FROM customer
UNION
SELECT UPPER(first_name), 'staff' FROM staff
ORDER BY origin DESC;



SELECT * FROM payment
WHERE amount > (SELECT AVG(amount) FROM payment);


SELECT * FROM payment
WHERE customer_id = (SELECT customer_id FROM customer WHERE first_name = 'ADAM');