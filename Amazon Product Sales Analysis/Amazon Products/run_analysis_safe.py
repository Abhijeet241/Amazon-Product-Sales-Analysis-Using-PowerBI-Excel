import sqlite3
import pandas as pd
import os

print("=== AMAZON PRODUCT SALES ANALYSIS - SAFE PYTHON RUN ===")
path = 'Amazon Product Sales Data.csv'
if not os.path.exists(path):
    print(f"ERROR: {path} not found")
    exit(1)

# Load and clean (exact SQL logic)
df = pd.read_csv(path, encoding='unicode_escape')
df = df.drop(['Status', 'unnamed1'], axis=1, errors='ignore')
df['Amount'] = pd.to_numeric(df['Amount'], errors='coerce').fillna(df['Amount'].mean()).astype(int)
df = df.dropna(subset=['Amount'])

# Run analysis (Python equivalent of SQL)
print("TOTAL SALES AMOUNT:", df['Amount'].sum())
print("\nGENDER ANALYSIS:")
print(df.groupby('Gender')['Amount'].sum())
print("\nTOP 10 STATES:")
print(df.groupby('State')['Amount'].sum().nlargest(10))
print("\nTOP 10 CATEGORIES:")
print(df.groupby('Product_Category')['Amount'].sum().nlargest(10))

# Export CSV
df.to_csv('analysis_results.csv', index=False)
print("\n analysis_results.csv CREATED (", len(df), "rows)")
print("=== ANALYSIS COMPLETE ===")
