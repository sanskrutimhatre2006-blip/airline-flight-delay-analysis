------------------------Flight Duration & Distance Analysis----------------------------------

--1 Which routes have the longest scheduled flight time?
SELECT origin,dest,AVG(crs_elapsed_time) AS scheduled_flight_time
FROM flights
GROUP BY origin, dest
ORDER BY scheduled_flight_time DESC
LIMIT 1;
--The BOS-HNL route had the longest scheduled flight duration(658 minutes).

------------------------------------------------------------------------------------------------

--2 Which routes has longest actual flight Time
SELECT origin,dest,MAX(actual_elapsed_time) AS actual_flight_time
FROM flights
WHERE actual_elapsed_time IS NOT NULL 
GROUP BY origin,dest
ORDER BY actual_flight_time DESC
LIMIT 1;
--BOS-HNL route recorded the longest actual flight duration(691 min).

-------------------------------------------------------------------------------------------

--3 Which flight cover the greatest distance?
SELECT origin,dest,op_unique_carrier,MAX(distance) FROM flights
GROUP BY origin,dest,op_unique_carrier
ORDER BY MAX(distance) DESC
LIMIT 1;
--BOS-HNL route operated by DL covered the greatest distance(5094 miles).

------------------------------------------------------------------------------------------

--4 Is there any relationship distance and delay?
SELECT distance,ROUND(AVG(dep_delay),2) AS avg_departure_delay,
ROUND(AVG(arr_delay),2) AS avg_arrival_delay
FROM flights
GROUP BY distance
ORDER BY distance;
-- Average departure and arrival delays were analyzed across 
--different flight distances to identify any relationship between distance and delays.
-------------------------------------------------------------------------------------------

