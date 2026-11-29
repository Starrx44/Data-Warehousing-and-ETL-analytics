# Modern Data Warehouse Project 🏢

## Introduction

Welcome to the Data Warehouse and Analytics Project repository! 🚀

This project demonstrates a comprehensive data warehousing and analytics solution using the **Medallion Architecture** pattern. It showcases best practices in ETL pipelines, data modeling, and analytics.

## Project Overview

This project involves:

- **Data Architecture**: Designing a Modern Data Warehouse Using Medallion Architecture (Bronze, Silver, and Gold layers)
- **ETL Pipelines**: Extracting, transforming, and loading data from source systems into the warehouse
- **Data Modeling**: Developing fact and dimension tables optimized for analytical queries
- **Analytics & Reporting**: Creating SQL-based reports and dashboards for actionable insights

## Data Architecture

The data architecture follows **Medallion Architecture** with three distinct layers:

### Bronze Layer - Stores raw data as-is from source systems (CRM & ERP), maintaining data integrity and serving as the single source of truth.

### Silver Layer - Applies data cleansing, standardization, and validation rules to prepare high-quality data for analytics.

### Gold Layer - Contains business-ready data modeled into a star schema with fact and dimension tables, optimized for reporting and BI tools.

## Repository Structure

```
Data_Warehouse_ETL_Analytics/
├── README.md                          # Project documentation
├── LICENSE                            # License file
├── SQL/
│   ├── pipelines/
│   │   ├── 00_init_DB.sql            # Database initialization
│   │   ├── Bronze/
│   │   │   ├── bronze_DDL.sql
│   │   │   └── bronze_StoredProcedure.sql
│   │   ├── Silver/
│   │   │   ├── silver_DDL.sql
│   │   │   └── silver_StoredProcedures.sql
│   │   └── Gold/
│   │       └── gold_views.sql
│   ├── Analysis/
│   │   ├── 00_init_DB.sql
│   │   ├── Exploratory_Data_Analysis.sql
│   │   └── Advanced_Data_Analysis/
│   └── Tests/
│       ├── silver_qualityChecks
│       └── gold_qualityChecks
├── Data/
│   ├── Source/
│   │   ├── source_crm/
│   │   │   ├── cust_info.csv
│   │   │   ├── prd_info.csv
│   │   │   └── sales_details.csv
│   │   └── source_erp/
│   │       ├── CUST_AZ12.csv
│   │       ├── LOC_A101.csv
│   │       └── PX_CAT_G1V2.csv
└── docs


## Getting Started

Follow these steps to run the project locally:

### Prerequisites

- **SQL Server** (2016 or later)
- **SQL Server Management Studio (SSMS)** or any SQL client tool
- **Git** installed on your machine

### Installation Steps

1. **Clone the Repository**
   ```bash
   git clone https://github.com/OmprakashMohanty/Data_Warehouse_ETL_Analytics.git
   cd Data_Warehouse_ETL_Analytics
   ```

2. **Initialize Database**
   ```bash
   # Execute in SSMS: SQL/pipelines/00_init_DB.sql
   ```

3. **Build Bronze Layer**
   ```bash
   # Execute in order:
   # 1. SQL/pipelines/Bronze/bronze_DDL.sql
   # 2. SQL/pipelines/Bronze/bronze_StoredProcedure.sql
   # 3. Load CSV data from Data/Source/ directory
   ```

4. **Build Silver Layer**
   ```bash
   # Execute in order:
   # 1. SQL/pipelines/Silver/silver_DDL.sql
   # 2. SQL/pipelines/Silver/silver_StoredProcedures.sql
   ```

5. **Build Gold Layer**
   ```bash
   # Execute: SQL/pipelines/Gold/gold_views.sql
   ```

6. **Run Quality Checks**
   ```bash
   # Execute quality validation scripts from SQL/Tests/ directory
   ```

7. **Execute Analytics**
   ```bash
   # Run analytical queries from SQL/Analysis/ directory
   ```

### Verification

Verify the setup is complete:

```sql
-- Check all databases and tables created
SELECT * FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA IN ('bronze', 'silver', 'gold');
```

## Key Features

- ✅ **Scalable Architecture**: Medallion pattern supports growth and complexity
- ✅ **Data Quality**: Multiple layers ensure data integrity and validation
- ✅ **Analytics-Ready**: Gold layer optimized for reporting and BI tools
- ✅ **Best Practices**: Follows industry standards for data warehousing
- ✅ **Well-Organized**: Modular structure for easy maintenance and scalability


## Project Structure Details

### Source Data
- **source_crm/**: Customer Relationship Management data (customers, products, sales)
- **source_erp/**: Enterprise Resource Planning data (customer, location, category)

### SQL Scripts
- **pipelines/**: ETL transformation logic organized by layer
- **Analysis/**: Exploratory and advanced analytical queries
- **Tests/**: Data quality validation checks



**CREATED BY OMPRAKASH MOHANTY**  
**NIT ROURKELA**
