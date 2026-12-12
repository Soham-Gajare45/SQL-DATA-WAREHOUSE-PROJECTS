# Data Dictionary for Gold Layer

## Overview

The Gold Layer is the business-ready layer of the SQL Data Warehouse. It integrates cleansed CRM and ERP data from the Silver Layer into a dimensional model designed for reporting, business intelligence, and analytical use cases.

The model consists of two dimensions and one sales fact view.

> Schema note: This catalog describes the expected Gold Layer structure. Column names and data types should be validated against the final SQL Server view definitions before publication.

---

## 1. `gold.dim_customers`

**Purpose:** Provides customer information enriched with demographic and geographic attributes.

**Grain:** One row per customer.

| Column Name | Expected Data Type | Description |
| --- | --- | --- |
| customer_key | BIGINT | Surrogate key identifying each customer in the warehouse. |
| customer_id | INT | Customer identifier from the CRM system. |
| customer_number | NVARCHAR(50) | Business identifier used to reference the customer across source systems. |
| first_name | NVARCHAR(50) | Customer's first name. |
| last_name | NVARCHAR(50) | Customer's last name. |
| country | NVARCHAR(50) | Customer's country of residence. |
| marital_status | NVARCHAR(50) | Standardized marital status. |
| gender | NVARCHAR(50) | Standardized gender attribute. |
| birthdate | DATE | Customer's date of birth. |
| create_date | DATE | Date the customer record was created in the source system. |

**Source tables:** `silver.crm_cust_info`, `silver.erp_cust_az12`, `silver.erp_loc_a101`.

---

## 2. `gold.dim_products`

**Purpose:** Provides product master information enriched with product categories and classifications.

**Grain:** One row per current product.

| Column Name | Expected Data Type | Description |
| --- | --- | --- |
| product_key | BIGINT | Surrogate key identifying each product in the warehouse. |
| product_id | INT | Product identifier from the CRM system. |
| product_number | NVARCHAR(50) | Business identifier used to reference the product. |
| product_name | NVARCHAR(50) | Descriptive name of the product. |
| category_id | NVARCHAR(50) | Identifier of the product category. |
| category | NVARCHAR(50) | Main product category. |
| subcategory | NVARCHAR(50) | Detailed product classification. |
| maintenance | NVARCHAR(50) | Product maintenance indicator. |
| cost | INT | Product cost recorded in the source system. |
| product_line | NVARCHAR(50) | Standardized product line. |
| start_date | DATE | Start date of the current product record. |

**Source tables:** `silver.crm_prd_info`, `silver.erp_px_cat_g1v2`.

---

## 3. `gold.fact_sales`

**Purpose:** Stores sales transaction details and measurable values for revenue, quantity, and sales performance analysis.

**Grain:** One row per source sales order line, subject to source-data validation.

| Column Name | Expected Data Type | Description |
| --- | --- | --- |
| order_number | NVARCHAR(50) | Business identifier of the sales order; may repeat across order lines. |
| product_key | BIGINT | Logical foreign key referencing the product dimension. |
| customer_key | BIGINT | Logical foreign key referencing the customer dimension. |
| order_date | DATE | Date the sales order was placed. |
| shipping_date | DATE | Date the order was shipped. |
| due_date | DATE | Scheduled due date of the order. |
| sales_amount | INT | Total sales value of the order line. |
| quantity | INT | Number of units recorded on the order line. |
| price | INT | Selling price per unit. |

**Source tables:** `silver.crm_sales_details`, `gold.dim_customers`, `gold.dim_products`.

---

## Data Model Relationships

| Dimension | Fact | Join Column | Expected Relationship |
| --- | --- | --- | --- |
| gold.dim_customers | gold.fact_sales | customer_key | One-to-many |
| gold.dim_products | gold.fact_sales | product_key | One-to-many |

These are logical relationships in the analytical model, not necessarily enforced database constraints.

## Data Quality Expectations

- Customer and product surrogate keys should be unique and non-null in their respective dimensions.
- Sales records should be checked for unmatched customer and product keys.
- Sales amounts, quantities, and prices should be validated against applicable business rules.
- Date fields should be checked for validity and logical consistency.
- Dimension joins should not unintentionally multiply sales records.

## Analytical Use Cases

- Sales and revenue performance analysis
- Customer segmentation and purchasing behavior
- Product and category performance analysis
- Geographic sales analysis
- Monthly and yearly sales trends
- Average order value and sales volume analysis

## Data Lineage

```text
CRM / ERP Source Data
        |
        v
Bronze Layer (Raw Data)
        |
        v
Silver Layer (Cleansed and Standardized Data)
        |
        v
Gold Layer (Business-Ready Dimensional Model)
        |
        v
Analytics and Business Intelligence
```
