
-- Switch to CompanyDB database.
USE CompanyDB;
GO

-- Rename Employees table to Staff.
EXEC sp_rename 'Employees', 'Staff';
GO
