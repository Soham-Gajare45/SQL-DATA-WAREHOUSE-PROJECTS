/*
===============================================================================
Script: Gold Layer - Quality Checks
===============================================================================
Description:
    This script performs data quality checks on the Gold Layer
    dimension and fact views.

Purpose:
    - Validate the uniqueness of surrogate keys.
    - Identify NULL values and duplicate records.
    - Verify relationships between dimension and fact views.
    - Validate sales amounts, quantities, prices, and dates.
    - Ensure data consistency between Silver and Gold layers.

Usage:
    Execute this script after creating the Gold Layer views.
    Investigate any records returned by the quality checks.

Author: Soham Gajare
===============================================================================
*/

USE [DataWarehouse];
GO


-- =============================================================================
-- 1. Quality Checks: gold.dim_customers
-- =============================================================================

-- Check for duplicate or NULL customer keys
-- Expectation: No results

SELECT
    customer_key,
    COUNT(*) AS duplicate_count
FROM gold.dim_customers
GROUP BY customer_key
HAVING COUNT(*) > 1
    OR customer_key IS NULL;


-- Check for duplicate customer IDs
-- Expectation: No results

SELECT
    customer_id,
    COUNT(*) AS duplicate_count
FROM gold.dim_customers
GROUP BY customer_id
HAVING COUNT(*) > 1
    OR customer_id IS NULL;


-- Check for duplicate customer numbers
-- Expectation: No results

SELECT
    customer_number,
    COUNT(*) AS duplicate_count
FROM gold.dim_customers
GROUP BY customer_number
HAVING COUNT(*) > 1
    OR customer_number IS NULL;


-- Check for invalid birthdates
-- Expectation: No results

SELECT *
FROM gold.dim_customers
WHERE birthdate > CAST(GETDATE() AS DATE);


-- Check gender consistency

SELECT DISTINCT gender
FROM gold.dim_customers;


-- Check marital status consistency

SELECT DISTINCT marital_status
FROM gold.dim_customers;


-- Check country standardization

SELECT DISTINCT country
FROM gold.dim_customers;


-- =============================================================================
-- 2. Quality Checks: gold.dim_products
-- =============================================================================

-- Check for duplicate or NULL product keys
-- Expectation: No results

SELECT
    product_key,
    COUNT(*) AS duplicate_count
FROM gold.dim_products
GROUP BY product_key
HAVING COUNT(*) > 1
    OR product_key IS NULL;


-- Check for duplicate product numbers
-- Expectation: No results

SELECT
    product_number,
    COUNT(*) AS duplicate_count
FROM gold.dim_products
GROUP BY product_number
HAVING COUNT(*) > 1
    OR product_number IS NULL;


-- Check for invalid product costs
-- Expectation: No results

SELECT *
FROM gold.dim_products
WHERE cost < 0
    OR cost IS NULL;


-- Check for missing product names
-- Expectation: No results

SELECT *
FROM gold.dim_products
WHERE product_name IS NULL
    OR TRIM(product_name) = '';


-- Check product category consistency

SELECT DISTINCT
    category,
    subcategory
FROM gold.dim_products;


-- Check product line consistency

SELECT DISTINCT product_line
FROM gold.dim_products;


-- Check maintenance status

SELECT DISTINCT maintenance
FROM gold.dim_products;


-- =============================================================================
-- 3. Quality Checks: gold.fact_sales
-- =============================================================================

-- Check for missing order numbers
-- Expectation: No results

SELECT *
FROM gold.fact_sales
WHERE order_number IS NULL
    OR TRIM(order_number) = '';


-- Check for missing customer and product keys
-- Expectation: No results

SELECT *
FROM gold.fact_sales
WHERE customer_key IS NULL
    OR product_key IS NULL;


-- Check for potential duplicate sales records
-- Review results based on the source transaction grain

SELECT
    order_number,
    product_key,
    customer_key,
    COUNT(*) AS duplicate_count
FROM gold.fact_sales
GROUP BY
    order_number,
    product_key,
    customer_key
HAVING COUNT(*) > 1;


-- Check for invalid sales amounts, quantities, and prices
-- Expectation: No results for standard positive sales

SELECT *
FROM gold.fact_sales
WHERE sales_amount <= 0
    OR quantity <= 0
    OR price <= 0
    OR sales_amount IS NULL
    OR quantity IS NULL
    OR price IS NULL;


-- Check sales amount calculation
-- Sales Amount = Quantity * Price
-- Expectation: No results

SELECT *
FROM gold.fact_sales
WHERE ABS(
    CAST(sales_amount AS DECIMAL(19, 4))
    - CAST(quantity AS DECIMAL(19, 4)) * price
) > 0.01;


-- Check for invalid date sequences
-- Expectation: No results

SELECT *
FROM gold.fact_sales
WHERE order_date > shipping_date
    OR order_date > due_date;


-- Check for missing transaction dates

SELECT *
FROM gold.fact_sales
WHERE order_date IS NULL
    OR shipping_date IS NULL
    OR due_date IS NULL;


-- =============================================================================
-- 4. Check Dimension and Fact Relationships
-- =============================================================================

-- Check for unmatched customer records
-- Expectation: No results

SELECT fs.*
FROM gold.fact_sales AS fs
LEFT JOIN gold.dim_customers AS dc
    ON fs.customer_key = dc.customer_key
WHERE dc.customer_key IS NULL;


-- Check for unmatched product records
-- Expectation: No results

SELECT fs.*
FROM gold.fact_sales AS fs
LEFT JOIN gold.dim_products AS dp
    ON fs.product_key = dp.product_key
WHERE dp.product_key IS NULL;


-- =============================================================================
-- 5. Data Reconciliation: Silver vs Gold
-- =============================================================================

-- Compare sales record counts
-- Expectation: Both counts should match

SELECT
    'Silver' AS layer,
    COUNT(*) AS total_records
FROM silver.crm_sales_details

UNION ALL

SELECT
    'Gold' AS layer,
    COUNT(*) AS total_records
FROM gold.fact_sales;


-- Compare total sales and quantities
-- Expectation: Both layers should have matching totals

SELECT
    'Silver' AS layer,
    SUM(CAST(sls_sales AS BIGINT)) AS total_sales,
    SUM(CAST(sls_quantity AS BIGINT)) AS total_quantity
FROM silver.crm_sales_details

UNION ALL

SELECT
    'Gold' AS layer,
    SUM(CAST(sales_amount AS BIGINT)) AS total_sales,
    SUM(CAST(quantity AS BIGINT)) AS total_quantity
FROM gold.fact_sales;


-- =============================================================================
-- 6. Gold Layer Record Count Summary
-- =============================================================================

SELECT
    'dim_customers' AS view_name,
    COUNT(*) AS total_records
FROM gold.dim_customers

UNION ALL

SELECT
    'dim_products' AS view_name,
    COUNT(*) AS total_records
FROM gold.dim_products

UNION ALL

SELECT
    'fact_sales' AS view_name,
    COUNT(*) AS total_records
FROM gold.fact_sales;


-- =============================================================================
-- End of Gold Layer Quality Checks
-- =============================================================================
