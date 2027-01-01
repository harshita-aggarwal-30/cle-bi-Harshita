CREATE TABLE dbo.gold_factonlinesales
AS
SELECT *
FROM [CEI_Cycle3_Lakehouse].[dbo].[silver_factonlinesales];

SELECT COUNT(*) AS TotalRows
FROM dbo.gold_factonlinesales;

CREATE TABLE dbo.gold_dimproduct
AS
SELECT *
FROM [CEI_Cycle3_Lakehouse].[dbo].[silver_dimproduct];

SELECT COUNT(*) AS TotalRows
FROM dbo.gold_dimproduct;

CREATE TABLE dbo.gold_dimcustomer
AS
SELECT *
FROM [CEI_Cycle3_Lakehouse].[dbo].[silver_dimcustomer];

SELECT COUNT(*) AS TotalRows
FROM dbo.gold_dimcustomer;

CREATE TABLE dbo.gold_dimdate
AS
SELECT *
FROM [CEI_Cycle3_Lakehouse].[dbo].[silver_dimdate];

SELECT COUNT(*) AS TotalRows
FROM dbo.gold_dimdate;

CREATE TABLE dbo.gold_dimstore
AS
SELECT *
FROM [CEI_Cycle3_Lakehouse].[dbo].[silver_dimstore];

SELECT COUNT(*) AS TotalRows
FROM dbo.gold_dimstore;

CREATE TABLE dbo.gold_dimpromotion
AS
SELECT *
FROM [CEI_Cycle3_Lakehouse].[dbo].[silver_dimpromotion];

SELECT COUNT(*) AS TotalRows
FROM dbo.gold_dimpromotion;

CREATE TABLE dbo.gold_dimcurrency
AS
SELECT *
FROM [CEI_Cycle3_Lakehouse].[dbo].[silver_dimcurrency];

SELECT COUNT(*) AS TotalRows
FROM dbo.gold_dimcurrency;

SELECT 'gold_factonlinesales' AS TableName, COUNT_BIG(*) AS TotalRows
FROM dbo.gold_factonlinesales

UNION ALL

SELECT 'gold_dimproduct', COUNT_BIG(*)
FROM dbo.gold_dimproduct

UNION ALL

SELECT 'gold_dimcustomer', COUNT_BIG(*)
FROM dbo.gold_dimcustomer

UNION ALL

SELECT 'gold_dimdate', COUNT_BIG(*)
FROM dbo.gold_dimdate

UNION ALL

SELECT 'gold_dimstore', COUNT_BIG(*)
FROM dbo.gold_dimstore

UNION ALL

SELECT 'gold_dimpromotion', COUNT_BIG(*)
FROM dbo.gold_dimpromotion

UNION ALL

SELECT 'gold_dimcurrency', COUNT_BIG(*)
FROM dbo.gold_dimcurrency;

SELECT
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'dbo'
AND TABLE_NAME LIKE 'gold_%'
ORDER BY TABLE_NAME;

SELECT
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'dbo'
AND TABLE_NAME IN (
    'gold_factonlinesales',
    'gold_dimproduct',
    'gold_dimcustomer',
    'gold_dimdate',
    'gold_dimstore',
    'gold_dimpromotion',
    'gold_dimcurrency'
)
ORDER BY TABLE_NAME;

SELECT 'gold_factonlinesales' AS TableName, COUNT_BIG(*) AS TotalRows
FROM dbo.gold_factonlinesales

UNION ALL
SELECT 'gold_dimproduct', COUNT_BIG(*)
FROM dbo.gold_dimproduct

UNION ALL
SELECT 'gold_dimcustomer', COUNT_BIG(*)
FROM dbo.gold_dimcustomer

UNION ALL
SELECT 'gold_dimdate', COUNT_BIG(*)
FROM dbo.gold_dimdate

UNION ALL
SELECT 'gold_dimstore', COUNT_BIG(*)
FROM dbo.gold_dimstore

UNION ALL
SELECT 'gold_dimpromotion', COUNT_BIG(*)
FROM dbo.gold_dimpromotion

UNION ALL
SELECT 'gold_dimcurrency', COUNT_BIG(*)
FROM dbo.gold_dimcurrency;

SELECT
    COLUMN_NAME,
    DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'gold_dimdate'
ORDER BY ORDINAL_POSITION;