
USE HR_Database;
GO

-----------------------------------------------------
-- Create Views
-----------------------------------------------------

-- Without using View
-- SELECT * FROM Employees WHERE ExitDate IS NULL;


-- Create a View for Active Employees
CREATE OR ALTER VIEW ActiveEmployees AS
SELECT *
FROM Employees
WHERE ExitDate IS NULL;
GO


-- Create a View for Resigned Employees
CREATE OR ALTER VIEW ResignedEmployees AS
SELECT *
FROM Employees
WHERE ExitDate IS NOT NULL;
GO


-- Select employees from ActiveEmployees View
SELECT
    ID,
    FirstName + ' ' + LastName AS FullName,
    MonthlySalary
FROM ActiveEmployees;


-----------------------------------------------------
-- Question 1 - IT Employees
-----------------------------------------------------

-- Create a View for employees who work in IT department
CREATE OR ALTER VIEW IT_Employees AS
SELECT
    Employees.FirstName,
    Employees.LastName,
    Departments.Name AS DeptName
FROM Employees
INNER JOIN Departments
    ON Employees.DepartmentID = Departments.ID
WHERE Departments.Name = 'IT';
GO


-----------------------------------------------------
-- Question 2 - Employees with Country
-----------------------------------------------------

-- Create a View that shows employees with their country names
CREATE OR ALTER VIEW Employee_Countries AS
SELECT
    e.FirstName,
    e.LastName,
    c.Name AS CountryName
FROM Employees e
INNER JOIN Countries c
    ON e.CountryID = c.ID;
GO


-----------------------------------------------------
-- Question 3 - High Salary Employees
-----------------------------------------------------

-- Create a View for employees whose monthly salary is greater than 2700
CREATE OR ALTER VIEW HighSalaryEmployees AS
SELECT
    Employees.FirstName,
    Employees.LastName,
    Employees.MonthlySalary,
    Departments.Name AS DeptName
FROM Employees
INNER JOIN Departments
    ON Employees.DepartmentID = Departments.ID
WHERE Employees.MonthlySalary > 2700;
GO


-----------------------------------------------------
-- Question 4 - Recent Hires
-----------------------------------------------------

-- Create a View for employees hired after January 1, 2022
CREATE OR ALTER VIEW RecentHires AS
SELECT
    Employees.FirstName,
    Employees.LastName,
    Employees.HireDate,
    Departments.Name AS DeptName
FROM Employees
INNER JOIN Departments
    ON Employees.DepartmentID = Departments.ID
WHERE Employees.HireDate > '2022-01-01';
GO


-----------------------------------------------------
-- Question 5 - Employee Salary with Bonus
-----------------------------------------------------

-- Create a View that calculates employee salary with bonus
CREATE OR ALTER VIEW EmployeeSalaryWithBonus AS
SELECT
    Employees.FirstName,
    Employees.LastName,
    Employees.MonthlySalary,
    Employees.BonusPerc,
    TotalSalary = MonthlySalary + (MonthlySalary * BonusPerc / 100)
FROM Employees;
GO


-----------------------------------------------------
-- Select Data From Views
-----------------------------------------------------

-- Display active employees
SELECT * FROM ActiveEmployees;


-- Display resigned employees
SELECT * FROM ResignedEmployees;


-- Display IT employees
SELECT * FROM IT_Employees;


-- Display employees with their countries
SELECT * FROM Employee_Countries;


-- Display high salary employees
SELECT * FROM HighSalaryEmployees;


-- Display recent hires
SELECT * FROM RecentHires;


-- Display employee salaries with bonus
SELECT * FROM EmployeeSalaryWithBonus;
