
-- Create Orders table.
CREATE TABLE Orders
(
    OrderID INT,
    CustomerName VARCHAR(50),
    OrderDate DATE,
    TotalAmount DECIMAL(10,2)
);
GO

-- Insert orders.
INSERT INTO Orders
VALUES
(1, 'Ahmed', '2026-12-01', 1500),
(2, 'Mona', '2026-12-02', 2500),
(3, 'Omar', '2026-12-03', 800);
GO

-- Delete order.
DELETE FROM Orders
WHERE OrderID = 2;
GO

-- Display orders.
SELECT * FROM Orders;
GO
