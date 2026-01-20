
-- 1. CUBE: Department-wise Salary Aggregation
SELECT DepartmentID, AVG(Salary) AS AvgSalary
FROM Employee
GROUP BY CUBE (DepartmentID);

-- 2. Indexed View
CREATE VIEW vw_DepartmentSalarySummary
WITH SCHEMABINDING
AS
SELECT DepartmentID, COUNT_BIG(*) AS EmpCount, AVG(Salary) AS AvgSalary
FROM dbo.Employee
GROUP BY DepartmentID;

CREATE UNIQUE CLUSTERED INDEX idx_DepartmentSalarySummary
ON vw_DepartmentSalarySummary(DepartmentID);

-- 3. Recursive CTE: Manager Hierarchy 
WITH EmployeeCTE AS (
    SELECT EmployeeID, Name, ManagerID, 0 AS Level
    FROM Employee
    WHERE ManagerID IS NULL
    UNION ALL
    SELECT e.EmployeeID, e.Name, e.ManagerID, c.Level + 1
    FROM Employee e
INNER JOIN EmployeeCTE c ON e.ManagerID = c.EmployeeID
)
SELECT * FROM EmployeeCTE;

-- 4. Dynamic SQL: Salary Filter by Department
DECLARE @DeptID INT = 2;
DECLARE @sql NVARCHAR(MAX) = 'SELECT * FROM Employee WHERE DepartmentID = ' + CAST(@DeptID AS NVARCHAR);
EXEC sp_executesql @sql;

-- 5. ROLLUP: Salary Summary
SELECT DepartmentID, AVG(Salary) AS AvgSalary
FROM Employee
GROUP BY ROLLUP (DepartmentID);
