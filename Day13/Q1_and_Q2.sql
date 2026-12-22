-- Task 1
-- Difficulty: Moderate
-- Task 1.1
-- In your company there hasn't been a database table with all the employee information yet.
-- You need to set up the table called employees in the following way:
-- There should be NOT NULL constraints for the following columns:
-- first_name,
-- last_name ,
-- job_position,
-- start_date DATE,
-- birth_date DATE
CREATE TABLE employees
(
	emp_id INTEGER PRIMARY KEY,
	first_name VARCHAR(255) NOT NULL,
	last_name VARCHAR(255) NOT NULL,
	job_position VARCHAR(100) NOT NULL,
	salary NUMERIC(8, 2),
	start_date DATE NOT NULL,
	birth_date DATE NOT NULL,
	store_id INT,
	department_id INT,
	manager_id INT
);

-- DROP TABLE employees;

-- Task 1.2
-- Set up an additional table called departments in the following way:
-- Additionally no column should allow nulls.
CREATE TABLE departments
(
	department_id INT PRIMARY KEY,
	department VARCHAR(100) NOT NULL,
	division  VARCHAR(100) NOT NULL
);

-- DROP TABLE departments;



-- Task 2
-- Difficulty: Moderate
-- Alter the employees table in the following way:
-- - Set the column department_id to not null.
-- - Add a default value of CURRENT_DATE to the column start_date.
-- - Add the column end_date with an appropriate data type (one that you think makes sense).
-- - Add a constraint called birth_check that doesn't allow birth dates that are in the future.
-- - Rename the column job_position to position_title.
ALTER TABLE employees
ALTER COLUMN department_id SET NOT NULL;

ALTER TABLE employees
ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;

ALTER TABLE employees
ADD COLUMN end_date DATE;

ALTER TABLE employees
ADD CONSTRAINT birth_check CHECK(birth_date <= CURRENT_DATE);

ALTER TABLE employees
RENAME COLUMN job_position TO position_title;


SELECT * FROM employees;