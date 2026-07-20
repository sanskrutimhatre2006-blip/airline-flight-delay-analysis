----------------------Cancellations & Diversion Analysis-------------------------------------

--1 which airlines have the highest cancellation rate?
SELECT op_unique_carrier,ROUND(COUNT(CASE WHEN cancelled = 1 THEN 1 END) * 100.0 / COUNT(*),2) AS cancellation_rate
FROM flights
GROUP BY op_unique_carrier
ORDER BY cancellation_rate DESC;
--The NK recorded the highest cancellation rate 2.77%

----------------------------------------------------------------------------------------------

--2 which airport experience the most cancellation ?
SELECT * FROM flights;
SELECT origin,SUM(cancelled) AS total_cancelled_flights FROM flights
GROUP BY origin
ORDER BY total_cancelled_flights DESC;
--DFW experience the highest number of cancelled departures

-------------------------------------------------------------------------------------------

--3 what are the most common cancellation reasons?
SELECT cancellation_code,COUNT(*) AS cancelled_flights
FROM flights
WHERE cancelled = 1
GROUP BY cancellation_code
ORDER BY total_cancellations DESC;
--weather related cancellation(code B) were the most common cancellation reason

------------------------------------------------------------------------------------------

--4 which routes are cancelled most often?
SELECT origin,dest,SUM(cancelled) AS total FROM flights
GROUP BY origin,dest
ORDER BY total DESC;
--The SAT - EWR route experienced the highest number of cancellations.

--------------------------------------------------------------------------------------------

--5 How frequently are flights diverted?
SELECT ROUND(COUNT(CASE WHEN diverted = 1 THEN 1 END) * 100.0 / COUNT(*),2)
AS diversion_rate
FROM flights;
--approx 0.42% of flights were diverted

--------------------------------------------------------------------------------------------


