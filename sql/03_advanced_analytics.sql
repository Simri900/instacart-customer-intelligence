USE InstacartAnalytics;
GO

SELECT TOP 10
    p.product_id,
    p.product_name,
    COUNT_BIG(*) AS total_purchases,
    SUM(CAST(op.reordered AS BIGINT)) AS reorder_count
FROM raw.order_products_prior op
JOIN raw.products p
    ON op.product_id = p.product_id
GROUP BY
    p.product_id,
    p.product_name
ORDER BY total_purchases DESC;
GO

WITH ProductSales AS (
    SELECT
        p.product_id,
        p.product_name,
        d.department,
        COUNT_BIG(*) AS total_purchases
    FROM raw.order_products_prior op
    JOIN raw.products p
        ON op.product_id = p.product_id
    JOIN raw.departments d
        ON p.department_id = d.department_id
    GROUP BY
        p.product_id,
        p.product_name,
        d.department
),
RankedProducts AS (
    SELECT *,
        DENSE_RANK() OVER (
            PARTITION BY department
            ORDER BY total_purchases DESC
        ) AS product_rank
    FROM ProductSales
)
SELECT *
FROM RankedProducts
WHERE product_rank <= 5
ORDER BY department, product_rank;
GO

WITH CustomerOrders AS (
    SELECT
        user_id,
        MAX(order_number) AS total_orders
    FROM raw.orders
    GROUP BY user_id
)
SELECT
    CASE
        WHEN total_orders >= 20 THEN 'Loyal Customers'
        WHEN total_orders >= 10 THEN 'Regular Customers'
        WHEN total_orders >= 5 THEN 'Occasional Customers'
        ELSE 'New / Low Frequency Customers'
    END AS customer_segment,
    COUNT(*) AS customer_count
FROM CustomerOrders
GROUP BY
    CASE
        WHEN total_orders >= 20 THEN 'Loyal Customers'
        WHEN total_orders >= 10 THEN 'Regular Customers'
        WHEN total_orders >= 5 THEN 'Occasional Customers'
        ELSE 'New / Low Frequency Customers'
    END
ORDER BY customer_count DESC;
GO

SELECT
    order_hour_of_day,
    COUNT_BIG(*) AS total_orders,
    COUNT(DISTINCT user_id) AS unique_customers
FROM raw.orders
GROUP BY order_hour_of_day
ORDER BY order_hour_of_day;
GO

WITH ProductReorders AS (
    SELECT
        product_id,
        COUNT_BIG(*) AS total_purchases,
        SUM(CAST(reordered AS BIGINT)) AS reordered_purchases
    FROM raw.order_products_prior
    GROUP BY product_id
)
SELECT TOP 20
    p.product_name,
    pr.total_purchases,
    pr.reordered_purchases,
    CAST(
        100.0 * pr.reordered_purchases /
        NULLIF(pr.total_purchases, 0)
        AS DECIMAL(6,2)
    ) AS reorder_percentage,
    RANK() OVER (
        ORDER BY
            1.0 * pr.reordered_purchases /
            NULLIF(pr.total_purchases, 0) DESC
    ) AS reorder_rank
FROM ProductReorders pr
JOIN raw.products p
    ON pr.product_id = p.product_id
WHERE pr.total_purchases >= 100
ORDER BY reorder_rank;
GO