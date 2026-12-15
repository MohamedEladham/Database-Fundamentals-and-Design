
-- Switch to CompanyDB database.
USE CompanyDB;
GO

-- Rename Email column to EmployeeEmail.
EXEC sp_rename 'Employees.Email', 'EmployeeEmail', 'COLUMN';
GO
