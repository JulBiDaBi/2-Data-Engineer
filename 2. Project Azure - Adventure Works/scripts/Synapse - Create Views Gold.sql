-- Create View Calendar
CREATE OR ALTER VIEW gold.calendar AS
SELECT *
FROM OPENROWSET(
        BULK 'https://storaccountadventurework.dfs.core.windows.net/silver-container/AdventureWorks_Calendar/',
        FORMAT = 'PARQUET'
    ) AS QUERY1;
GO

-- Create View Returns
CREATE OR ALTER VIEW gold.returns AS
SELECT *
FROM OPENROWSET(
        BULK 'https://storaccountadventurework.dfs.core.windows.net/silver-container/AdventureWorks_Returns/',
        FORMAT = 'PARQUET'
    ) AS QUERY2;
GO

-- Create View Product Subcategories
CREATE OR ALTER VIEW gold.product_subcategories AS
SELECT *
FROM OPENROWSET(
        BULK 'https://storaccountadventurework.dfs.core.windows.net/silver-container/AdventureWorks_Product_Subcategories/',
        FORMAT = 'PARQUET'
    ) AS QUERY3;
GO

-- Create View Sales
CREATE OR ALTER VIEW gold.sales AS
SELECT *
FROM OPENROWSET(
        BULK 'https://storaccountadventurework.dfs.core.windows.net/silver-container/AdventureWorks_Sales/',
        FORMAT = 'PARQUET'
    ) AS QUERY4;
GO

-- Create View Products
CREATE OR ALTER VIEW gold.products AS
SELECT *
FROM OPENROWSET(
        BULK 'https://storaccountadventurework.dfs.core.windows.net/silver-container/AdventureWorks_Products/',
        FORMAT = 'PARQUET'
    ) AS QUERY5;
GO

-- Create View Customers
CREATE OR ALTER VIEW gold.customers AS
SELECT *
FROM OPENROWSET(
        BULK 'https://storaccountadventurework.dfs.core.windows.net/silver-container/AdventureWorks_Customers/',
        FORMAT = 'PARQUET'
    ) AS QUERY6;
GO

-- Create View Territories
CREATE OR ALTER VIEW gold.territories AS
SELECT *
FROM OPENROWSET(
        BULK 'https://storaccountadventurework.dfs.core.windows.net/silver-container/AdventureWorks_Territories/',
        FORMAT = 'PARQUET'
    ) AS QUERY7;
GO
