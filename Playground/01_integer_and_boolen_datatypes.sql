-- ----------------------------------------------------- INTEGERS -----------------------------------------------------
CREATE TABLE books
(
	book_id SERIAL PRIMARY KEY,
	title VARCHAR(255) NOT NULL,
	no_of_pages SMALLINT NOT NULL CHECK (no_of_pages > 0)
);


CREATE TABLE cities
(
	city_id SERIAL PRIMARY KEY,
	name VARCHAR(255) NOT NULL,
	population INT NOT NULL CHECK (population > 0)
);


-- ----------------------------------------------------- BOOLEANS -----------------------------------------------------
CREATE TABLE stock_availability
(
	product_id INT PRIMARY KEY,
	available BOOL
);


INSERT INTO stock_availability
VALUES
	(100, TRUE),
	(200, FALSE),
	(300, 't'),
	(400, 'no'),
	(500, 'y'),
	(600, 'yes'),
	(700, 'n'),
	(800, 'true'),
	(900, 'false'),
	(1000, '1'),
	(1100, 'false'),
	(1200, '0'),
	(1300, 'true');


SELECT * FROM stock_availability WHERE available = 'n';

SELECT * FROM stock_availability WHERE available = '1';

SELECT * FROM stock_availability WHERE available;

SELECT * FROM stock_availability WHERE NOT available;

ALTER TABLE stock_availability
ALTER COLUMN available
SET DEFAULT FALSE;

INSERT INTO stock_availability (product_id)
VALUES (1400);