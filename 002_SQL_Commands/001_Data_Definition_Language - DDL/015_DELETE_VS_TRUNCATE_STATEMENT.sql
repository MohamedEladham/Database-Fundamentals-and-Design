
-- Create Products table.
CREATE TABLE Products
(
    ProductID INT IDENTITY(1,1),
    ProductName VARCHAR(50),
    Price DECIMAL(10,2)
);
GO

-- Insert products.
INSERT INTO Products
VALUES
('Laptop', 25000),
('Mouse', 500),
('Keyboard', 1200);
GO

-- Delete one product.
DELETE FROM Products
WHERE ProductID = 2;
GO

-- Display products.
SELECT * FROM Products;
GO

-- Delete all products using TRUNCATE.
TRUNCATE TABLE Products;
GO

-- Display products.
SELECT * FROM Products;
GO
