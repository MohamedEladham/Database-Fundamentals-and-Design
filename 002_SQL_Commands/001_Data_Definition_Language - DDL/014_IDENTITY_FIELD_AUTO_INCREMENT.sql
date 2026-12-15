
-- Create Customers table.
CREATE TABLE Customers
(
    CustomerID INT IDENTITY(1,1),
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);
GO

-- Insert customers.
INSERT INTO Customers
VALUES
('Ahmed', 'Cairo'),
('Mona', 'Alexandria'),
('Omar', 'Mansoura');
GO

-- Display customers.
SELECT * FROM Customers;
GO
