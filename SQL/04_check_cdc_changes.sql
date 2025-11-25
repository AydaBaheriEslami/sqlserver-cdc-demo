------------------------------------------------------------
-- 04_check_cdc_changes.sql
-- Simple helper script to inspect CDC change table
------------------------------------------------------------

USE db9;
GO

-- See raw changes captured by CDC for dbo.table1
SELECT *
FROM cdc.dbo_table1_CT
ORDER BY __$start_lsn, __$seqval;
GO

-- Decode operation codes
-- 1 = delete (before image)
-- 2 = insert (after image)
-- 3 = update (before)
-- 4 = update (after)
