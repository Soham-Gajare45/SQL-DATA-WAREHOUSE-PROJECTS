# Naming Conventions

- Use descriptive, lowercase snake_case names for SQL objects.
- Use Bronze, Silver and Gold schemas consistently with the database.
- Bronze and Silver tables retain source prefixes: `crm_` and `erp_`.
- Gold dimensions use `dim_`; fact views use `fact_`.
- Surrogate keys use the `_key` suffix; source identifiers use `_id` where applicable.
- ETL procedures use `load_` followed by the layer name.
- Warehouse audit columns use the `dwh_` prefix.
- SQL filenames describe their purpose, e.g. `ddl_bronze.sql`, `proc_load_silver.sql`, `quality_checks_gold.sql`.
