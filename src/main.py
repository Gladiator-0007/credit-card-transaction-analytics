import pandas as pd

# Load dataset
df = pd.read_csv("data/credit_card_transactions.csv")

# Remove unnecessary index column
df.drop(columns=["Unnamed: 0"], errors="ignore", inplace=True)

# Convert date columns
df["trans_date_trans_time"] = pd.to_datetime(df["trans_date_trans_time"])
df["dob"] = pd.to_datetime(df["dob"])


# Create new features
df["year"] = df["trans_date_trans_time"].dt.year
df["month"] = df["trans_date_trans_time"].dt.month
df["day"] = df["trans_date_trans_time"].dt.day
df["hour"] = df["trans_date_trans_time"].dt.hour
df["weekday"] = df["trans_date_trans_time"].dt.day_name()

# Fraud statistics
fraud_counts = df["is_fraud"].value_counts()

total_transactions = len(df)
fraud_transactions = fraud_counts.get(1, 0)
genuine_transactions = fraud_counts.get(0, 0)

fraud_percentage = (fraud_transactions / total_transactions) * 100

print(f"Total Transactions : {total_transactions:,}")
print(f"Genuine Transactions : {genuine_transactions:,}")
print(f"Fraud Transactions : {fraud_transactions:,}")
print(f"Fraud Percentage : {fraud_percentage:.2f}%")