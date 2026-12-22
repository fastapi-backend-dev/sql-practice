SELECT
	emp.employee_id,
	emp.name AS emp_name,
	mgr.name AS mgr_name,
	mgr2.name AS manager_of_manager
FROM
	employee emp
		LEFT JOIN
	employee mgr ON emp.manager_id = mgr.employee_id
		LEFT JOIN
	employee mgr2 ON mgr.manager_id = mgr2.employee_id;