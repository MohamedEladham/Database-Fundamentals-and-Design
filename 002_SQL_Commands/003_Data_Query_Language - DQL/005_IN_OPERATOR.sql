
-- Select employees from specific departments.
SELECT * FROM Employees
WHERE DepartmentID = 1 OR DepartmentID = 2 OR DepartmentID = 5;


-- Use IN instead of repeating OR.
SELECT * FROM Employees
WHERE DepartmentID IN (1, 2, 5);


-- Select employees with specific first names.
SELECT * FROM Employees
WHERE FirstName IN ('Kai', 'Harper', 'Leah');


-- Select departments that have employees with salary <= 210.
SELECT Departments.Name
FROM Departments
WHERE ID IN
(
    SELECT DepartmentID
    FROM Employees
    WHERE MonthlySalary <= 210
);


-- Select departments that do not have employees with salary <= 210.
SELECT Departments.Name
FROM Departments
WHERE ID NOT IN
(
    SELECT DepartmentID
    FROM Employees
    WHERE MonthlySalary <= 210
);
