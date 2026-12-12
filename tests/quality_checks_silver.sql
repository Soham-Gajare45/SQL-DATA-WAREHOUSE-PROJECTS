
/*
===============================================================================
Script:         Silver Layer - Data Quality Checks
Author:         Soham Gajare
Database:       DataWarehouse
Layer:          Silver

Description:
    This script validates the quality, consistency, accuracy,
    and integrity of data loaded into the Silver Layer.

Quality Checks:
    - NULL values and duplicate records
    - Unwanted spaces
    - Data standardization
    - Invalid dates
    - Invalid numeric values
    - Sales amount consistency
    - Referential integrity
    - Data warehouse creation timestamps

Usage:
    Execute after running silver.load_silver.
===============================================================================
*/

USE DataWarehouse;
GO

-- =============================================================================
-- 1. CRM CUSTOMER INFORMATION
-- =============================================================================

-- Check for NULL or duplicate customer IDs
-- Expectation: No results

SELECT
    cst_id,
    COUNT(*) AS record_count
FROM silver.crm_cust_info
GROUP BY cst_id
HAVING COUNT(*) > 1
    OR cst_id IS NULL;


-- Check for duplicate customer keys

SELECT
    cst_key,
    COUNT(*) AS record_count
FROM silver.crm_cust_info
GROUP BY cst_key
HAVING COUNT(*) > 1
    OR cst_key IS NULL;


-- Check for unwanted spaces

SELECT *
FROM silver.crm_cust_info
WHERE DATALENGTH(cst_firstname) <>
      DATALENGTH(TRIM(cst_firstname))
   OR DATALENGTH(cst_lastname) <>
      DATALENGTH(TRIM(cst_lastname))
   OR DATALENGTH(cst_key) <>
      DATALENGTH(TRIM(cst_key));


-- Check marital status standardization

SELECT DISTINCT
    cst_marita_status
FROM silver.crm_cust_info;


-- Check gender standardization

SELECT DISTINCT
    cst_gender
FROM silver.crm_cust_info;


-- Check invalid customer creation dates

SELECT *
FROM silver.crm_cust_info
WHERE cst_create_date > CAST(GETDATE() AS DATE)
   OR cst_create_date IS NULL;


-- Check warehouse creation timestamp

SELECT *
FROM silver.crm_cust_info
WHERE dwh_create_date IS NULL;


-- =============================================================================
-- 2. CRM PRODUCT INFORMATION
-- =============================================================================

-- Check for NULL or duplicate product IDs

SELECT
    prd_id,
    COUNT(*) AS record_count
FROM silver.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*) > 1
    OR prd_id IS NULL;


-- Check for unwanted spaces

SELECT *
FROM silver.crm_prd_info
WHERE DATALENGTH(prd_nm) <>
      DATALENGTH(TRIM(prd_nm))
   OR DATALENGTH(prd_key) <>
      DATALENGTH(TRIM(prd_key));


-- Check invalid product costs

SELECT *
FROM silver.crm_prd_info
WHERE prd_cost < 0
   OR prd_cost IS NULL;


-- Check product line standardization

SELECT DISTINCT
    prd_line
FROM silver.crm_prd_info;


-- Check invalid product date ranges

SELECT *
FROM silver.crm_prd_info
WHERE prd_end_dt < prd_start_dt;


-- Check missing product start dates

SELECT *
FROM silver.crm_prd_info
WHERE prd_start_dt IS NULL;


-- Check warehouse creation timestamp

SELECT *
FROM silver.crm_prd_info
WHERE dwh_create_date IS NULL;


-- =============================================================================
-- 3. CRM SALES DETAILS
-- =============================================================================

-- Check missing sales identifiers

SELECT *
FROM silver.crm_sales_details
WHERE sls_ord_num IS NULL
   OR sls_prd_key IS NULL
   OR sls_cust_id IS NULL;


-- Check unwanted spaces

SELECT *
FROM silver.crm_sales_details
WHERE DATALENGTH(sls_ord_num) <>
      DATALENGTH(TRIM(sls_ord_num))
   OR DATALENGTH(sls_prd_key) <>
      DATALENGTH(TRIM(sls_prd_key));


-- Check invalid order, shipping and due dates

SELECT *
FROM silver.crm_sales_details
WHERE sls_order_dt > sls_ship_dt
   OR sls_order_dt > sls_due_dt
   OR sls_ship_dt > sls_due_dt;


-- Check missing sales dates

SELECT *
FROM silver.crm_sales_details
WHERE sls_order_dt IS NULL
   OR sls_ship_dt IS NULL
   OR sls_due_dt IS NULL;


-- Check sales amount consistency
-- Business Rule: Sales = Quantity * Price

SELECT *
FROM silver.crm_sales_details
WHERE sls_sales <> sls_quantity * sls_price
   OR sls_sales IS NULL
   OR sls_quantity IS NULL
   OR sls_price IS NULL
   OR sls_sales <= 0
   OR sls_quantity <= 0
   OR sls_price <= 0;


-- Check duplicate sales order lines
-- Review results based on business rules

SELECT
    sls_ord_num,
    sls_prd_key,
    sls_cust_id,
    COUNT(*) AS record_count
FROM silver.crm_sales_details
GROUP BY
    sls_ord_num,
    sls_prd_key,
    sls_cust_id
HAVING COUNT(*) > 1;


-- Check missing customer references

SELECT s.*
FROM silver.crm_sales_details AS s
WHERE NOT EXISTS (
    SELECT 1
    FROM silver.crm_cust_info AS c
    WHERE c.cst_id = s.sls_cust_id
);


-- Check missing product references

SELECT s.*
FROM silver.crm_sales_details AS s
WHERE NOT EXISTS (
    SELECT 1
    FROM silver.crm_prd_info AS p
    WHERE p.prd_key = s.sls_prd_key
);


-- Check warehouse creation timestamp

SELECT *
FROM silver.crm_sales_details
WHERE dwh_create_date IS NULL;


-- =============================================================================
-- 4. ERP CUSTOMER INFORMATION
-- =============================================================================

-- Check NULL or duplicate customer IDs

SELECT
    cid,
    COUNT(*) AS record_count
FROM silver.erp_cust_az12
GROUP BY cid
HAVING COUNT(*) > 1
    OR cid IS NULL;


-- Check unwanted spaces

SELECT *
FROM silver.erp_cust_az12
WHERE DATALENGTH(cid) <>
      DATALENGTH(TRIM(cid));


-- Check invalid birth dates

SELECT *
FROM silver.erp_cust_az12
WHERE bdate < '1920-01-01'
   OR bdate > CAST(GETDATE() AS DATE);


-- Check gender standardization

SELECT DISTINCT
    gen
FROM silver.erp_cust_az12;


-- Check warehouse creation timestamp

SELECT *
FROM silver.erp_cust_az12
WHERE dwh_create_date IS NULL;


-- =============================================================================
-- 5. ERP CUSTOMER LOCATION
-- =============================================================================

-- Check NULL or duplicate customer IDs

SELECT
    cid,
    COUNT(*) AS record_count
FROM silver.erp_loc_a101
GROUP BY cid
HAVING COUNT(*) > 1
    OR cid IS NULL;


-- Check unwanted spaces

SELECT *
FROM silver.erp_loc_a101
WHERE DATALENGTH(cid) <>
      DATALENGTH(TRIM(cid))
   OR DATALENGTH(cntry) <>
      DATALENGTH(TRIM(cntry));


-- Check country standardization

SELECT DISTINCT
    cntry
FROM silver.erp_loc_a101
ORDER BY cntry;


-- Check missing country values

SELECT *
FROM silver.erp_loc_a101
WHERE cntry IS NULL
   OR TRIM(cntry) = '';


-- Check warehouse creation timestamp

SELECT *
FROM silver.erp_loc_a101
WHERE dwh_create_date IS NULL;


-- =============================================================================
-- 6. ERP PRODUCT CATEGORY
-- =============================================================================

-- Check NULL or duplicate category IDs

SELECT
    id,
    COUNT(*) AS record_count
FROM silver.erp_px_cat_g1v2
GROUP BY id
HAVING COUNT(*) > 1
    OR id IS NULL;


-- Check unwanted spaces

SELECT *
FROM silver.erp_px_cat_g1v2
WHERE DATALENGTH(cat) <>
      DATALENGTH(TRIM(cat))
   OR DATALENGTH(subcat) <>
      DATALENGTH(TRIM(subcat))
   OR DATALENGTH(maintenance) <>
      DATALENGTH(TRIM(maintenance));


-- Check category standardization

SELECT DISTINCT
    cat
FROM silver.erp_px_cat_g1v2;


-- Check subcategory standardization

SELECT DISTINCT
    subcat
FROM silver.erp_px_cat_g1v2;


-- Check maintenance standardization

SELECT DISTINCT
    maintenance
FROM silver.erp_px_cat_g1v2;


-- Check missing category values

SELECT *
FROM silver.erp_px_cat_g1v2
WHERE cat IS NULL
   OR subcat IS NULL
   OR TRIM(cat) = ''
   OR TRIM(subcat) = '';


-- Check warehouse creation timestamp

SELECT *
FROM silver.erp_px_cat_g1v2
WHERE dwh_create_date IS NULL;


-- =============================================================================
-- 7. SILVER LAYER RECORD COUNT VALIDATION
-- =============================================================================

SELECT 'crm_cust_info' AS table_name,
       COUNT(*) AS total_records
FROM silver.crm_cust_info

UNION ALL

SELECT 'crm_prd_info', COUNT(*)
FROM silver.crm_prd_info

UNION ALL

SELECT 'crm_sales_details', COUNT(*)
FROM silver.crm_sales_details

UNION ALL

SELECT 'erp_cust_az12', COUNT(*)
FROM silver.erp_cust_az12

UNION ALL

SELECT 'erp_loc_a101', COUNT(*)
FROM silver.erp_loc_a101

UNION ALL

SELECT 'erp_px_cat_g1v2', COUNT(*)
FROM silver.erp_px_cat_g1v2;


-- =============================================================================
-- END OF SILVER LAYER QUALITY CHECKS
-- =============================================================================

PRINT 'Silver Layer Quality Checks Completed';
