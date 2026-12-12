
/*
===============================================================================
Script:          Bronze Layer - Table Creation
Description:     This script creates the Bronze Layer tables for the Data
                 Warehouse project.

Layer:           Bronze
Database:        Data Warehouse
Author:          Soham Gajare
Purpose:         Create raw tables to store CRM and ERP source data.

Tables Created:
                 CRM:
                 - bronze.crm_cust_info
                 - bronze.crm_prd_info
                 - bronze.crm_sales_details

                 ERP:
                 - bronze.erp_loc_a101
                 - bronze.erp_cust_az12
                 - bronze.erp_px_cat_g1v2

Notes:
                 Existing tables are dropped and recreated.
                 This script is intended for development purposes.
===============================================================================
*/


-- =============================================================================
-- Create Bronze Schema
-- =============================================================================

IF NOT EXISTS (
    SELECT 1
    FROM sys.schemas
    WHERE name = 'bronze'
)
BEGIN
    EXEC('CREATE SCHEMA bronze');
END;
GO


-- =============================================================================
-- CRM TABLES
-- =============================================================================


-- -----------------------------------------------------------------------------
-- Table: bronze.crm_cust_info
-- Description: Stores raw customer information from the CRM source system.
-- -----------------------------------------------------------------------------

IF OBJECT_ID('bronze.crm_cust_info', 'U') IS NOT NULL
    DROP TABLE bronze.crm_cust_info;
GO

CREATE TABLE bronze.crm_cust_info (
    cst_id              INT,
    cst_key             NVARCHAR(50),
    cst_firstname       NVARCHAR(50),
    cst_lastname        NVARCHAR(50),
    cst_marita_status   NVARCHAR(50),
    cst_gender          NVARCHAR(50),
    cst_create_date     DATE
);
GO


-- -----------------------------------------------------------------------------
-- Table: bronze.crm_prd_info
-- Description: Stores raw product information from the CRM source system.
-- -----------------------------------------------------------------------------

IF OBJECT_ID('bronze.crm_prd_info', 'U') IS NOT NULL
    DROP TABLE bronze.crm_prd_info;
GO

CREATE TABLE bronze.crm_prd_info (
    prd_id              INT,
    prd_key             NVARCHAR(50),
    prd_name            NVARCHAR(50),
    prd_cost            INT,
    prd_line            NVARCHAR(50),
    prd_startdate       DATETIME,
    prd_lastdate        DATETIME
);
GO


-- -----------------------------------------------------------------------------
-- Table: bronze.crm_sales_details
-- Description: Stores raw sales transaction details from the CRM source system.
-- -----------------------------------------------------------------------------

IF OBJECT_ID('bronze.crm_sales_details', 'U') IS NOT NULL
    DROP TABLE bronze.crm_sales_details;
GO

CREATE TABLE bronze.crm_sales_details (
    sls_ord_num         NVARCHAR(50),
    sls_prd_key         NVARCHAR(50),
    sls_cust_id         INT,
    sls_order_date      INT,
    sls_ship_date       INT,
    sls_due_date        INT,
    sls_sales           INT,
    sls_quantity        INT,
    sls_price           INT
);
GO


-- =============================================================================
-- ERP TABLES
-- =============================================================================


-- -----------------------------------------------------------------------------
-- Table: bronze.erp_loc_a101
-- Description: Stores raw customer location data from the ERP source system.
-- -----------------------------------------------------------------------------

IF OBJECT_ID('bronze.erp_loc_a101', 'U') IS NOT NULL
    DROP TABLE bronze.erp_loc_a101;
GO

CREATE TABLE bronze.erp_loc_a101 (
    cid                 NVARCHAR(50),
    country             NVARCHAR(50)
);
GO


-- -----------------------------------------------------------------------------
-- Table: bronze.erp_cust_az12
-- Description: Stores raw customer demographic data from the ERP source system.
-- -----------------------------------------------------------------------------

IF OBJECT_ID('bronze.erp_cust_az12', 'U') IS NOT NULL
    DROP TABLE bronze.erp_cust_az12;
GO

CREATE TABLE bronze.erp_cust_az12 (
    cid                 NVARCHAR(50),
    bdate               DATE,
    gen                 NVARCHAR(50)
);
GO


-- -----------------------------------------------------------------------------
-- Table: bronze.erp_px_cat_g1v2
-- Description: Stores raw product category information from the ERP source system.
-- -----------------------------------------------------------------------------

IF OBJECT_ID('bronze.erp_px_cat_g1v2', 'U') IS NOT NULL
    DROP TABLE bronze.erp_px_cat_g1v2;
GO

CREATE TABLE bronze.erp_px_cat_g1v2 (
    id                  NVARCHAR(50),
    cart                NVARCHAR(50),
    subcat              NVARCHAR(50),
    maintainance         NVARCHAR(50)
);
GO


-- =============================================================================
-- END OF SCRIPT
-- =============================================================================
