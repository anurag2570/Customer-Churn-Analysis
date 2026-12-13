-- Customer Churn Analysis - MySQL 8.0
-- Database: customer_churn_db
-- Table: customers
-- This script is read-only: it does not modify or delete customer data.

USE customer_churn_db;

-- 1. Database and table verification
SELECT DATABASE() AS selected_database;
SHOW TABLES;
DESCRIBE customers;
SELECT * FROM customers LIMIT 10;

-- 2. Overall customer summary
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END) AS retained_customers
FROM customers;

-- 3. Overall churn rate
SELECT
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_percentage
FROM customers;

-- 4. Contract-wise churn
SELECT
    Contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 2) AS churn_rate_percentage
FROM customers
GROUP BY Contract
ORDER BY churn_rate_percentage DESC;

-- 5. Gender-wise churn
SELECT
    gender,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 2) AS churn_rate_percentage
FROM customers
GROUP BY gender;

-- 6. Senior citizen churn (0 = No, 1 = Yes)
SELECT
    SeniorCitizen,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 2) AS churn_rate_percentage
FROM customers
GROUP BY SeniorCitizen;

-- 7. Internet service-wise churn
SELECT
    InternetService,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 2) AS churn_rate_percentage
FROM customers
GROUP BY InternetService
ORDER BY churn_rate_percentage DESC;

-- 8. Payment method-wise churn
SELECT
    PaymentMethod,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 2) AS churn_rate_percentage
FROM customers
GROUP BY PaymentMethod
ORDER BY churn_rate_percentage DESC;

-- 9. Tenure group-wise churn
SELECT
    TenureGroup,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 2) AS churn_rate_percentage
FROM customers
GROUP BY TenureGroup
ORDER BY MIN(tenure);

-- 10. Monthly charges by churn status
SELECT
    Churn,
    COUNT(*) AS customers,
    ROUND(AVG(MonthlyCharges), 2) AS average_monthly_charges,
    ROUND(SUM(MonthlyCharges), 2) AS total_monthly_charges
FROM customers
GROUP BY Churn;

-- 11. Average tenure by churn status
SELECT
    Churn,
    ROUND(AVG(tenure), 2) AS average_tenure_months
FROM customers
GROUP BY Churn;

-- 12. Monthly charges associated with churned customers
-- This is a monthly-charge exposure estimate, not confirmed accounting revenue loss.
SELECT
    COUNT(*) AS churned_customers,
    ROUND(SUM(MonthlyCharges), 2) AS monthly_charges_at_risk
FROM customers
WHERE Churn = 'Yes';

-- 13. Paperless billing-wise churn
SELECT
    PaperlessBilling,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 2) AS churn_rate_percentage
FROM customers
GROUP BY PaperlessBilling;

-- 14. Tech support-wise churn
SELECT
    TechSupport,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 2) AS churn_rate_percentage
FROM customers
GROUP BY TechSupport
ORDER BY churn_rate_percentage DESC;

-- 15. Online security-wise churn
SELECT
    OnlineSecurity,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 2) AS churn_rate_percentage
FROM customers
GROUP BY OnlineSecurity
ORDER BY churn_rate_percentage DESC;

-- 16. Customers paying above the overall average monthly charge
SELECT
    customerID,
    tenure,
    Contract,
    MonthlyCharges,
    Churn
FROM customers
WHERE MonthlyCharges > (SELECT AVG(MonthlyCharges) FROM customers)
ORDER BY MonthlyCharges DESC
LIMIT 20;

-- 17. Rule-based high-risk segment: churned, month-to-month, tenure <= 12 months
-- This describes an observed segment; it is not a predictive model.
SELECT
    customerID,
    tenure,
    Contract,
    MonthlyCharges,
    PaymentMethod,
    Churn
FROM customers
WHERE Churn = 'Yes'
  AND Contract = 'Month-to-month'
  AND tenure <= 12
ORDER BY MonthlyCharges DESC;

-- 18. Churn summary across contract, internet service, and payment method
SELECT
    Contract,
    InternetService,
    PaymentMethod,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 2) AS churn_rate_percentage
FROM customers
GROUP BY Contract, InternetService, PaymentMethod
ORDER BY churned_customers DESC;

-- 19. Data quality checks
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT customerID) AS distinct_customer_ids,
    SUM(customerID IS NULL) AS null_customer_ids,
    SUM(Churn IS NULL) AS null_churn_values,
    SUM(MonthlyCharges IS NULL) AS null_monthly_charges,
    SUM(TotalCharges IS NULL) AS null_total_charges
FROM customers;

-- 20. Churn count by tenure and contract (useful for deeper segmentation)
SELECT
    Contract,
    CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 48 THEN '25-48 Months'
        ELSE '49-72 Months'
    END AS tenure_band,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 2) AS churn_rate_percentage
FROM customers
GROUP BY Contract, tenure_band
ORDER BY Contract, MIN(tenure);
