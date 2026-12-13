 Online Retail II – Data Cleaning and Preprocessing

### Project Overview
This project focuses on cleaning and preprocessing an Online Retail II dataset using Python and Pandas.

The objective is to investigate data quality issues, handle inconsistencies and prepare a structured dataset for further analysis.

### Objectives
- Understand the structure of retail transaction data.
- Identify and investigate missing values.
- Detect and remove exact duplicate records.
- Investigate cancelled transactions and product returns.
- Standardize column names.
- Correct data types.
- Validate the cleaned dataset.
- Export the processed data into CSV format.

### Tools and Technologies
- Python
- Pandas
- NumPy
- Google Colab
- Microsoft Excel
- GitHub

### Project Workflow
1. Dataset loading and inspection
2. Exploratory data investigation
3. Missing value analysis
4. Duplicate detection
5. Investigation of negative quantities and prices
6. Data cleaning and preprocessing
7. Data validation
8. Cleaned dataset export

### Important Data Cleaning Decisions

| Data issue | Treatment |
|---|---|
| Exact duplicates | Removed |
| Missing Customer IDs | Preserved |
| Missing descriptions | Removed from working dataset |
| Negative quantities | Preserved for return analysis |
| Cancelled invoices | Preserved for separate investigation |
| Zero or negative prices | Investigated, not automatically removed |

### Repository Structure

```text
CodSoft-Data-Analytics-Internship/
│
├── Task-1-Data-Cleaning/
│   ├── README.md
│   └── online_retail_cleaning.ipynb
│
├── requirements.txt
├── .gitignore
└── README.md
```

### Dataset
Dataset: Online Retail II

The original Excel dataset is not included in this repository. Please refer to the original dataset source and its usage terms.

### Learning Outcomes
Through this project, I practised:
- Working with real-world datasets.
- Data quality investigation.
- Pandas DataFrame operations.
- Handling missing values and duplicates.
- Data preprocessing and validation.
- Documenting analytical decisions.

### Author
SaishaSivasankar
