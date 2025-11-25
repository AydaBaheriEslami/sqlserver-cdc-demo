------------------------------------------------------------
-- 01_create_db9_and_table1.sql
-- Creates OLTP database db9 and base table1
------------------------------------------------------------

IF DB_ID('db9') IS NULL
BEGIN
    CREATE DATABASE db9;
END;
GO

USE db9;
GO

IF OBJECT_ID('dbo.table1', 'U') IS NOT NULL
BEGIN
    DROP TABLE dbo.table1;
END;
GO

CREATE TABLE dbo.table1
(
    Id        INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName  VARCHAR(70),
    Salary    MONEY
);
GO
