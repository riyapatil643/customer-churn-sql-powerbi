# Customer Churn & Revenue Retention Analysis

## Project Overview

This project analyzes customer churn and revenue loss in a telecommunications business using **PostgreSQL** and **Power BI**.

The goal is to identify customer segments with high churn rates, understand the factors associated with customer cancellations, and provide actionable recommendations to improve customer retention.

## Tools & Technologies

- PostgreSQL – Data cleaning, transformation, and SQL analysis
- Power BI – Interactive dashboard and data visualization
- SQL – Aggregations, CASE statements, CTEs, and window functions

## Project Structure

```text
customer-churn-sql-powerbi/
│
├── README.md
├── sql/
│   ├── 01_data_cleaning.sql
│   └── 02_churn_analysis.sql
│
├── powerbi/
│   └── Telco_Churn_Dashboard.pbix
│
└── assets/
    └── dashboard_preview.png
```

## Dashboard Preview

![Customer Churn Dashboard](assets/dashboard_preview.png)

## Key Business Findings

### 1. Overall Customer Churn

- Total Customers: 7,043
- Churned Customers: 1,869
- Overall Churn Rate: 26.54%
- Monthly Revenue Lost: $139,130.85

### 2. Churn by Contract Type

- Month-to-month contracts have the highest churn rate at 42.71%.
- One-year contracts have a churn rate of 11.27%.
- Two-year contracts have the lowest churn rate at 2.83%.

### 3. Churn by Customer Tenure

- 0–6 months: 52.94%
- 7–12 months: 35.89%
- 13–24 months: 28.71%
- 25+ months: 14.04%

New customers are significantly more likely to churn.

### 4. Payment Method Analysis

Electronic check customers with paperless billing have a high churn rate of 49.77%.

### 5. Revenue Loss Analysis

The Month-to-month + Fiber optic customer segment is the largest revenue-loss segment:

- Monthly Revenue Lost: $100,482
- Churn Rate: 54.61%
- Customers in Segment: 2,128

## Business Recommendations

1. **Improve Early Customer Retention:** Introduce onboarding programs and engagement campaigns for customers during their first six months.
2. **Promote Long-Term Contracts:** Offer incentives to encourage month-to-month customers to move to one-year or two-year contracts.
3. **Target High-Risk Segments:** Develop retention campaigns for month-to-month Fiber optic customers.
4. **Review Payment Experience:** Investigate friction points affecting electronic check customers and encourage convenient payment options.
5. **Monitor Revenue at Risk:** Track churn rate and lost monthly revenue regularly through the Power BI dashboard.

## SQL Skills Demonstrated

- Data cleaning and staging tables
- Handling blank values
- Aggregate functions: COUNT, SUM, AVG
- Conditional logic using CASE WHEN
- GROUP BY and ORDER BY
- Common Table Expressions (CTEs)
- Window functions using RANK()

## Project Outcome

This project demonstrates an end-to-end data analytics workflow, from raw data preparation and SQL analysis to interactive Power BI reporting and business recommendations.

Author: Riya Patil