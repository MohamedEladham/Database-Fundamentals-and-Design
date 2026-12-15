
-- Create Books table.
CREATE TABLE Books
(
    BookID INT,
    BookName VARCHAR(50),
    Publisher VARCHAR(50)
);
GO

-- Insert books.
INSERT INTO Books
VALUES
(1, 'SQL Basics', 'Tech Books'),
(2, 'C# Fundamentals', 'Code Press'),
(3, 'Database Design', 'Tech Books'),
(4, 'OOP Concepts', 'Code Press'),
(5, 'Algorithms', 'Knowledge House');
GO

-- Display all publishers.
SELECT Publisher
FROM Books;
GO

-- Display unique publishers.
SELECT DISTINCT Publisher
FROM Books;
GO
