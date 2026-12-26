-- Challenge 1
-- The two employees Miller McQuarter and Christalle McKenny have agreed
-- to swap their positions incl. their salary.
SELECT * FROM employees ORDER BY emp_id;


BEGIN;

UPDATE employees
SET position_title = 'Head of Sales', salary = 12587.00
WHERE emp_id = 2;

UPDATE employees
SET position_title = 'Head of BI', salary = 14614.00
WHERE emp_id = 3;

COMMIT;