 Airline Flight Delay & Operational Performance Analysis (2024)

# Project Overview

 The goal of this project is to understand airline performance throughout 2024 by analyzing flight operations, delays, cancellations, and airport activity. Using SQL, I explored the dataset to answer different business questions and identify patterns that affect airline performance.
 This project helped me improve my SQL skills while learning how to analyze a real-world aviation dataset and turn raw data into meaningful business insights.

# Project Objective

 The main objectives of this project are to:

 - Understand airline operations using real flight data.
 - Analyze flight delays and identify their main causes.
 - Compare airline performance.
 - Find the busiest airports and flight routes.
 - Study cancellation and diversion patterns.
 - Build an interactive Power BI dashboard to present the findings.

# Dataset Information

 - Dataset: airline_flight_data_2024.csv
 - Total Records: 10,000
 - Total Columns: 35
 - Time Period: January 2024 to December 2024

 Each row in the dataset represents a flight and includes details such as the airline, origin and destination airports, departure and arrival times, delays, cancellations, distance, and other operational information.

# Data Cleaning

 Before starting the analysis, I cleaned and checked the dataset to make sure it was ready for SQL analysis and Power BI visualization.

 The following steps were performed:
 - Checked for duplicate records (none were found).
 - Reviewed missing values.
 - Converted the flight date into PostgreSQL date format.
 - Verified that the data types were correct.
 - Confirmed that missing values related to cancelled flights were expected and did not affect the analysis.

# Tools Used

 - Microsoft Excel
 - PostgreSQL
 - Power BI
 - GitHub

# Analysis Performed

 To better understand the dataset, I divided the analysis into different sections.

 1. Dataset Understanding

 I explored the dataset to understand its structure, reporting period, airlines, airports, and overall data quality.

 2. Flight Operations

 I analyzed airline activity, airport traffic, busiest routes, and how flights were distributed throughout the year.

 3. On-Time Performance

 I compared airlines and airports based on departure and arrival delays to identify the best and worst performers.

 4. Delay Analysis

 I studied different types of delays, including carrier delays, weather delays, NAS delays, security delays, and late aircraft delays.

 5. Cancellation and Diversion Analysis

 I analyzed cancellation rates, cancellation reasons, diverted flights, and the airports with the highest number of cancellations.

 6. Flight Duration and Distance

 I identified the longest routes, longest flight durations, and explored whether flight distance had any impact on delays.

 7. Advanced Operational Insights

 Finally, I ranked airlines based on on-time performance, compared airline delay performance with the overall average, and analyzed monthly delay trends.

# Key Findings

 Some important insights from the analysis are:

 - The dataset contains 10,000 flight records with no duplicate entries.
 - Airline WW operated the highest number of flights.
 - ATL was the busiest airport for both departures and arrivals.
 - LAX–JFK was the busiest flight route.
 - Airline YX had the lowest average departure and arrival delays.
 - Approximately 62.21% of flights departed on time or earlier than scheduled.
 - Late aircraft delay was the biggest contributor to overall delays.
 - Airline NK had the highest cancellation rate.
 - Only 0.42% of flights were diverted.
 - BOS–HNL was the longest route in terms of both flight duration and distance.

# What I Learned

 Working on this project helped me understand how airline operations are analyzed using data. I learned how to clean data, write SQL queries to answer business questions, and convert raw data into meaningful insights. It also improved my understanding of SQL concepts such as grouping, aggregation, conditional calculations, and business-focused analysis.

 More importantly, this project taught me how to think like a data analyst by exploring data, identifying patterns, and presenting insights in a way that helps answer business questions.

# Conclusion

 This project gave me practical experience in completing an end-to-end data analysis workflow using Excel, PostgreSQL, and Power BI. Instead of only writing SQL queries, I focused on understanding business questions and using data to answer them. Overall, this project strengthened both my technical skills and my ability to communicate insights through data analysis and visualization.