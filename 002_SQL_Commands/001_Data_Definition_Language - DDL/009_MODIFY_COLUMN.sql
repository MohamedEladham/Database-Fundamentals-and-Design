
-- Switch to CompanyDB database.
USE CompanyDB;
GO

-- Modify EmployeeEmail column.
ALTER TABLE Staff
ALTER COLUMN EmployeeEmail VARCHAR(150);
GO
