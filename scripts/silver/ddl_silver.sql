/*
===============================================================================
Script:          Silver Layer - DDL Script
Project:         SQL Data Warehouse Project
Database:        DataWarehouse
Layer:           Silver
Author:          Soham Gajare
===============================================================================

Description:
    This script creates the Silver Layer tables for the Data Warehouse.

    The Silver Layer stores cleansed, standardized, and transformed data
    extracted from the Bronze Layer. These tables serve as the foundation
    for analytical data models in the Gold Layer.

Source Systems:
    1. CRM (Customer Relationship Management)
    2. ERP (Enterprise Resource Planning)

Tables Created:
    CRM Tables:
        - Silver.crm_cust_info
        - Silver.crm_prd_info
        - Silver.crm_sales_details

    ERP Tables:
        - Silver.erp_cust_az12
        - Silver.erp_loc_a101
        - Silver.erp_px_cat_g1v2

Technical Notes:
    - Existing tables are dropped and recreated.
    - DWH creation timestamps are automatically generated.
    - Data loading and transformations are handled separately
      through the Silver Layer stored procedure.

Warning:
    Executing this script will delete existing Silver Layer table data.
    Use this script for initial setup or controlled schema recreation.

===============================================================================
*/

USE [DataWarehouse];
GO

SET ANSI_NULLS ON;
SET QUOTED_IDENTIFIER ON;
GO


-- ============================================================================
-- Create Silver Schema
-- ============================================================================

IF NOT EXISTS (
    SELECT 1
    FROM sys.schemas
    WHERE name = 'Silver'
)
BEGIN
    EXEC('CREATE SCHEMA Silver');
END;
GO


-- ============================================================================
-- SECTION 01: CRM TABLES
-- ============================================================================


-- ----------------------------------------------------------------------------
-- Table: Silver.crm_cust_info
-- Purpose: Store cleansed and standardized customer information.
-- ----------------------------------------------------------------------------

IF OBJECT_ID('Silver.crm_cust_info', 'U') IS NOT NULL
    DROP TABLE Silver.crm_cust_info;
GO

CREATE TABLE Silver.crm_cust_info (
    cst_id              INT             NULL,
    cst_key             NVARCHAR(50)    NULL,
    cst_firstname       NVARCHAR(50)    NULL,
    cst_lastname        NVARCHAR(50)    NULL,
    cst_marita_status   NVARCHAR(50)    NULL,
    cst_gender          NVARCHAR(50)    NULL,
    cst_create_date     DATE            NULL,
    dwh_create_date     DATETIME2(7)    NULL
        CONSTRAINT DF_crm_cust_info_dwh_create_date
        DEFAULT SYSDATETIME()
);
GO


-- ----------------------------------------------------------------------------
-- Table: Silver.crm_prd_info
-- Purpose: Store transformed product information and product history.
-- ----------------------------------------------------------------------------

IF OBJECT_ID('Silver.crm_prd_info', 'U') IS NOT NULL
    DROP TABLE Silver.crm_prd_info;
GO

CREATE TABLE Silver.crm_prd_info (
    prd_id              INT             NULL,
    cat_id              NVARCHAR(50)    NULL,
    prd_key             NVARCHAR(50)    NULL,
    prd_name            NVARCHAR(50)    NULL,
    prd_cost            INT             NULL,
    prd_line            NVARCHAR(50)    NULL,
    prd_startdate       DATE            NULL,
    prd_lastdate        DATE            NULL,
    DWH_create_date     DATETIME2(7)    NULL
        CONSTRAINT DF_crm_prd_info_dwh_create_date
        DEFAULT SYSDATETIME()
);
GO


-- ----------------------------------------------------------------------------
-- Table: Silver.crm_sales_details
-- Purpose: Store validated and transformed sales transaction data.
-- ----------------------------------------------------------------------------

IF OBJECT_ID('Silver.crm_sales_details', 'U') IS NOT NULL
    DROP TABLE Silver.crm_sales_details;
GO

CREATE TABLE Silver.crm_sales_details (
    sls_ord_num         NVARCHAR(50)    NULL,
    sls_prd_key         NVARCHAR(50)    NULL,
    sls_cust_id         INT             NULL,
    sls_order_date      DATE            NULL,
    sls_ship_date       DATE            NULL,
    sls_due_date        DATE            NULL,
    sls_sales           INT             NULL,
    sls_quantity        INT             NULL,
    sls_price           INT             NULL,
    DWH_create_date     DATETIME2(7)    NULL
        CONSTRAINT DF_crm_sales_details_dwh_create_date
        DEFAULT SYSDATETIME()
);
GO


-- ============================================================================
-- SECTION 02: ERP TABLES
-- ============================================================================


-- ----------------------------------------------------------------------------
-- Table: Silver.erp_cust_az12
-- Purpose: Store standardized customer demographic information.
-- ----------------------------------------------------------------------------

IF OBJECT_ID('Silver.erp_cust_az12', 'U') IS NOT NULL
    DROP TABLE Silver.erp_cust_az12;
GO

CREATE TABLE Silver.erp_cust_az12 (
    cid                 NVARCHAR(50)    NULL,
    bdate               DATE            NULL,
    gen                 NVARCHAR(50)    NULL,
    dwh_create_date     DATETIME2(7)    NULL
        CONSTRAINT DF_erp_cust_az12_dwh_create_date
        DEFAULT SYSDATETIME()
);
GO


-- ----------------------------------------------------------------------------
-- Table: Silver.erp_loc_a101
-- Purpose: Store standardized customer geographical information.
-- ----------------------------------------------------------------------------

IF OBJECT_ID('Silver.erp_loc_a101', 'U') IS NOT NULL
    DROP TABLE Silver.erp_loc_a101;
GO

CREATE TABLE Silver.erp_loc_a101 (
    cid                 NVARCHAR(50)    NULL,
    country             NVARCHAR(50)    NULL,
    dwh_create_date     DATETIME2(7)    NOT NULL
        CONSTRAINT DF_erp_loc_a101_dwh_create_date
        DEFAULT SYSDATETIME()
);
GO


-- ----------------------------------------------------------------------------
-- Table: Silver.erp_px_cat_g1v2
-- Purpose: Store standardized product category, subcategory,
--          and maintenance information.
-- ----------------------------------------------------------------------------

IF OBJECT_ID('Silver.erp_px_cat_g1v2', 'U') IS NOT NULL
    DROP TABLE Silver.erp_px_cat_g1v2;
GO

CREATE TABLE Silver.erp_px_cat_g1v2 (
    id                  NVARCHAR(50)    NULL,
    cat                 NVARCHAR(50)    NULL,
    subcat              NVARCHAR(50)    NULL,
    maintenance         NVARCHAR(50)    NULL,
    dwh_create_date     DATETIME2(7)    NOT NULL
        CONSTRAINT DF_erp_px_cat_g1v2_dwh_create_date
        DEFAULT SYSDATETIME()
);
GO


-- ============================================================================
-- SECTION 03: SCHEMA VALIDATION
-- ============================================================================

SELECT
    TABLE_SCHEMA,
    TABLE_NAME,
    TABLE_TYPE
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'Silver'
ORDER BY TABLE_NAME;
GO


-- ============================================================================
-- END OF SCRIPT
-- ============================================================================
