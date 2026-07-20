----------------------Advanced Operational Insight-----------------------------------------

--1 Rank airlines based on on-time performance?
SELECT op_unique_carrier,ROUND(COUNT(CASE WHEN dep_delay <= 0 THEN 1 END) * 100.0 / COUNT(*),2) 
AS on_time_performance
FROM flights
GROUP BY op_unique_carrier
ORDER BY on_time_performance DESC;
--Airline YX ranked highest in on-time departure performance

---------------------------------------------------------------------------------------------
--2 Rank airport by operational efficieny
SELECT origin,ROUND(AVG(dep_delay),2) AS avg_departure_delay
FROM flights
WHERE dep_delay IS NOT NULL
GROUP BY origin
ORDER BY avg_departure_delay ASC;
-- Airports were ranked based on their average
--departure delay to evaluate operational efficiency.

----------------------------------------------------------------------------------------------

--3 Identify the top 10 worst delayed flights
SELECT origin,dest,op_unique_carrier,dep_delay,arr_delay
FROM flights
ORDER BY dep_delay DESC
LIMIT 10;
-- The ten flights with the highest departure 
--delays were identified for further operational analysis.

----------------------------------------------------------------------------------------------

--4 calculate each airline's contributed to total flights
SELECT op_unique_carrier,COUNT(*) AS total_flights,
ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM flights),2)
AS contribution_percentage
FROM flights
GROUP BY op_unique_carrier
ORDER BY contribution_percentage DESC;
-- Each airline's contribution to the total number of flights was calculated.

--------------------------------------------------------------------------------------------

--5 compare each airline's avg delay against the overall avg
SELECT op_unique_carrier,ROUND(AVG(dep_delay),2) AS airline_avg_delay,
(SELECT ROUND(AVG(dep_delay),2) FROM flights) AS overall_avg_delay
FROM flights
GROUP BY op_unique_carrier
ORDER BY airline_avg_delay;
--Airline avg departure delays were compared with the overall dataset avg

---------------------------------------------------------------------------------------------

--6 Identify airlines performing better than the industry avg
SELECT op_unique_carrier,ROUND(AVG(dep_delay),2) AS avg_delay
FROM flights
GROUP BY op_unique_carrier
HAVING AVG(dep_delay) <
(SELECT AVG(dep_delay)
   FROM flights )
ORDER BY avg_delay;
--Airlines performing better than the overall avg departure delay were identified

-------------------------------------------------------------------------------------------

--7 Calculate month-over-month changes in average delays
SELECT month,ROUND(AVG(dep_delay),2) AS avg_departure_delay
FROM flights
GROUP BY month
ORDER BY month;
--Monthly  avg departure delays were analyzed to observe delay trends throughout the year

-------------------------------------------------------------------------------------------
