
USE InstacartAnalytics;
GO

PRINT 'Starting data quality checks';
GO

-- 1. Check duplicate order IDs
SELECT
    COUNT(*) AS duplicate_order_ids
FROM (
    SELECT order_id
    FROM raw.orders
    GROUP BY order_id
    HAVING COUNT(*) > 1
) d;
GO

-- 2. Check missing product names
SELECT COUNT(*) AS missing_product_names
FROM raw.products
WHERE product_name IS NULL
   OR LTRIM(RTRIM(product_name)) = '';
GO

-- 3. Check invalid product references
SELECT COUNT_BIG(*) AS invalid_product_references
FROM raw.order_products_prior op
LEFT JOIN raw.products p
    ON op.product_id = p.product_id
WHERE p.product_id IS NULL;
GO

-- 4. Check invalid order references
SELECT COUNT_BIG(*) AS invalid_order_references
FROM raw.order_products_prior op
LEFT JOIN raw.orders o
    ON op.order_id = o.order_id
WHERE o.order_id IS NULL;
GO

-- 5. Check invalid reorder values
SELECT COUNT_BIG(*) AS invalid_reorder_values
FROM raw.order_products_prior
WHERE reordered NOT IN (0,1);
GO

-- 6. Check missing user IDs
SELECT COUNT(*) AS missing_user_ids
FROM raw.orders
WHERE user_id IS NULL;
GO

PRINT 'Data quality checks completed';
GO
