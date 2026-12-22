SELECT
	'2027-02-08'::DATE AS date_value,
	'12:30:45'::TIME AS time_value,
	'2027-02-08 12:30:45'::TIMESTAMP AS timestamp_value,
	'2027-02-08 12:30:45+05:30'::TIMESTAMPTZ AS timestamptz_value,
	'1 month'::INTERVAL AS interval_value;



CREATE TABLE conference_sessions
(
	session_id SERIAL PRIMARY KEY,
	session_title TEXT NOT NULL,
    session_date DATE NOT NULL,
	start_time TIMESTAMPTZ NOT NULL,
	planned_duration INTERVAL NOT NULL,
	finish_time TIMESTAMPTZ
);

-- DROP TABLE conference_sessions;



INSERT INTO conference_sessions (session_title, session_date, start_time, planned_duration, finish_time)
VALUES
    ('Keynote Speech', '2024-05-15', '2024-05-15 09:00:00+00', '2 hours', '2024-05-15 11:30:00+00'),
    ('Data Science Workshop', '2024-05-16', '2024-05-16 11:00:00+00', '3 hours', '2024-05-16 14:00:00+00'),
    ('AI Panel Discussion', '2024-05-17', '2024-05-17 14:00:00+00', '1.5 hours', '2024-05-17 15:20:00+00');


SELECT * FROM conference_sessions;


SELECT session_title, start_time
FROM conference_sessions
WHERE session_date = '2024-05-16';


SELECT session_title, planned_duration, finish_time - start_time AS actual_duration
FROM conference_sessions
WHERE (finish_time - start_time) > planned_duration;


SELECT AVG(finish_time - start_time) AS avg_duration
FROM conference_sessions;



SELECT
    a.session_title AS session_a,
    b.session_title AS session_b,
    a.start_time as session_a_start,
    b.start_time as session_b_start
FROM conference_sessions a, conference_sessions b
WHERE a.session_id < b.session_id
AND (a.start_time, a.planned_duration) OVERLAPS (b.start_time, b.planned_duration);



CREATE TABLE time_example (
    ts TIMESTAMP,
    tstz_cet TIMESTAMPTZ,
    tstz_ist TIMESTAMPTZ
);

INSERT INTO time_example (ts, tstz_cet, tstz_ist)
VALUES
    ('2024-01-01 09:00:00+05:30', '2024-01-01 09:00:00+01:00', '2024-01-01 09:00:00+05:30');



SHOW TIMEZONE;



SELECT * FROM time_example;