
-- Switch to CompanyDB database.
USE CompanyDB;
GO

-- Delete EmployeeEmail column from Staff table.
ALTER TABLE Staff
DROP COLUMN EmployeeEmail;
GO
