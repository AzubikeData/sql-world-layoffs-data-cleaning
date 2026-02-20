/*
==========================================================
Project: SQL World Layoffs Data Cleaning
Repository Name: sql-world-layoffs-data-cleaning
Author: Miracle Nwaejike
Tools Used: SQL Server, SQL Server Management Studio (SSMS)

Description:
This project focuses on cleaning and standardizing a global layoffs dataset 
using SQL Server. The objective is to transform raw CSV data into a clean, 
analysis-ready dataset by applying structured data cleaning techniques. 

The cleaning process includes:
- Importing raw data using BULK INSERT
- Creating a staging table for safe transformations
- Trimming and standardizing text fields
- Mapping inconsistent country names
- Converting date fields to proper DATE format
- Identifying and removing duplicate records using CTE and ROW_NUMBER()

This project demonstrates strong foundational SQL skills in data preparation, 
data quality management, and structured query writing.
==========================================================
*/

-- ==========================================
-- 1. CREATE DATABASE CONTEXT
-- ==========================================
USE World_Layoffs;
GO

-- ==========================================
-- 2. CREATE RAW TABLE
-- ==========================================
CREATE TABLE Layoff_raw (
    Company NVARCHAR(255), 
    Industry NVARCHAR(255), 
    Country NVARCHAR(255), 
    City NVARCHAR(255), 
    Layoff_Date NVARCHAR(50), 
    Employees_Laid_Off INT, 
    Percentage_Laid_Off FLOAT, 
    Stage NVARCHAR(255)
);

-- ==========================================
-- 3. LOAD DATA FROM CSV FILE
-- ==========================================
BULK INSERT Layoff_raw
FROM 'C:\\DATA\\Layoffs.csv'
WITH (
    FIRSTROW = 2, 
    FIELDTERMINATOR = ',',  
    ROWTERMINATOR = '\\n', 
    CODEPAGE = '65001',
    TABLOCK
);

-- Quick Validation
SELECT TOP 10 * FROM Layoff_raw;

-- ==========================================
-- 4. CREATE STAGING TABLE
-- ==========================================
SELECT *
INTO Layoff_staging
FROM Layoff_raw;

-- ==========================================
-- 5. DATA CLEANING & STANDARDIZATION
-- ==========================================

-- Trim whitespace
UPDATE Layoff_staging
SET
    Company = LTRIM(RTRIM(Company)), 
    Industry = LTRIM(RTRIM(Industry)), 
    Country = LTRIM(RTRIM(Country)), 
    City = LTRIM(RTRIM(City)), 
    Stage = LTRIM(RTRIM(Stage));

-- Standardize text to uppercase
UPDATE Layoff_staging
SET
    Company = UPPER(Company), 
    Industry = UPPER(Industry), 
    Country = UPPER(Country), 
    City = UPPER(City),
    Stage = UPPER(Stage);

-- ==========================================
-- 6. STANDARDIZE COUNTRY NAMES
-- ==========================================
CREATE TABLE Country_Mapping (
    Raw_Country NVARCHAR(255), 
    Clean_Country NVARCHAR(255)
);

INSERT INTO Country_Mapping (Raw_Country, Clean_Country)
VALUES
    ('USA', 'UNITED STATES'), 
    ('UK', 'UNITED KINGDOM');

UPDATE ls
SET ls.Country = cm.Clean_Country
FROM Layoff_staging ls
INNER JOIN Country_Mapping cm 
    ON ls.Country = cm.Raw_Country;

-- ==========================================
-- 7. CONVERT DATE COLUMN
-- ==========================================
ALTER TABLE Layoff_staging
ADD Converted_Layoff_Date DATE;

UPDATE Layoff_staging
SET Converted_Layoff_Date = TRY_CONVERT(DATE, Layoff_Date, 101);

-- Validate conversion
SELECT TOP 10 Layoff_Date, Converted_Layoff_Date
FROM Layoff_staging;

ALTER TABLE Layoff_staging
DROP COLUMN Layoff_Date;

-- ==========================================
-- 8. REMOVE DUPLICATE RECORDS
-- ==========================================

-- Identify duplicates
SELECT
    Company, Industry, Country, City, 
    Employees_Laid_Off, Percentage_Laid_Off, 
    Stage, Converted_Layoff_Date, 
    COUNT(*) AS DuplicateCount
FROM Layoff_staging
GROUP BY
    Company, Industry, Country, City, 
    Employees_Laid_Off, Percentage_Laid_Off, 
    Stage, Converted_Layoff_Date
HAVING COUNT(*) > 1;

-- Delete duplicates using CTE and ROW_NUMBER
WITH Duplicates AS (
    SELECT *, 
        ROW_NUMBER() OVER(
            PARTITION BY 
                Company, Industry, Country, City, 
                Employees_Laid_Off, Percentage_Laid_Off, 
                Stage, Converted_Layoff_Date
            ORDER BY Company
        ) AS RowNum
    FROM Layoff_staging
)
DELETE FROM Duplicates
WHERE RowNum > 1;

-- ==========================================
-- 9. FINAL VALIDATION
-- ==========================================
SELECT COUNT(*) AS Total_Rows
FROM Layoff_staging;

SELECT TOP 10 *
FROM Layoff_staging;