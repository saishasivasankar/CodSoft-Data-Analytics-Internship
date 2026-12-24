# SQL Queries

## Overview
This folder contains the SQL queries used to perform descriptive and business-oriented analysis of hotel booking data.

## Files
- `hotel_booking_eda.sql`

## Database Details
- **Database:** `hotel_eda`
- **Table:** `hotel_bookings`
- **Tool:** MySQL Workbench
- **Imported Records:** 118,196

## SQL Analysis Performed

### 1. Dataset Overview
- Total record count.
- Unique combinations.
- Hotel types.
- Reservation status distribution.

### 2. Data Validation
- Missing-value checks.
- Repeated-combination checks.
- Dataset structure validation.

### 3. Descriptive Statistics
- Average lead time.
- Minimum and maximum ADR.
- Average guest counts.
- Average booking changes.

### 4. Booking Trends
- Monthly booking trends.
- Yearly booking trends.
- Hotel-wise monthly comparisons.

### 5. Customer Analysis
- Customer type distribution.
- Top booking countries.
- Repeated guest analysis.

### 6. Cancellation Analysis
- Hotel-wise cancellation rates.
- Lead-time-based cancellation analysis.
- Deposit-type cancellation analysis.
- Special-request analysis.

### 7. Outlier Analysis
- Unusual lead times.
- Unusual ADR values.
- Quartile calculation.
- IQR-based outlier detection.

## Confirmed SQL Validation Results

| Metric | Result |
|---|---:|
| Total Records | 118,196 |
| City Hotel | 78,136 |
| Resort Hotel | 40,060 |
| Check-Out | 73,976 |
| Canceled | 43,013 |
| No-Show | 1,207 |
| Missing Country | 488 |
| Missing Agent | 16,290 |
| Missing Company | 111,411 |

## Execution
Open `hotel_booking_eda.sql` in MySQL Workbench and execute the queries using the `hotel_eda` database.
