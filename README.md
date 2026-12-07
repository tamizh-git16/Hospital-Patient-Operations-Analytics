# Hospital Patient Operations & Cost Analysis

## About This Project
I built this project to practice end-to-end data analysis on healthcare operations data using **Excel, MySQL, and Power BI**. Starting from a raw dataset of 55,500 patient admissions, I cleaned the records, wrote SQL queries to examine treatment costs and hospital stay durations, and created an interactive Power BI dashboard.

## What I Did (Step-by-Step)

### 1. Data Cleaning in Excel
* Removed **534 exact duplicate rows**, bringing the dataset to **54,966 unique patient records**.
* Fixed inconsistent uppercase/lowercase formatting in patient names using the `=PROPER()` function.
* Calculated **Length of Stay (Days)** by subtracting admission dates from discharge dates and grouped patients into age brackets (`18-30`, `31-50`, `51-65`, `65+`).

### 2. SQL Analysis in MySQL
* Designed the `patient_records` table schema and loaded the cleaned CSV dataset into MySQL Workbench (`hospital_analysis.sql`).
* Wrote queries using `GROUP BY`, percentage share calculations, and `RANK()` window functions to compare average billing across medical conditions, admission types, insurance providers, and top hospitals.

### 3. Dashboarding in Power BI
* Created DAX measures for **Total Patients (55K)**, **Total Billing ($1.41B)**, **Average Stay (15.50 Days)**, and **Abnormal Test Rate (33.54%)**.
* Built a visual report showing patient distribution by medical condition, admission type breakdown, billing by insurance provider, and an interactive gender filter.

## Key Observations from the Data
* **Even Admission Split:** Emergency (33.2%), Urgent (33.8%), and Elective (33.0%) admissions occur in almost equal proportions, meaning hospitals face steady demand across both emergency and scheduled wards.
* **High Abnormal Test Rate:** **33.54%** of all diagnostic lab tests came back as **Abnormal** across every age group and condition, pointing to the need for faster follow-up workflows after lab testing.
* **Uniform Insurance & Condition Volume:** Billing is distributed evenly (~20% each) across the five major insurance providers (Cigna, Medicare, Blue Cross, UnitedHealthcare, and Aetna), with average stays hovering around 15.5 days across conditions.

## Dashboard & SQL Previews

### Power BI Dashboard
![Power BI Dashboard](dashboard_preview.png)

### MySQL Query Output
![MySQL Query Output](sql_results.png)

## Files in This Repository
* `cleaned_healthcare_data.xlsx` - Cleaned dataset with 54,966 records
* `hospital_analysis.sql` - MySQL queries used for the analysis
* `Hospital_Operations_Dashboard.pbix` - Power BI dashboard file
* `dashboard_preview.png` - Screenshot of the Power BI report
* `sql_results.png` - Screenshot of MySQL query execution
