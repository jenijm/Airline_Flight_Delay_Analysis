-- Airline Flight Delay Analysis
-- Database: airline_analytics
-- Table: airline_flights
-- Dataset: January 2025
-- Purpose: SQL-based business analysis

-- Q1: Overall Flight Operations Summary

SELECT
    COUNT(*) AS total_flights,
    SUM(CASE WHEN Cancelled = 0 AND Diverted = 0 THEN 1 ELSE 0 END) AS completed_flights,
    SUM(CASE WHEN Cancelled = 1 THEN 1 ELSE 0 END) AS cancelled_flights,
    SUM(CASE WHEN Diverted = 1 THEN 1 ELSE 0 END) AS diverted_flights
FROM airline_flights;
-- Q2: Flight volume and average arrival delay by day

SELECT
    DayOfWeek,
    COUNT(*) AS total_flights,
    ROUND(AVG(ArrDelay), 2) AS avg_arrival_delay
FROM airline_flights
WHERE Cancelled = 0
  AND Diverted = 0
GROUP BY DayOfWeek
ORDER BY avg_arrival_delay DESC;


-- Q3: Top 10 airports by flight cancellations

SELECT
    Origin,
    COUNT(*) AS total_cancellations
FROM airline_flights
WHERE Cancelled = 1
GROUP BY Origin
ORDER BY total_cancellations DESC
LIMIT 10;


-- Q4: Main reasons for flight delays

SELECT
    'Carrier' AS delay_cause,
    SUM(COALESCE(CarrierDelay, 0)) AS total_delay_minutes
FROM airline_flights

UNION ALL

SELECT
    'Weather',
    SUM(COALESCE(WeatherDelay, 0))
FROM airline_flights

UNION ALL

SELECT
    'NAS',
    SUM(COALESCE(NASDelay, 0))
FROM airline_flights

UNION ALL

SELECT
    'Security',
    SUM(COALESCE(SecurityDelay, 0))
FROM airline_flights

UNION ALL

SELECT
    'Late Aircraft',
    SUM(COALESCE(LateAircraftDelay, 0))
FROM airline_flights

ORDER BY total_delay_minutes DESC;

-- Q5: Average arrival delay by airline

SELECT
    Reporting_Airline AS airline,
    COUNT(*) AS total_flights,
    ROUND(AVG(ArrDelay), 2) AS avg_arrival_delay
FROM airline_flights
WHERE Cancelled = 0
  AND Diverted = 0
  AND ArrDelay IS NOT NULL
GROUP BY Reporting_Airline
ORDER BY avg_arrival_delay DESC;
-- Q6: Top 10 routes with highest average arrival delay

SELECT
    Origin,
    Dest,
    COUNT(*) AS total_flights,
    ROUND(AVG(ArrDelay), 2) AS avg_arrival_delay
FROM airline_flights
WHERE Cancelled = 0
  AND Diverted = 0
  AND ArrDelay IS NOT NULL
GROUP BY Origin, Dest
HAVING COUNT(*) >= 100
ORDER BY avg_arrival_delay DESC
LIMIT 10;

-- Q7: Flight cancellation rate by airline

SELECT
    Reporting_Airline AS airline,
    COUNT(*) AS total_flights,
    SUM(CASE WHEN Cancelled = 1 THEN 1 ELSE 0 END) AS cancelled_flights,
    ROUND(
        SUM(CASE WHEN Cancelled = 1 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS cancellation_rate
FROM airline_flights
GROUP BY Reporting_Airline
ORDER BY cancellation_rate DESC;

-- Q8: Total flight volume by airline

SELECT
    Reporting_Airline AS airline,
    COUNT(*) AS total_flights
FROM airline_flights
GROUP BY Reporting_Airline
ORDER BY total_flights DESC;

-- Q9: Top 10 busiest origin airports

SELECT
    Origin AS airport,
    COUNT(*) AS total_departures
FROM airline_flights
GROUP BY Origin
ORDER BY total_departures DESC
LIMIT 10;

-- Q10: Top 10 busiest destination airports

SELECT
    Dest AS airport,
    COUNT(*) AS total_arrivals
FROM airline_flights
GROUP BY Dest
ORDER BY total_arrivals DESC
LIMIT 10;

-- Q11: On-time arrival percentage by airline

SELECT
    Reporting_Airline AS airline,
    COUNT(*) AS total_flights,
    ROUND(
        SUM(CASE WHEN ArrDelay <= 15 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(ArrDelay),
        2
    ) AS on_time_percentage
FROM airline_flights
WHERE Cancelled = 0
  AND Diverted = 0
  AND ArrDelay IS NOT NULL
GROUP BY Reporting_Airline
ORDER BY on_time_percentage DESC;

-- Q12: Top 10 destination airports by average arrival delay

SELECT
    Dest AS airport,
    COUNT(*) AS total_flights,
    ROUND(AVG(ArrDelay), 2) AS avg_arrival_delay
FROM airline_flights
WHERE Cancelled = 0
  AND Diverted = 0
  AND ArrDelay IS NOT NULL
GROUP BY Dest
HAVING COUNT(*) >= 100
ORDER BY avg_arrival_delay DESC
LIMIT 10;

-- Q13: Top 10 origin airports by average arrival delay

SELECT
    Origin AS airport,
    COUNT(*) AS total_flights,
    ROUND(AVG(ArrDelay), 2) AS avg_arrival_delay
FROM airline_flights
WHERE Cancelled = 0
  AND Diverted = 0
  AND ArrDelay IS NOT NULL
GROUP BY Origin
HAVING COUNT(*) >= 100
ORDER BY avg_arrival_delay DESC
LIMIT 10;

-- Q14: Average departure delay by airline

SELECT
    Reporting_Airline AS airline,
    COUNT(*) AS total_flights,
    ROUND(AVG(DepDelay), 2) AS avg_departure_delay
FROM airline_flights
WHERE Cancelled = 0
  AND DepDelay IS NOT NULL
GROUP BY Reporting_Airline
ORDER BY avg_departure_delay DESC;

-- Q15: Average departure delay by scheduled departure hour

SELECT
    FLOOR(CRSDepTime / 100) AS departure_hour,
    COUNT(*) AS total_flights,
    ROUND(AVG(DepDelay), 2) AS avg_departure_delay
FROM airline_flights
WHERE Cancelled = 0
  AND DepDelay IS NOT NULL
  AND CRSDepTime IS NOT NULL
GROUP BY departure_hour
ORDER BY departure_hour;

-- Q16: Flight cancellation reasons distribution

SELECT
    CASE
        WHEN CancellationCode = 'A' THEN 'Carrier'
        WHEN CancellationCode = 'B' THEN 'Weather'
        WHEN CancellationCode = 'C' THEN 'National Air System'
        WHEN CancellationCode = 'D' THEN 'Security'
        ELSE 'Unknown'
    END AS cancellation_reason,
    COUNT(*) AS total_cancellations
FROM airline_flights
WHERE Cancelled = 1
GROUP BY CancellationCode
ORDER BY total_cancellations DESC;

-- Q17: Average flight distance by airline

SELECT
    Reporting_Airline AS airline,
    COUNT(*) AS total_flights,
    ROUND(AVG(Distance), 2) AS avg_distance_miles
FROM airline_flights
WHERE Cancelled = 0
  AND Distance IS NOT NULL
GROUP BY Reporting_Airline
ORDER BY avg_distance_miles DESC;

-- Q18: Average airtime by airline

SELECT
    Reporting_Airline AS airline,
    COUNT(*) AS total_flights,
    ROUND(AVG(AirTime), 2) AS avg_airtime_minutes
FROM airline_flights
WHERE Cancelled = 0
  AND Diverted = 0
  AND AirTime IS NOT NULL
GROUP BY Reporting_Airline
ORDER BY avg_airtime_minutes DESC;

-- Q19: Flight cancellation rate by day of week

SELECT
    DayOfWeek,
    COUNT(*) AS total_flights,
    SUM(CASE WHEN Cancelled = 1 THEN 1 ELSE 0 END) AS cancelled_flights,
    ROUND(
        SUM(CASE WHEN Cancelled = 1 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS cancellation_rate
FROM airline_flights
GROUP BY DayOfWeek
ORDER BY cancellation_rate DESC;

-- Q20: Flight delay rate by airline

SELECT
    Reporting_Airline AS airline,
    COUNT(*) AS total_flights,
    SUM(CASE WHEN ArrDelay > 15 THEN 1 ELSE 0 END) AS delayed_flights,
    ROUND(
        SUM(CASE WHEN ArrDelay > 15 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS delay_rate
FROM airline_flights
WHERE Cancelled = 0
  AND Diverted = 0
  AND ArrDelay IS NOT NULL
GROUP BY Reporting_Airline
ORDER BY delay_rate DESC;
