-- Run View
SELECT * FROM vw_HighSalaryDepartments;

-- Execute Stored Procedure
EXEC sp_GetHighPayingDepartments;

-- Optional: View Salary Bands
SELECT 
    Name, DepartmentID, Salary,
    CASE 
        WHEN Salary < 60000 THEN 'Low'
        WHEN Salary BETWEEN 60000 AND 90000 THEN 'Medium'
        ELSE 'High'
    END AS SalaryBand
FROM Employees;

-- Optional: Rank Departments
SELECT 
    d.Name AS Department,
    RANK() OVER (ORDER BY AVG(e.Salary) DESC) AS RankBySalary
FROM Employees e
JOIN Departments d ON e.DepartmentID = d.DepartmentID
GROUP BY d.Name;
