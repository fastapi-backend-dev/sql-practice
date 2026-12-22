SELECT
	*
FROM
	employees
WHERE
	salary =
	ANY(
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
	salary >
	ANY(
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
	ANY(
		SELECT
			salary
		FROM
			managers
	);