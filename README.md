# Customer Churn Analysis

## Project Overview
This project focuses on analyzing customer churn in a telecommunications company using Python and MySQL.

The main objective is to understand customer behavior, identify churn patterns, and provide business insights that can help improve customer retention.

## Tools & Technologies
- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- MySQL
- Jupyter Notebook
- VS Code

## Dataset
The project uses the IBM Telco Customer Churn dataset.

- Original dataset: 7,043 records
- Cleaned dataset: 7,032 records
- Features: 21 original columns, with an additional TenureGroup feature after analysis.

## Project Workflow

### 1. Data Understanding
- Loaded and explored the dataset.
- Checked data types, shape, and missing values.
- Analyzed customer information.

### 2. Data Cleaning
- Converted TotalCharges into numeric format.
- Handled missing values.
- Removed incomplete records.
- Prepared the cleaned dataset for analysis.

### 3. Exploratory Data Analysis
- Analyzed overall customer churn.
- Compared churn across contract types.
- Studied tenure and monthly charges.
- Analyzed payment methods and internet services.
- Created visualizations using Python.

### 4. SQL Analysis
- Created a MySQL database.
- Imported cleaned customer data.
- Used SQL queries to analyze customer churn.
- Performed customer segmentation and aggregation.

### 5. Business Insights
- Identified customer segments with higher churn rates.
- Analyzed contract-wise churn patterns.
- Studied customer tenure and monthly charges.
- Prepared customer retention recommendations.

## Key Findings

- Total customers analyzed: 7,032
- Churned customers: 1,869
- Retained customers: 5,163
- Overall churn rate: 26.58%
- Month-to-month contract customers showed a higher churn rate.
- Customers with shorter tenure showed higher churn.
- Payment method and internet service were associated with different churn patterns.

## Business Recommendations

1. Encourage customers to choose long-term contracts.
2. Improve customer onboarding and early engagement.
3. Focus on customers with shorter tenure.
4. Improve customer support services.
5. Monitor high-churn customer segments.

## Project Structure

```text
Customer_churn_Analysis/
├── dataset/
├── python/
├── notebooks/
├── sql/
├── reports/
├── visualizations/
└── README.md
```

## Conclusion

This project demonstrates practical data analysis skills using Python and MySQL. It transforms raw customer data into meaningful business insights that can support customer retention strategies.

**Project Type:** Data Analyst Portfolio Project  
**Focus:** Customer Churn Analysis  
**Tools:** Python and MySQL
