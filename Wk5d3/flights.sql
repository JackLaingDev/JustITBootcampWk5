-- This file contains various SQL Query statements in relation to the flights_db
-- The Queries are based on a set of given tasks during week 5 of the Just IT bootcamp

-- Checks DB connection is correct.
USE flights_db;
SELECT * FROM flights;

-- Tasks
-- Find all unique destinations.
SELECT DISTINCT destination FROM flights;

-- Show all flights that are currently delayed.
SELECT * FROM flights WHERE 
status LIKE "Delayed";

-- Find all flights going to Spain.
SELECT * FROM flights WHERE
country LIKE "Spain";

-- List all flights that are delayed and operated by British Airways.
SELECT * FROM flights WHERE
status LIKE "Delayed" AND airline LIKE "British Airways";

-- List the 5 earliest flights by departure time (accross all dates). Hint: use ORDER BY and LIMIT
SELECT * FROM flights
ORDER BY departure_time ASC
LIMIT 5;

-- How many total flights are in the database?
SELECT COUNT(*) AS "Total"
FROM flights;

-- Which airlines have more than 3 flights scheduled? Hint: use COUNT, GROUP BY and HAVING
SELECT COUNT(airline), airline FROM flights
GROUP BY airline
HAVING COUNT(airline) > 3;

-- Show the full details of the earliest flight. Hint: use a subquery with MIN
SELECT * FROM flights WHERE departure_time = (
    SELECT Min(departure_time) FROM flights
);
