-- Stored Procedure: Get High Paying Departments
CREATE PROCEDURE sp_GetHighPayingDepartments
AS
BEGIN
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
END;
GO

-- View: vw_HighSalaryDepartments
CREATE VIEW vw_HighSalaryDepartments AS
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
