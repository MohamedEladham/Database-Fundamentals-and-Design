
-- Switch to CompanyDB database.
USE CompanyDB;
GO

-- Update employee salary.
UPDATE Employees
SET Salary = 6000
WHERE EmployeeID = 1;
GO

UPDATE Employees
SET Salary *=  1.10
WHERE Salary < 1000;
GO

-- Display Employees data.
SELECT * FROM Employees;
GO
