# Credit Card Fraud Detection and Transaction Analytics
## Project Development Journal

## 1. Project Overview

This project focuses on analyzing credit card transactions, identifying fraudulent activities using machine learning, and presenting meaningful insights through SQL and an interactive Power BI dashboard.

The primary objective is to understand transaction patterns, investigate factors associated with fraudulent transactions, build machine learning models for fraud detection, and communicate the results through data visualization.

### Objectives

- Perform exploratory data analysis on credit card transaction data.
- Identify patterns and characteristics associated with fraudulent transactions.
- Analyze transaction behavior across time, categories, customer demographics, and geographical locations.
- Build and evaluate machine learning models for fraud detection.
- Perform SQL-based analysis to extract business insights.
- Develop an interactive Power BI dashboard for monitoring transaction and fraud patterns.

### Technology Stack

- **Programming Language:** Python
- **Data Analysis:** Pandas, NumPy
- **Visualization:** Matplotlib, Seaborn, Power BI
- **Machine Learning:** Scikit-learn
- **Database:** MySQL
- **Development Environment:** Jupyter Notebook, VS Code, MySQL Workbench
- **Version Control:** Git and GitHub
- **Large File Management:** Git LFS

---

## 2. Dataset Overview

The project uses a credit card transaction dataset containing customer, merchant, transaction, geographical, and fraud-related information.

### Dataset Statistics

| Metric | Value |
|---|---:|
| Total Transactions | 1,296,675 |
| Genuine Transactions | 1,289,169 |
| Fraudulent Transactions | 7,506 |
| Fraud Percentage | 0.579% |

The dataset contains a highly imbalanced target variable because fraudulent transactions represent a very small proportion of all transactions.

### Important Features

The dataset includes information such as:

- Transaction date and time
- Credit card number
- Merchant name
- Transaction category
- Transaction amount
- Customer name and demographic information
- Customer geographical coordinates
- Merchant geographical coordinates
- Customer occupation
- Date of birth
- Transaction number
- Fraud indicator

The target variable is `is_fraud`, which indicates whether a transaction is fraudulent.

---

## 3. Project Development Workflow

### Phase 1: Data Loading and Preprocessing

The initial phase involved loading the transaction dataset into Python using Pandas and examining its structure.

Activities performed:

- Loaded the transaction dataset.
- Inspected the number of rows, columns, and data types.
- Removed the unnecessary index column.
- Checked missing values and dataset consistency.
- Converted transaction timestamps and date-of-birth columns into appropriate datetime formats.
- Extracted additional time-based features from transaction timestamps.

The following features were extracted:

- Year
- Month
- Day
- Hour
- Weekday

Geographical distance between customer and merchant locations was also calculated using the Haversine formula.

These preprocessing steps helped prepare the data for exploratory analysis and machine learning.

### Phase 2: Exploratory Data Analysis (EDA)

Exploratory Data Analysis was performed to understand the distribution of transactions and identify patterns associated with fraudulent activities.

The analysis covered the following areas:

**1. Fraud Distribution**

- Examined the number of genuine and fraudulent transactions.
- Calculated the overall fraud percentage.
- Identified the class imbalance in the dataset.

**2. Transaction Category Analysis**

- Examined transaction volumes across different merchant categories.
- Compared fraudulent transaction patterns across categories.
- Analyzed fraud rates for different transaction categories.

**3. Time-Based Analysis**

- Studied transaction patterns across different hours.
- Analyzed fraudulent activities across weekdays.
- Compared fraud rates and transaction volumes over time.

**4. Geographical Analysis**

- Examined customer and merchant geographical information.
- Calculated customer-to-merchant distances.
- Investigated the relationship between geographical distance and fraudulent transactions.

**5. Customer Demographic Analysis**

- Analyzed transaction patterns across gender and age groups.
- Examined fraud distribution across customer demographics.

**6. Transaction Amount Analysis**

- Studied the distribution of transaction amounts.
- Compared transaction amounts between genuine and fraudulent transactions.
- Investigated the financial impact of fraudulent transactions.

The EDA phase helped identify useful patterns and informed the subsequent modeling and dashboard development.

### Phase 3: Machine Learning Model Development

Two machine learning algorithms were implemented to classify transactions as genuine or fraudulent.

**1. Logistic Regression**

Logistic Regression was implemented as a baseline classification model.

It was used to establish an initial benchmark and evaluate how well a linear classification approach could distinguish between fraudulent and genuine transactions.

**2. Random Forest Classifier**

A Random Forest Classifier was implemented to improve fraud detection performance.

Random Forest uses multiple decision trees and combines their predictions to produce a classification result.

Feature importance was also examined to understand which input variables contributed to the model's predictions.

**Data Splitting and Threshold Selection**

The dataset was divided into three subsets:

- Training set: 829,872 transactions
- Validation set: 207,468 transactions
- Test set: 259,335 transactions

The classification threshold for the Random Forest model was selected using the validation set.

A threshold of **0.71** was selected and subsequently applied to the held-out test set for final evaluation.

This approach kept the test set separate from threshold selection.

### Phase 4: Model Evaluation

The models were evaluated using multiple classification metrics.

The evaluation included:

- Accuracy
- Precision
- Recall
- F1-score
- ROC-AUC
- Confusion Matrix

Since the dataset is highly imbalanced, accuracy alone was not considered sufficient for evaluating model performance.

Precision and recall were particularly important for understanding false fraud alerts and missed fraudulent transactions.

#### Model Performance Comparison

| Metric | Logistic Regression | Random Forest |
|---|---:|---:|
| ROC-AUC | 0.9305 | 0.9719 |
| Precision | 25.37% | 75.53% |
| Recall | 56.03% | 61.69% |
| F1-score | 34.93% | 68.00% |

The Random Forest model achieved better performance across the reported evaluation metrics.

#### Random Forest Confusion Matrix

The final Random Forest model was evaluated on the held-out test set using a classification threshold of 0.71.

| Actual / Predicted | Genuine | Fraud |
|---|---:|---:|
| Genuine | 257,534 | 300 |
| Fraud | 575 | 926 |

Key observations:

- Correctly identified 926 fraudulent transactions.
- Missed 575 fraudulent transactions.
- Incorrectly flagged 300 genuine transactions.
- Correctly classified 257,534 genuine transactions.

A total of 1,226 transactions were flagged as potentially fraudulent, representing approximately 0.47% of the test transactions.

The results demonstrate the trade-off between detecting fraudulent transactions and minimizing false-positive alerts.

### Phase 5: SQL-Based Transaction Analysis

MySQL was used to perform structured analysis of the transaction dataset.

The dataset was imported into a MySQL database named `fraud_analytics`, with the transaction records stored in the `transactions` table.

SQL queries were developed to extract insights and validate important findings from the Python analysis.

The analysis included:

- Total number of transactions.
- Number of genuine and fraudulent transactions.
- Overall fraud percentage.
- Fraud distribution across transaction categories.
- Category-wise fraud rates.
- Transaction patterns across time.
- Analysis of transaction amounts and other relevant attributes.

Aggregate SQL results were cross-checked against the corresponding Python and Power BI results wherever applicable.

SQL scripts are maintained in the `sql/` directory.

### Phase 6: Power BI Dashboard Development

An interactive Power BI dashboard was developed to present transaction analytics and fraud-related insights.

The dashboard contains three main pages.

#### Page 1: Fraud Overview

This page provides a high-level overview of the transaction dataset.

It includes:

- Total transaction count.
- Fraudulent transaction count.
- Overall fraud rate.
- Genuine versus fraudulent transaction distribution.
- Transaction category analysis.
- Transaction amount analysis.

The page provides an overview of the dataset and allows users to explore transaction patterns using interactive filters.

#### Page 2: Risk Analysis

This page focuses on fraud-related patterns and model performance.

It includes:

- Machine learning model comparison.
- ROC-AUC comparison.
- Fraud analysis by gender.
- Fraud analysis across age groups.
- Fraud rate by transaction category.
- Fraud analysis across transaction amount ranges.

This page helps examine different dimensions of transaction risk and compare the performance of the implemented models.

#### Page 3: Time Analysis

This page focuses on temporal patterns in fraudulent transactions.

It includes:

- Fraud Rate by Hour.
- Fraud Rate by Day of Week.
- Fraud Transaction Volume by Hour.
- Fraud Transaction Volume by Day of Week.

A category slicer is provided to filter the time-based analysis.

Interactive filtering and cross-visual interactions were tested across the dashboard pages.

---

## 4. Key Findings

The analysis produced the following observations:

1. The dataset contains 1,296,675 transactions, of which 7,506 are fraudulent.
2. Fraudulent transactions represent approximately 0.579% of the complete dataset.
3. The dataset is highly imbalanced, making precision, recall, F1-score, and ROC-AUC important evaluation metrics.
4. Random Forest achieved a ROC-AUC of approximately 0.9719, compared with 0.9305 for Logistic Regression.
5. The hourly fraud rates observed at hours 22 and 23 were approximately 2.88% and 2.84%, respectively.
6. Friday recorded an observed fraud rate of approximately 0.71%.
7. Saturday had the highest fraudulent transaction count in the weekday analysis.

These findings describe patterns observed in the dataset and should not be interpreted as evidence of causal relationships.

---

## 5. Project Repository Structure

The project is organized into the following directories:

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

The raw transaction dataset is excluded from GitHub because of its large file size.

The Power BI dashboard is managed using Git LFS.

---

## 6. Challenges and Technical Decisions

Some of the important technical considerations during development included:

- Handling a highly imbalanced classification dataset.
- Selecting an appropriate classification threshold using validation data.
- Evaluating models using metrics beyond accuracy.
- Calculating geographical distance using customer and merchant coordinates.
- Organizing the project into separate folders for data, notebooks, models, SQL, and dashboard files.
- Managing large files through Git LFS.
- Excluding raw datasets and temporary files from GitHub.
- Building interactive Power BI visuals and validating their filter interactions.

Additional technical details are documented in `docs/troubleshooting.md`.

---

## 7. Future Improvements

Potential improvements to the project include:

- Experimenting with additional classification algorithms such as XGBoost and LightGBM.
- Exploring techniques for handling class imbalance.
- Performing more systematic hyperparameter tuning.
- Improving recall while maintaining an acceptable precision level.
- Adding explainability techniques such as SHAP.
- Developing a real-time fraud prediction interface.
- Deploying the trained model through a REST API.
- Building a monitoring system to track model performance and data drift.

---

## 8. Conclusion

This project combines exploratory data analysis, machine learning, SQL, and business intelligence to study credit card transaction fraud.

It demonstrates an end-to-end analytical workflow, starting from raw transaction data and preprocessing, followed by exploratory analysis, model development, evaluation, SQL-based investigation, and interactive dashboard development.

The final Random Forest model achieved a ROC-AUC of approximately 0.9719, with 75.53% precision and 61.69% recall on the held-out test set at the selected threshold.

The project provides a foundation for further development toward explainable and deployable fraud detection systems.