

/*
===============================================================================
Script:          Silver Layer - Table Creation
Description:     Creates Silver Layer tables for the Data Warehouse project.

Layer:           Silver
Database:        DataWarehouse
Author:          Soham Gajare
Purpose:         Store raw data from CRM and ERP source systems.

Tables Created:
    CRM:
        - Silver.crm_cust_info
        - Silver.crm_prd_info
        - Silver.crm_sales_details

    ERP:
        - Silver.erp_loc_a101
        - Silver.erp_cust_az12
        - Silver.erp_px_cat_g1v2

Notes:
    - Existing tables and data are preserved.
    - Tables are created only if they do not exist.
    - Data loading is handled by the Silver stored procedure.
===============================================================================
*/

USE DataWarehouse;
GO

-- =============================================================================
-- CREATE Silver SCHEMA
-- =============================================================================

IF NOT EXISTS (
    SELECT 1
    FROM sys.schemas
    WHERE name = 'Silver'
)
BEGIN
    EXEC('CREATE SCHEMA Silver');
END;
GO


-- =============================================================================
-- CRM TABLES
-- =============================================================================


-- -----------------------------------------------------------------------------
-- Table: Silver.crm_cust_info
-- Description: Stores raw customer information from the CRM system.
-- -----------------------------------------------------------------------------

IF OBJECT_ID('Silver.crm_cust_info', 'U') IS NULL
BEGIN
    CREATE TABLE Silver.crm_cust_info (
        cst_id              INT,
        cst_key             NVARCHAR(50),
        cst_firstname       NVARCHAR(50),
        cst_lastname        NVARCHAR(50),
        cst_marita_status   NVARCHAR(50),
        cst_gender          NVARCHAR(50),
        cst_create_date     DATE
    );
END;
GO


-- -----------------------------------------------------------------------------
-- Table: Silver.crm_prd_info
-- Description: Stores raw product information from the CRM system.
-- -----------------------------------------------------------------------------

IF OBJECT_ID('Silver.crm_prd_info', 'U') IS NULL
BEGIN
    CREATE TABLE Silver.crm_prd_info (
        prd_id              INT,
        prd_key             NVARCHAR(50),
        prd_name            NVARCHAR(50),
        prd_cost            INT,
        prd_line            NVARCHAR(50),
        prd_startdate       DATETIME,
        prd_lastdate        DATETIME
    );
END;
GO


-- -----------------------------------------------------------------------------
-- Table: Silver.crm_sales_details
-- Description: Stores raw sales transactions from the CRM system.
-- -----------------------------------------------------------------------------

IF OBJECT_ID('Silver.crm_sales_details', 'U') IS NULL
BEGIN
    CREATE TABLE Silver.crm_sales_details (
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
END;
GO


-- =============================================================================
-- ERP TABLES
-- =============================================================================


-- -----------------------------------------------------------------------------
-- Table: Silver.erp_loc_a101
-- Description: Stores raw customer location data from the ERP system.
-- -----------------------------------------------------------------------------

IF OBJECT_ID('Silver.erp_loc_a101', 'U') IS NULL
BEGIN
    CREATE TABLE Silver.erp_loc_a101 (
        cid                 NVARCHAR(50),
        country             NVARCHAR(50)
    );
END;
GO


-- -----------------------------------------------------------------------------
-- Table: Silver.erp_cust_az12
-- Description: Stores raw customer demographic data from the ERP system.
-- -----------------------------------------------------------------------------

IF OBJECT_ID('Silver.erp_cust_az12', 'U') IS NULL
BEGIN
    CREATE TABLE Silver.erp_cust_az12 (
        cid                 NVARCHAR(50),
        bdate               DATE,
        gen                 NVARCHAR(50)
    );
END;
GO


-- -----------------------------------------------------------------------------
-- Table: Silver.erp_px_cat_g1v2
-- Description: Stores raw product category information from the ERP system.
-- -----------------------------------------------------------------------------

IF OBJECT_ID('Silver.erp_px_cat_g1v2', 'U') IS NULL
BEGIN
    CREATE TABLE Silver.erp_px_cat_g1v2 (
        id                  NVARCHAR(50),
        cat                 NVARCHAR(50),
        subcat              NVARCHAR(50),
        maintenance         NVARCHAR(50)
    );
END;
GO


-- =============================================================================
-- SCRIPT COMPLETION
-- =============================================================================

PRINT 'Silver Layer table creation completed successfully.';
GO

-- =============================================================================
-- END OF SCRIPT
-- =============================================================================
