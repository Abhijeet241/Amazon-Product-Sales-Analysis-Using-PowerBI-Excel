@echo off
cd /d "%~dp0"
echo Installing SQLite if needed...
winget install SQLite.SQLite --accept-package-agreements --accept-source-agreements
echo.
echo Running SQL Analysis...
sqlite3 amazon_sales.db < "Amazon Product Sales Data.sql"
sqlite3 -header -csv amazon_sales.db "SELECT * FROM Amazon_Product_Sales_Data;" > analysis_results.csv
echo CSV created: analysis_results.csv
pause
