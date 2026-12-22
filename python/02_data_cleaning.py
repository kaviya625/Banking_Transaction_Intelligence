
import pandas as pd
import os

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RAW = os.path.join(BASE, "data", "raw")
CLEAN = os.path.join(BASE, "data", "cleaned")
REJECT = os.path.join(BASE, "data", "rejected")
REPORT = os.path.join(BASE, "reports")

for folder in [CLEAN, REJECT, REPORT]:
    os.makedirs(folder, exist_ok=True)

# 1. LOAD ALL DATASETS
customers = pd.read_csv(os.path.join(RAW, "customers.csv"))
accounts = pd.read_csv(os.path.join(RAW, "accounts.csv"))
transactions = pd.read_csv(os.path.join(RAW, "transactions.csv"))
branches = pd.read_csv(os.path.join(RAW, "branches.csv"))

quality = []

def log_quality(name, original, cleaned, rejected):
    quality.append({
        "Dataset": name,
        "Original Records": original,
        "Cleaned Records": cleaned,
        "Rejected Records": rejected
    })

# 2. CUSTOMERS CLEANING
customers = customers.drop_duplicates()
customers["customer_id"] = customers["customer_id"].astype("string").str.strip()

duplicate_customers = customers[
    customers.duplicated("customer_id", keep="first")
].copy()

customers = customers.drop_duplicates(
    subset="customer_id", keep="first"
).copy()

customers["customer_name"] = customers["customer_name"].astype("string").str.strip()
customers["email"] = customers["email"].astype("string").str.strip()
customers["email"] = customers["email"].replace("", pd.NA)
customers["city"] = customers["city"].astype("string").str.strip().str.title()
customers["state"] = customers["state"].astype("string").str.strip().str.title()

customers["registration_date"] = pd.to_datetime(
    customers["registration_date"],
    format="mixed", dayfirst=True, errors="coerce"
).dt.strftime("%Y-%m-%d")

customers["phone_number"] = customers["phone_number"].astype("string").str.replace(
    r"\.0$", "", regex=True
)

customers.to_csv(os.path.join(CLEAN, "customers_clean.csv"), index=False)
duplicate_customers.to_csv(
    os.path.join(REJECT, "duplicate_customers.csv"), index=False
)

log_quality("Customers", 206, len(customers), len(duplicate_customers))

# 3. BRANCH CLEANING
branches = branches.drop_duplicates()
branches["branch_id"] = branches["branch_id"].astype("string").str.strip()

for col in ["branch_name", "city", "state", "branch_manager"]:
    branches[col] = branches[col].astype("string").str.strip()

branches["city"] = branches["city"].str.title()
branches["state"] = branches["state"].str.title()

branches = branches.drop_duplicates("branch_id", keep="first")
branches.to_csv(os.path.join(CLEAN, "branches_clean.csv"), index=False)

log_quality("Branches", 10, len(branches), 0)

# 4. ACCOUNTS CLEANING
accounts = accounts.drop_duplicates()
accounts["account_id"] = accounts["account_id"].astype("string").str.strip()
accounts["customer_id"] = accounts["customer_id"].astype("string").str.strip()

accounts["account_type"] = accounts["account_type"].astype("string").str.strip().str.title()
accounts["branch_name"] = accounts["branch_name"].astype("string").str.strip()
accounts["account_status"] = accounts["account_status"].astype("string").str.strip().str.title()

accounts["account_open_date"] = pd.to_datetime(
    accounts["account_open_date"],
    format="mixed", dayfirst=True, errors="coerce"
).dt.strftime("%Y-%m-%d")

accounts["available_balance"] = pd.to_numeric(
    accounts["available_balance"], errors="coerce"
)

original_accounts = len(accounts)

account_valid = (
    accounts["account_id"].notna()
    & accounts["customer_id"].notna()
    & accounts["customer_id"].isin(customers["customer_id"])
    & accounts["account_type"].isin(["Savings", "Current"])
    & accounts["account_status"].isin(["Active", "Inactive", "Blocked"])
    & accounts["account_open_date"].notna()
    & accounts["available_balance"].notna()
    & ~accounts["account_id"].duplicated(keep="first")
)

rejected_accounts = accounts[~account_valid].copy()
accounts = accounts[account_valid].copy()

accounts.to_csv(os.path.join(CLEAN, "accounts_clean.csv"), index=False)
rejected_accounts.to_csv(
    os.path.join(REJECT, "invalid_accounts.csv"), index=False
)

log_quality("Accounts", original_accounts, len(accounts), len(rejected_accounts))

# 5. TRANSACTIONS CLEANING
transactions = transactions.drop_duplicates()
original_transactions = len(transactions)

for col in ["transaction_id", "account_id", "transaction_type",
            "transaction_mode", "transaction_status",
            "merchant_name", "transaction_location"]:
    transactions[col] = transactions[col].astype("string").str.strip()

transactions["transaction_type"] = transactions["transaction_type"].str.title()
transactions["transaction_mode"] = transactions["transaction_mode"].str.upper()
transactions["transaction_status"] = transactions["transaction_status"].str.title()

# Explicitly standardise Completed as Success
transactions["transaction_status"] = transactions[
    "transaction_status"
].replace({"Completed": "Success"})

transactions["transaction_amount"] = pd.to_numeric(
    transactions["transaction_amount"], errors="coerce"
)

transactions["transaction_date"] = pd.to_datetime(
    transactions["transaction_date"],
    format="mixed", dayfirst=True, errors="coerce"
).dt.strftime("%Y-%m-%d")

transactions["transaction_time"] = pd.to_datetime(
    transactions["transaction_time"],
    format="mixed", errors="coerce"
).dt.strftime("%H:%M:%S")

# Validity conditions
valid = (
    transactions["transaction_id"].notna()
    & transactions["account_id"].notna()
    & transactions["account_id"].isin(accounts["account_id"])
    & transactions["transaction_date"].notna()
    & transactions["transaction_time"].notna()
    & transactions["transaction_type"].isin(["Debit", "Credit"])
    & transactions["transaction_amount"].notna()
    & (transactions["transaction_amount"] > 0)
    & transactions["transaction_mode"].isin(
        ["UPI", "ATM", "NEFT", "IMPS", "CARD"]
    )
    & transactions["transaction_status"].isin(
        ["Success", "Failed", "Pending"]
    )
    & ~transactions["transaction_id"].duplicated(keep="first")
)

# Save rejected records for audit
rejected_transactions = transactions[~valid].copy()
cleaned_transactions = transactions[valid].copy()

cleaned_transactions["transaction_amount"] = cleaned_transactions[
    "transaction_amount"
].round(2)

cleaned_transactions.to_csv(
    os.path.join(CLEAN, "transactions_clean.csv"), index=False
)

rejected_transactions.to_csv(
    os.path.join(REJECT, "invalid_transactions.csv"), index=False
)

log_quality(
    "Transactions",
    original_transactions,
    len(cleaned_transactions),
    len(rejected_transactions)
)

# 6. DATA QUALITY REPORT
report = pd.DataFrame(quality)

report.to_csv(
    os.path.join(REPORT, "data_quality_summary.csv"), index=False
)

with open(os.path.join(REPORT, "data_quality_report.md"), "w") as f:
    f.write("# Banking Transaction Data Quality Report\n\n")
    f.write(report.to_markdown(index=False))
    f.write("\n\nCleaning rules:\n")
    f.write("- Removed duplicate primary-key records after retaining first occurrence.\n")
    f.write("- Standardised dates and categorical text.\n")
    f.write("- Rejected missing and unmatched account references.\n")
    f.write("- Rejected invalid transaction amounts and unsupported categories.\n")
    f.write("- Preserved rejected transactions for audit.\n")

print("\n========== CLEANING COMPLETED ==========")
print(report.to_string(index=False))
print("\nCleaned files saved in:", CLEAN)
print("Rejected files saved in:", REJECT)
print("Quality report saved in:", REPORT)
