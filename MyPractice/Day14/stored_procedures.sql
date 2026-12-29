-- Stored Procedures Examples

-- Example 1: Create a Simple Stored Procedure
CREATE OR REPLACE PROCEDURE show_message()
LANGUAGE plpgsql
AS
$$
BEGIN
RAISE NOTICE 'Welcome to  PostgreSQL!!';
END;
$$;

CALL show_message();


-- Example 2: Stored Procedure with Parameters
CREATE OR REPLACE PROCEDURE add_numbers(45, 87);
LANGUAGE plpgsql
AS
$$
BEGIN
RAISE NOTICE 'Sum = %', num1 + num2;
END;
$$;

CALL add_numbers(45, 87);




-- Example 3
-- This stored procedure is named get_customer_info which takes one input parameter customer_id
-- and returns two output parameters: customer_name (the concatenated first name and last name of the customer) and
-- total_rentals (the total number of rentals for the customer).
CREATE OR REPLACE PROCEDURE get_customer_info(customer_id INT, OUT customer_name VARCHAR, OUT total_rentals INT)
LANGUAGE plpgsql
AS
$$
DECLARE
customer_name_result VARCHAR;
total_rentals_results INT;
BEGIN

	-- Retrieve customer full names
	SELECT first_name || ' ' || last_name INTO customer_name_result
	FROM customer c
	WHERE c.customer_id = get_customer_info.customer_id;

	-- Retrieve total rentals for the customer
	SELECT COUNT(*) INTO total_rentals_results
	FROM rental r
	WHERE r.customer_id = get_customer_info.customer_id;

	-- Assign values to the output parameters
	customer_name := customer_name_result;
	total_rentals := total_rentals_results;

END;
$$;

-- DROP PROCEDURE IF EXISTS get_customer_info;

CALL get_customer_info(215, customer_name => NULL, total_rentals => NULL);