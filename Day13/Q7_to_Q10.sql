-- Task 7
-- Difficulty: Moderate
-- Write a query that returns the average salaries per division.
-- Question:
-- What is the average salary in the Sales department?

SELECT
emp_id, position_title, salary, division,
ROUND(AVG(salary) OVER(PARTITION BY division), 2)
FROM employees e
JOIN departments d ON e.department_id = d.department_id;

-- SELECT
-- division, ROUND(AVG(salary), 2)
-- FROM employees e
-- JOIN departments d ON e.department_id = d.department_id
-- GROUP BY division;

-- Answer:
-- 6107.41



-- Task 8
-- Difficulty: Advanced
-- Task 8.1
-- Write a query that returns the following:
-- emp_id,
-- first_name,
-- last_name,
-- position_title,
-- salary
-- and a column that returns the average salary for every position_title.
-- Order the results by the emp_id.
SELECT
emp_id, first_name, last_name, position_title, salary,
ROUND(AVG(salary) OVER(PARTITION BY position_title), 2) AS avg_position_salary
FROM employees
ORDER BY emp_id;

-- Task 8.2
-- Difficulty: Advanced to Pro
-- How many people earn less than there avg_position_salary?
-- Write a query that answers that question.
-- Ideally, the output just shows that number directly.
SELECT
COUNT(*)
FROM
(
	SELECT
	emp_id, first_name, last_name, position_title, salary,
	ROUND(AVG(salary) OVER(PARTITION BY position_title), 2) AS avg_position_salary
	FROM employees
	ORDER BY emp_id
)
WHERE salary < avg_position_salary;

-- Answer:
-- 9



-- Task 9:
-- Difficulty: Advanced
-- Write a query that returns a running total of the salary development by the start_date.
-- In your calculation, you can assume their salary has not changed over time, and you can disregard the fact that
-- people have left the company (write the query as if they were still working for the company).
-- Question:
-- What was the total salary after 2018-12-31?
SELECT
emp_id, first_name, last_name, start_date, salary,
SUM(salary) OVER(ORDER BY start_date) AS running_total_of_salary
FROM employees;

-- Answer:
-- 180202.70



-- Task 10:
-- Difficulty: Pro / Very difficult
-- Create the same running total but now also consider the fact that people were leaving the company.
-- Note:
-- This challenge is actually very difficult.
-- Don't worry if you can't solve it you are not expected to do so.
-- It is possible to solve the challenge even without the hints.
-- If you want you can try to solve it using the hints and it is still a difficult challenge.
-- Question:
-- What was the total salary after 2018-12-31?

-- Hint 1:
-- Use the view v_employees_info.
-- Hint 2:
-- Create two separate queries: one with all employees and one with the people that have already left
-- Hint 3:
-- In the first query use start_date and in the second query use end_date instead of the start_date
SELECT
emp_id, start_date, salary,
SUM(salary) OVER(ORDER BY start_date)
FROM employees;

-- Hint 4:
-- Multiply the salary of the second query with (-1).
SELECT
emp_id, end_date, -1 * salary,
SUM(salary) OVER(ORDER BY end_date)
FROM employees;

-- Hint 5:
-- Create a subquery from that UNION and use a window function in that to create the running total.
SELECT
emp_id, start_date, salary, table_label,
SUM(salary) OVER(ORDER BY start_date) AS net_salary_total
FROM
(
	SELECT
	emp_id, start_date, salary, 'start date' AS table_label
	FROM employees
	UNION ALL
	SELECT
	emp_id, end_date, -1 * salary, 'end date'
	FROM employees
	WHERE end_date IS NOT NULL
);




SELECT * FROM employees ORDER BY start_date;

-- Answer:
-- 166802.84