# KigaliClean Innovation - Cleaner Alert Dashboard
**Tool:** Python 3 + Excel | **PDB:** Kigaliclean | **Version:** Python 3.11, oracledb 2.0

## What it does
Shows where Kigali is dirty right now. Ranks zones by uncollected scans, and tells cleaners where to go first.
Business rules stay in PL/SQL - if you try to insert a SCAN on a weekday/holiday, the trigger still DENIES it, even from this app.

## How to connect to PDB
1. Open Oracle SQL Developer / Live SQL, PDB = Kigaliclean
2. In cleaner_alert.py, replace <your_password> with your password (DO NOT commit it)
3. Run: python cleaner_alert.py

## How to run
1. python cleaner_alert.py
2. Open cleaner_alerts.csv in Excel -> Insert -> Chart -> Bar Chart = Dashboard
3. Dirtiest zone on top = Send cleaners there first

## Screenshots
See innovation/screenshots/ - 01_dashboard.png, 02_alerts_csv.png, 03_live_run.png
