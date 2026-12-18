-- FIRST_VALUE()
SELECT
*,
FIRST_VALUE(count) OVER(PARTITION BY country ORDER BY count),
count - FIRST_VALUE(count) OVER(PARTITION BY country ORDER BY count)
FROM cust_list;




-- LEAD AND LAG
SELECT
*,
LEAD(name) OVER(PARTITION BY country ORDER BY count)
FROM cust_list;


SELECT
*,
LEAD(count) OVER(PARTITION BY country ORDER BY count),
LEAD(count) OVER(PARTITION BY country ORDER BY count) - count
FROM cust_list;


SELECT
*,
LAG(count) OVER(PARTITION BY country ORDER BY count),
LAG(count) OVER(PARTITION BY country ORDER BY count) - count
FROM cust_list;
