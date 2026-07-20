-----------------------------Delay Cause Analysis--------------------------------------------

--4.1 which delay type contributes the most overall
SELECT * FROM flights;
SELECT SUM(carrier_delay) AS carrier_delay,
SUM(weather_delay) AS weather_delay,
SUM(nas_delay) AS nas_delay,
SUM(security_delay) AS security_delay,
SUM(late_aircraft_delay) AS late_aircraft_delay
FROM flights 
--Late Aircraft delay was the largest contributor to overall flight delays

--------------------------------------------------------------------------------------------

--4.2 Which airlines are most affected by weather delays?
SELECT op_unique_carrier,SUM(weather_delay) AS weather_delay
FROM flights
WHERE weather_delay > 0
GROUP BY op_unique_carrier
ORDER BY weather_delay DESC;
--Airline OO experience the highest total weather-related delays.

----------------------------------------------------------------------------------------------

--4.3 Which airport experience the highest NAS delays?
SELECT origin,SUM(nas_delay) AS nas_delay
FROM flights
WHERE nas_delay > 0
GROUP BY origin
ORDER BY nas_delay DESC;
--ATL airport recorded the highest total NAS delay

--------------------------------------------------------------------------------------------

--4.4 which routes have the highest late aircraft delays?
SELECT origin,dest,SUM(late_aircraft_delay) AS late_aircraft_delay
FROM flights
WHERE late_aircraft_delay > 0
GROUP BY origin, dest
ORDER BY late_aircraft_delay DESC;
--ICT-IAH route experience the highest late aircraft delay

-------------------------------------------------------------------------------------------

--4.5 compare delay causes across airline
SELECT op_unique_carrier,
SUM(carrier_delay) AS carrier_delay,
SUM(weather_delay) AS weather_delay,
SUM(nas_delay) AS nas_delay,
SUM(security_delay) AS security_delay,
SUM(late_aircraft_delay) AS late_aircraft_delay
FROM flights
GROUP BY op_unique_carrier
ORDER BY op_unique_carrier;
-- Delay causes were compared across all airlines to evaluate operational performance.

------------------------------------------------------------------------------------------------

 