------------------------------ON TIME PERFORMANCE ANALYSIS----------------------------------

--1 which airline has the lowest avg departure delay?
SELECT op_unique_carrier,ROUND(AVG(dep_delay)) AS avg_delay
FROM flights
GROUP BY op_unique_carrier 
ORDER BY avg_delay ASC;
--Airlinne YX recorded the lowest average departure delay

--------------------------------------------------------------------------------------------

--2 which airline has the lowest avg arrival delay?
SELECT op_unique_carrier,ROUND(AVG(arr_delay)) AS avg_arr_delay
FROM flights
GROUP BY op_unique_carrier 
ORDER BY avg_arr_delay ASC;
--Airline YX recorded the lowest avg arrival delay(-3 minutes)

------------------------------------------------------------------------------------------

--3 which airport experience the highest average departure delay?
SELECT origin,ROUND(AVG(dep_delay)) AS avg_delay
FROM flights
GROUP BY origin 
ORDER BY avg_delay DESC;
--VCT airport experienced the highest avg departure delay (154 minutes)

-------------------------------------------------------------------------------------------

--4 which airport has the lowest avg arrival delay?
SELECT origin,ROUND(AVG(arr_delay)) AS avg_arr_delay
FROM flights
GROUP BY origin
HAVING (AVG(arr_delay)) IS NOT NULL
ORDER BY avg_arr_delay ASC;
--AEX airport recorded the lowest avg arrival(-32 minutes) indicating
--the earliest avg arrivals

-------------------------------------------------------------------------------------------

--5 which routes are more frequently delay?
SELECT origin,dest,COUNT(*) AS delayed_flights FROM flights
WHERE dep_delay > 0
GROUP BY origin,dest
ORDER BY delayed_flights DESC;
--SEA-ANC route recorded the highest number of delayed departures

-------------------------------------------------------------------------------------------

--6 what percentage of flights depart on time 
SELECT ROUND(COUNT(CASE WHEN dep_delay <= 0 THEN 1 END) * 100.0 / COUNT(*),2)
AS on_time_departure_percentage
FROM flights;
--Approx 62.21% of flights departed of time or earlier than scheduled

-------------------------------------------------------------------------------------------
