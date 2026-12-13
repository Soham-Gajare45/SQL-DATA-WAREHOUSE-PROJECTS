
# End-to-End SQL Data Warehouse Project

![SQL Server](https://img.shields.io/badge/SQL%20Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
![Data Warehouse](https://img.shields.io/badge/Data%20Warehouse-0078D4?style=for-the-badge)
![ETL](https://img.shields.io/badge/ETL-Pipeline-orange?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Completed-success?style=for-the-badge)

## 📌 Project Overview

This project demonstrates the successful implementation of an end-to-end data warehouse using Microsoft SQL Server, covering data ingestion, ETL development, data cleansing, data transformation, dimensional modeling, and data quality validation.

The warehouse integrates data from CRM and ERP source systems into a centralized, structured, and business-ready data model designed to support analytical reporting and data-driven decision-making.

---

## 🎯 Project Objectives

- Develop a centralized and structured data warehouse.
- Integrate data from multiple source systems.
- Implement ETL pipelines using SQL stored procedures.
- Clean, standardize, and transform raw data.
- Identify and resolve data quality issues.
- Design a business-ready dimensional data model.
- Enable efficient analytical querying and reporting.

---

## 🏗️ Data Warehouse Architecture

The project implements a three-layer Medallion Architecture consisting of Bronze, Silver, and Gold layers.

### Bronze Layer — Raw Data

- Imported raw data from CRM and ERP source systems.
- Preserved the original source data structure.
- Created staging tables for initial data ingestion.
- Implemented bulk data loading using SQL Server.

### Silver Layer — Cleaned and Transformed Data

- Removed duplicate and inconsistent records.
- Handled missing and invalid values.
- Standardized categorical data.
- Corrected data types and formatting issues.
- Applied business rules and data transformations.
- Implemented stored procedures for repeatable data loading.
- Performed data quality validation.

### Gold Layer — Business-Ready Data

- Integrated cleaned data from multiple source systems.
- Developed fact and dimension views.
- Implemented a Star Schema data model.
- Established relationships between business entities.
- Created structured datasets for analytical reporting.

---

## 🔄 ETL Pipeline

The ETL pipeline was developed using T-SQL to ensure structured and repeatable data processing.

| Stage | Implementation |
|---|---|
| Extract | CRM and ERP source datasets |
| Load | Raw data ingestion into the Bronze Layer |
| Transform | Data cleansing and standardization in the Silver Layer |
| Integrate | Combining transformed data from multiple sources |
| Model | Fact and dimension views in the Gold Layer |
| Validate | Data quality and integrity checks |
| Deliver | Business-ready datasets for analytics |

---

## 🧱 Data Modeling

The Gold Layer implements a Star Schema to simplify analytical queries and business reporting.

### Fact Table

- **fact_sales:** Contains sales transactions, quantities, prices, sales amounts, and related business keys.

### Dimension Tables

- **dim_customers:** Contains customer information, demographic attributes, and customer identifiers.
- **dim_products:** Contains product information, categories, costs, and related product attributes.

The dimensional model enables efficient analysis of sales performance, customer behavior, and product performance.

---

## 🔍 Data Quality & Validation

Data quality checks were implemented throughout the warehouse development process to improve data accuracy, consistency, and reliability.

The validation process includes:

- NULL and missing value checks.
- Duplicate record identification.
- Primary key uniqueness validation.
- Referential integrity checks.
- Date and numeric value validation.
- Data type consistency checks.
- Unwanted whitespace detection.
- Categorical value standardization.
- Business rule validation.

---

## 🛠️ Tools & Technologies

| Technology | Purpose |
|---|---|
| Microsoft SQL Server | Database development and data warehousing |
| T-SQL | ETL, data transformation, and querying |
| SSMS | Database management and development |
| CSV Files | Source data ingestion |
| Draw.io | Architecture and data model documentation |
| GitHub | Version control and project documentation |

---

## 💻 Technical Skills Demonstrated

- Database Design
- Data Warehouse Development
- ETL Pipeline Development
- Medallion Architecture
- Dimensional Modeling
- Star Schema Design
- Data Cleaning and Transformation
- Data Integration
- Stored Procedures
- SQL Views
- Joins and Subqueries
- Window Functions
- Common Table Expressions (CTEs)
- Data Quality Validation
- Business Logic Implementation

---

## 📊 Business Applications

The completed data warehouse provides a reliable foundation for analyzing:

- Overall sales and revenue performance.
- Monthly and yearly sales trends.
- Customer purchasing behavior.
- Product and category performance.
- Customer and product segmentation.
- Business performance over time.
- Key performance indicators (KPIs).

---

## 📂 Repository Structure

    SQL-DATA-WAREHOUSE-PROJECTS/
    │
    ├── datasets/
    │   ├── source_crm/
    │   └── source_erp/
    │
    ├── scripts/
    │   ├── bronze/
    │   │   ├── ddl_bronze.sql
    │   │   └── proc_load_bronze.sql
    │   │
    │   ├── silver/
    │   │   ├── ddl_silver.sql
    │   │   └── proc_load_silver.sql
    │   │
    │   └── gold/
    │       └── ddl_gold.sql
    │
    ├── tests/
    │   ├── quality_checks_silver.sql
    │   └── quality_checks_gold.sql
    │
    ├── docs/
    │   ├── Data Architecture
    │   ├── Data Flow Diagram
    │   ├── Data Model
    │   ├── Data Catalog
    │   └── Naming Conventions
    │
    └── README.md

---

## 📚 Project Documentation

The project includes supporting documentation to explain the warehouse architecture, data flow, data model, and development standards.

- **Data Architecture:** Overview of the Bronze, Silver, and Gold layers.
- **Data Flow Diagram:** Movement of data from source systems to analytical datasets.
- **Data Model:** Relationships between fact and dimension entities.
- **Data Catalog:** Description of tables, columns, and business attributes.
- **Naming Conventions:** Standardized naming practices for database objects.

---

## 🚀 Project Outcomes

The successful completion of this project resulted in:

- A centralized SQL-based data warehouse.
- Structured ETL pipelines using stored procedures.
- Cleaned and standardized CRM and ERP datasets.
- A business-ready dimensional data model.
- Data quality and integrity validation scripts.
- A documented foundation for advanced analytics and business intelligence.

---

## 🔗 Related Project

### SQL Data Analytics Project

A complementary analytics project covering Exploratory Data Analysis (EDA), Advanced Analytics, sales performance, customer segmentation, product analysis, and business reporting using SQL.

[Explore My GitHub Portfolio](https://github.com/Soham-Gajare45)

---

## 🙏 Acknowledgements

This project was developed as part of my practical SQL and data warehousing learning journey, following the guidance and project framework provided by Data With Baraa.

---

## 👨‍💻 About the Author

### Soham Gajare

**B.Com Graduate | MIS Executive | Aspiring Data Analyst**

I am passionate about data analytics, business intelligence, and transforming complex datasets into meaningful business insights.

My interests include building structured data solutions, analyzing business performance, and solving real-world business problems through data-driven approaches.

**Core Skills:**

- Advanced Excel
- SQL Server & T-SQL
- Data Analytics
- Data Warehousing
- ETL Development
- Data Cleaning & Transformation
- Data Modeling
- Business Reporting

**Career Interests:**

Data Analytics | Product Analytics | Financial Analytics | Business Intelligence

[![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Soham-Gajare45)

---

## ⭐ Project Status

**Completed**

This project represents a practical implementation of modern data warehousing principles, demonstrating the ability to transform raw source data into structured, reliable, and analytics-ready information.

If you find this project useful, feel free to star the repository.
