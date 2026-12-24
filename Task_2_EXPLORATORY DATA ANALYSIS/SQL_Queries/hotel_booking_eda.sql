-- ============================================
-- HOTEL BOOKING EXPLORATORY DATA ANALYSIS
-- Database: hotel_eda
-- Tool: MySQL Workbench
-- ============================================
use hotel_eda;

select * from hotel_bookings
limit 10;
-- SECTION 1: DATABASE AND DATASET OVERVIEW
select count(*) as total_record_count from hotel_bookings;
SELECT COUNT(*) AS total_rows,
       COUNT(DISTINCT
           CONCAT_WS('|',
               hotel,
               is_canceled,
               lead_time,
               arrival_date_year,
               arrival_date_month,
               arrival_date_day_of_month,
               adults,
               country
           )
       ) AS unique_combinations
FROM hotel_bookings;

SELECT hotel,
       COUNT(*) AS total_bookings
FROM hotel_bookings
GROUP BY hotel;

SELECT reservation_status,
       COUNT(*) AS total_bookings
FROM hotel_bookings
GROUP BY reservation_status;

-- SECTION 2: DATA VALIDATION AND DATA QUALITY

SELECT
    SUM(hotel IS NULL) AS missing_hotel,
    SUM(country IS NULL) AS missing_country,
    SUM(adr IS NULL) AS missing_adr,
    SUM(agent IS NULL) AS missing_agent,
    SUM(company IS NULL) AS missing_company
FROM hotel_bookings;

-- SECTION 3: DESCRIPTIVE STATISTICS

SELECT
    COUNT(*) AS total_records,
    MIN(arrival_date_year) AS first_year,
    MAX(arrival_date_year) AS last_year,
    COUNT(DISTINCT hotel) AS hotel_types,
    COUNT(DISTINCT reservation_status) AS status_types
FROM hotel_bookings;

SELECT COUNT(*) AS total_records,
       COUNT(*) - COUNT(DISTINCT CONCAT_WS('|',
           hotel, arrival_date_year,
           arrival_date_month,
           arrival_date_day_of_month,
           lead_time, adr
       )) AS repeated_combinations
FROM hotel_bookings;

SELECT
    COUNT(*) AS total_bookings,
    ROUND(AVG(lead_time), 2) AS avg_lead_time,
    MIN(lead_time) AS min_lead_time,
    MAX(lead_time) AS max_lead_time,

    ROUND(AVG(adr), 2) AS avg_daily_rate,
    MIN(adr) AS min_daily_rate,
    MAX(adr) AS max_daily_rate,

    ROUND(AVG(adults), 2) AS avg_adults,
    ROUND(AVG(children), 2) AS avg_children,

    ROUND(AVG(booking_changes), 2) AS avg_booking_changes
FROM hotel_bookings;

-- SECTION 4: HOTEL-WISE ANALYSIS

SELECT
    hotel,
    COUNT(*) AS total_bookings,
    ROUND(AVG(lead_time), 2) AS avg_lead_time,
    ROUND(AVG(adr), 2) AS avg_adr,
    ROUND(AVG(stays_in_weekend_nights +
              stays_in_week_nights), 2) AS avg_stay_nights
FROM hotel_bookings
GROUP BY hotel;

SELECT
    hotel,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS canceled_bookings,
    ROUND(
        SUM(is_canceled) * 100.0 / COUNT(*), 2
    ) AS cancellation_percentage
FROM hotel_bookings
GROUP BY hotel;

-- SECTION 5: BOOKING TRENDS (MONTHLY AND YEARLY)

SELECT
    arrival_date_month,
    COUNT(*) AS total_bookings
FROM hotel_bookings
GROUP BY arrival_date_month
ORDER BY FIELD(
    arrival_date_month,
    'January', 'February', 'March',
    'April', 'May', 'June',
    'July', 'August', 'September',
    'October', 'November', 'December'
);
SELECT
    arrival_date_year,
    COUNT(*) AS total_bookings
FROM hotel_bookings
GROUP BY arrival_date_year
ORDER BY arrival_date_year;

SELECT
    hotel,
    arrival_date_month,
    COUNT(*) AS total_bookings
FROM hotel_bookings
GROUP BY hotel, arrival_date_month
ORDER BY hotel,
    FIELD(arrival_date_month,
    'January', 'February', 'March', 'April',
    'May', 'June', 'July', 'August',
    'September', 'October', 'November', 'December');
    

-- SECTION 6: CUSTOMER BEHAVIOUR ANALYSIS

SELECT
    customer_type,
    COUNT(*) AS total_bookings,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM hotel_bookings), 2
    ) AS booking_percentage
FROM hotel_bookings
GROUP BY customer_type
ORDER BY total_bookings DESC;

SELECT
    country,
    COUNT(*) AS total_bookings
FROM hotel_bookings
WHERE country IS NOT NULL
GROUP BY country
ORDER BY total_bookings DESC
LIMIT 10;

SELECT
    is_repeated_guest,
    COUNT(*) AS total_bookings,
    ROUND(AVG(adr), 2) AS average_daily_rate
FROM hotel_bookings
GROUP BY is_repeated_guest;

SELECT *
FROM hotel_bookings
WHERE lead_time > 365
ORDER BY lead_time DESC
LIMIT 20;

SELECT
    MIN(adr) AS minimum_adr,
    MAX(adr) AS maximum_adr,
    AVG(adr) AS average_adr
FROM hotel_bookings;

SELECT *
FROM hotel_bookings
WHERE adr < 0 OR adr > 500
ORDER BY adr DESC
LIMIT 30;

SELECT
    CASE
        WHEN lead_time <= 30 THEN '0-30 Days'
        WHEN lead_time <= 90 THEN '31-90 Days'
        WHEN lead_time <= 180 THEN '91-180 Days'
        ELSE 'Above 180 Days'
    END AS booking_period,

    COUNT(*) AS total_bookings,

    SUM(is_canceled) AS cancellations,

    ROUND(
        SUM(is_canceled) * 100.0 / COUNT(*), 2
    ) AS cancellation_rate

FROM hotel_bookings
GROUP BY booking_period
ORDER BY MIN(lead_time);

SELECT
    deposit_type,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS canceled_bookings,

    ROUND(
        SUM(is_canceled) * 100.0 / COUNT(*), 2
    ) AS cancellation_rate

FROM hotel_bookings
GROUP BY deposit_type
ORDER BY cancellation_rate DESC;

SELECT
    market_segment,
    COUNT(*) AS total_bookings,
    ROUND(AVG(adr), 2) AS average_daily_rate,
    ROUND(AVG(lead_time), 2) AS average_lead_time

FROM hotel_bookings
GROUP BY market_segment
ORDER BY average_daily_rate DESC;

SELECT
    total_of_special_requests,
    COUNT(*) AS total_bookings,

    ROUND(
        SUM(is_canceled) * 100.0 / COUNT(*), 2
    ) AS cancellation_rate

FROM hotel_bookings
GROUP BY total_of_special_requests
ORDER BY total_of_special_requests;

-- SECTION 7: OUTLIER DETECTION

WITH quartiles AS (
    SELECT
        PERCENTILE_CONT(0.25)
        WITHIN GROUP (ORDER BY adr) OVER() AS Q1,

        PERCENTILE_CONT(0.75)
        WITHIN GROUP (ORDER BY adr) OVER() AS Q3

    FROM hotel_bookings
)
SELECT
    ROUND(MIN(Q1), 2) AS Q1,
    ROUND(MIN(Q3), 2) AS Q3,
    ROUND(MIN(Q3) - MIN(Q1), 2) AS IQR,
    ROUND(MIN(Q1) - 1.5 * (MIN(Q3) - MIN(Q1)), 2) AS lower_bound,
    ROUND(MIN(Q3) + 1.5 * (MIN(Q3) - MIN(Q1)), 2) AS upper_bound
FROM quartiles;

-- SECTION 8: IQR STATISTICAL OUTLIER ANALYSIS

WITH quartiles AS (
    SELECT
        PERCENTILE_CONT(0.25)
        WITHIN GROUP (ORDER BY adr) OVER() AS Q1,
        PERCENTILE_CONT(0.75)
        WITHIN GROUP (ORDER BY adr) OVER() AS Q3
    FROM hotel_bookings
),
bounds AS (
    SELECT
        MIN(Q1) - 1.5 * (MIN(Q3) - MIN(Q1)) AS lower_bound,
        MIN(Q3) + 1.5 * (MIN(Q3) - MIN(Q1)) AS upper_bound
    FROM quartiles
)
SELECT
    COUNT(*) AS outlier_count
FROM hotel_bookings
CROSS JOIN bounds
WHERE adr < lower_bound OR adr > upper_bound;