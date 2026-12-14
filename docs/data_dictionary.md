# Data Dictionary – Instacart Customer Intelligence

## 1. Overview

This document describes the four analytical tables stored in the `LH_Instacart` Microsoft Fabric Lakehouse.

The tables are derived from SQL Server reporting views and support customer behaviour, department performance, product performance and reorder analysis.

All columns are nullable in the current Lakehouse schemas.

## 2. Customer_Behavior

**Source:** `reporting.vw_customer_behavior`  
**Grain:** One row per customer.

| Column | Data Type | Description |
|---|---|---|
| `user_id` | Integer | Customer identifier |
| `total_orders` | Integer | Total number of orders placed by the customer |
| `avg_days_between_orders` | Double | Average number of days between consecutive orders |
| `last_order_number` | Integer | Highest order number recorded for the customer |
| `avg_order_day` | Double | Average day-of-week value across the customer's orders |
| `avg_order_hour` | Double | Average hour-of-day value across the customer's orders |

**Analytical use:** Customer ordering frequency, customer segmentation and average ordering patterns.

**Important note:** `avg_order_day` and `avg_order_hour` represent customer-level averages, not order counts by weekday or hour.

## 3. Department_Performance

**Source:** `reporting.vw_department_performance`  
**Grain:** One row per department-and-aisle combination.

| Column | Data Type | Description |
|---|---|---|
| `department_id` | Integer | Department identifier |
| `department` | String | Department name |
| `aisle_id` | Integer | Aisle identifier |
| `aisle` | String | Aisle name within the department |
| `total_purchases` | Long | Total product purchases recorded for the aisle |
| `unique_products` | Integer | Number of distinct products purchased |
| `reorder_count` | Long | Total number of reordered product purchases |

**Analytical use:** Comparing purchase volumes, product variety and reorder activity across departments and aisles.

## 4. Product_Performance

**Source:** `reporting.vw_product_performance`  
**Grain:** One row per product.

| Column | Data Type | Description |
|---|---|---|
| `product_id` | Integer | Product identifier |
| `product_name` | String | Product name |
| `aisle` | String | Aisle associated with the product |
| `department` | String | Department associated with the product |
| `total_purchases` | Long | Total number of purchases recorded for the product |
| `reorder_count` | Long | Number of purchases marked as reorders |
| `reorder_percentage` | Decimal(34,6) | Product-level reorder percentage |

**Analytical use:** Identifying popular products, comparing product purchase volumes and analysing product-level reorder behaviour.

## 5. Product_Reorder

**Source:** `reporting.vw_product_reorder`  
**Grain:** One row per product.

| Column | Data Type | Description |
|---|---|---|
| `product_id` | Integer | Product identifier |
| `total_purchases` | Long | Total number of purchases recorded for the product |
| `reorder_count` | Long | Number of purchases marked as reorders |
| `reorder_rate` | Decimal(34,6) | Product-level reorder rate |

**Analytical use:** Evaluating product reorder behaviour and calculating aggregate reorder metrics.

## 6. Semantic Model Relationships

The Power BI semantic model, `SM_Instacart_Analytics`, contains the four analytical tables.

The following relationship is configured:

| Primary Table | Related Table | Key | Cardinality |
|---|---|---|---|
| Product_Performance | Product_Reorder | `product_id` | One-to-one |

The relationship is active and uses bidirectional cross-filtering.

`Customer_Behavior` and `Department_Performance` remain separate in the model because they represent different analytical grains.

## 7. Important Analytical Definitions

### Product Reorder Rate

The product-level reorder rate is calculated as:

`reorder_count / total_purchases`

### Weighted Overall Reorder Rate

The overall reorder rate is calculated using aggregate counts:

`SUM(reorder_count) / SUM(total_purchases)`

This differs from taking a simple average of individual product reorder rates