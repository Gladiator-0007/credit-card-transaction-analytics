# Credit Card Fraud Detection and Transaction Analytics

## 1. Project Overview

This project focuses on analyzing credit card transactions, identifying fraudulent activities using machine learning, performing SQL-based business analysis, and presenting insights through an interactive Power BI dashboard.

The project combines Python, Machine Learning, MySQL, and Power BI to develop an end-to-end transaction analytics workflow.

## 2. Project Objectives

- Analyze transaction data and identify patterns associated with fraudulent activities.
- Perform data cleaning, preprocessing, and exploratory data analysis.
- Build and evaluate machine learning models for fraud detection.
- Compare Logistic Regression and Random Forest performance.
- Perform SQL-based analysis using MySQL Workbench.
- Develop an interactive Power BI dashboard for transaction monitoring and fraud analysis.

## 3. Technology Stack

| Area | Technologies |
|---|---|
| Programming | Python |
| Data Analysis | Pandas, NumPy |
| Visualization | Matplotlib, Seaborn |
| Machine Learning | Scikit-learn |
| Database | MySQL |
| SQL Environment | MySQL Workbench |
| Dashboard | Microsoft Power BI |
| Development | VS Code, Jupyter Notebook |
| Version Control | Git, GitHub |

## 4. Project Workflow

### Phase 1: Data Cleaning and Preprocessing

- Loaded the credit card transaction dataset using Pandas.
- Removed unnecessary index columns.
- Converted transaction date and date-of-birth columns into datetime format.
- Extracted time-based features including year, month, day, and hour.
- Prepared transaction data for exploratory analysis and model development.

### Phase 2: Exploratory Data Analysis

Performed exploratory analysis to understand:

- Fraudulent versus legitimate transaction distribution.
- Fraud patterns across transaction categories.
- Fraud distribution by geographical location.
- Transaction patterns across different hours and days.
- Customer age and gender-based transaction patterns.
- Transaction amount distributions.

The analysis highlighted the highly imbalanced nature of the fraud detection problem.

### Phase 3: Machine Learning

Two classification algorithms were evaluated:

1. Logistic Regression
2. Random Forest Classifier

The models were evaluated using ROC-AUC, precision, recall, and F1-score.

The final Random Forest classification threshold was selected as 0.71 using validation-based threshold selection.

### Phase 4: Model Evaluation

Final model comparison:

| Metric | Logistic Regression | Random Forest |
|---|---:|---:|
| ROC-AUC | 0.9305 | 0.9719 |
| Precision | 25.37% | 75.53% |
| Recall | 56.03% | 61.69% |
| F1-score | 34.93% | 68.00% |

The Random Forest model demonstrated better overall performance across the reported metrics.

Final Random Forest test-set confusion matrix:

| | Predicted Legitimate | Predicted Fraud |
|---|---:|---:|
| Actual Legitimate | 257,534 | 300 |
| Actual Fraud | 575 | 926 |

At the selected threshold of 0.71:

- Transactions evaluated: 259,335
- Transactions flagged: 1,226
- Fraudulent transactions detected: 926
- False positives: 300

### Phase 5: SQL Analysis

MySQL Workbench was used to perform SQL-based transaction analysis.

The SQL analysis focused on:

- Overall transaction statistics.
- Fraudulent transaction counts.
- Fraud rates across transaction categories.
- Fraud distribution by geographical location.
- Time-based transaction patterns.
- Category-wise and other business-oriented comparisons.

SQL results were cross-checked against the Python analysis and dashboard findings.

### Phase 6: Power BI Dashboard

An interactive Power BI report was developed with three pages:

**1. Fraud Overview**
- Total transactions.
- Total fraudulent transactions.
- Total transaction amount.
- Overall fraud rate.
- Fraud transactions by hour.
- Fraud rate by transaction category.
- Fraud transactions by day of week.
- Top 10 states by fraudulent transactions.

**2. Risk Analysis**
- Model ROC-AUC.
- Classification threshold.
- Model precision, recall, and F1-score.
- Model performance comparison.
- Fraud analysis by gender and age group.
- Fraud rate by category.
- Fraud rate across transaction amount ranges.

**3. Time Analysis**
- Fraud rate by hour of day.
- Fraud transaction volume by hour.
- Fraud rate by day of week.
- Fraud transaction volume by day of week.
- Category slicer for interactive filtering.

## 5. Key Findings

- The dataset contains 1,296,675 transactions, including 7,506 fraudulent transactions.
- The overall fraud rate is approximately 0.579%.
- Random Forest achieved a ROC-AUC of approximately 0.9719.
- Random Forest achieved better precision, recall, and F1-score than Logistic Regression in the reported comparison.
- Fraud rates vary across transaction categories and time periods.
- The highest observed hourly fraud rates were at hour 22 (2.88%) and hour 23 (2.84%).
- Friday had a fraud rate of approximately 0.71%.
- Saturday recorded the highest fraudulent transaction count in the weekday analysis.

## 6. Conclusion

This project demonstrates an end-to-end approach to credit card fraud detection and transaction analytics.

By combining exploratory data analysis, machine learning, SQL querying, and interactive visualization, the project provides both predictive insights and business-oriented transaction analysis.

The Random Forest model performed better than Logistic Regression on the reported evaluation metrics, while the Power BI dashboard provides an interactive way to explore fraud patterns across different dimensions.

## 7. Future Scope

- Experiment with advanced fraud detection algorithms.
- Explore class-imbalance handling techniques.
- Investigate model explainability using SHAP or similar techniques.
- Develop a real-time transaction fraud monitoring system.
- Integrate model predictions into an application or API.
- Improve dashboard monitoring with regularly refreshed transaction data.