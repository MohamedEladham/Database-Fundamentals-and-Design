
-- Create Courses table.
CREATE TABLE Courses
(
    CourseID INT,
    CourseName VARCHAR(50),
    Category VARCHAR(50),
    Price DECIMAL(10,2)
);
GO

-- Insert courses.
INSERT INTO Courses
VALUES
(1, 'C++ Basics', 'Programming', 500),
(2, 'SQL Server', 'Database', 700),
(3, 'C# Fundamentals', 'Programming', 800),
(4, 'Database Design', 'Database', 600),
(5, 'HTML Basics', 'Web Development', 300);
GO

-- Select courses with price greater than 500.
SELECT *
FROM Courses
WHERE Price > 500;
GO

-- Select programming courses with price greater than 500.
SELECT *
FROM Courses
WHERE Category = 'Programming' AND Price > 500;
GO

-- Select programming or database courses.
SELECT *
FROM Courses
WHERE Category = 'Programming' OR Category = 'Database';
GO

-- Select courses that are not in Programming category.
SELECT *
FROM Courses
WHERE NOT Category = 'Programming';
GO
