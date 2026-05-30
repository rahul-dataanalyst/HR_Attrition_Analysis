-- ======================================================
-- HR ATTRITION ANALYSIS PROJECT (EDA + FEATURE ENGINEERING)
-- ======================================================

-- DATABASE SELECTION
USE IBM;

-- VIEW RAW DATA
SELECT * FROM employees;


-- ======================================================
-- FEATURE ENGINEERING
-- Creating meaningful categorical columns for analysis
-- ======================================================

-- ------------------------------------------------------
-- 1️⃣ AGE GROUP CREATION
-- Business Purpose:
-- • Segment employees based on age
-- • Helps analyze attrition trend by life stage
-- ------------------------------------------------------

ALTER TABLE employees
ADD COLUMN AgeGroup VARCHAR(20);

SET SQL_SAFE_UPDATES = 0;

UPDATE employees 
SET AgeGroup = CASE	
                    WHEN Age < 30 THEN "Young"
                    WHEN Age BETWEEN 30 AND 40 THEN "Mid"
                    ELSE "Senior"
               END;

SET SQL_SAFE_UPDATES = 1;

-- Age Group Distribution
SELECT AgeGroup, COUNT(*) 
FROM employees
GROUP BY AgeGroup;


-- ------------------------------------------------------
-- 2️⃣ MONTHLY INCOME GROUP CREATION
-- Business Purpose:
-- • Categorize employees based on salary level
-- • Helps understand if low salary drives attrition
-- ------------------------------------------------------

ALTER TABLE employees
ADD COLUMN IncomeGroup VARCHAR(30);

SET SQL_SAFE_UPDATES = 0;

UPDATE employees
SET IncomeGroup = CASE
                      WHEN MonthlyIncome < 6330 THEN "Low"
                      WHEN MonthlyIncome BETWEEN 6330 AND 13669 THEN "Medium"
                      ELSE "High"
                  END;

-- Income Group Distribution
SELECT IncomeGroup, COUNT(*) 
FROM employees
GROUP BY IncomeGroup;


-- ------------------------------------------------------
-- 3️⃣ TENURE GROUP CREATION (YEARS AT COMPANY)
-- Business Purpose:
-- • Understand attrition across experience levels
-- • Identify whether freshers leave more
-- ------------------------------------------------------

ALTER TABLE employees
ADD COLUMN Tenure VARCHAR(20);

UPDATE employees
SET Tenure = CASE
                 WHEN YearsAtCompany < 3 THEN "Fresher"
                 WHEN YearsAtCompany BETWEEN 3 AND 7 THEN "Experienced"
                 ELSE "Veteran"
             END;

-- Tenure Distribution
SELECT Tenure, COUNT(*) 
FROM employees
GROUP BY Tenure;

SET SQL_SAFE_UPDATES = 1;


-- ======================================================
-- EXPLORATORY DATA ANALYSIS (EDA)
-- Finding attrition insights
-- ======================================================

-- ------------------------------------------------------
-- 4️⃣ OVERALL ATTRITION RATE
-- KPI:
-- • Percentage of employees who left the company
-- ------------------------------------------------------

SELECT
ROUND(
        100.0 *
        (SELECT COUNT(*) FROM employees WHERE Attrition = "Yes")
        / COUNT(*),
        2
     ) AS AttritionRate
FROM employees;


-- ------------------------------------------------------
-- 5️⃣ ATTRITION BY DEPARTMENT
-- Insight:
-- • Identify department with highest employee exits
-- ------------------------------------------------------

SELECT Department,
ROUND(
        100.0 *
        SUM(CASE WHEN Attrition = "Yes" THEN 1 ELSE 0 END)
        / COUNT(*),
        2
     ) AS DeptAttrition
FROM employees
GROUP BY Department
ORDER BY DeptAttrition DESC;


-- ------------------------------------------------------
-- 6️⃣ ATTRITION BY AGE GROUP
-- Insight:
-- • Which age segment is leaving most
-- ------------------------------------------------------

SELECT AgeGroup,
SUM(CASE WHEN Attrition = "Yes" THEN 1 ELSE 0 END) AS AgeAttrition
FROM employees
GROUP BY AgeGroup
ORDER BY AgeAttrition DESC;


-- ------------------------------------------------------
-- 7️⃣ ATTRITION BY OVERTIME
-- Insight:
-- • Check if overtime workload impacts attrition
-- ------------------------------------------------------

SELECT OverTime,
ROUND(
        100.0 *
        SUM(CASE WHEN Attrition = "Yes" THEN 1 ELSE 0 END)
        / COUNT(*),
        2
     ) AS AttritionRate
FROM employees
GROUP BY OverTime;


-- ------------------------------------------------------
-- 8️⃣ ATTRITION BY INCOME GROUP
-- Insight:
-- • Salary impact on employee retention
-- ------------------------------------------------------

SELECT IncomeGroup,
ROUND(
        100.0 *
        SUM(CASE WHEN Attrition = "Yes" THEN 1 ELSE 0 END)
        / COUNT(*),
        2
     ) AS AttritionRate
FROM employees
GROUP BY IncomeGroup;

