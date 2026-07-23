CREATE DATABASE HR_Analytics;

CREATE TABLE HR_Analytics (
Age INT,
Attrition VARCHAR(10),
BusinessTravel VARCHAR(50),
DailyRate INT,
Department VARCHAR(100),
DistanceFromHome INT,
Education INT,
EducationField VARCHAR(100),
EmployeeCount INT,
EmployeeNumber INT PRIMARY KEY,
EnvironmentSatisfaction INT,
Gender VARCHAR(20),
HourlyRate INT,
JobInvolvement INT,
JobLevel INT,
JobRole VARCHAR(100),
JobSatisfaction INT,
MaritalStatus VARCHAR(20),
MonthlyIncome INT,
MonthlyRate INT,
NumCompaniesWorked INT,
Over18 VARCHAR(5),
OverTime VARCHAR(10),
PercentSalaryHike INT,
PerformanceRating INT,
RelationshipSatisfaction INT,
StandardHours INT,
StockOptionLevel INT,
TotalWorkingYears INT,
TrainingTimesLastYear INT,
WorkLifeBalance INT,
YearsAtCompany INT,
YearsInCurrentRole INT,
YearsSinceLastPromotion INT,
YearsWithCurrManager INT
);

SELECT *
FROM HR_Analytics
LIMIT 10;


SELECT COUNT(*)
FROM HR_Analytics;


SELECT
ROUND(
SUM(CASE WHEN Attrition='Yes' THEN 1 ELSE 0 END)
*100.0/COUNT(*),2)
AS AttritionRate
FROM HR_Analytics;


SELECT
ROUND(AVG(MonthlyIncome),2)
FROM HR_Analytics;


SELECT COUNT(*)
FROM HR_Analytics
WHERE Attrition='Yes';


SELECT
Department,
COUNT(*) Employees
FROM HR_Analytics
GROUP BY Department
ORDER BY Employees DESC;



SELECT
Department,
COUNT(*) Attrition
FROM HR_Analytics
WHERE Attrition='Yes'
GROUP BY Department;


SELECT
Department,
ROUND(AVG(MonthlyIncome),2)
FROM HR_Analytics
GROUP BY Department;



SELECT
JobRole,
AVG(MonthlyIncome)
FROM HR_Analytics
GROUP BY JobRole
ORDER BY AVG(MonthlyIncome) DESC;

SELECT
Gender,
COUNT(*)
FROM HR_Analytics
GROUP BY Gender;

SELECT
MaritalStatus,
COUNT(*)
FROM HR_Analytics
GROUP BY MaritalStatus;


SELECT
Education,
COUNT(*)
FROM HR_Analytics
GROUP BY Education;

SELECT
EducationField,
COUNT(*)
FROM HR_Analytics
GROUP BY EducationField;



SELECT
OverTime,
COUNT(*)
FROM HR_Analytics
GROUP BY OverTime;



SELECT
OverTime,
Attrition,
COUNT(*)
FROM HR_Analytics
GROUP BY
OverTime,
Attrition;


SELECT
AVG(TotalWorkingYears)
FROM HR_Analytics;


SELECT
AVG(YearsAtCompany)
FROM HR_Analytics;


SELECT
JobSatisfaction,
COUNT(*)
FROM HR_Analytics
GROUP BY JobSatisfaction;


SELECT
AVG(YearsSinceLastPromotion)
FROM HR_Analytics;

SELECT
WorkLifeBalance,
COUNT(*)
FROM HR_Analytics
GROUP BY WorkLifeBalance;

SELECT
EmployeeNumber,
JobRole,
MonthlyIncome
FROM HR_Analytics
ORDER BY MonthlyIncome DESC
LIMIT 10;