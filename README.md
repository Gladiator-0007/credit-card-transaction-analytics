# Credit Card Fraud Detection and Transaction Analytics

An end-to-end data analytics and machine learning project that analyzes credit card transactions, identifies fraudulent activities, compares classification models, and visualizes transaction patterns through an interactive Power BI dashboard.

## Project Overview

Credit card fraud detection is a challenging classification problem because fraudulent transactions represent a very small proportion of total transactions.

This project uses exploratory data analysis, feature engineering, machine learning, SQL, and Power BI to analyze transaction behavior and identify potentially fraudulent transactions.

### Objectives

- Analyze transaction patterns and identify fraud trends.
- Perform data cleaning and feature engineering.
- Explore geographical, temporal, and category-wise fraud patterns.
- Train and evaluate machine learning classification models.
- Compare Logistic Regression and Random Forest.
- Develop an interactive Power BI dashboard for transaction analytics.

## Technology Stack

| Category | Technologies |
|---|---|
| Programming | Python |
| Data Analysis | Pandas, NumPy |
| Visualization | Matplotlib, Seaborn |
| Machine Learning | Scikit-learn |
| Database | MySQL |
| Dashboard | Microsoft Power BI |
| Development | Jupyter Notebook, MySQL Workbench |

## Dataset Overview

The dataset contains **1,296,675 credit card transactions**, including transaction details, customer information, merchant information, geographical coordinates, and fraud labels.

| Metric | Value |
|---|---:|
| Total Transactions | 1,296,675 |
| Fraudulent Transactions | 7,506 |
| Genuine Transactions | 1,289,169 |
| Fraud Percentage | 0.579% |

The dataset is not included in this repository because of its large file size.

## Project Workflow

### 1. Data Preprocessing and Feature Engineering

- Loaded and explored the transaction dataset.
- Handled unnecessary columns and converted date-related fields.
- Extracted transaction time features such as hour, day, month, and weekday.
- Calculated geographical distance between customer and merchant locations using the Haversine formula.
- Prepared features for machine learning.

### 2. Exploratory Data Analysis

Performed analysis to understand:

- Fraud distribution and class imbalance.
- Fraud patterns across transaction categories.
- Transaction amount distributions.
- Fraud trends by hour and weekday.
- Geographical distance patterns.
- Financial impact of fraudulent transactions.

### 3. Machine Learning Models

Implemented and evaluated two classification algorithms:

- Logistic Regression
- Random Forest Classifier

The models were compared using ROC-AUC, precision, recall, and F1-score.

### 4. Model Evaluation

The Random Forest model was evaluated using a validation-based decision threshold of **0.71** on the held-out test set.

#### Model Comparison

| Metric | Logistic Regression | Random Forest |
|---|---:|---:|
| ROC-AUC | 93.05% | 97.19% |
| Precision | 25.37% | 75.53% |
| Recall | 56.03% | 61.69% |
| F1-score | 34.93% | 68.00% |

#### Random Forest — Confusion Matrix

| | Predicted Genuine | Predicted Fraud |
|---|---:|---:|
| Actual Genuine | 257,534 | 300 |
| Actual Fraud | 575 | 926 |

The final model achieved a ROC-AUC of approximately **0.9719** and an F1-score of **68%**.

It correctly identified 926 fraudulent transactions in the test set while flagging 300 genuine transactions as potentially fraudulent.

### 5. SQL Analysis

Used MySQL to perform transaction analytics, including:

- Total and fraudulent transaction counts.
- Overall fraud percentage.
- Category-wise fraud analysis.
- Aggregated transaction statistics.

SQL scripts are available in the `sql/` directory.

### 6. Power BI Dashboard


The project includes an interactive Power BI dashboard consisting of three pages, providing insights into transaction patterns, fraudulent activities, customer demographics, and model performance.

### 1. Fraud Overview

Provides a high-level summary of transaction activity, including total transactions, fraudulent transactions, fraud rate, transaction categories, hourly patterns, weekday distribution, and geographical analysis.

![Fraud Overview](docs/images/fraud_overview.png)

### 2. Risk Analysis

Focuses on fraud-related risk patterns and machine learning model performance. It includes model comparison, ROC-AUC, precision, recall, F1-score, fraud analysis by gender and age group, category-wise fraud rates, and transaction amount ranges.

![Risk Analysis](docs/images/risk_analysis.png)

### 3. Time Analysis

Explores temporal patterns in fraudulent transactions through hourly and weekday fraud rates and transaction volumes. An interactive category slicer allows users to investigate different transaction categories.

![Time Analysis](docs/images/time_analysis.png)

Developed an interactive dashboard containing three analytical pages:

**Fraud Overview**
- Total transactions and fraud KPIs.
- Fraud distribution and transaction trends.
- Overall fraud overview.

**Risk Analysis**
- Model performance comparison.
- Fraud analysis by customer demographics.
- Category-wise and transaction amount analysis.

**Time Analysis**
- Fraud rate by hour.
- Fraud rate by weekday.
- Fraud transaction volume by hour and weekday.

## Repository Structure

```text
credit-card-transaction-analytics/
│
├── dashboard/
│   └── Credit_Card_Fraud_Dashboard.pbix
│
├── data/
│   └── README.md
│
├── docs/
│   ├── project_journal.md
│   └── troubleshooting.md
│
├── models/
│   ├── model_metadata.pkl
│   └── rf_pipeline_final.pkl
│
├── notebooks/
│   └── credit_card_fraud_analysis.ipynb
│
├── sql/
│   ├── fraud_analysis.sql
│   └── queries.sql
│
├── src/
│   └── main.py
│
├── .gitignore
├── .gitattributes
├── requirements.txt
└── README.md
```

## Installation and Setup

### 1. Clone the repository

```bash
git clone https://github.com/Gladiator-0007/credit-card-transaction-analytics.git

cd credit-card-transaction-analytics
```

### 2. Create a virtual environment

```bash
python -m venv venv
```

### 3. Activate the environment

Windows:

```bash
venv\Scripts\activate
```

### 4. Install dependencies

```bash
pip install -r requirements.txt
```

### 5. Add the dataset

Download the original dataset separately and place the CSV file inside the `data/` directory.

Expected filename:

```text
credit_card_transactions.csv
```

### 6. Run the analysis notebook

```bash
jupyter notebook
```

Open:

```text
notebooks/credit_card_fraud_analysis.ipynb
```

Run the notebook cells to explore the analysis and model development workflow.

## Future Improvements

- Experiment with advanced anomaly detection techniques.
- Explore methods to improve fraud recall while controlling false positives.
- Implement real-time transaction fraud detection.
- Develop an API for model predictions.
- Build a monitoring system for model performance and data drift.
- Explore explainable AI techniques to improve model interpretability.
