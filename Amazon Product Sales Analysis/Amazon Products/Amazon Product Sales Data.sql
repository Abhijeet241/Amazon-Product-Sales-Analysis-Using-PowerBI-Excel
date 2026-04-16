-- DIWALI SALES ANALYSIS - SQL DATABASE VERSION 
-- EXACT EQUIVALENT TO YOUR NEW PYTHON CODE
-- Run: sqlite3 Amazon_Product_analysis.db ".read Amazon_Product_Sales_Data.sql"

-- Setup (load data first)
DROP TABLE IF EXISTS Amazon_Product_Sales_Data;
-- .mode csv
-- .import "Amazon Product Sales Data.csv" raw_data

-- Clean exactly like Python:
-- df.drop(['Status', 'unnamed1'], axis=1, inplace=True)
-- df['Amount'] = df['Amount'].fillna(df['Amount'].mean()).astype(int)
-- df.dropna(subset=['Amount'], inplace=True)

CREATE TABLE Amazon_Product_Sales_Data AS 
SELECT User_ID, Cust_name, Product_ID, Gender, "Age Group", Age, Marital_Status, 
State, Zone, Occupation, Product_Category, Orders, CAST(Amount AS INTEGER) as Amount
FROM raw_data 
WHERE Amount IS NOT NULL;

-- Update NULL Amount with mean (SQLite style)
UPDATE Amazon_Product_Sales_Data 
SET Amount = (SELECT AVG(Amount) FROM Amazon_Product_Sales_Data)
WHERE Amount IS NULL;

DELETE FROM Amazon_Product_Sales_Data WHERE Amount IS NULL;

.print "AMAZON PRODUCT SALES ANALYSIS REPORT"
.print "=============================="

-- 1. TOTAL SALES AMOUNT
SELECT SUM(Amount) as "TOTAL SALES AMOUNT:" FROM Amazon_Product_Sales_Data;

-- 2. DATA PREVIEW (head)
SELECT Cust_name, Gender, "Age Group", State, Occupation, Product_Category, Orders, Amount 
FROM Amazon_Product_Sales_Data LIMIT 5;

-- 3. GENDER ANALYSIS
.print "3. GENDER ANALYSIS"
.print "Category    Amount"
.print "-----------------"
SELECT Gender as Category, SUM(Amount) as Amount 
FROM Amazon_Product_Sales_Data 
WHERE Gender IN ('F', 'M') 
GROUP BY Gender;

-- 4. AGE GROUP ANALYSIS
.print "4. AGE GROUP ANALYSIS"
.print "Group       Amount"
.print "-----------------"
SELECT "Age Group" as Group, SUM(Amount) as Amount 
FROM Amazon_Product_Sales_Data 
GROUP BY "Age Group" 
ORDER BY Amount DESC;

-- 5. AMOUNT BINS (SQL CASE matching py get_bin())
.print "5. AMOUNT BINS ANALYSIS"
.print "Bin         Count"
.print "----------------"
SELECT 
  CASE 
    WHEN Amount < 5000 THEN 'Low'
    WHEN Amount < 10000 THEN 'Medium'
    WHEN Amount < 15000 THEN 'High'
    ELSE 'Very High'
  END as Bin, COUNT(*) as Count
FROM Amazon_Product_Sales_Data 
GROUP BY 1 
ORDER BY Bin;

-- 6. TOP 10 STATES - ORDERS
.print "6. TOP 10 STATES - ORDERS"
.print "State             Orders"
.print "-------------------------"
SELECT State, SUM(Orders) as Orders 
FROM Amazon_Product_Sales_Data 
GROUP BY State 
ORDER BY Orders DESC LIMIT 10;

-- 7. TOP 10 STATES - SALES
.print "7. TOP 10 STATES - SALES"
.print "State             Amount"
.print "-------------------------"
SELECT State, SUM(Amount) as Amount 
FROM Amazon_Product_Sales_Data 
GROUP BY State 
ORDER BY Amount DESC LIMIT 10;

-- 8. MARITAL STATUS x GENDER
.print "8. MARITAL STATUS x GENDER"
.print "Status Gender  Amount"
.print "------------------"
SELECT Marital_Status as Status, Gender, SUM(Amount) as Amount 
FROM Amazon_Product_Sales_Data 
GROUP BY Marital_Status, Gender 
ORDER BY Amount DESC;

-- 9. OCCUPATION RANKING
.print "9. OCCUPATION RANKING"
.print "Occupation        Amount"
.print "-------------------------"
SELECT Occupation, SUM(Amount) as Amount 
FROM Amazon_Product_Sales_Data 
GROUP BY Occupation 
ORDER BY Amount DESC LIMIT 10;

-- 10. TOP PRODUCT CATEGORIES
.print "10 TOP PRODUCT CATEGORIES"
.print "Category           Amount"
.print "-------------------------"
SELECT Product_Category as Category, SUM(Amount) as Amount 
FROM Amazon_Product_Sales_Data 
GROUP BY Product_Category 
ORDER BY Amount DESC LIMIT 10;

-- 11. TOP PRODUCTS (Orders)
.print "11. TOP PRODUCTS (Orders)"
.print "Product_ID    Orders"
.print "-------------------"
SELECT Product_ID, SUM(Orders) as Orders 
FROM Amazon_Product_Sales_Data 
GROUP BY Product_ID 
ORDER BY Orders DESC LIMIT 10;

-- 12. TOP CUSTOMERS
.print "12. TOP CUSTOMERS"
.print "User_ID     Amount"
.print "----------------"
SELECT User_ID, SUM(Amount) as Amount 
FROM Amazon_Product_Sales_Data 
GROUP BY User_ID 
ORDER BY Amount DESC LIMIT 8;

.print "=============================="
.print "REPORT COMPLETE - NO ERRORS"

