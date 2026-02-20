# SQL World Layoffs Data Cleaning

## 📌 Project Overview
This project focuses on cleaning and standardizing a global layoffs dataset using SQL Server.  
The objective was to transform raw CSV data into a clean, analysis-ready dataset by applying structured data cleaning techniques.

The cleaning process ensures:
- Consistent text formatting
- Correct date formats
- Removal of duplicate records
- Standardized country names

This dataset is now ready for further analysis or reporting.

---

## 🛠 Tools Used
- SQL Server  
- SQL Server Management Studio (SSMS)  
- CSV Dataset

---

## 📁 Dataset Description
The dataset contains information about company layoffs including:

- **Company** – Name of the company  
- **Industry** – Industry sector of the company  
- **Country** – Country of operation  
- **City** – City of operation  
- **Layoff Date** – Date of layoffs  
- **Employees Laid Off** – Number of employees affected  
- **Percentage Laid Off** – Percentage of total workforce affected  
- **Stage** – Stage of the company (e.g., Startup, Series A, etc.)

---

## 🧹 Data Cleaning Steps Performed

1. Created raw table and imported CSV using `BULK INSERT`  
2. Created staging table for safe transformations  
3. Trimmed whitespace from text columns  
4. Standardized text to uppercase  
5. Standardized inconsistent country names using a mapping table  
6. Converted date column from NVARCHAR to DATE  
7. Identified and removed duplicate records using **CTE** and **ROW_NUMBER()**

---

## ✅ Final Output
- Cleaned dataset stored in `Layoff_staging` table  
- Duplicate-free dataset  
- Standardized country names  
- Proper date format

---

## 📌 Skills Demonstrated
- SQL Data Cleaning  
- Data Standardization  
- CTE (Common Table Expressions)  
- Window Functions (`ROW_NUMBER`)  
- Data Type Conversion  
- Duplicate Detection & Removal

---

## 📂 Repository Structure