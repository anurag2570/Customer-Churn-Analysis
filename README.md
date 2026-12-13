# Customer Churn Analysis

## Project Overview

This project focuses on analyzing customer churn in a telecommunications company using **Python and MySQL**.

The main objective is to understand customer behavior, identify churn patterns, and generate meaningful business insights that can help improve customer retention.

This project demonstrates an end-to-end data analysis workflow, including data cleaning, exploratory data analysis (EDA), SQL analysis, data visualization, and business recommendations.

## Tools & Technologies

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- MySQL
- MySQL Workbench
- Jupyter Notebook
- VS Code

## Dataset

The project uses the **IBM Telco Customer Churn Dataset**.

Dataset Details:

- Original records: 7,043
- Cleaned records: 7,032
- Original columns: 21
- Additional feature: TenureGroup

The dataset contains customer information such as tenure, contract type, monthly charges, internet service, payment method, and churn status.

## Project Workflow

### 1. Data Understanding

- Loaded and explored the original dataset.
- Checked dataset dimensions and data types.
- Identified missing values.
- Examined customer information and attributes.

### 2. Data Cleaning

- Converted `TotalCharges` into numeric format.
- Handled missing values.
- Removed 11 incomplete records.
- Prepared the cleaned dataset for further analysis.

### 3. Exploratory Data Analysis (EDA)

Performed exploratory analysis to understand customer churn patterns.

Key analysis areas:

- Overall customer churn distribution.
- Contract type vs customer churn.
- Customer tenure vs churn.
- Monthly charges vs churn.
- Payment method vs churn.
- Internet service vs churn.
- Senior citizen vs churn.
- Customer tenure group analysis.

### 4. SQL Analysis

- Created a MySQL database named `customer_churn_db`.
- Imported cleaned customer data into MySQL.
- Performed SQL queries to analyze customer churn.
- Calculated total customers, churned customers, and churn rate.
- Analyzed churn across different contract types.
- Performed customer segmentation and aggregation.

### 5. Data Visualization

Created visualizations using Matplotlib and Seaborn.

The project includes the following charts:

1. Customer Churn Distribution
2. Contract Type vs Customer Churn
3. Customer Tenure vs Churn
4. Monthly Charges vs Customer Churn

### 6. Business Insights

Analyzed customer behavior and identified customer segments associated with higher churn rates.

Prepared business recommendations to support customer retention strategies.

## Key Findings

Based on the analysis of 7,032 customers:

| Metric | Result |
|---|---:|
| Total Customers | 7,032 |
| Churned Customers | 1,869 |
| Retained Customers | 5,163 |
| Overall Churn Rate | 26.58% |

### Contract-wise Churn Rate

| Contract Type | Churn Rate |
|---|---:|
| Month-to-month | 42.71% |
| One year | 11.27% |
| Two year | 2.85% |

### Other Important Findings

- Month-to-month contract customers showed a significantly higher churn rate.
- Customers with shorter tenure were more likely to churn.
- Payment method was associated with different churn patterns.
- Internet service types showed differences in customer churn.
- Customer tenure and monthly charges provided useful insights into churn behavior.

## Business Recommendations

Based on the findings, the following strategies are recommended:

1. **Promote Long-term Contracts:** Encourage customers to choose one-year and two-year contracts through suitable offers.
2. **Improve Customer Onboarding:** Provide better support and engagement during the initial months.
3. **Focus on New Customers:** Monitor customers with shorter tenure because they show higher churn risk.
4. **Improve Customer Support:** Identify customer service issues and improve the overall customer experience.
5. **Monitor High-Churn Segments:** Regularly analyze customer segments with higher churn rates.
6. **Review Payment Experience:** Investigate payment-related issues and make payment methods easier for customers.

## Project Structure

```text
Customer-Churn-Analysis/
│
├── dataset/
│   ├── WA_Fn-UseC_-Telco-Customer-Churn.csv
│   └── cleaned_customer_churn.csv
│
├── python/
│   ├── analysis.py
│   └── import_to_mysql.py
│
├── notebooks/
│   └── data_analysis.ipynb
│
├── sql/
│   └── 02_churn_analysis.sql
│
├── reports/
│   └── business_insights.md
│
├── visualizations/
│   ├── 01_churn_distribution.png
│   ├── 02_contract_vs_churn.png
│   ├── 03_tenure_vs_churn.png
│   └── 04_monthly_charges_vs_churn.png
│
├── README.md
└── .gitignore
```

## Conclusion

This project demonstrates practical data analysis skills using Python and MySQL.

Through data cleaning, exploratory data analysis, SQL queries, and visualizations, raw customer data was transformed into meaningful business insights.

The analysis highlights important customer churn patterns and provides recommendations that can help businesses improve customer retention.

## Project Information

- **Project Name:** Customer Churn Analysis
- **Project Type:** Data Analyst Portfolio Project
- **Domain:** Telecommunications
- **Focus:** Customer Churn Analysis
- **Tools:** Python, MySQL, Jupyter Notebook

---

**Note:** This project focuses on data analysis and business insights. It does not include machine learning or predictive modeling.
