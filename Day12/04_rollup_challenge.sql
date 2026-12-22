-- Challenge 1
-- Write a query that calculates a booking amount rollup for the hierarchy of
-- quarter, month, week in month and day.
-- SELECT * FROM bookings;

SELECT
	TO_CHAR(book_date, 'Q') AS  quarters,
	EXTRACT(MONTH from book_date) AS month,
	TO_CHAR(book_date, 'W')::INT AS week_in_month,
	DATE(book_date) AS day,
	SUM(total_amount)
FROM
	bookings
GROUP BY
	ROLLUP(
		quarters,
		month,
		week_in_month,
		day
	)