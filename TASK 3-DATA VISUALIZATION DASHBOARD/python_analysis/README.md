# Python Analysis – Hotel Booking Demand

## Overview
This folder contains the Python notebook used to perform data analysis on the Hotel Booking Demand dataset.

## File Information
- **File Name:** `Data_Visualization.ipynb`
- **Format:** Jupyter Notebook

## Technologies Used
| Technology | Purpose |
|---|---|
| Python | Programming and analysis |
| Pandas | Data loading and manipulation |
| NumPy | Numerical operations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |

## Analysis Workflow

### 1. Data Loading
Imported the hotel booking dataset into Python using Pandas.

### 2. Data Understanding
Examined the dataset structure, dimensions, column names and data types.

### 3. Data Cleaning
- Identified missing values.
- Filled missing values in the children column with 0.
- Replaced missing country values with "Unknown".
- Retained agent and company missing values because they were not required for the selected analysis.

### 4. Feature Engineering
Created additional columns:
- `total_nights`: Sum of weekend and weekday nights.
- `booking_status`: Converted cancellation values into readable booking status labels.

### 5. Exploratory Data Analysis
Analysed hotel distribution, booking status, monthly booking trends, lead time and ADR.

### 6. Data Visualization
Created five visualizations using Matplotlib and Seaborn.

## Key Results
- Total records analysed: 119,390
- City Hotel bookings: 79,330
- Resort Hotel bookings: 40,060
- Canceled bookings: 44,224
- Non-canceled bookings: 75,166
- Average lead time: 104.01 days
- Average ADR: 101.83

## Outcome
The notebook demonstrates the complete Python analysis workflow, from loading and preprocessing data to exploratory analysis and visualization.
