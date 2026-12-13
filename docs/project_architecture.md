# Project Architecture

## 1. Overview

The Instacart Customer Intelligence & Market Basket Analytics project uses SQL Server, Microsoft Fabric and Power BI to build an end-to-end analytics solution.

The architecture consists of data ingestion, SQL-based data preparation, cloud data transformation, analytical modelling and business intelligence reporting.

## 2. Architecture Flow

```text
Instacart Market Basket Analysis Dataset
                 |
                 v
          Raw CSV Files
                 |
                 v
       Microsoft SQL Server 2022
                 |
                 v
       SQL Reporting Views
                 |
                 v
       On-Premises Data Gateway
                 |
                 v
       Microsoft Fabric Dataflow Gen2
                 |
                 v
          Fabric Lakehouse
                 |
                 v
       Power BI Semantic Model
                 |
                 v
        Power BI Analytical Report
                 |
                 v
             Power BI App
```

## 3. Component Description

### 3.1 Data Source

The project uses the Instacart Market Basket Analysis dataset, containing customer orders, product transactions, products, aisles and departments.

The raw CSV files are loaded into SQL Server for structured storage and analysis.

### 3.2 SQL Server – Data Preparation

Microsoft SQL Server 2022 is used for data storage and analytical processing.

Key activities include:
- Loading raw CSV datasets into database tables.
- Creating indexes to support analytical queries.
- Developing reporting views for customer, product and department analysis.
- Applying SQL aggregations, CTEs and window functions.
- Performing product-pair co-occurrence analysis.
- Creating stored procedures and data quality checks.

### 3.3 Microsoft Fabric – Data Engineering

Microsoft Fabric is used to transform and store analytical datasets.

Components:

- **On-Premises Data Gateway:** Connects the local SQL Server database to Microsoft Fabric.
- **Dataflows Gen2:** Retrieves and transforms four SQL reporting views.
- **Lakehouse:** Stores the transformed analytical tables.
- **Fabric Pipeline:** Orchestrates the Dataflow Gen2 execution.

The pipeline is named `PL_Instacart_ETL`, and the Dataflow is named `DF_Instacart_Transform`.

### 3.4 Power BI – Analytical Modelling

The Fabric Lakehouse tables are used to create the Power BI semantic model.

The model contains four analytical tables:
- Customer_Behavior
- Department_Performance
- Product_Performance
- Product_Reorder

DAX measures support customer, product and reorder analysis.

### 3.5 Reporting and Security

The Power BI report contains three pages:

1. Overview
2. Product Analysis
3. Customer Analysis

RLS and OLS roles have been configured in the semantic model. Consumer-level security validation remains pending.

The report is published through the `Instacart_Customer_Analytics` Power BI App.

## 4. Azure DevOps

Azure DevOps supports project management and version control.

- Azure Boards manages the project backlog through Epics, Issues and Tasks.
- Azure Repos stores the project README and SQL scripts.
- Git provides local version control and synchronisation with the remote repository.

## 5. End-to-End Data Flow

1. Raw Instacart CSV files are loaded into SQL Server.
2. SQL scripts prepare the data and create analytical reporting views.
3. Microsoft Fabric connects to SQL Server through the on-premises gateway.
4. Dataflows Gen2 transform the reporting views and load the results into the Lakehouse.
5. A Fabric pipeline orchestrates Dataflow execution.
6. Power BI uses the Lakehouse tables to build the semantic model.
7. DAX measures support interactive report analysis.
8. The report is published as a Power BI App.

## 6. Dataset Limitation

The source dataset does not contain product prices or financial transaction values. Consequently, the solution focuses on purchase volumes, reorder behaviour, customer ordering patterns and product co-occurrence rather than revenue or profitability.