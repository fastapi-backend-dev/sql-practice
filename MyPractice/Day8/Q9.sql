-- Question 9:
-- Level: Difficult
-- Topic: Uncorrelated subquery
-- Task: Create a list with the average of the sales amount each staff_id has per customer.
-- Question: Which staff_id makes on average more revenue per customer?
SELECT staff_id, ROUND(AVG(total_amount), 2) AS avg_amount
FROM
(
	SELECT
	customer_id, staff_id, SUM(amount) AS total_amount
	FROM payment
	GROUP BY customer_id, staff_id
)
GROUP BY staff_id;

-- Answer: staff_id 2 with an average revenue of 56.64 per customer.