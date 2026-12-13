
USE InstacartAnalytics;
GO

-- Remove previous result table if it exists
IF OBJECT_ID('analytics.product_pair_frequency', 'U') IS NOT NULL
    DROP TABLE analytics.product_pair_frequency;
GO

PRINT 'Starting Market Basket Analysis...';
GO

-- Generate product pairs purchased in the same order
SELECT
    a.product_id AS product_1_id,
    b.product_id AS product_2_id,
    COUNT_BIG(*) AS pair_frequency
INTO analytics.product_pair_frequency
FROM raw.order_products_train a
INNER JOIN raw.order_products_train b
    ON a.order_id = b.order_id
    AND a.product_id < b.product_id
GROUP BY
    a.product_id,
    b.product_id;
GO

PRINT 'Product combinations generated.';
GO

-- Create index for faster reporting
CREATE CLUSTERED INDEX IX_product_pair_frequency
ON analytics.product_pair_frequency
(pair_frequency DESC, product_1_id, product_2_id);
GO

PRINT 'Market Basket Analysis completed.';
GO
