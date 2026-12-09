/*
=====================================================
Create Database and Schemas 
=====================================================
Script Purpose:
    This script creates a new database named 'DataWarehouse' after checking if it already exits.
    If the Database exits, it is dropped and recreated. Addiionally, the script sets up three schemas 
    within the database: 'Bronze', 'Silver' and 'Gold'

WARNING: 
      Running this script will drop thr entire 'DataWarehouse' datbase if it exits.
      All data in the Database will be permanently deleted. Proceed with caution and 
      ensure you have proper backups before running the scripts
*/

Use master;
GO 

-- DROP AND RECREATE THE 'DataWarehouse' database
If exists (select 1 from sys.databases where name = 'DataWarehouse')
BEGIN
  ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
  DROP DATABASE DataWarehouse;
END;
GO

--CREATE THE 'DataWarehouse' database
create database DataWarehouse;

use DataWarehouse;

create schema Bronze;
GO
create schema Silver;
GO
create schema Gold;
GO
