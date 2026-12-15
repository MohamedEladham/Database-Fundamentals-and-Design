
-- Create Products table.
CREATE TABLE Products
(
    ProductID INT,
    ProductName VARCHAR(50),
    Category VARCHAR(50),
    Price DECIMAL(10,2)
);
GO

-- Insert products.
INSERT INTO Products
VALUES
(1, 'Laptop', 'Electronics', 25000),
(2, 'Mouse', 'Accessories', 500),
(3, 'Desk', 'Furniture', 3500),
(4, 'Keyboard', 'Accessories', 1200);
GO

-- Display all products.
SELECT * FROM Products;
GO

-- Display product names and prices.
SELECT ProductName, Price
FROM Products;
GO
