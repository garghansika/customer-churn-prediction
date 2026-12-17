-- 1. Overall churn
SELECT Churn, COUNT(*) AS customers
FROM churn
GROUP BY Churn;

-- 2. Churn by contract type
SELECT Contract,
       COUNT(*) AS customers,
       SUM(Churn = 'Yes') AS churned,
       ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 1) AS churn_rate
FROM churn
GROUP BY Contract;

-- 3. Churn by tenure group
SELECT CASE
         WHEN tenure <= 12 THEN '1) 0-12 months'
         WHEN tenure <= 24 THEN '2) 13-24 months'
         WHEN tenure <= 48 THEN '3) 25-48 months'
         ELSE '4) 49+ months'
       END AS tenure_group,
       COUNT(*) AS customers,
       SUM(Churn = 'Yes') AS churned,
       ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 1) AS churn_rate
FROM churn
GROUP BY tenure_group
ORDER BY tenure_group;

-- 4. Churn by payment method
SELECT PaymentMethod,
       COUNT(*) AS customers,
       SUM(Churn = 'Yes') AS churned,
       ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 1) AS churn_rate
FROM churn
GROUP BY PaymentMethod
ORDER BY churn_rate DESC;

-- 5. Churn by monthly charges
SELECT CASE
         WHEN MonthlyCharges < 35 THEN '1) Under 35'
         WHEN MonthlyCharges < 70 THEN '2) 35 to under 70'
         ELSE '3) 70 and above'
       END AS charge_group,
       COUNT(*) AS customers,
       SUM(Churn = 'Yes') AS churned,
       ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 1) AS churn_rate
FROM churn
GROUP BY charge_group
ORDER BY charge_group;

-- 6. Churn by internet service
SELECT InternetService,
       COUNT(*) AS customers,
       SUM(Churn = 'Yes') AS churned,
       ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 1) AS churn_rate
FROM churn
GROUP BY InternetService
ORDER BY churn_rate DESC;

-- 7. Churn by tech support
SELECT TechSupport,
       COUNT(*) AS customers,
       SUM(Churn = 'Yes') AS churned,
       ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 1) AS churn_rate
FROM churn
GROUP BY TechSupport
ORDER BY churn_rate DESC;

-- 8. Churn for senior citizens (1 = senior)
SELECT SeniorCitizen,
       COUNT(*) AS customers,
       SUM(Churn = 'Yes') AS churned,
       ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 1) AS churn_rate
FROM churn
GROUP BY SeniorCitizen;

-- 9. Revenue lost to churn
SELECT COUNT(*) AS churned_customers,
       ROUND(SUM(MonthlyCharges), 0) AS monthly_revenue_lost,
       ROUND(SUM(MonthlyCharges) * 12, 0) AS yearly_revenue_lost
FROM churn
WHERE Churn = 'Yes';

-- 10. Churn by contract and internet service
SELECT Contract, InternetService,
       COUNT(*) AS customers,
       SUM(Churn = 'Yes') AS churned,
       ROUND(100.0 * SUM(Churn = 'Yes') / COUNT(*), 1) AS churn_rate
FROM churn
GROUP BY Contract, InternetService
ORDER BY churn_rate DESC;
