
USE InstacartAnalytics;
GO

PRINT 'Creating analytical indexes...';
GO

-- Orders: customer purchase history
CREATE NONCLUSTERED INDEX IX_orders_user_id
ON raw.orders (user_id, order_number)
INCLUDE (order_dow, order_hour_of_day, days_since_prior_order);
GO

-- Prior orders: order-level joins
CREATE NONCLUSTERED INDEX IX_prior_order_id
ON raw.order_products_prior (order_id, product_id);
GO

-- Prior orders: product-level analysis
CREATE NONCLUSTERED INDEX IX_prior_product_id
ON raw.order_products_prior (product_id)
INCLUDE (reordered);
GO

-- Training orders: order-level joins
CREATE NONCLUSTERED INDEX IX_train_order_id
ON raw.order_products_train (order_id, product_id);
GO

-- Training orders: product-level analysis
CREATE NONCLUSTERED INDEX IX_train_product_id
ON raw.order_products_train (product_id)
INCLUDE (reordered);
GO

-- Product category analysis
CREATE NONCLUSTERED INDEX IX_products_department
ON raw.products (department_id, aisle_id);
GO

PRINT 'All analytical indexes created successfully.';
GO
