## Hotel Booking Data Visualization

### 1. Project Overview

This project focuses on analyzing hotel booking data and presenting meaningful business insights through Python visualizations.

The analysis explores hotel booking distribution, monthly booking trends, cancellation behavior, customer booking lead time, and pricing relationships.

### 2. Dataset Overview

| Metric | Value |
|:---|---:|
| Dataset | Hotel Booking Demand |
| Total Records | 119,390 |
| Total Columns | 32 |
| Hotel Categories | 2 |
| Visualization Charts | 5 |

### 3. Libraries & Technologies Used

| Technology | Purpose |
|:---|:---|
| Python | Programming and data analysis |
| Pandas | Data manipulation and analysis |
| NumPy | Numerical computations |
| Matplotlib | Chart creation and customization |
| Seaborn | Statistical data visualization |
| Google Colab | Development environment |

### 4. Data Preparation

- Inspected dataset structure, data types, and missing values.
- Identified missing values in four columns.
- Replaced 4 missing values in `children` with 0.
- Replaced 488 missing values in `country` with "Unknown".
- Retained missing `agent` and `company` identifiers because they were not required for the selected visualizations.
- Created a `total_nights` column to calculate the total duration of each stay.
- Created a `booking_status` column to distinguish canceled and non-canceled bookings.

### 5. Exploratory Data Analysis & Key Findings

#### A. Hotel Booking Distribution

| Hotel Type | Bookings | Contribution |
|:---|---:|---:|
| City Hotel | 79,330 | 66.45% |
| Resort Hotel | 40,060 | 33.55% |
| **Total** | **119,390** | **100%** |

**Insight:** City Hotels account for approximately two-thirds of all bookings, showing considerably higher booking volume than Resort Hotels.

#### B. Booking Cancellation Analysis

| Booking Status | Bookings | Percentage |
|:---|---:|---:|
| Not Canceled | 75,166 | 62.96% |
| Canceled | 44,224 | 37.04% |
| **Total** | **119,390** | **100%** |

**Insight:** Around 37 out of every 100 bookings were canceled. Hotels should monitor cancellation patterns and evaluate suitable reservation policies.

#### C. Monthly Booking Trends

| Month | Booking Contribution |
|:---|---:|
| August | 11.62% |
| July | 10.60% |
| May | 9.88% |
| October | 9.35% |
| April | 9.29% |
| June | 9.16% |
| September | 8.80% |
| March | 8.20% |
| February | 6.76% |
| November | 5.69% |
| December | 5.68% |
| January | 4.97% |

**Insight:** August recorded the highest booking contribution (11.62%), while January recorded the lowest (4.97%). This indicates differences in seasonal booking demand.

#### D. Booking Lead Time Analysis

| Metric | Result |
|:---|---:|
| Average Lead Time | 104.01 days |
| Median Lead Time | To be calculated |

**Insight:** On average, customers made reservations approximately 104 days before their arrival date, suggesting that advance booking is common in this dataset.

#### E. Average Daily Rate (ADR)

| Metric | Result |
|:---|---:|
| Overall Average ADR | 101.83 |

**Insight:** The average daily rate across the dataset was 101.83 in the dataset's recorded currency units.

#### F. Lead Time vs ADR Correlation

| Metric | Result |
|:---|---:|
| Correlation Coefficient | -0.063 |

**Insight:** The correlation is very weak and negative, indicating almost no linear relationship between booking lead time and average daily rate.

### 6. Data Visualizations

Five visualizations were developed using Matplotlib and Seaborn.

| No. | Chart Type | Analysis |
|:---:|:---|:---|
| 01 | Bar Chart | Hotel booking distribution |
| 02 | Line Chart | Monthly booking trends |
| 03 | Pie Chart | Booking cancellation distribution |
| 04 | Histogram | Distribution of booking lead time |
| 05 | Scatter Plot | Relationship between lead time and ADR |

All charts include appropriate titles, axis labels, and visual formatting. Each visualization is saved separately in PNG format for reporting and presentation.

### 7. Business Insights & Recommendations

1. **Hotel Performance:** City Hotels contribute 66.45% of bookings. Hotel management can monitor demand and maintain sufficient room availability.
2. **Cancellation Management:** With a 37.04% cancellation rate, hotels should investigate cancellation patterns and review their booking policies.
3. **Seasonal Demand:** July and August together contribute 22.22% of bookings. Hotels can plan staffing and room availability accordingly.
4. **Advance Reservations:** The average lead time is 104.01 days. Advance booking patterns can help improve reservation planning.
5. **Pricing Analysis:** The lead-time and ADR correlation of -0.063 suggests that booking lead time alone is not a useful linear indicator of room pricing.

### 8. Project Outcome

- Analyzed 119,390 hotel booking records.
- Compared booking contributions across two hotel categories.
- Identified cancellation patterns and seasonal demand.
- Examined customer booking lead time and pricing relationships.
- Created five customized data visualizations.
- Generated measurable findings and practical business recommendations.

### 9. Project Structure

```text
CodSoft_Task3/
│
├── hotel_bookings.csv
├── CodSoft_Task3_Data_Visualization.ipynb
├── business_insights.txt
├── README.md
│
└── visualizations/
    ├── 01_hotel_bookings.png
    ├── 02_monthly_trends.png
    ├── 03_cancellation_analysis.png
    ├── 04_lead_time_distribution.png
    └── 05_lead_time_vs_adr.png
```

### 10. Conclusion

This project demonstrates how Python-based data visualization techniques can transform raw hotel booking data into meaningful business insights.

By combining numerical analysis, percentages, statistical measurements, and graphical representations, the project provides a clear understanding of hotel booking performance, cancellation behavior, seasonal demand, and pricing patterns.
