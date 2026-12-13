# Instacart Customer Intelligence & Market Basket Analytics

## Project Overview

An end-to-end data analytics project exploring customer purchasing behaviour, product performance and reorder patterns using the Instacart Market Basket Analysis dataset.

The solution integrates SQL Server, Microsoft Fabric, Power BI and Azure DevOps to demonstrate data engineering, analytical modelling, business intelligence and project management.

## Technology Stack

- **Database:** Microsoft SQL Server 2022, SQL, SSMS
- **Data Engineering:** Microsoft Fabric, Dataflows Gen2, Fabric Pipelines
- **Data Storage:** Microsoft Fabric Lakehouse
- **Business Intelligence:** Power BI, DAX, Semantic Models
- **Security:** Row-Level Security (RLS), Object-Level Security (OLS)
- **DevOps:** Azure Boards, Azure Repos, Git

## Dataset

The project uses the Instacart Market Basket Analysis dataset, comprising:

- Customers and orders
- Prior order product transactions
- Training order product transactions
- Products
- Aisles
- Departments

The dataset supports analysis of purchasing frequency, product popularity, reorder behaviour and product co-occurrence.

## Project Implementation

### 1. SQL Server – Data Preparation and Analysis

- Created the `InstacartAnalytics` database.
- Loaded and organised raw datasets.
- Created indexes to support analytical queries.
- Developed reporting views and stored procedures.
- Used CTEs, window functions, ranking and aggregations.
- Performed market basket analysis using product-pair co-occurrence.

### 2. Microsoft Fabric – Data Engineering

- Created a Fabric workspace and Lakehouse.
- Configured an on-premises data gateway to connect SQL Server.
- Developed Dataflows Gen2 to transform reporting views.
- Loaded transformed data into Lakehouse tables.
- Orchestrated execution through a Fabric pipeline.

### 3. Power BI – Business Intelligence

- Created a semantic model using transformed Fabric Lakehouse tables.
- Developed DAX measures for customer, product and reorder analysis.
- Built a three-page Power BI report:
  - Overview
  - Product Analysis
  - Customer Analysis
- Analysed customer purchasing behaviour, product performance, reorder rates and department-level purchasing patterns.
- Configured Row-Level Security (RLS) and Object-Level Security (OLS) roles.
- Published the report through a Power BI App.

### 4. Azure DevOps – Project Management and Version Control

- Created an Azure DevOps organisation and project.
- Structured the project backlog using Epics, Issues and Tasks in Azure Boards.
- Created an Azure Repos Git repository.
- Configured local Git version control and connected the repository to VS Code.
- Added and version-controlled six SQL scripts covering data import, indexing, advanced analytics, market basket analysis, stored procedures and data quality checks.
- Committed and pushed project files to the `main` branch.

## Project Status

The SQL Server database and analytical queries, Microsoft Fabric data engineering pipeline, Power BI semantic model and reports, and Azure DevOps project and repository have been developed.

RLS and OLS roles have been configured, with consumer-level security validation still pending. Further project validation and documentation activities remain ongoing.

## Business Objectives

- Understand customer ordering patterns.
- Identify frequently purchased products.
- Analyse product reorder behaviour.
- Examine purchasing trends across departments.
- Identify frequently co-occurring product pairs.

## Important Dataset Limitation

The source dataset does not contain product prices, revenue or profit information. Therefore, the analysis focuses on purchase volumes, reorder behaviour and product associations rather than financial performance.


