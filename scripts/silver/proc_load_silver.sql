/*
===============================================================================
Stored Procedure: Load Silver Layer
Author: Soham Gajare
===============================================================================
Description:
    This stored procedure loads data from the Bronze Layer
    into the Silver Layer after cleaning, standardizing,
    and transforming the source data.

    Actions Performed:
    - Truncate Silver tables
    - Clean and transform Bronze data
    - Insert data into Silver tables
    - Track individual table loading duration
    - Track total batch loading duration
    - Implement error handling and rollback

Usage:
    EXEC silver.load_silver;
===============================================================================
*/

GO

CREATE OR ALTER PROCEDURE silver.load_silver
AS
BEGIN

    SET NOCOUNT OFF;
    SET XACT_ABORT ON;

    DECLARE @start_time DATETIME2,
            @end_time DATETIME2,
            @batch_start_time DATETIME2,
            @batch_end_time DATETIME2;

    BEGIN TRY

        SET @batch_start_time = SYSDATETIME();

        BEGIN TRANSACTION;

        PRINT '========================================';
        PRINT 'Loading Silver Layer';
        PRINT '========================================';

        PRINT '----------------------------------------';
        PRINT 'Loading CRM Tables';
        PRINT '----------------------------------------';


-- =====================================================
-- 1. CRM CUSTOMER INFO
-- =====================================================

        SET @start_time = SYSDATETIME();

        PRINT '>> Truncating Table: silver.crm_cust_info';

        TRUNCATE TABLE silver.crm_cust_info;

        PRINT '>> Inserting Data Into: silver.crm_cust_info';

        INSERT INTO silver.crm_cust_info (
            cst_id,
            cst_key,
            cst_firstname,
            cst_lastname,
            cst_marita_status,
            cst_gender,
            cst_create_date
        )
        SELECT
            cst_id,
            cst_key,
            TRIM(cst_firstname),
            TRIM(cst_lastname),

            CASE
                WHEN UPPER(TRIM(cst_marita_status)) = 'S'
                    THEN 'SINGLE'
                WHEN UPPER(TRIM(cst_marita_status)) = 'M'
                    THEN 'MARRIED'
                ELSE 'N/A'
            END,

            CASE
                WHEN UPPER(TRIM(cst_gender)) = 'F'
                    THEN 'FEMALE'
                WHEN UPPER(TRIM(cst_gender)) = 'M'
                    THEN 'MALE'
                ELSE 'N/A'
            END,

            cst_create_date

        FROM (
            SELECT *,
                ROW_NUMBER() OVER (
                    PARTITION BY cst_id
                    ORDER BY cst_create_date DESC
                ) AS flag_last
            FROM bronze.crm_cust_info
            WHERE cst_id IS NOT NULL
        ) AS t

        WHERE flag_last = 1;

        SET @end_time = SYSDATETIME();

        PRINT '>> Load Duration: ' +
            CAST(DATEDIFF_BIG(MILLISECOND,
                @start_time, @end_time) AS VARCHAR(20))
            + ' milliseconds';

        PRINT '----------------------------------------';


-- =====================================================
-- 2. CRM PRODUCT INFO
-- =====================================================

        SET @start_time = SYSDATETIME();

        PRINT '>> Truncating Table: silver.crm_prd_info';

        TRUNCATE TABLE silver.crm_prd_info;

        PRINT '>> Inserting Data Into: silver.crm_prd_info';

        INSERT INTO silver.crm_prd_info (
            prd_id,
            cat_id,
            prd_key,
            prd_name,
            prd_cost,
            prd_line,
            prd_startdate,
            prd_lastdate
        )
        SELECT
            prd_id,

            REPLACE(
                SUBSTRING(prd_key, 1, 5),
                '-', '_'
            ),

            SUBSTRING(prd_key, 7, LEN(prd_key)),

            TRIM(prd_name),

            ISNULL(prd_cost, 0),

            CASE UPPER(TRIM(prd_line))
                WHEN 'M' THEN 'MOUNTAIN'
                WHEN 'R' THEN 'ROAD'
                WHEN 'S' THEN 'OTHER SALES'
                WHEN 'T' THEN 'TOURING'
                ELSE 'N/A'
            END,

            CAST(prd_startdate AS DATE),

            DATEADD(
                DAY, -1,
                LEAD(prd_startdate) OVER (
                    PARTITION BY prd_key
                    ORDER BY prd_startdate
                )
            )

        FROM bronze.crm_prd_info;

        SET @end_time = SYSDATETIME();

        PRINT '>> Load Duration: ' +
            CAST(DATEDIFF_BIG(MILLISECOND,
                @start_time, @end_time) AS VARCHAR(20))
            + ' milliseconds';

        PRINT '----------------------------------------';


-- =====================================================
-- 3. CRM SALES DETAILS
-- =====================================================

        SET @start_time = SYSDATETIME();

        PRINT '>> Truncating Table: silver.crm_sales_details';

        TRUNCATE TABLE silver.crm_sales_details;

        PRINT '>> Inserting Data Into: silver.crm_sales_details';

        INSERT INTO silver.crm_sales_details (
            sls_ord_num,
            sls_prd_key,
            sls_cust_id,
            sls_order_date,
            sls_ship_date,
            sls_due_date,
            sls_sales,
            sls_quantity,
            sls_price
        )
        SELECT
            sls_ord_num,
            sls_prd_key,
            sls_cust_id,

            CASE
                WHEN sls_order_date <= 0
                  OR LEN(sls_order_date) <> 8
                THEN NULL
                ELSE TRY_CAST(
                    CAST(sls_order_date AS VARCHAR(8))
                    AS DATE
                )
            END,

            CASE
                WHEN sls_ship_date <= 0
                  OR LEN(sls_ship_date) <> 8
                THEN NULL
                ELSE TRY_CAST(
                    CAST(sls_ship_date AS VARCHAR(8))
                    AS DATE
                )
            END,

            CASE
                WHEN sls_due_date <= 0
                  OR LEN(sls_due_date) <> 8
                THEN NULL
                ELSE TRY_CAST(
                    CAST(sls_due_date AS VARCHAR(8))
                    AS DATE
                )
            END,

            CASE
                WHEN sls_sales IS NULL
                  OR sls_sales <= 0
                  OR sls_sales <> sls_quantity * ABS(sls_price)
                THEN sls_quantity * ABS(sls_price)
                ELSE sls_sales
            END,

            sls_quantity,

            CASE
                WHEN sls_price IS NULL
                  OR sls_price <= 0
                THEN sls_sales / NULLIF(sls_quantity, 0)
                ELSE sls_price
            END

        FROM bronze.crm_sales_details;

        SET @end_time = SYSDATETIME();

        PRINT '>> Load Duration: ' +
            CAST(DATEDIFF_BIG(MILLISECOND,
                @start_time, @end_time) AS VARCHAR(20))
            + ' milliseconds';

        PRINT '----------------------------------------';


        PRINT '========================================';
        PRINT 'Loading ERP Tables';
        PRINT '========================================';


-- =====================================================
-- 4. ERP CUSTOMER
-- =====================================================

        SET @start_time = SYSDATETIME();

        PRINT '>> Truncating Table: silver.erp_cust_az12';

        TRUNCATE TABLE silver.erp_cust_az12;

        PRINT '>> Inserting Data Into: silver.erp_cust_az12';

        INSERT INTO silver.erp_cust_az12 (
            cid,
            bdate,
            gen
        )
        SELECT

            CASE
                WHEN cid LIKE 'NAS%'
                THEN SUBSTRING(cid, 4, LEN(cid))
                ELSE cid
            END,

            CASE
                WHEN bdate > GETDATE()
                THEN NULL
                ELSE bdate
            END,

            CASE
                WHEN UPPER(TRIM(gen)) IN ('F', 'FEMALE')
                    THEN 'FEMALE'
                WHEN UPPER(TRIM(gen)) IN ('M', 'MALE')
                    THEN 'MALE'
                ELSE 'N/A'
            END

        FROM bronze.erp_cust_az12;

        SET @end_time = SYSDATETIME();

        PRINT '>> Load Duration: ' +
            CAST(DATEDIFF_BIG(MILLISECOND,
                @start_time, @end_time) AS VARCHAR(20))
            + ' milliseconds';

        PRINT '----------------------------------------';


-- =====================================================
-- 5. ERP LOCATION
-- =====================================================

        SET @start_time = SYSDATETIME();

        PRINT '>> Truncating Table: silver.erp_loc_a101';

        TRUNCATE TABLE silver.erp_loc_a101;

        PRINT '>> Inserting Data Into: silver.erp_loc_a101';

        INSERT INTO silver.erp_loc_a101 (
            cid,
            country
        )
        SELECT

            REPLACE(cid, '-', ''),

            CASE
                WHEN UPPER(TRIM(country)) = 'DE'
                    THEN 'GERMANY'

                WHEN UPPER(TRIM(country)) IN ('US', 'USA')
                    THEN 'UNITED STATES'

                WHEN TRIM(country) = ''
                  OR country IS NULL
                    THEN 'N/A'

                ELSE UPPER(TRIM(country))
            END

        FROM bronze.erp_loc_a101;

        SET @end_time = SYSDATETIME();

        PRINT '>> Load Duration: ' +
            CAST(DATEDIFF_BIG(MILLISECOND,
                @start_time, @end_time) AS VARCHAR(20))
            + ' milliseconds';

        PRINT '----------------------------------------';


-- =====================================================
-- 6. ERP PRODUCT CATEGORY
-- =====================================================

        SET @start_time = SYSDATETIME();

        PRINT '>> Truncating Table: silver.erp_px_cat_g1v2';

        TRUNCATE TABLE silver.erp_px_cat_g1v2;

        PRINT '>> Inserting Data Into: silver.erp_px_cat_g1v2';

        INSERT INTO silver.erp_px_cat_g1v2 (
            id,
            cat,
            subcat,
            maintenance
        )
        SELECT
            id,
            TRIM(cat),
            TRIM(subcat),
            TRIM(maintenance)

        FROM bronze.ERP_CAT_GV12;

        SET @end_time = SYSDATETIME();

        PRINT '>> Load Duration: ' +
            CAST(DATEDIFF_BIG(MILLISECOND,
                @start_time, @end_time) AS VARCHAR(20))
            + ' milliseconds';

        PRINT '----------------------------------------';


-- =====================================================
-- SILVER LAYER LOADING COMPLETED
-- =====================================================

        COMMIT TRANSACTION;

        SET @batch_end_time = SYSDATETIME();

        PRINT '========================================';
        PRINT 'Silver Layer Loaded Successfully';
        PRINT '========================================';

        PRINT '>> Total Loading Duration: ' +
            CAST(DATEDIFF_BIG(MILLISECOND,
                @batch_start_time,
                @batch_end_time) AS VARCHAR(20))
            + ' milliseconds';

        PRINT '========================================';

    END TRY


-- =====================================================
-- ERROR HANDLING
-- =====================================================

    BEGIN CATCH

        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        PRINT '========================================';
        PRINT 'ERROR OCCURRED DURING SILVER LOADING';
        PRINT '========================================';

        PRINT 'Error Message: ' + ERROR_MESSAGE();

        PRINT 'Error Number: ' +
            CAST(ERROR_NUMBER() AS VARCHAR(20));

        PRINT 'Error Line: ' +
            CAST(ERROR_LINE() AS VARCHAR(20));

        PRINT 'Transaction Rolled Back';

        PRINT '========================================';

        THROW;

    END CATCH;

END;
GO
