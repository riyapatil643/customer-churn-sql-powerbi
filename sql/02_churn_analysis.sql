
-- 1. Overall Churn Rate & Lost Monthly Revenue
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate_pct,
    ROUND(SUM(CASE WHEN Churn = 'Yes' THEN MonthlyCharges ELSE 0 END), 2) AS lost_monthly_revenue
FROM telco_churn;


-- 2. Churn Rate by Contract Type
SELECT
    Contract,
    COUNT(*) AS customers,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate_pct,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charge
FROM telco_churn
GROUP BY Contract
ORDER BY churn_rate_pct DESC;


-- 3. Churn Rate by Tenure Cohort
SELECT
    CASE
        WHEN tenure <= 6 THEN '0-6 Months'
        WHEN tenure <= 12 THEN '7-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        ELSE '25+ Months'
    END AS tenure_bucket,
    COUNT(*) AS customers,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate_pct
FROM telco_churn
GROUP BY tenure_bucket
ORDER BY MIN(tenure);


-- 4. Churn Rate by Payment Method & Paperless Billing
SELECT
    PaymentMethod,
    PaperlessBilling,
    COUNT(*) AS customers,
    ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate_pct
FROM telco_churn
GROUP BY PaymentMethod, PaperlessBilling
ORDER BY churn_rate_pct DESC;


-- 5. Top Revenue-Losing Segments (CTE + Window Function)
WITH segment_stats AS (
    SELECT
        Contract,
        InternetService,
        COUNT(*) AS customers,
        ROUND(100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*), 2) AS churn_rate_pct,
        ROUND(SUM(CASE WHEN Churn = 'Yes' THEN MonthlyCharges ELSE 0 END), 2) AS monthly_revenue_lost
    FROM telco_churn
    GROUP BY Contract, InternetService
)
SELECT
    *,
    RANK() OVER (ORDER BY monthly_revenue_lost DESC) AS revenue_loss_rank
FROM segment_stats;
