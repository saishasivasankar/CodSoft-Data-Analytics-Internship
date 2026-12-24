# Hotel Booking Exploratory Data Analysis (EDA)

## 1. Project Overview

This project explores hotel booking data to understand booking patterns, customer behaviour, cancellations, room pricing, and unusual observations. The analysis uses **MySQL Workbench** for SQL-based exploration and **Python** (Pandas, NumPy, Matplotlib, and Seaborn) in Google Colab for statistical analysis and visualisation.

The goal is to turn booking data into useful information that could support hotel management decisions.

## 2. Project Objectives

- Examine the structure and quality of the hotel booking dataset.
- Calculate descriptive statistics for important variables.
- Explore monthly and yearly booking trends.
- Compare City Hotel and Resort Hotel booking patterns.
- Study customer types, countries, repeat guests, and booking channels.
- Investigate cancellation patterns and their relationship with booking characteristics.
- Detect potential outliers using the Interquartile Range (IQR) method.
- Communicate findings through visualisations and numerical summaries.

## 3. Tools and Technologies

| Tool / Library | Purpose |
|---|---|
| MySQL Workbench | SQL queries, grouping, aggregation, and analysis |
| Python | Data analysis |
| Pandas | Data loading, cleaning checks, grouping, and summaries |
| NumPy | Numerical operations |
| Matplotlib | Data visualisation |
| Seaborn | Statistical plots and heatmaps |
| Google Colab | Python notebook environment |

## 4. Dataset Overview

The dataset contains hotel reservation records, including hotel type, cancellation status, lead time, arrival date, length of stay, guest counts, country, market segment, deposit type, room type, average daily rate (ADR), special requests, and reservation status.

### Dataset record-count comparison

| Source | Records |
|---|---:|
| Original CSV as checked in Python | 119,391 |
| Records imported into MySQL | 118,196 |
| Difference | 1,195 |

**Important limitation:** The MySQL table contains 1,195 fewer records than the CSV row count reported during the project. SQL findings below therefore describe the 118,196 records imported into MySQL. Python analysis was performed on the CSV loaded in Google Colab. Results from the two environments should not be treated as if they were calculated from identical record sets.

The commonly distributed Hotel Booking Demand dataset is often described as containing 119,390 booking records. The project uses the row count observed in the downloaded CSV and the imported MySQL table, rather than assuming the expected count.

## 5. SQL Analysis — Confirmed Numerical Results

### 5.1 Hotel-wise booking distribution

| Hotel | Bookings | Share of imported records |
|---|---:|---:|
| City Hotel | 78,136 | 66.11% |
| Resort Hotel | 40,060 | 33.89% |
| **Total** | **118,196** | **100.00%** |

**Finding:** City Hotel accounts for approximately two-thirds of the bookings in the imported SQL table.

### 5.2 Reservation status distribution

| Reservation status | Bookings | Share of imported records |
|---|---:|---:|
| Check-Out | 73,976 | 62.59% |
| Canceled | 43,013 | 36.39% |
| No-Show | 1,207 | 1.02% |
| **Total** | **118,196** | **100.00%** |

**Finding:** Canceled reservations account for approximately 36.39% of the imported records. This makes cancellation behaviour an important area for further investigation.

### 5.3 Missing-value checks

| Column | Missing values | Share of imported records |
|---|---:|---:|
| Hotel | 0 | 0.00% |
| Country | 488 | 0.41% |
| ADR | 0 | 0.00% |
| Agent | 16,290 | 13.78% |
| Company | 111,411 | 94.26% |

**Interpretation:** Missing agent or company values do not automatically mean that a booking is invalid. They may indicate that a reservation was not associated with an agent or corporate company. These values should be interpreted in context rather than automatically deleting the affected records.

### 5.4 Dataset structure validation

| Check | Result |
|---|---:|
| Imported SQL records | 118,196 |
| First arrival year | 2015 |
| Last arrival year | 2017 |
| Distinct hotel types | 2 |
| Distinct reservation statuses | 3 |

A repeated-combination check was also performed using selected fields. This check identifies records sharing the selected combination of values; it is **not** a definitive full-row duplicate count.

## 6. SQL Analysis Performed

The SQL script `SQL_Queries/hotel_booking_eda.sql` contains queries covering the following areas:

| Analysis area | What was examined |
|---|---|
| Dataset inspection | Sample records, total row count, year range, hotel types, and reservation statuses |
| Data quality | Missing values and repeated combinations of selected fields |
| Descriptive statistics | Average, minimum, and maximum lead time and ADR; average guest counts and booking changes |
| Hotel comparison | Booking counts, average lead time, average ADR, and average stay length by hotel |
| Cancellation analysis | Cancellations and cancellation percentages by hotel |
| Monthly trends | Booking counts by arrival month |
| Yearly trends | Booking counts by arrival year |
| Seasonal comparison | Monthly bookings split by hotel type |
| Customer behaviour | Customer type, country, and repeated-guest analysis |
| Outlier screening | Long lead times and unusual ADR values |
| Relationship analysis | Lead-time bands, deposit type, market segment, and special requests against cancellation or ADR |
| IQR analysis | ADR quartiles, IQR boundaries, and potential outlier count |

The SQL queries are included in the repository so the analysis can be reproduced.

## 7. Python Analysis Performed

The notebook `Python_Analysis/hotel_booking_eda.ipynb` contains the Python analysis.

### 7.1 Descriptive statistics

The notebook uses Pandas descriptive summaries to examine numerical and categorical variables, including lead time, ADR, guest counts, stay duration, and booking changes.

### 7.2 Distribution analysis

Histograms and count plots were created to inspect:

- Lead-time distribution.
- ADR distribution.
- Bookings by hotel type.
- Cancellation distribution.
- Total stay-night distribution.

### 7.3 Relationship analysis

The notebook examines:

- Lead time in relation to cancellation status.
- ADR differences between hotel types.
- Cancellation percentages by customer type.
- Correlation between lead time and ADR.
- A correlation heatmap for numerical variables.

Correlation describes linear association; it does not prove that one variable causes another.

## 8. Outlier Detection — IQR Method

The Interquartile Range method was used to flag potential ADR outliers.

- First quartile: Q1 (25th percentile)
- Third quartile: Q3 (75th percentile)
- Interquartile range: IQR = Q3 − Q1
- Lower fence: Q1 − 1.5 × IQR
- Upper fence: Q3 + 1.5 × IQR

Values below the lower fence or above the upper fence are flagged as potential outliers.

The Python notebook calculates the quartiles, fences, outlier count, and outlier percentage from the CSV data. The SQL script also contains an IQR calculation for the imported MySQL table.

**Outliers are not automatically errors.** Unusually high or low ADR values may be genuine observations and should be investigated before any records are removed.

## 9. Visualisations

The `Visualizations/` folder contains charts generated during the Python analysis, including:

- Lead-time distribution.
- ADR distribution.
- Hotel booking counts.
- Cancellation distribution.
- Stay-night distribution.
- ADR outlier boxplot.
- ADR comparison by hotel.
- Customer-type cancellation comparison.
- Correlation heatmap.

These visualisations help communicate distributions, differences, and relationships that are harder to understand from tables alone.

## 10. Key Findings from Confirmed SQL Results

1. **City Hotel has the larger booking share:** 78,136 bookings (66.11%) compared with 40,060 (33.89%) for Resort Hotel.
2. **Cancellations are substantial:** 43,013 bookings (36.39%) have a canceled reservation status in the imported SQL table.
3. **Most records have a Check-Out status:** 73,976 bookings (62.59%).
4. **No-Show records form a small share:** 1,207 bookings (1.02%).
5. **Company information is frequently absent:** 111,411 records (94.26%) have a missing company value. This should be interpreted in the context of how bookings are sourced.
6. **The SQL import is smaller than the CSV:** the imported table has 1,195 fewer records than the CSV row count reported in Colab. This is a limitation when comparing SQL and Python results.

These findings are descriptive. They do not, by themselves, establish why cancellations occur or whether one hotel is more profitable.

## 11. Business Questions Explored

The analysis was designed to investigate questions such as:

- Which hotel type receives more bookings?
- Which months and years have higher booking volumes?
- How do cancellation rates vary by hotel?
- Are longer lead times associated with different cancellation patterns?
- Does deposit type vary with cancellation rate?
- Which market segments have higher average daily rates?
- Do customer types differ in cancellation behaviour?
- Which countries contribute the most bookings?
- How do ADR and lead time vary, and are there potential outliers?

The SQL queries and Python notebook provide the analysis used to explore these questions. Exact results not listed in the confirmed numerical tables above should be read from the corresponding query output or notebook rather than inferred.

## 12. Project Structure

```text
Task_2_EDA/
│
├── Datasets/
│   └── hotel_bookings.csv
│
├── Python_Analysis/
│   └── hotel_booking_eda.ipynb
│
├── SQL_Queries/
│   └── hotel_booking_eda.sql
│
├── Visualizations/
│   ├── lead_time_distribution.png
│   ├── adr_distribution.png
│   ├── hotel_bookings.png
│   ├── cancellation_distribution.png
│   ├── stay_nights_distribution.png
│   ├── adr_outliers.png
│   ├── hotel_adr_comparison.png
│   ├── customer_cancellation.png
│   └── correlation_heatmap.png
│
└── README.md
```

## 13. Conclusion

This project applies SQL and Python to explore hotel booking data from multiple perspectives. SQL was used for structured querying, aggregation, grouping, validation, and business-oriented comparisons. Python was used for descriptive statistics, distributions, relationship analysis, outlier detection, and visualisation.

The confirmed SQL results show that City Hotel has the larger share of bookings and that cancellations represent a substantial portion of the imported records. The analysis also highlights data completeness considerations, especially missing company and agent values, and the difference between the CSV row count and the MySQL import count.

The project demonstrates an exploratory data analysis workflow: inspect the data, calculate summaries, investigate patterns, visualise findings, and communicate limitations.

---

## 14. Reproducibility

1. Import the dataset into a MySQL database.
2. Open and execute `SQL_Queries/hotel_booking_eda.sql` in MySQL Workbench.
3. Open `Python_Analysis/hotel_booking_eda.ipynb` in Google Colab or Jupyter.
4. Ensure the notebook points to the correct CSV file path.
5. Run the notebook cells to reproduce the Python summaries and visualisations.

**Note:** The CSV file and MySQL table used during this project had different record counts. Reconcile the import before treating SQL and Python results as directly comparable.
