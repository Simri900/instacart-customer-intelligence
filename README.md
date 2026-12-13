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

- Created a semantic model using Fabric Lakehouse tables.
- Developed DAX measures and analytical report pages.
- Built dashboards covering:
  - Customer purchasing behaviour
  - Product performance and reorder rates
  - Department-level purchasing patterns
- Configured RLS and OLS roles.
- Published a Power BI App.

### 4. Azure DevOps – Project Management and Version Control

- Created an Azure DevOps organisation and project.
- Structured the project backlog using Epics, Issues and Tasks.
- Created an Azure Repos Git repository.
- Established the `main` branch and initial README.

## Business Objectives

- Understand customer ordering patterns.
- Identify frequently purchased products.
- Analyse product reorder behaviour.
- Examine purchasing trends across departments.
- Identify frequently co-occurring product pairs.

## Important Dataset Limitation

The source dataset does not contain product prices, revenue or profit information. Therefore, the analysis focuses on purchase volumes, reorder behaviour and product associations rather than financial performance.

## Project Status

The SQL Server, Microsoft Fabric and Power BI implementation has been developed. Azure DevOps repository setup and project validation activities are being documented as part of the ongoing project.

