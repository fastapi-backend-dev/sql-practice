-- Question 9:
-- Level: Difficult
-- Topic: Uncorrelated subquery
-- Task: Create a list with the average of the sales amount each staff_id has per customer.
-- Question: Which staff_id makes on average more revenue per customer?
-- Answer: staff_id 2 with an average revenue of 56.64 per customer.
SELECT staff_id, ROUND(AVG(sum_amount), 2)
FROM
(
	SELECT staff_id, customer_id, SUM(amount) AS sum_amount
	FROM payment
	GROUP BY staff_id, customer_id
	ORDER BY staff_id
)
GROUP BY staff_id;




-- Question 10:   (Not able to solve)
-- Level: Difficult to very difficult
-- Topic: EXTRACT + Uncorrelated subquery
-- Task: Create a query that shows average daily revenue of all Sundays.
-- Question: What is the daily average revenue of all Sundays?
-- Answer: 1410.65   (Updated Answer: 1817.04)
SELECT ROUND(AVG(total_sunday_revenue), 2)
FROM
(
	SELECT DATE(payment_date) AS pay_date, EXTRACT(DOW from payment_date) AS day_of_week, SUM(amount) AS total_sunday_revenue
	FROM payment
	WHERE EXTRACT(DOW from payment_date) = 0
	GROUP BY pay_date, day_of_week
);


-- Question 11:
-- Level: Difficult to very difficult
-- Topic: Correlated subquery
-- Task: Create a list of movies - with their length and their replacement cost - that are longer than the average
-- length in each replacement cost group.
-- Question: Which two movies are the shortest on that list and how long are they?
-- Answer: CELEBRITY HORN and SEATTLE EXPECTATIONS with 110 minutes.
SELECT title, length, replacement_cost
FROM film f1
WHERE length >
(SELECT AVG(length) FROM film f2 WHERE f1.replacement_cost = f2.replacement_cost)
ORDER BY length;
