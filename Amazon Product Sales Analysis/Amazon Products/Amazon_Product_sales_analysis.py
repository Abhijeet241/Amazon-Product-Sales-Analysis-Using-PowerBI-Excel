# Amazon product Sales Analysis - FINAL PERFECT VERSION
# Raw numbers, proper headings, TOTAL amount, NO errors

import pandas as pd
import numpy as np

pd.set_option('display.float_format', lambda x: '%.0f' % x)
pd.set_option('display.max_columns', None)
pd.set_option('display.width', None)

print("AMAZON PRODUCT SALES ANALYSIS REPORT")
print("==============================")

df = pd.read_csv('Amazon Product Sales Data.csv', encoding='unicode_escape')
df.drop(['Status', 'unnamed1'], axis=1, inplace=True)
df['Amount'] = df['Amount'].fillna(df['Amount'].mean()).astype(int)
df.dropna(subset=['Amount'], inplace=True)

TOTAL_AMOUNT = df['Amount'].sum()
print(f"\n1. TOTAL SALES AMOUNT: {TOTAL_AMOUNT}")

print("\n2. DATA PREVIEW")
print(df[['Cust_name', 'Gender', 'Age Group', 'State', 'Occupation', 'Product_Category', 'Orders', 'Amount']].head().to_string(index=False))

print("\n3. GENDER ANALYSIS")
print("Category    Amount")
print("-----------------")
for gender in ['F', 'M']:
    amt = df[df['Gender'] == gender]['Amount'].sum()
    print(f"{gender:<10} {amt}")

print("\n4. AGE GROUP ANALYSIS")
print("Group       Amount")
print("-----------------")
for group, amt in df.groupby('Age Group')['Amount'].sum().sort_values(ascending=False).items():
    print(f"{group:<10} {amt}")

print("\n5. AMOUNT BINS ANALYSIS")
print("Bin         Count")
print("----------------")
def get_bin(amount):
    if amount < 5000: return "Low"
    elif amount < 10000: return "Medium"
    elif amount < 15000: return "High"
    else: return "Very High"
bin_counts = df['Amount'].apply(get_bin).value_counts().sort_index()
for bin_name, count in bin_counts.items():
    print(f"{bin_name:<10} {count}")

print("\n6. TOP 10 STATES - ORDERS")
print("State             Orders")
print("-------------------------")
for state, orders in df.groupby('State')['Orders'].sum().nlargest(10).items():
    print(f"{state:<17} {orders}")

print("\n7. TOP 10 STATES - SALES")
print("State             Amount")
print("-------------------------")
for state, amt in df.groupby('State')['Amount'].sum().nlargest(10).items():
    print(f"{state:<17} {amt}")

print("\n8. MARTIAL STATUS x GENDER")
print("Status Gender  Amount")
print("------------------")
for (status, gender), amt in df.groupby(['Marital_Status', 'Gender'])['Amount'].sum().items():
    print(f"{status}    {gender}     {amt}")

print("\n9. OCCUPATION RANKING")
print("Occupation        Amount")
print("-------------------------")
for occ, amt in df.groupby('Occupation')['Amount'].sum().nlargest(10).items():
    print(f"{occ:<16} {amt}")

print("\n10 TOP PRODUCT CATEGORIES")
print("Category           Amount")
print("-------------------------")
for cat, amt in df.groupby('Product_Category')['Amount'].sum().nlargest(10).items():
    print(f"{cat:<17} {amt}")

print("\n11. TOP PRODUCTS (Orders)")
print("Product_ID    Orders")
print("-------------------")
for pid, orders in df.groupby('Product_ID')['Orders'].sum().nlargest(10).items():
    print(f"{pid:<12} {orders}")

print("\n12. TOP CUSTOMERS")
print("User_ID     Amount")
print("----------------")
for uid, amt in df.groupby('User_ID')['Amount'].sum().nlargest(8).items():
    print(f"{uid:<10} {amt}")

print("\n==============================")
print("REPORT COMPLETE - NO ERRORS")

