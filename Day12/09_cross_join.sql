SELECT
	*
FROM
	staff;



SELECT
	*
FROM
	store;



SELECT
	staff_id,
	store.store_id,
	first_name,
	last_name,
	staff_id * store.store_id
FROM
	staff
		CROSS JOIN
	store;