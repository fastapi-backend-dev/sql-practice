-- Challenge 1
-- Create a function that expects the customer's first and last name
-- and returns the total amount of payments this customer has made.
CREATE OR REPLACE FUNCTION name_search(f_name TEXT, l_name TEXT)
RETURNS DECIMAL(5, 2)
LANGUAGE plpgsql
AS
$$
DECLARE
total_amt DECIMAL(5, 2);
BEGIN
SELECT SUM(amount)
INTO total_amt
FROM payment
WHERE customer_id =
(
SELECT customer_id FROM customer WHERE first_name = f_name AND l_name = last_name
);
RETURN total_amt;
END;
$$


-- DROP FUNCTION name_search(text,text);

SELECT name_search('AMY', 'LOPEZ');

SELECT
	first_name, last_name, name_search(first_name, last_name)
FROM
	customer
ORDER BY 3 DESC;