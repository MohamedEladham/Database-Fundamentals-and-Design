
-- Switch to CompanyDB database.
USE CompanyDB;
GO

-- Create Employees table.
CREATE TABLE Employees
(
    EmployeeID INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Salary DECIMAL(10,2)
);
GO

-- Insert data into Employees table.
INSERT INTO Employees
VALUES (1, 'Ahmed', 'Ali', 5000);
GO

-- Display Employees data.
SELECT * FROM Employees;
GO
