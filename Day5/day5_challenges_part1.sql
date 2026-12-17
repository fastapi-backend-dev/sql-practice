-- Challenge 2a: Case When
-- You need to find out how many tickets you have sold in the
-- following categories:
-- · Low price ticket: total_amount < 20,000
-- · Mid price ticket: total_amount between 20,000 and 150,000
-- · High price ticket: total_amount >= 150,000
-- How many high price tickets has the company sold?
SELECT
COUNT(*),
CASE
	WHEN total_amount < 20000 THEN 'Low price ticket'
	WHEN total_amount < 150000 THEN 'Mid price ticket'
	ELSE 'High price ticket'
END AS price_category
FROM bookings
GROUP BY price_category;


-- Challenge 2b:
-- You need to find out how many flights are scheduled
-- for departure in the following seasons:
-- Winter:    December, January, February
-- Spring:    March, April, May
-- Summer:    June, July, August
-- Fall:      September, October, November
SELECT
COUNT(*),
CASE
WHEN EXTRACT(Mon from scheduled_departure) IN (12, 1, 2) THEN 'Winter'
WHEN EXTRACT(Mon from scheduled_departure) IN (3, 4, 5) THEN 'Spring'
WHEN EXTRACT(Mon from scheduled_departure) IN (6, 7, 8) THEN 'Summer'
WHEN EXTRACT(Mon from scheduled_departure) IN (9, 10, 11) THEN 'Fall'
END AS seasons
FROM flights
GROUP BY seasons;



-- Challenge 4: REPLACE
-- Remove 'PG' and change the data type into INT
SELECT flight_no, REPLACE(flight_no, 'PG', '')::INT FROM flights;