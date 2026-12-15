-- Challenge 1
-- The flight company is trying to find out what their most popular
-- seats are.
-- Try to find out which seat has been chosen most frequently.
-- Make sure all seats are included even if they have never been
-- booked.
SELECT s.seat_no, COUNT(*)
FROM seats s
LEFT JOIN boarding_passes bp ON s.seat_no = bp.seat_no
GROUP BY s.seat_no
ORDER BY COUNT(*) DESC;

-- Are there seats that have never been booked?
SELECT bp.*
FROM seats s
LEFT JOIN boarding_passes bp ON s.seat_no = bp.seat_no
WHERE bp.seat_no IS NULL;




-- Challenge 2
-- Try to find out which line (A, B, ... , H) has been chosen most
-- frequently.
SELECT RIGHT(s.seat_no, 1), COUNT(*)
FROM seats s
LEFT JOIN boarding_passes bp ON s.seat_no = bp.seat_no
GROUP BY RIGHT(s.seat_no, 1)
ORDER BY COUNT(*) DESC;

-- Just extra practice
SELECT fare_conditions, COUNT(*)
FROM seats s
LEFT JOIN boarding_passes bp ON s.seat_no = bp.seat_no
GROUP BY fare_conditions
ORDER BY COUNT(*) DESC;


-- Challenge 5
-- Using the boarding_passes/seats table and the ticket_flights table, write a SQL query to find the average price
-- (amount) for each individual seat by joining the tables on the multiple columns needed to uniquely
-- identify rows across flights.
-- Tables involved: Boarding_passes/seats table (containing seat number, ticket number, and flight ID) and
-- the ticket_flights table (containing ticket price/amount per flight).
-- Key requirement: Join on both matching key columns rather than a single column, then compute the average amount per seat.
SELECT seat_no, ROUND(AVG(amount), 2) AS avg_amt
FROM ticket_flights tf
LEFT JOIN boarding_passes bp ON tf.ticket_no = bp.ticket_no AND tf.flight_id = bp.flight_id
GROUP BY seat_no
ORDER BY avg_amt DESC;




-- Challenge 6   (Not able to solve)
-- The airline company wants to understand in which category they sell most
-- tickets.
-- How many people choose seats in the category
-- - Business
-- - Economy or
-- - Comfort?
-- Hint: Use the tables seats, flights and boarding_passes.
SELECT fare_conditions, COUNT(*)
FROM seats s
JOIN
flights f ON s.aircraft_code = f.aircraft_code
JOIN boarding_passes bp ON f.flight_id = bp.flight_id
GROUP BY fare_conditions
ORDER BY 2 DESC;



-- More Challenges
-- Question 1:
-- Which passenger (passenger_name) has spent most amount in their bookings (total_amount)?
SELECT passenger_name, SUM(total_amount)
FROM tickets t
JOIN bookings b ON t.book_ref = b.book_ref
GROUP BY passenger_name
ORDER BY 2 DESC;
-- Answer: ALEKSANDR IVANOV with 80964000.


-- Question 2:
-- Which fare_condition has ALEKSANDR IVANOV used the most?
SELECT fare_conditions, COUNT(*)
FROM tickets t
JOIN
ticket_flights tf ON t.ticket_no = tf.ticket_no AND passenger_name = 'ALEKSANDR IVANOV'
GROUP BY fare_conditions
ORDER BY 2 DESC;
-- Answer: Economy 2131 times.