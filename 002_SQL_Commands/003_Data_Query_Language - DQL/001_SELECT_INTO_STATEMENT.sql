
-- Create Employees table.
CREATE TABLE Employees
(
    EmployeeID INT,
    EmployeeName VARCHAR(50),
    Department VARCHAR(50),
    Salary DECIMAL(10,2)
);
GO

-- Insert employees.
INSERT INTO Employees
VALUES
(1, 'Ahmed', 'IT', 8000),
(2, 'Mona', 'HR', 6000),
(3, 'Omar', 'Sales', 7000);
GO

-- Copy employees data into a new table.
SELECT *
INTO EmployeesBackup
FROM Employees;
GO

-- Display copied data.
SELECT * FROM EmployeesBackup;
GO
