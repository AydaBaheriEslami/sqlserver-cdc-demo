# sqlserver-cdc-demo
CDC initial + incremental load with SSIS and SQL Server
# SQL Server CDC + SSIS Incremental Load Demo

Small demo project showing how to use **Change Data Capture (CDC)** in SQL Server
to implement **initial** and **incremental** loads from an OLTP table into a DW table
using SSIS.

## Stack

- SQL Server (CDC enabled on `db9`)
- SSIS (CDC Control Task, CDC Source, CDC Splitter, OLE DB Command)
- T-SQL (setup scripts for OLTP, DW, and CDC)

## Packages

- `initial.dtsx`  
  Full initial load from `db9.dbo.table1` to `db9DW.dbo.table1` using
  CDC Control tasks to mark the initial load start/end.

- `incremental.dtsx`  
  CDC Source + CDC Splitter to read net changes from CDC and apply
  `INSERT`, `UPDATE`, and `DELETE` operations to the DW table.

## SQL Scripts

Located in the `SQL` folder:

- `01_create_db9_and_table1.sql`
- `02_enable_cdc_db9_table1.sql`
- `03_create_db9DW_and_dw_table1.sql`
- `04_check_cdc_changes.sql`
