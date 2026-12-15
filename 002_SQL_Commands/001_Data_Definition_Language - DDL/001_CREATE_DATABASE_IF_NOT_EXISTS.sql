
-- Check if the database does not exist.
IF DB_ID('CompanyDB') IS NULL
BEGIN
    -- Create a new database.
    CREATE DATABASE CompanyDB;

    PRINT 'Database created successfully.';
END
ELSE
BEGIN
    PRINT 'Database already exists.';
END
