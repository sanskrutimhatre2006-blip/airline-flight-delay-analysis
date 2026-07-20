-------------------------Flight Operation Overview----------------------------------------

--1 Which airlines operate the highest number of flights--------------------------------
SELECT COUNT(op_unique_carrier),op_unique_carrier,
COUNT(op_carrier_fl_num) AS total
FROM flights
GROUP BY op_unique_carrier
ORDER BY total DESC;
--The airline WW operated the highest number of flights

---------------------------------------------------------------------------------------------

--2 which airports handle the highest departure traffic?
SELECT origin,COUNT(*) AS total_dep FROM flights
GROUP BY origin
ORDER BY total_dep DESC;
-- ATL handled the highest departure traffic with 496 departing flights.

-------------------------------------------------------------------------------------------

--3 Which airport recieve the highest arrival traffic?
SELECT * FROM flights;
SELECT dest,COUNT(*) AS total FROM flights
GROUP BY dest
ORDER BY total DESC;
--ATL received the highest arrival traffic with 486 arriving flights

--------------------------------------------------------------------------------------------

--4 what are the busiest origin - destination routes?
SELECT origin,dest,
COUNT(*) AS total_flights FROM flights
GROUP BY origin , dest
ORDER BY total_flight DESC;
--The busiest flight route was LAX - JFK with 24 scheduled flights

----------------------------------------------------------------------------------

--5 How flights are distributed across months?-----------------------------------
SELECT month,COUNT(*) AS total_flights
FROM flights
GROUP BY month
ORDER BY month;
--flights operation were distributed across all twelvw months

------------------------------------------------------------------------------------------

--6 How flights are distributed across weekdays?------------------------------------------
SELECT day_of_week,COUNT(*) AS total_flights
FROM flights
GROUP BY day_of_week
ORDER BY day_of_week;
--flights operations were distributed across all days of the week

---------------------------------------------------------------------------------------------