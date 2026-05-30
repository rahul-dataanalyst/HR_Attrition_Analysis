
/* =====================================================
   HR DATA CLEANING PROJECT (IBM HR DATASET)
   Purpose:
   • Perform initial data validation
   • Detect missing values
   • Identify duplicate records
   • Validate categorical variables
   • Remove irrelevant/constant columns
   • Apply business logic checks
   =====================================================
*/

-- =====================================================
-- STEP 1: SELECT DATABASE
-- • Ensures queries run on the correct database
-- =====================================================
USE IBM;

-- =====================================================
-- STEP 2: INITIAL DATA EXPLORATION
-- • View complete dataset
-- • Understand columns and structure
-- =====================================================
SELECT * FROM employees;

-- =====================================================
-- STEP 3: CHECK FOR MISSING VALUES (AGE)
-- • Identify records where Age is NULL
-- • Important because missing demographic values
--   may affect analysis
-- =====================================================
-- CHECK AGE IS NULL OR NOT
SELECT * FROM employees 
WHERE Age IS NULL;

-- =====================================================
-- STEP 4: CHECK FOR DUPLICATE RECORDS
-- • EmployeeNumber should uniquely identify employees
-- • Duplicate rows can lead to incorrect insights
-- =====================================================
-- CHECK DUPLICATE VALUES
SELECT EmployeeNumber,COUNT(*) FROM employees
GROUP BY EmployeeNumber
HAVING COUNT(*)>1;

-- =====================================================
-- STEP 5: VALIDATE CATEGORICAL VARIABLES
-- • Ensure categorical columns contain expected values
-- • Detect data inconsistencies
-- =====================================================
-- CHECK DISTINCT VALUES IN COLUMNS
SELECT DISTINCT Attrition FROM employees;
SELECT DISTINCT Gender FROM employees;

-- =====================================================
-- STEP 6: COUNT MISSING VALUES IN IMPORTANT COLUMNS
-- • Provides a quick summary of missing values
-- • Helps decide cleaning strategies later
-- =====================================================
-- CHECK MISSING VALUES
SELECT 
SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS MissingAge,
SUM(CASE WHEN MonthlyIncome IS NULL THEN 1 ELSE 0 END) AS MissingIncome,
SUM(CASE WHEN Department IS NULL THEN 1 ELSE 0 END) AS MissingDept
FROM employees;

-- =====================================================
-- STEP 7: IDENTIFY CONSTANT COLUMNS
-- • Columns with only one value add no analytical value
-- • These can be removed to simplify the dataset
-- =====================================================
-- CONSTANT COLUMNS CHECK AND DROP
SELECT DISTINCT Over18 FROM employees;
SELECT DISTINCT StandardHours FROM employees;
SELECT DISTINCT EmployeeCount FROM employees;

-- =====================================================
-- STEP 8: REMOVE IRRELEVANT / CONSTANT COLUMNS
-- • These columns contain the same value across dataset
-- • Removing them improves dataset efficiency
-- =====================================================
ALTER TABLE employee
DROP COLUMN Over18;

ALTER TABLE employee
DROP COLUMN StandardHours;

ALTER TABLE employee
DROP COLUMN EmployeeCount;

-- =====================================================
-- STEP 9: BUSINESS LOGIC VALIDATION
-- • Validate logical consistency between columns
-- =====================================================
-- BUSINESS LOGIC VALIDATION ->
-- Case 1: Years in current role should not exceed total working years
SELECT COUNT(*) FROM employees
WHERE YearsInCurrentRole > TotalWorkingYears;

-- Case 2: Years in current role should not exceed years at company
SELECT COUNT(*) FROM employees
WHERE YearsInCurrentRole > YearsAtCompany;

-- =====================================================
-- DATA CLEANING SUMMARY
-- • Checked dataset structure
-- • Verified missing values
-- • Identified duplicate employee records
-- • Validated categorical columns
-- • Detected constant columns
-- • Applied business rule validation
-- =====================================================
