------------------------------------------------------------
-- 02_enable_cdc_db9_table1.sql
-- Enables CDC on database db9 and table dbo.table1
------------------------------------------------------------

USE master;
GO

-- Check current CDC status for all databases
SELECT name, is_cdc_enabled
FROM sys.databases
ORDER BY name;
GO

-- Enable CDC on db9 (run once)
IF NOT EXISTS (
    SELECT 1 FROM sys.databases
    WHERE name = 'db9' AND is_cdc_enabled = 1
)
BEGIN
    ALTER DATABASE db9
    SET ENABLE_BROKER WITH ROLLBACK IMMEDIATE;

    USE db9;
    EXEC sys.sp_cdc_enable_db;
END;
GO

USE db9;
GO

-- Check tables tracked by CDC
SELECT name, is_tracked_by_cdc
FROM sys.tables;
GO

-- Enable CDC on dbo.table1 (run once)
IF NOT EXISTS (
    SELECT 1
    FROM sys.tables t
    JOIN sys.schemas s ON t.schema_id = s.schema_id
    WHERE t.name = 'table1'
      AND s.name = 'dbo'
      AND t.is_tracked_by_cdc = 1
)
BEGIN
    EXEC sys.sp_cdc_enable_table
        @source_schema        = 'dbo',
        @source_name          = 'table1',
        @role_name            = NULL,
        @supports_net_changes = 1;
END;
GO

-- Check change table
SELECT *
FROM cdc.change_tables;
GO
