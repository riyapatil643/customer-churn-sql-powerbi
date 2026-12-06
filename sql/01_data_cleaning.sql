
-- 1. Create staging table to safely ingest raw CSV strings
DROP TABLE IF EXISTS raw_telco_churn;

CREATE TABLE raw_telco_churn (
    customerID VARCHAR(50),
    gender VARCHAR(10),
    SeniorCitizen VARCHAR(10),
    Partner VARCHAR(10),
    Dependents VARCHAR(10),
    tenure INT,
    PhoneService VARCHAR(20),
    MultipleLines VARCHAR(30),
    InternetService VARCHAR(30),
    OnlineSecurity VARCHAR(30),
    OnlineBackup VARCHAR(30),
    DeviceProtection VARCHAR(30),
    TechSupport VARCHAR(30),
    StreamingTV VARCHAR(30),
    StreamingMovies VARCHAR(30),
    Contract VARCHAR(30),
    PaperlessBilling VARCHAR(10),
    PaymentMethod VARCHAR(50),
    MonthlyCharges DECIMAL(10,2),
    TotalCharges VARCHAR(50),
    Churn VARCHAR(10)
);

-- 2. Inspect blank/whitespace TotalCharges records
SELECT customerID, tenure, MonthlyCharges, TotalCharges
FROM raw_telco_churn
WHERE TRIM(TotalCharges) = '' OR TotalCharges IS NULL;

-- 3. Create cleaned analytical table
CREATE TABLE telco_churn AS
SELECT
    TRIM(customerID) AS customerID,
    gender,
    SeniorCitizen,
    Partner,
    Dependents,
    tenure,
    PhoneService,
    MultipleLines,
    InternetService,
    OnlineSecurity,
    OnlineBackup,
    DeviceProtection,
    TechSupport,
    StreamingTV,
    StreamingMovies,
    Contract,
    PaperlessBilling,
    PaymentMethod,
    MonthlyCharges,
    CASE
        WHEN TRIM(TotalCharges) = '' OR TotalCharges IS NULL THEN 0.00
        ELSE CAST(TRIM(TotalCharges) AS DECIMAL(10,2))
    END AS TotalCharges,
    Churn
FROM raw_telco_churn;

ALTER TABLE telco_churn ADD PRIMARY KEY (customerID);
