------------------------------------------------------------
-- 03_create_db9DW_and_dw_table1.sql
-- Creates DW database db9DW and table1 structure
-- used as target for initial / incremental load
------------------------------------------------------------

IF DB_ID('db9DW') IS NULL
BEGIN
    CREATE DATABASE db9DW;
END;
GO

USE db9;
GO

-- Create empty clone of table1 in DW
IF OBJECT_ID('db9DW.dbo.table1', 'U') IS NOT NULL
BEGIN
    DROP TABLE db9DW.dbo.table1;
END;
GO

SELECT TOP (0)
       Id,
       FirstName,
       LastName,
       Salary
INTO db9DW.dbo.table1
FROM dbo.table1;
GO

USE db9DW;
GO

-- Optional: check structure
SELECT *
FROM sys.columns
WHERE object_id = OBJECT_ID('dbo.table1');
GO
