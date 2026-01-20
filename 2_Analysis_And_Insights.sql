-- Main Requirement with CTE
WITH DeptStats AS (
    SELECT 
        d.Name AS DepartmentName,
        AVG(e.Salary) AS AverageSalary,
        COUNT(*) AS NumberOfEmployees
    FROM Employees e
    JOIN Departments d ON e.DepartmentID = d.DepartmentID
    GROUP BY d.Name
)
SELECT * 
FROM DeptStats
WHERE AverageSalary > (SELECT AVG(Salary) FROM Employees);

-- Salary Bands
SELECT 
    e.Name,
    d.Name AS DepartmentName,
    e.Salary,
    CASE 
        WHEN e.Salary < 60000 THEN 'Low'
        WHEN e.Salary BETWEEN 60000 AND 90000 THEN 'Medium'
        ELSE 'High'
    END AS SalaryBand
FROM Employees e
JOIN Departments d ON e.DepartmentID = d.DepartmentID;

-- Rank Departments
SELECT 
    d.Name AS DepartmentName,
    AVG(e.Salary) AS AverageSalary,
    RANK() OVER (ORDER BY AVG(e.Salary) DESC) AS SalaryRank
FROM Employees e
JOIN Departments d ON e.DepartmentID = d.DepartmentID
GROUP BY d.Name;
