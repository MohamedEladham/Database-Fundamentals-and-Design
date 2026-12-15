
-- Create Departments table.
CREATE TABLE Departments
(
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50)
);
GO

-- Create Employees table.
CREATE TABLE Employees
(
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    DepartmentID INT,

    FOREIGN KEY (DepartmentID)
    REFERENCES Departments(DepartmentID)
);
GO

-- Insert departments.
INSERT INTO Departments
VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Sales');
GO

-- Insert employees.
INSERT INTO Employees
VALUES
(1, 'Ahmed', 1),
(2, 'Mona', 2),
(3, 'Omar', 1);
GO

-- Display employees.
SELECT * FROM Employees;
GO
