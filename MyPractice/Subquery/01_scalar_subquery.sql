SELECT * FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);


SELECT
	e.*
FROM
	employees e
		JOIN
	(SELECT AVG(salary) AS sal FROM employees) avg_sal ON e.salary > avg_sal.sal;