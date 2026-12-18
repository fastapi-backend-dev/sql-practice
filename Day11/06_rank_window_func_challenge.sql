-- Challenge 1
-- Write a query that returns the customers' name, the country and how many
-- payments they have. For that use the existing view customer_list.
-- Afterwards create a ranking of the top customers with most sales for each
-- country. Filter the results to only the top 3 customers per country.
SELECT * FROM
(SELECT
*,
DENSE_RANK() OVER(PARTITION BY country ORDER BY count DESC) AS sales_rank
FROM cust_list)
WHERE sales_rank <= 3;
