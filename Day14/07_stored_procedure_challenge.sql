-- Challenge 1
-- Create a stored procedure called emp_swap that accepts two parameters
-- emp1 and emp2 as input and swaps the two employees' position and salary.
-- Test the stored procedure with emp_id 2 and 3.

SELECT * FROM employees ORDER BY emp_id;


CREATE OR REPLACE PROCEDURE emp_swap (emp1 INT, emp2 INT)
LANGUAGE plpgsql
AS
$$
DECLARE
pos_title1 VARCHAR(100) = 'Head of Sales';
pos_title2 VARCHAR(100) = 'Head of BI';
sal1 DECIMAL(8, 2) = 12587.00;
sal2 DECIMAL(8, 2) = 14614.00;
BEGIN
UPDATE employees
SET position_title =  pos_title1, salary = sal1
WHERE emp_id = emp2;
UPDATE employees
SET position_title =  pos_title2, salary = sal2
WHERE emp_id = emp1;
COMMIT;
END;
$$

CALL emp_swap(2, 3);