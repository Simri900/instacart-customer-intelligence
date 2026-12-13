
USE InstacartAnalytics;
GO

SET NOCOUNT ON;
GO

-- Prevent duplicate imports into non-empty tables
IF EXISTS (SELECT 1 FROM raw.aisles)
   OR EXISTS (SELECT 1 FROM raw.departments)
   OR EXISTS (SELECT 1 FROM raw.products)
   OR EXISTS (SELECT 1 FROM raw.orders)
   OR EXISTS (SELECT 1 FROM raw.order_products_train)
   OR EXISTS (SELECT 1 FROM raw.order_products_prior)
BEGIN
    THROW 50001, 'Import stopped: one or more raw tables already contain data.', 1;
END;
GO

PRINT '====================================';
PRINT 'INSTACART DATA IMPORT STARTED';
PRINT '====================================';
GO

-- 1. AISLES
PRINT 'Importing aisles...';

BULK INSERT raw.aisles
FROM 'C:\PATH\TO\instacart-customer-intelligence\data\raw\aisles.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001',
    TABLOCK
);
GO

-- 2. DEPARTMENTS
PRINT 'Importing departments...';

BULK INSERT raw.departments
FROM 'C:\PATH\TO\instacart-customer-intelligence\data\raw\departments.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001',
    TABLOCK
);
GO

-- 3. PRODUCTS
PRINT 'Importing products...';

BULK INSERT raw.products
FROM 'C:\PATH\TO\instacart-customer-intelligence\data\raw\products.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001',
    TABLOCK
);
GO

-- 4. ORDERS
PRINT 'Importing orders...';

BULK INSERT raw.orders
FROM 'C:\PATH\TO\instacart-customer-intelligence\data\raw\orders.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001',
    TABLOCK,
    BATCHSIZE = 100000
);
GO

-- 5. TRAINING ORDER PRODUCTS
PRINT 'Importing training order products...';

BULK INSERT raw.order_products_train
FROM 'C:\PATH\TO\instacart-customer-intelligence\data\raw\order_products__train.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001',
    TABLOCK,
    BATCHSIZE = 100000
);
GO

-- 6. PRIOR ORDER PRODUCTS
PRINT 'Importing prior order products...';

BULK INSERT raw.order_products_prior
FROM 'C:\PATH\TO\instacart-customer-intelligence\data\raw\order_products__prior.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001',
    TABLOCK,
    BATCHSIZE = 100000
);
GO

PRINT '====================================';
PRINT 'IMPORT COMPLETED';
PRINT '====================================';
GO

-- FINAL ROW COUNT VALIDATION

SELECT 'aisles' AS table_name, COUNT_BIG(*) AS total_rows
FROM raw.aisles
UNION ALL
SELECT 'departments', COUNT_BIG(*) FROM raw.departments
UNION ALL
SELECT 'products', COUNT_BIG(*) FROM raw.products
UNION ALL
SELECT 'orders', COUNT_BIG(*) FROM raw.orders
UNION ALL
SELECT 'order_products_train', COUNT_BIG(*) FROM raw.order_products_train
UNION ALL
SELECT 'order_products_prior', COUNT_BIG(*) FROM raw.order_products_prior;
GO
