
import pandas as pd
import os

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PATH = os.path.join(BASE, "data", "cleaned")

files = [
    "customers_clean.csv",
    "accounts_clean.csv",
    "transactions_clean.csv",
    "branches_clean.csv"
]

for file in files:
    df = pd.read_csv(os.path.join(PATH, file))

    print("\nFile:", file)
    print("Rows:", len(df))
    print("Columns:", len(df.columns))
    print("Missing values:", df.isnull().sum().sum())
    print("Duplicate rows:", df.duplicated().sum())

print("\n========== VERIFICATION COMPLETED ==========")
