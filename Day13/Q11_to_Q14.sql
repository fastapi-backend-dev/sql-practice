-- Task 11
-- Difficulty: Advanced to Pro
-- Task 11.1
-- Write a query that outputs only the top earner per position_title including first_name and position_title and their salary.
-- Question:
-- What is the top earner with the position_title SQL Analyst?
SELECT first_name, position_title, salary
FROM
(
	SELECT
	first_name, position_title, salary,
	DENSE_RANK() OVER(PARTITION BY position_title ORDER BY salary DESC) AS sal_rank
	FROM employees
)
WHERE sal_rank = 1;

-- Answer:
-- Sumner with 10085.90

-- Task 11.2
-- Add also the average salary per position_title.
SELECT
first_name, position_title, salary,
ROUND(AVG(salary) OVER(PARTITION BY position_title), 2) AS avg_in_pos
FROM employees;

-- Task 11.3
-- Remove those employees from the output of the previous query that has the same salary as the average of their position_title.
-- These are the people that are the only ones with their position_title.
SELECT *
FROM
(
	SELECT
	first_name, position_title, salary,
	ROUND(AVG(salary) OVER(PARTITION BY position_title), 2) AS avg_in_pos
	FROM employees
)
WHERE salary != avg_in_pos;




-- Task 12
-- Difficulty: Pro
-- Write a query that returns all meaningful aggregations of
-- - sum of salary,
-- - number of employees,
-- - average salary
-- grouped by all meaningful combinations of
-- - division,
-- - department,
-- - position_title.
-- Consider the levels of hierarchies in a meaningful way.
SELECT
division, department, position_title,
SUM(salary), COUNT(*), ROUND(AVG(salary), 2)
FROM employees e
JOIN departments d ON e.department_id = d.department_id
GROUP BY
ROLLUP (division, department, position_title)
ORDER BY 1, 2, 3;


-- Task 13
-- Difficulty: Advanced to Pro
-- Write a query that returns all employees (emp_id) including their position_title, department, their salary,
-- and the rank of that salary partitioned by department.
-- The highest salary per division should have rank 1.
-- Question:
-- Which employee (emp_id) is in rank 7 in the department Analytics?
SELECT
emp_id, position_title, department, salary,
DENSE_RANK() OVER(PARTITION BY department ORDER BY salary DESC) AS salary_rank
FROM employees e
JOIN departments d ON e.department_id = d.department_id;

-- Answer:
-- emp_id 26





-- Task 14
-- Difficulty: Pro
-- Write a query that returns only the top earner of each department including
-- their emp_id, position_title, department, and their salary.
-- Question:
-- Which employee (emp_id) is the top earner in the department Finance?
SELECT *
FROM
(
	SELECT
	emp_id, position_title, department, salary,
	DENSE_RANK() OVER(PARTITION BY department ORDER BY salary DESC) AS salary_rank
	FROM employees e
	JOIN departments d ON e.department_id = d.department_id
)
WHERE salary_rank = 1;

-- Answer:
-- emp_id 8