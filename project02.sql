CREATE DATABASE Project02;
use Project02
select * from [Empeloves];

-------- 01. Total Employees --------
SELECT COUNT(*) AS TotalEmployees 
FROM Empeloves;

------------ 02.Department-wise employees ---------   
SELECT 
    EmpDepartment,
    COUNT(*) AS EmployeeCount
FROM Empeloves
GROUP BY EmpDepartment
ORDER BY EmployeeCount DESC;
--------------- 03.Overtime by Department ---------- 
SELECT
    EmpDepartment,
    OverTime,
    COUNT(*) AS Employees
FROM Empeloves
GROUP BY EmpDepartment, OverTime
ORDER BY EmpDepartment;

------------ 04.Performance Rating by Department -----------
SELECT
    EmpDepartment,
    PerformanceRating,
    COUNT(*) AS Employees
FROM Empeloves
GROUP BY EmpDepartment, PerformanceRating
ORDER BY EmpDepartment, PerformanceRating;

---------------- 05.Department with Highest Average Performance------
SELECT
    EmpDepartment,
    AVG(PerformanceRating) AS AvgPerformance
FROM Empeloves
GROUP BY EmpDepartment
ORDER BY AvgPerformance DESC;

------------------ 06.Job Role and Average Experience ---------
 SELECT
    EmpJobRole,
    AVG(TotalWorkExperienceInYears) AS AvgExperience
FROM Empeloves
GROUP BY EmpJobRole
ORDER BY AvgExperience DESC;

   ---------------  07.Salary hike analysis ------------ 
   SELECT
    EmpLastSalaryHikePercent,
    COUNT(*) AS Employees,
    AVG(PerformanceRating) AS AvgPerformance
FROM Empeloves
GROUP BY EmpLastSalaryHikePercent
ORDER BY EmpLastSalaryHikePercent;

