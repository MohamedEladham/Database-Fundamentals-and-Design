
-- Switch to CompanyDB database.
USE CompanyDB;
GO

-- Add Email column to Employees table.
ALTER TABLE Employees
ADD Email VARCHAR(100);
GO
