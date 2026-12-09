
/*
===============================================================================
Stored Procedure: bronze.load_bronze
Project:         SQL Data Warehouse
Layer:           Bronze
Author:          Soham Gajare
Created Date:    2026-12-09

Description:
    This stored procedure loads raw data from CRM and ERP source CSV files
    into the Bronze Layer tables of the Data Warehouse.

Loading Process:
    1. Truncate existing Bronze Layer tables.
    2. Bulk load data from source CSV files.
    3. Load CRM and ERP tables sequentially.
    4. Capture start time, end time, and total execution duration.
    5. Handle errors using TRY...CATCH.
    6. Roll back the transaction if any error occurs.

Tables Loaded:
    CRM:
        - bronze.crm_cust_info
        - bronze.crm_prd_info
        - bronze.crm_sales_details

    ERP:
        - bronze.erp_loc_a101
        - bronze.erp_cust_az12
        - bronze.erp_px_cat_g1v2

Notes:
    - BULK INSERT is used for data ingestion.
    - Existing table data is replaced during each execution.
    - Transaction handling prevents partial loading if an error occurs.
===============================================================================
*/
USE DataWarehouse;
GO
CREATE OR ALTER PROCEDURE bronze.load_bronze
AS
BEGIN

    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    -- =========================================================================
    -- Declare Variables for Execution Time Tracking
    -- =========================================================================

    DECLARE @start_time DATETIME2(3);
    DECLARE @end_time DATETIME2(3);
    DECLARE @duration_seconds INT;

    -- =========================================================================
    -- Initialize Start Time
    -- =========================================================================

    SET @start_time = SYSDATETIME();

    BEGIN TRY

        BEGIN TRANSACTION;

        PRINT '===============================================================================';
        PRINT '                         LOADING BRONZE LAYER                                  ';
        PRINT '===============================================================================';

        PRINT 'Start Time: ' + CONVERT(VARCHAR(23), @start_time, 121);


        -- =========================================================================
        -- CRM TABLES LOADING
        -- =========================================================================

        PRINT '-------------------------------------------------------------------------------';
        PRINT '                         LOADING CRM TABLES                                    ';
        PRINT '-------------------------------------------------------------------------------';


        -- -------------------------------------------------------------------------
        -- Table: bronze.crm_cust_info
        -- Description: Load raw customer information from CRM source.
        -- -------------------------------------------------------------------------

        PRINT 'Loading CRM Customer Information...';

        TRUNCATE TABLE bronze.crm_cust_info;

        BULK INSERT bronze.crm_cust_info
        FROM 'C:\Users\Admin\Downloads\Downloads\sql-ultimate-course-main\datasets\sql-server\sql-data-warehouse-project (1)\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        PRINT 'CRM Customer Information Loaded Successfully.';


        -- -------------------------------------------------------------------------
        -- Table: bronze.crm_prd_info
        -- Description: Load raw product information from CRM source.
        -- -------------------------------------------------------------------------

        PRINT 'Loading CRM Product Information...';

        TRUNCATE TABLE bronze.crm_prd_info;

        BULK INSERT bronze.crm_prd_info
        FROM 'C:\Users\Admin\Downloads\Downloads\sql-ultimate-course-main\datasets\sql-server\sql-data-warehouse-project (1)\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        PRINT 'CRM Product Information Loaded Successfully.';


        -- -------------------------------------------------------------------------
        -- Table: bronze.crm_sales_details
        -- Description: Load raw sales transaction details from CRM source.
        -- -------------------------------------------------------------------------

        PRINT 'Loading CRM Sales Details...';

        TRUNCATE TABLE bronze.crm_sales_details;

        BULK INSERT bronze.crm_sales_details
        FROM 'C:\Users\Admin\Downloads\Downloads\sql-ultimate-course-main\datasets\sql-server\sql-data-warehouse-project (1)\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        PRINT 'CRM Sales Details Loaded Successfully.';


        -- =========================================================================
        -- ERP TABLES LOADING
        -- =========================================================================

        PRINT '-------------------------------------------------------------------------------';
        PRINT '                         LOADING ERP TABLES                                    ';
        PRINT '-------------------------------------------------------------------------------';


        -- -------------------------------------------------------------------------
        -- Table: bronze.erp_loc_a101
        -- Description: Load raw customer location data from ERP source.
        -- -------------------------------------------------------------------------

        PRINT 'Loading ERP Location Data...';

        TRUNCATE TABLE bronze.erp_loc_a101;

        BULK INSERT bronze.erp_loc_a101
        FROM 'C:\Users\Admin\Downloads\Downloads\sql-ultimate-course-main\datasets\sql-server\sql-data-warehouse-project (1)\sql-data-warehouse-project\datasets\source_erp\loc_a101.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        PRINT 'ERP Location Data Loaded Successfully.';


        -- -------------------------------------------------------------------------
        -- Table: bronze.erp_cust_az12
        -- Description: Load raw customer demographic data from ERP source.
        -- -------------------------------------------------------------------------

        PRINT 'Loading ERP Customer Data...';

        TRUNCATE TABLE bronze.erp_cust_az12;

        BULK INSERT bronze.erp_cust_az12
        FROM 'C:\Users\Admin\Downloads\Downloads\sql-ultimate-course-main\datasets\sql-server\sql-data-warehouse-project (1)\sql-data-warehouse-project\datasets\source_erp\cust_az12.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        PRINT 'ERP Customer Data Loaded Successfully.';


        -- -------------------------------------------------------------------------
        -- Table: bronze.erp_px_cat_g1v2
        -- Description: Load raw product category data from ERP source.
        -- -------------------------------------------------------------------------

        PRINT 'Loading ERP Product Category Data...';

        TRUNCATE TABLE bronze.erp_px_cat_g1v2;

        BULK INSERT bronze.erp_px_cat_g1v2
        FROM 'C:\Users\Admin\Downloads\Downloads\sql-ultimate-course-main\datasets\sql-server\sql-data-warehouse-project (1)\sql-data-warehouse-project\datasets\source_erp\px_cat_g1v2.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        PRINT 'ERP Product Category Data Loaded Successfully.';


        -- =========================================================================
        -- Commit Transaction
        -- =========================================================================

        COMMIT TRANSACTION;


        -- =========================================================================
        -- Execution Time Calculation
        -- =========================================================================

        SET @end_time = SYSDATETIME();

        SET @duration_seconds =
            DATEDIFF(SECOND, @start_time, @end_time);


        -- =========================================================================
        -- Successful Execution Summary
        -- =========================================================================

        PRINT '===============================================================================';
        PRINT '                    BRONZE LAYER LOADING COMPLETED                             ';
        PRINT '===============================================================================';

        PRINT 'Start Time       : ' + CONVERT(VARCHAR(23), @start_time, 121);
        PRINT 'End Time         : ' + CONVERT(VARCHAR(23), @end_time, 121);
        PRINT 'Total Duration   : ' + CAST(@duration_seconds AS VARCHAR(10)) + ' Seconds';

        PRINT '===============================================================================';

    END TRY


    -- =========================================================================
    -- Error Handling
    -- =========================================================================

    BEGIN CATCH

        -- Capture Error Details

        DECLARE @error_number INT = ERROR_NUMBER();
        DECLARE @error_message NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @error_state INT = ERROR_STATE();
        DECLARE @error_line INT = ERROR_LINE();
        DECLARE @error_procedure NVARCHAR(128) = ERROR_PROCEDURE();


        -- Rollback Transaction if an Error Occurs

        IF XACT_STATE() <> 0
        BEGIN
            ROLLBACK TRANSACTION;
        END;


        -- Capture End Time and Execution Duration

        SET @end_time = SYSDATETIME();

        SET @duration_seconds =
            DATEDIFF(SECOND, @start_time, @end_time);


        -- =========================================================================
        -- Error Execution Summary
        -- =========================================================================

        PRINT '===============================================================================';
        PRINT '                       BRONZE LAYER LOADING FAILED                             ';
        PRINT '===============================================================================';

        PRINT 'Start Time       : ' + CONVERT(VARCHAR(23), @start_time, 121);
        PRINT 'End Time         : ' + CONVERT(VARCHAR(23), @end_time, 121);
        PRINT 'Total Duration   : ' + CAST(@duration_seconds AS VARCHAR(10)) + ' Seconds';

        PRINT 'Error Number     : ' + CAST(@error_number AS VARCHAR(10));
        PRINT 'Error Message    : ' + @error_message;
        PRINT 'Error State      : ' + CAST(@error_state AS VARCHAR(10));
        PRINT 'Error Line       : ' + CAST(@error_line AS VARCHAR(10));
        PRINT 'Error Procedure  : ' + ISNULL(@error_procedure, 'N/A');

        PRINT '===============================================================================';


        -- Re-throw the Original Error

        THROW;

    END CATCH

END;
GO


-- =========================================================================
-- Execute Bronze Layer Loading Procedure
-- =========================================================================

EXEC bronze.load_bronze;
GO
