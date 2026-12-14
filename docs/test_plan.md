# Test Plan – Instacart Customer Intelligence & Market Basket Analytics

## 1. Objective

This document defines the test scenarios and validation procedures for the Instacart Customer Intelligence analytics solution.

The objective is to verify data quality, SQL analytical outputs, Microsoft Fabric data integration, Power BI reporting and configured security roles.

## 2. Testing Scope

Testing covers the following components:

1. SQL Server database and analytical queries.
2. Microsoft Fabric Dataflow Gen2 and ETL pipeline.
3. Fabric Lakehouse tables and semantic model.
4. Power BI reports, DAX measures and security configuration.

## 3. Test Environment

| Component | Environment |
|---|---|
| Database | InstacartAnalytics |
| Database Platform | Microsoft SQL Server 2022 |
| Data Engineering | Microsoft Fabric |
| Workspace | Instacart_Customer_Analytics |
| Lakehouse | LH_Instacart |
| Dataflow | DF_Instacart_Transform |
| Pipeline | PL_Instacart_ETL |
| Semantic Model | SM_Instacart_Analytics |
| Power BI Report | RPT_Instacart_Customer_Intelligence |
| Version Control | Azure Repos |

## 4. Test Scenarios

### 4.1 SQL Server Testing

| Test ID | Test Scenario | Expected Result |
|---|---|---|
| SQL-01 | Verify raw table record counts | Record counts match the loaded source datasets |
| SQL-02 | Verify reporting view execution | All four reporting views execute successfully |
| SQL-03 | Validate customer behaviour metrics | Customer-level metrics are returned correctly |
| SQL-04 | Validate product reorder calculations | Reorder counts and rates are calculated correctly |
| SQL-05 | Validate department performance | Department and aisle purchase metrics are returned |
| SQL-06 | Validate market basket analysis | Product pairs and co-occurrence counts are generated |
| SQL-07 | Execute stored procedures | Procedures return results for valid input parameters |
| SQL-08 | Execute data quality checks | Data quality checks execute and report detected issues |

### 4.2 Microsoft Fabric Testing

| Test ID | Test Scenario | Expected Result |
|---|---|---|
| FAB-01 | Verify SQL Server gateway connection | Gateway connection is available |
| FAB-02 | Execute Dataflow Gen2 | Dataflow completes successfully |
| FAB-03 | Validate Lakehouse destinations | Four analytical tables are available |
| FAB-04 | Validate transformed table schemas | Column names and data types match the documented schemas |
| FAB-05 | Execute Fabric pipeline | Pipeline completes successfully |
| FAB-06 | Validate semantic model tables | All four analytical tables are available in the model |

### 4.3 Power BI Testing

| Test ID | Test Scenario | Expected Result |
|---|---|---|
| PBI-01 | Validate Total Customers measure | Distinct customer count is calculated |
| PBI-02 | Validate Average Orders per Customer | Average customer order count is calculated |
| PBI-03 | Validate Overall Product Reorder Rate | Weighted reorder rate is calculated correctly |
| PBI-04 | Validate Average Days Between Orders | Average ordering interval is calculated |
| PBI-05 | Validate report navigation | All three report pages are accessible |
| PBI-06 | Validate product analysis visuals | Product purchase and reorder metrics are displayed |
| PBI-07 | Validate Power BI App | Published App opens and displays the report |

### 4.4 Security Testing

| Test ID | Test Scenario | Expected Result |
|---|---|---|
| SEC-01 | Verify Customer_Restricted RLS role configuration | Customer filter is configured for user_id 12345 |
| SEC-02 | Verify Product_Only OLS role configuration | Customer_Behavior metadata is restricted for the role |
| SEC-03 | Validate RLS with a separate consumer account | Only permitted customer data is visible |
| SEC-04 | Validate OLS with a separate consumer account | Restricted table metadata is not accessible |

**Security testing note:** The RLS and OLS roles have been configured, but consumer-level validation is pending. SEC-03 and SEC-04 must remain Not Run until tested with an appropriate non-admin account.

## 5. Test Execution Record

Use the following statuses:

- Not Run – Test has not been executed.
- Pass – Actual result matches expected result.
- Fail – Actual result does not match expected result.
- Blocked – Test cannot be executed because of an unresolved dependency.

| Test ID | Status | Actual Result | Evidence / Notes |
|---|---|---|---|
| SQL-01 | Pass | All six raw table counts matched expected values (37,344,032 total records). | Validated in SSMS against InstacartAnalytics. |
| SQL-02 | Pass | All four reporting views executed successfully and returned records. | All four reporting views executed successfully. Product view reconciliation identified eight products present only in training transactions (nine purchases, zero prior purchases and zero reorders). Difference is expected due to source coverage; no data correction required.|
| SQL-03 | Pass | 206,209 distinct customers and 206,209 view rows; minimum orders 4, maximum orders 100; average days between orders 15.4487. | Validated customer view metrics in SSMS; average matches Power BI measure. |
| SQL-04 | Pass | Independently recalculated purchase counts, reorder counts and reorder rates for 20 sampled products. All 20 matched the reporting view. | SSMS validation against combined prior and training transactions; sample of 20 products. |
| SQL-05 | Pass | All 134 department-and-aisle combinations matched independently calculated purchase counts, distinct product counts and reorder counts. Zero mismatches. | Validated against combined prior and training transactions in SSMS. |
| SQL-06 | Pass | Verified 5,711,806 distinct product pairs. The highest-frequency pair was Bag of Organic Bananas and Organic Strawberries, with 3,074 co-occurrences. Large Lemon and Organic Avocado had 1,349 co-occurrences. | Validated against analytics.product_pair_frequency in SSMS. |
| SQL-07 | Pass | Both stored procedures executed successfully. Customer summary returned results for UserID 1; department procedure returned the requested top 10 products for DepartmentID 1. | Executed in SSMS with valid parameters. |
| SQL-08 | Pass | All six implemented data quality checks returned zero issues: duplicate order IDs, missing product names, invalid product references, invalid order references, invalid reorder values and missing user IDs. | Executed 06_data_quality_checks.sql successfully in SSMS. Reference and reorder checks cover prior transactions only. | |
| FAB-01 | Pass | Gateway connection available | |
| FAB-02 | Pass | Dataflow execution succeeded | |
| FAB-03 | Pass | All four Lakehouse tables contain the same number of rows as their SQL Server source views: 206,209; 134; 49,677; 49,685 respectively. | Verified using Spark SQL COUNT(*) queries in LH_Instacart. |
| FAB-04 | Pass | Four table schemas inspected | |
| FAB-05 | Pass | Pipeline execution succeeded | |
| FAB-06 | Pass | Four semantic model tables available | |
| PBI-01 | Pass | Measure created and displayed | |
| PBI-02 | Pass | Measure created and displayed | |
| PBI-03 | Pass | Weighted reorder rate displayed as 59.01% | |
| PBI-04 | Pass | Measure displayed as 15.45 days | |
| PBI-05 | Pass | Three report pages created | |
| PBI-06 | Pass | Product analysis visuals created | |
| PBI-07 | Pass | Power BI App published and opened | |
| SEC-01 | Pass | Role and customer filter configured | |
| SEC-02 | Pass | Role and metadata restriction configured | |
| SEC-03 | Not Run | Pending consumer-level validation | |
| SEC-04 | Not Run | Pending consumer-level validation | |

**Execution record qualification:** Existing Pass entries record implementation or configuration checks already observed during project development. They do not imply that every underlying calculation or security behaviour has undergone independent end-to-end testing.


## 6. Independent Power BI Measure Validation

Seven Power BI measures were independently validated against SQL aggregations executed on the corresponding Fabric Lakehouse tables.

| Test ID | Measure | Lakehouse SQL Result | Power BI Display | Status |
|---|---|---:|---:|---|
| PBI-08 | Total Customers | 206,209 | 206K | Pass |
| PBI-09 | Average Orders per Customer | 16.590367 | 16.59 | Pass |
| PBI-10 | Total Products | 49,677 | 50K | Pass |
| PBI-11 | Overall Product Reorder Rate | 59.01% | 59.01% | Pass |
| PBI-12 | Average Days Between Orders | 15.448686 | 15.45 days | Pass |
| PBI-13 | Total Reorders | 19,955,360 | 20M | Pass |
| PBI-14 | Average Product Reorder Rate | 36.844365% | 36.84% | Pass |
| PBI-15 | Pass | Selecting a department bar updated other report visuals. | Verified cross-filtering on the Overview page. |

**Validation notes:**

- Customer and product counts were validated using distinct counts.
- Average customer metrics were validated using SQL AVG() aggregations.
- Overall Product Reorder Rate was validated using aggregate reorder counts divided by aggregate purchases.
- Average Product Reorder Rate was validated using the average of individual product reorder rates.
- Total Reorders was validated using SUM(reorder_count).

**Calculation distinction:** Overall Product Reorder Rate (59.01%) is a weighted aggregate across purchases, whereas Average Product Reorder Rate (36.84%) is the unweighted average of individual product reorder rates.

**Execution qualification:** These checks independently validate the seven listed measures against Lakehouse SQL calculations. They do not establish that every report visual, filter interaction, or security role has undergone independent end-to-end testing.


## 7. Testing Limitations

- Azure DevOps Test Plans is not available under the current limited licence.
- Test cases are documented and tracked in this repository rather than executed through Azure Test Plans.
- RLS and OLS consumer-level validation requires a separate non-admin test account.
- SQL test scenarios must be executed and their actual results recorded before being marked Pass.

## 8. Conclusion

This test plan establishes a structured approach to validating the Instacart Customer Intelligence analytics solution across SQL Server, Microsoft Fabric and Power BI.

It distinguishes completed implementation checks from pending validation activities to maintain accurate project documentation.