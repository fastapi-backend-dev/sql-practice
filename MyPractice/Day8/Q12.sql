-- Question 12:
-- Level: Very difficult
-- Topic: Uncorrelated subquery
-- Task: Create a list that shows the "average customer lifetime value" grouped by the different districts.
-- Example:
-- If there are two customers in "District 1" where one customer has a total (lifetime) spent of $1000 and the
-- second customer has a total spent of $2000 then the "average customer lifetime spent" in this district is $1500.
-- So, first, you need to calculate the total per customer and then the average of these totals per district.
-- Question: Which district has the highest average customer lifetime value?
SELECT
district, ROUND(AVG(lifetime_sum), 2) AS avg_customer_lifetime_value
FROM
(
	SELECT
	p.customer_id, district, SUM(amount) AS lifetime_sum
	FROM payment p
	LEFT JOIN customer c ON p.customer_id = c.customer_id
	LEFT JOIN address a ON c.address_id = a.address_id
	GROUP BY p.customer_id, district
)
GROUP BY district
ORDER BY avg_customer_lifetime_value DESC;

-- Answer: Saint-Denis with an average customer lifetime value of 216.54.