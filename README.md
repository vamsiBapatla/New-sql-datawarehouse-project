# 🚀 Data Engineering & ETL Project

Welcome to my Data Engineering and ETL project!

This repository documents my journey of designing and developing a practical **ETL (Extract, Transform, Load) pipeline** using SQL Server, Data Warehousing concepts, and modern Data Engineering practices.

The main objective is to understand how data moves from different source systems, how it is extracted, transformed, integrated, and loaded, and how it eventually becomes reliable, business-ready information for analytics and reporting.

Throughout this project, I will focus on both the technical implementation and the architectural decisions behind building a structured and maintainable data platform.

---

## 📌 Project Overview

The project covers the following key areas:

| Area | Description |
|---|---|
| ETL Development | Data extraction, parsing, transformation, and loading |
| Data Architecture | Understanding and designing data flow and integration |
| Data Warehousing | Implementing structured data warehouse solutions |
| Medallion Architecture | Organising data into Bronze, Silver, and Gold layers |
| Data Transformation | Cleansing, standardisation, mapping, and enrichment |
| Data Modelling | Star Schema, Snowflake Schema, Facts, and Dimensions |
| SQL Server | Developing database objects and ETL stored procedures |
| Data Quality | Applying validation rules and maintaining data consistency |
| Analytics & Reporting | Preparing business-ready data for reporting and visualisation |
| Git & Documentation | Version control and project documentation |

---

## 🏗️ Data Architecture

An important part of this project is understanding different data architecture approaches and selecting the right architecture based on business and technical requirements.

The following architectural approaches will be explored:

### 1. Inmon Approach

A top-down approach to Data Warehousing.

```text
Source Systems
      |
      v
   Staging
      |
      v
Enterprise Data Warehouse (3NF)
      |
      v
   Data Marts
      |
      v
Analytics & Reporting
```

### 2. Kimball Approach

A bottom-up approach that focuses on dimensional modelling and building data marts to support business reporting.

```text
Source Systems
      |
      v
   Staging
      |
      v
   Data Marts
      |
      v
Analytics & Reporting
```

### 3. Data Vault Approach

An approach designed to provide flexibility, scalability, historical tracking, and auditability through structured data warehouse layers.

```text
Source Systems
      |
      v
   Staging
      |
      v
Raw Data Vault
      |
      v
Business Data Vault
      |
      v
   Data Marts
      |
      v
Analytics & Reporting
```

### 4. Medallion Architecture

This will be the primary architectural approach implemented in this project.

It separates data processing into three logical layers:

```text
Source Systems
      |
      v
+------------------+
|   BRONZE LAYER   |
|   Raw Data       |
+------------------+
      |
      v
+------------------+
|   SILVER LAYER   |
| Clean & Standard |
+------------------+
      |
      v
+------------------+
|    GOLD LAYER    |
| Business Ready   |
+------------------+
      |
      v
Analytics & Reporting
```

---

## 🥉 Medallion Architecture – Implementation

Each layer will have a clearly defined responsibility to ensure that transformations are applied in the right place without unnecessary duplication.

### Bronze Layer – Raw Data

- Stores data as received from source systems.
- Maintains the original structure and content.
- No business transformations are applied.
- Acts as the initial landing and staging layer.
- Source system names are retained in database object naming.

### Silver Layer – Cleaned & Standardised Data

- Performs data cleansing and validation.
- Standardises formats and data types.
- Handles normalisation and data mapping.
- Applies data quality rules.
- Prepares reliable and consistent data for the Gold layer.
- Retains source system identification where appropriate.

### Gold Layer – Business-Ready Data

- Integrates data from multiple source systems.
- Applies business rules and calculations.
- Creates aggregations and analytical datasets.
- Implements dimensional models such as Star Schema and Snowflake Schema.
- Provides Facts, Dimensions, and reporting views.
- Makes data available for business users, analysts, and reporting solutions.

---

## 🔄 ETL Development

The ETL process will be divided into three main stages.

### 1. Extract

Focus areas:

- Full data extraction.
- Incremental data extraction.
- Extracting data from different source systems.
- Parsing and processing source files.
- Handling different data structures.

### 2. Transform

Focus areas:

- Data cleansing.
- Data standardisation.
- Data normalisation.
- Data type conversions.
- Column mapping and derivation.
- Data enrichment.
- Data quality validation.
- Applying appropriate transformation rules at each architectural layer.

### 3. Load

The project will primarily focus on batch processing rather than real-time streaming.

Loading techniques include:

- Full Load (Truncate and Insert).
- Slowly Changing Dimensions (SCD).
- SCD Type 0 – Retain original values.
- SCD Type 1 – Overwrite existing values.
- SCD Type 2 – Maintain historical changes.

The initial project scope will focus mainly on the latest available dataset, without implementing historical tracking unless required.

---

## 🗄️ Data Modelling

Data modelling will be an important part of preparing the Gold layer for analytics and reporting.

The modelling approach will depend on the business requirements.

Key concepts include:

- Fact Tables.
- Dimension Tables.
- Star Schema.
- Snowflake Schema.
- Data Aggregations.
- Semantic Models.

The objective is to create well-structured data models that are easy to understand, query, maintain, and consume.

---

## 🛠️ SQL Server Development Standards

To maintain consistency and readability, the project will follow standard naming conventions and development practices.

### Naming Conventions

The project will use `snake_case` for database objects, schemas, tables, columns, and calculations.

Examples:

```sql
customer_details
sales_orders
product_category
total_sales_amount
```

**General Rules:**

- Use meaningful and descriptive names.
- Avoid SQL reserved keywords.
- Maintain consistent naming across all layers.
- Avoid unnecessary abbreviations.

### Layer-Based Naming

| Layer | Naming Convention | Example |
|---|---|---|
| Bronze | Source system prefix | `crm_customers` |
| Silver | Source system prefix | `crm_customers` |
| Gold | Business-oriented naming | `dim_customer`, `fact_sales` |

The Gold layer will avoid source-system-specific prefixes because its objects may integrate data from multiple systems.

### Column Naming

- Primary and foreign key columns will follow a consistent naming convention.
- Key columns will use the relevant table name followed by `_key`.
- Data Warehouse metadata columns will use the `dwh_` prefix.

Examples:

```sql
customer_key
product_key
dwh_load_date
dwh_source_system
dwh_create_date
```

### Stored Procedures

Stored procedures will follow a consistent
