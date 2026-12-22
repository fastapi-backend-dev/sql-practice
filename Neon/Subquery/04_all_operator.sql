SELECT
	*
FROM
	employees
WHERE
	salary >
	ALL(
		SELECT
			salary
		FROM
			managers
	);



SELECT
	*
FROM
	employees
WHERE
	salary <
	ALL(
		SELECT
			salary
		FROM
			managers
	)
ORDER BY salary DESC;