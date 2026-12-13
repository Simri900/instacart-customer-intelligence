
USE InstacartAnalytics;
GO

-- Procedure 1: Customer purchase summary
CREATE OR ALTER PROCEDURE analytics.usp_CustomerSummary
    @UserID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        user_id,
        COUNT(*) AS total_orders,
        MAX(order_number) AS highest_order_number,
        AVG(CAST(days_since_prior_order AS FLOAT))
            AS avg_days_between_orders,
        MAX(order_dow) AS latest_recorded_order_day
    FROM raw.orders
    WHERE user_id = @UserID
    GROUP BY user_id;
END;
GO

-- Procedure 2: Top products by department
CREATE OR ALTER PROCEDURE analytics.usp_TopProductsByDepartment
    @DepartmentID INT,
    @TopN INT = 10
AS
BEGIN
    SET NOCOUNT ON;

    SELECT TOP (@TopN)
        d.department,
        p.product_name,
        COUNT_BIG(*) AS total_purchases,
        SUM(CAST(op.reordered AS BIGINT)) AS reorder_count
    FROM raw.order_products_prior op
    INNER JOIN raw.products p
        ON op.product_id = p.product_id
    INNER JOIN raw.departments d
        ON p.department_id = d.department_id
    WHERE d.department_id = @DepartmentID
    GROUP BY
        d.department,
        p.product_name
    ORDER BY total_purchases DESC;
END;
GO
