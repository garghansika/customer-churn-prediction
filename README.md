# Customer Churn Prediction and Retention Plan

## Problem
Which telecom customers are likely to leave, how much revenue is at risk, and who should get a retention offer?

## Data
IBM Telco Customer Churn dataset from Kaggle (7,043 customers, 21 columns).

## Approach
1. **SQL (SQLite):** churn rate by contract, tenure, payment method, charges and services
2. **Python (pandas, seaborn):** cleaning and charts. 11 new customers had blank TotalCharges, filled with 0
3. **Model (scikit-learn, XGBoost):** compared three models
4. **Business estimate:** revenue at risk and savings from a retention offer
5. **Power BI:** dashboard with a high-risk customer list

## Key findings
- Overall churn: 26.5%
- Month-to-month contracts: 42.7% churn, compared with 2.8% for two-year contracts
- First 12 months: 47.4% churn
- Electronic check users: 45.3% churn
- Month-to-month fiber customers: 30% of customers but 62% of churn

## Model results (20% test set)
| Model | Precision | Recall | ROC-AUC |
|---|---|---|---|
| Logistic Regression | 0.66 | 0.57 | 0.842 |
| Random Forest | 0.67 | 0.53 | 0.843 |
| XGBoost | 0.66 | 0.52 | 0.846 |

Logistic regression was chosen: similar ROC-AUC, highest recall and easiest to explain.

## Business impact (current customers, per year)
- Estimated revenue at risk: $818,625
- Riskiest 20% (1,034 customers) hold $503,206 of it
- Estimated net saving from a retention offer: $56,207

**Assumptions:** 10% discount for one year, and 30% of the at-risk revenue retained. These are not measured. The offer breaks even at about 19%.

## Limitations
- The findings show links, not causes
- The offer should be tested on a small group first

## Dashboard
![Dashboard](dashboard.png)

## Charts
![Churn by contract](churn_by_contract.png)
![Churn drivers](churn_drivers.png)

## Files
- `churn_queries.sql`: SQL queries
- `analysis.ipynb`: cleaning, charts and model
- `churn dashboard.pbix`: Power BI dashboard
- `recommendation.pdf`: one-page memo
