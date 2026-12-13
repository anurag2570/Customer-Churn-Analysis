# CUSTOMER CHURN ANALYSIS – BUSINESS INSIGHTS REPORT

## 1. Project Overview

This project analyzes customer churn data from a telecommunications company to understand customer behavior, identify churn patterns and generate actionable business recommendations.

Tools Used:
- Python
- MySQL
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Machine Learning (planned)

Dataset:
IBM Telco Customer Churn Dataset

Total Records Analyzed: 7,032

## 2. Overall Customer Churn Analysis

Total Customers: 7,032
Churned Customers: 1,869
Retained Customers: 5,163
Overall Churn Rate: 26.58%

Business Insight:

Approximately 26.58% of customers have discontinued the company's services. This indicates that customer retention is an important business challenge.

Recommendation:

The company should identify customers who are more likely to leave and introduce targeted retention strategies.

## 3. Contract-wise Churn Analysis

Month-to-month Churn Rate: 42.71%
One-year Churn Rate: 11.27%
Two-year Churn Rate: 2.85%

Business Insight:

Month-to-month customers have the highest churn rate, while customers with two-year contracts have the lowest churn rate.

Recommendation:

Offer discounts, loyalty rewards and special benefits to encourage customers to choose long-term contracts.

## 4. Gender-wise Churn Analysis

Female Churn Rate: 26.96%
Male Churn Rate: 26.20%

Business Insight:

Churn rates are nearly similar across male and female customers. Gender alone does not appear to be a strong indicator of customer churn.

Recommendation:

Focus more on contract type, tenure, service usage and payment behavior rather than gender.

## 5. Senior Citizen Analysis

Business Insight:

Senior citizens show a higher churn tendency compared with non-senior customers.

Recommendation:

Provide personalized assistance, easy-to-understand service plans and better customer support for senior customers.

## 6. Internet Service Analysis

Business Insight:

Fiber optic customers show a comparatively high churn tendency compared with other internet service segments.

Recommendation:

Review fiber optic pricing, service quality, internet speed and technical support.

## 7. Payment Method Analysis

Business Insight:

Customers using electronic checks show a higher churn tendency than customers using automatic payment methods.

Recommendation:

Encourage automatic bank transfers and credit card payments through convenient payment options and incentives.

## 8. Tenure Analysis

Business Insight:

Customers with shorter tenure are more likely to leave the company than long-term customers.

Recommendation:

Introduce welcome programmes, onboarding assistance, early feedback collection and loyalty benefits for new customers.

## 9. Monthly Charges Analysis

Business Insight:

Churned customers generally have higher average monthly charges than retained customers.

Recommendation:

Provide personalized pricing plans, suitable discounts and transparent billing to high-bill customers.

## 10. Paperless Billing Analysis

Business Insight:

Paperless billing customers show a comparatively higher churn tendency.

Recommendation:

Analyze their contract type and payment behavior to understand the relationship between paperless billing and churn.

## 11. Tech Support Analysis

Business Insight:

Customers without technical support tend to have higher churn rates.

Recommendation:

Improve technical assistance, provide proactive support and resolve customer issues quickly.

## 12. Online Security Analysis

Business Insight:

Customers without online security services show a higher churn tendency.

Recommendation:

Promote online security packages and bundled service offerings to improve customer experience.

## 13. Customer Lifetime Risk Analysis

Business Insight:

New customers and customers with shorter tenure represent an important retention opportunity.

Recommendation:

Introduce a dedicated customer engagement programme during the first 90 days.

## 14. Revenue at Risk Analysis

Business Insight:

The total monthly charges associated with churned customers are approximately $139,130.85.

Recommendation:

Prioritize high monthly-charge customers who show signs of churn risk and provide personalized retention offers.

Note:

This figure represents the sum of monthly charges associated with churned customers. It is not a guaranteed estimate of future revenue loss.

## 15. High-Risk Customer Segmentation

Business Insight:

Customers with multiple risk characteristics may require additional attention.

Examples:
- Month-to-month contract
- Short customer tenure
- Fiber optic internet service
- Electronic check payment method

Recommendation:

Combine multiple customer characteristics to identify potentially high-risk customer segments and monitor them regularly.

Note:

This is a rule-based segmentation approach, not a validated churn prediction model.

## 16. Customer Retention Opportunity

Business Insight:

The company currently retains 5,163 customers. Improving relationships with existing customers can support long-term business growth.

Recommendation:

Conduct customer satisfaction surveys, improve customer support and introduce loyalty programmes.

## 17. Key Business Recommendations

1. Encourage month-to-month customers to choose long-term contracts.
2. Improve onboarding for newly acquired customers.
3. Review fiber optic pricing and service quality.
4. Encourage automatic payment methods.
5. Improve technical support and online security adoption.
6. Provide personalized plans to high-bill customers.
7. Monitor customers with multiple churn risk characteristics.
8. Introduce targeted customer retention campaigns.

## 18. Final Conclusion

The customer churn analysis identifies contract type, tenure, monthly charges, internet service, payment method and additional services as useful dimensions for understanding customer churn.

The analysis indicates that customers with month-to-month contracts, shorter tenure and certain service and payment characteristics show higher churn tendencies.

The company can use these findings to develop targeted retention strategies, improve customer satisfaction and reduce customer attrition.

Further machine learning analysis can help identify customers who may be at risk of leaving the company.

Important Note:

These findings describe associations and patterns in the dataset. They do not establish that any single factor directly causes customer churn. Segment-level results should be validated against the final SQL analysis outputs.