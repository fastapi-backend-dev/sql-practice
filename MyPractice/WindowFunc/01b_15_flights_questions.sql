-- Q2. Find the Two Most Expensive Tickets for Each Flight

-- Database: Flights
-- Table: ticket_flights

-- Write a query to:

-- Display ticket_no, flight_id, and amount.
-- Find tickets having the two highest distinct prices for each flight.
-- Include all tickets tied at those prices.
SELECT * FROM
(
	SELECT
		ticket_no, flight_id, amount,
		DENSE_RANK() OVER(PARTITION BY flight_id ORDER BY amount DESC) AS rnk
	FROM
		ticket_flights
)
	WHERE rnk IN (1, 2);





-- Q4. Calculate Running Total of Ticket Sales by Fare Category

-- Database: Flights
-- Table: ticket_flights

-- Write a query to:

-- Display ticket_no, flight_id, fare_conditions, and amount.
-- Calculate the cumulative ticket sales amount separately for each fare category.
-- Arrange calculations by flight_id and ticket_no.
SELECT
ticket_no, flight_id, fare_conditions, amount,
SUM(amount) OVER(PARTITION BY fare_conditions ORDER BY flight_id, ticket_no)
FROM ticket_flights;




-- Q6. Find the Next Ticket Price

-- Database: Flights
-- Table: ticket_flights

-- Write a query to:

-- Display ticket_no, flight_id, and amount.
-- Show the amount of the following ticket for the same flight.
-- Arrange tickets by ticket_no.
SELECT
ticket_no, flight_id, amount,
LEAD(amount) OVER(PARTITION BY flight_id)
FROM ticket_flights
ORDER BY 1;



-- Q8. Find Flights with Above-Average Ticket Prices
-- Database: Flights
-- Table: ticket_flights
-- Write a query to:
-- Display ticket_no, flight_id, and amount.
-- Calculate the average ticket price for each flight.
-- Return only tickets whose amount exceeds their flight's average ticket price.
SELECT * FROM
(
	SELECT
	ticket_no, flight_id, amount,
	AVG(amount) OVER(PARTITION BY flight_id) AS avg_amt
	FROM ticket_flights
)
WHERE amount > avg_amt;




-- Q10. Rank Flights by Scheduled Arrival
-- Database: Flights
-- Table: flights
-- Write a query to:
-- Display flight_id, arrival_airport, and scheduled_arrival.
-- Rank flights from earliest to latest scheduled arrival.
-- Calculate rankings separately for each arrival airport.
-- Assign the same rank to flights with identical arrival times.
SELECT
flight_id, arrival_airport, scheduled_arrival,
RANK() OVER(PARTITION BY arrival_airport ORDER BY scheduled_arrival)
FROM flights;



-- Q12. Calculate Running Count of Boarding Passes
-- Database: Flights
-- Table: boarding_passes
-- Write a query to:
-- Display ticket_no, flight_id, and boarding_no.
-- Calculate the cumulative number of boarding passes issued.
-- Arrange calculations by flight_id and boarding_no, followed by ticket_no.
SELECT
ticket_no, flight_id, boarding_no,
COUNT(*) OVER(ORDER BY flight_id, boarding_no, ticket_no)
FROM boarding_passes;




-- Q14. Calculate Total Ticket Sales by Fare Category
-- Database: Flights
-- Table: ticket_flights
-- Write a query to:
-- Display ticket_no, fare_conditions, and amount.
-- Calculate the total ticket sales amount for each fare category.
-- Display the category total alongside every ticket.
SELECT
ticket_no, fare_conditions, amount,
SUM(amount) OVER(PARTITION BY fare_conditions)
FROM ticket_flights;




-- Q16. Find the Previous Booking Date
-- Database: Flights
-- Table: bookings
-- Write a query to:
-- Display book_ref, book_date, and total_amount.
-- Display the booking date of the preceding booking.
-- Arrange bookings by book_date and book_ref.
SELECT
book_ref, book_date, total_amount,
LAG(book_date) OVER(ORDER BY book_date, book_ref)
FROM bookings;