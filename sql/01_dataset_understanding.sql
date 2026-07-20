----------------DATASET UNDERSTANDING & INITIAL ASSESSMENT---------------------------

--1.How many flight records are available in the dataset?
SELECT COUNT(*) AS total_records FROM flights;
--The dataset contain 10,000 flight records.

------------------------------------------------------------------------------------

--2.What is reporting period covered by the dataset?
SELECT MIN(fl_date) AS start_date,
MAX(fl_date) AS end_date FROM flights;
--The dataset covers period from (24-01-01) (2024-12-31).

-----------------------------------------------------------------------------------

--3.How many airlines are represented ?
SELECT DISTINCT op_unique_carrier AS total_airlines FROM flights;
--A total of 15 airlines are represented in the table.

----------------------------------------------------------------------------------

--4.How many unique origin and destination airports are included?
SELECT COUNT (DISTINCT origin)FROM flights;
SELECT COUNT (DISTINCT dest)FROM flights;
--The dataset includes 284 origin airport and 287 destination airport

---------------------------------------------------------------------------------

--5.what proportion of flight were cancelled or diverted?
SELECT COUNT(*),SUM(cancelled) AS cancelled_flights,
SUM(diverted) AS diverted_flights
FROM Flights;
--out of 10000 flights 122 were cancelled and 42 were diverted.

---------------------------------------------------------------------------------

--6.Are there any unusual value in delay-related ccolumns?
SELECT 
MIN (dep_delay),
MAX (dep_delay),
MIN (arr_delay),
MAX (arr_delay)
FROM flights;
--Delay columns contain both early (negative) and late(positive values) with ni abnormal
--or invalid delay values identified.

------------------------------------------------------------------------------------

--7.Evaluate the overall completeness of dataset
-- The dataset is complete and suitable for analysis. 
--Missing values are primarily associated with cancelled flights and are expected.