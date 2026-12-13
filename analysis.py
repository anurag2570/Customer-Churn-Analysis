
import os
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

# Project folders
BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

DATA_PATH = os.path.join(
    BASE_DIR, "dataset", "cleaned_customer_churn.csv"
)

REPORT_DIR = os.path.join(BASE_DIR, "reports")
VISUAL_DIR = os.path.join(BASE_DIR, "visualizations")

os.makedirs(REPORT_DIR, exist_ok=True)
os.makedirs(VISUAL_DIR, exist_ok=True)

# Load dataset
df = pd.read_csv(DATA_PATH)

print("\nCUSTOMER CHURN DATA ANALYSIS")
print("=" * 40)

# 1. Basic information
print("\nDataset Shape:", df.shape)
print("\nFirst 5 Rows:")
print(df.head())

print("\nDataset Information:")
df.info()

print("\nMissing Values:")
print(df.isnull().sum())

print("\nDuplicate Rows:", df.duplicated().sum())

# 2. Overall churn analysis
churn_count = df["Churn"].value_counts()
churn_rate = (df["Churn"].eq("Yes").mean()) * 100

print("\nChurn Distribution:")
print(churn_count)

print("\nOverall Churn Rate:", round(churn_rate, 2), "%")

# 3. Contract analysis
contract_analysis = pd.crosstab(
    df["Contract"],
    df["Churn"],
    normalize="index"
) * 100

print("\nContract-wise Churn Percentage:")
print(contract_analysis.round(2))

# 4. Internet service analysis
internet_analysis = pd.crosstab(
    df["InternetService"],
    df["Churn"],
    normalize="index"
) * 100

print("\nInternet Service-wise Churn:")
print(internet_analysis.round(2))

# 5. Payment method analysis
payment_analysis = pd.crosstab(
    df["PaymentMethod"],
    df["Churn"],
    normalize="index"
) * 100

print("\nPayment Method-wise Churn:")
print(payment_analysis.round(2))

# 6. Tenure analysis
tenure_analysis = df.groupby("Churn")["tenure"].mean()

print("\nAverage Tenure by Churn:")
print(tenure_analysis.round(2))

# 7. Monthly charges analysis
charges_analysis = df.groupby("Churn")["MonthlyCharges"].mean()

print("\nAverage Monthly Charges by Churn:")
print(charges_analysis.round(2))

# 8. Save summary report
summary = pd.DataFrame({
    "Metric": [
        "Total Customers",
        "Churned Customers",
        "Retained Customers",
        "Churn Rate (%)"
    ],
    "Value": [
        len(df),
        (df["Churn"] == "Yes").sum(),
        (df["Churn"] == "No").sum(),
        round(churn_rate, 2)
    ]
})

summary.to_csv(
    os.path.join(REPORT_DIR, "customer_summary.csv"),
    index=False
)

# 9. Visualizations
sns.set_theme(style="whitegrid")

# Churn distribution
plt.figure(figsize=(7, 5))
sns.countplot(data=df, x="Churn")
plt.title("Customer Churn Distribution")
plt.tight_layout()
plt.savefig(os.path.join(VISUAL_DIR, "01_churn_distribution.png"))
plt.close()

# Contract vs Churn
plt.figure(figsize=(8, 5))
sns.countplot(data=df, x="Contract", hue="Churn")
plt.title("Contract Type vs Customer Churn")
plt.tight_layout()
plt.savefig(os.path.join(VISUAL_DIR, "02_contract_vs_churn.png"))
plt.close()

# Tenure vs Churn
plt.figure(figsize=(8, 5))
sns.boxplot(data=df, x="Churn", y="tenure")
plt.title("Tenure vs Customer Churn")
plt.tight_layout()
plt.savefig(os.path.join(VISUAL_DIR, "03_tenure_vs_churn.png"))
plt.close()

# Monthly Charges vs Churn
plt.figure(figsize=(8, 5))
sns.boxplot(data=df, x="Churn", y="MonthlyCharges")
plt.title("Monthly Charges vs Customer Churn")
plt.tight_layout()
plt.savefig(os.path.join(VISUAL_DIR, "04_monthly_charges_vs_churn.png"))
plt.close()

print("\nAnalysis completed successfully!")
print("Summary saved in reports folder.")
print("Visualizations saved in visualizations folder.")
