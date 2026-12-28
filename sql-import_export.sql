create DATABASE import_export_db;

show databases;

use import_export_db;

CREATE TABLE trade_data (
    Partner_Name VARCHAR(255),
    Year INT,
    Export_Value DOUBLE,
    Import_Value DOUBLE,
    Export_Product_Share DOUBLE,
    Import_Product_Share DOUBLE,
    RCA DOUBLE,
    World_Growth DOUBLE,
    Country_Growth DOUBLE,
    AHS_Tariff DOUBLE,
    MFN_Tariff DOUBLE,
    Trade_Balance DOUBLE,
    Total_Trade DOUBLE,
    Export_Growth DOUBLE,
    Import_Growth DOUBLE,
    Import_Export_Ratio DOUBLE,
    Trade_Status VARCHAR(50)
);

use import_export_db;

select * from trade_data_new;

select * from trade_data_new limit 10;

SELECT COUNT(*) AS Total_Records
FROM trade_data_new;

describe trade_data_new;

SELECT COUNT(DISTINCT Partner_Name) AS Total_Countries
FROM trade_data_new;

SELECT DISTINCT Year
FROM trade_data_new
ORDER BY Year;

SELECT
    MIN(Year) AS Starting_Year,
    MAX(Year) AS Ending_Year
FROM trade_data_new;

SELECT SUM(Export_Value) AS Total_Exports
FROM trade_data_new;

SELECT SUM(Import_Value) AS Total_Imports
FROM trade_data_new;

SELECT AVG(Export_Value) AS Average_Exports
FROM trade_data_new;

SELECT MAX(Export_Value) AS Highest_Export
FROM trade_data_new;

SELECT
    Partner_Name,
    SUM(Export_Value) AS Total_Exports
FROM trade_data_new
GROUP BY Partner_Name
ORDER BY Total_Exports DESC
LIMIT 10;

SELECT
    Partner_Name,
    SUM(Import_Value) AS Total_Imports
FROM trade_data_new
GROUP BY Partner_Name
ORDER BY Total_Imports DESC
LIMIT 10;

SELECT
    Year,
    SUM(Export_Value + Import_Value) AS Total_Trade
FROM trade_data_new
GROUP BY Year
ORDER BY Year;