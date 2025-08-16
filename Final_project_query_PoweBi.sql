USE SalesDB;

----Creating Sales Data in broader way to bget hierarchy easily------------

CREATE VIEW vw_SalesData AS
SELECT 
    SaleID,
    CONVERT(DATE, Date) AS SaleDate,
    YEAR(Date) AS SaleYear,
    MONTH(Date) AS SaleMonth,
    DATEPART(QUARTER, Date) AS SaleQuarter,
    Region,
    Country,
    City,
    Channel,
    ProductCategory,
    ProductName,
    Quantity,
    GrossAmount,
    DiscountAmount,
    NetAmount
FROM SalesData;

select * from [dbo].[vw_SalesData]

-- Create summary table for aggregated metrics
CREATE TABLE SalesSummary (
    SaleYear INT,
    SaleMonth INT,
    SaleQuarter INT,
    Region VARCHAR(50),
    Country VARCHAR(50),
    City VARCHAR(50),
    Channel VARCHAR(50),
    ProductCategory VARCHAR(50),
    TotalQuantity INT,
    TotalGrossAmount DECIMAL(18,2),
    TotalDiscountAmount DECIMAL(18,2),
    TotalNetAmount DECIMAL(18,2)
);

-- Populate summary table with aggregated data
INSERT INTO SalesSummary
SELECT 
    SaleYear,
    SaleMonth,
    SaleQuarter,
    Region,
    Country,
    City,
    Channel,
    ProductCategory,
    SUM(Quantity) AS TotalQuantity,
    SUM(GrossAmount) AS TotalGrossAmount,
    SUM(DiscountAmount) AS TotalDiscountAmount,
    SUM(NetAmount) AS TotalNetAmount
FROM vw_SalesData
GROUP BY SaleYear, SaleMonth, SaleQuarter, Region, Country, City, Channel, ProductCategory;

select * from [dbo].[SalesSummary]




CREATE VIEW vw_GrowthMetrics AS
WITH MonthlySales AS (
    SELECT 
        SaleYear,
        SaleMonth,
        SUM(NetAmount) AS NetAmount
    FROM vw_SalesData
    GROUP BY SaleYear, SaleMonth
),
MoMGrowth AS (
    SELECT 
        SaleYear,
        SaleMonth,
        NetAmount,
        LAG(NetAmount) OVER (ORDER BY SaleYear, SaleMonth) AS PreviousMonthNet,
        CASE 
            WHEN LAG(NetAmount) OVER (ORDER BY SaleYear, SaleMonth) IS NOT NULL 
            THEN ((NetAmount - LAG(NetAmount) OVER (ORDER BY SaleYear, SaleMonth)) / LAG(NetAmount) OVER (ORDER BY SaleYear, SaleMonth)) * 100 
            ELSE NULL 
        END AS MoMGrowthPercent
    FROM MonthlySales
),
QuarterlySales AS (
    SELECT 
        SaleYear,
        SaleQuarter,
        SUM(NetAmount) AS NetAmount
    FROM vw_SalesData
    GROUP BY SaleYear, SaleQuarter
),
QoQGrowth AS (
    SELECT 
        SaleYear,
        SaleQuarter,
        NetAmount,
        LAG(NetAmount) OVER (ORDER BY SaleYear, SaleQuarter) AS PreviousQuarterNet,
        CASE 
            WHEN LAG(NetAmount) OVER (ORDER BY SaleYear, SaleQuarter) IS NOT NULL 
            THEN ((NetAmount - LAG(NetAmount) OVER (ORDER BY SaleYear, SaleQuarter)) / LAG(NetAmount) OVER (ORDER BY SaleYear, SaleQuarter)) * 100 
            ELSE NULL 
        END AS QoQGrowthPercent
    FROM QuarterlySales
)
SELECT 
    CAST(CONCAT(m.SaleYear, RIGHT('0' + CAST(m.SaleMonth AS VARCHAR(2)), 2)) AS INT) AS UniqueMonthKey,
    m.SaleYear,
    m.SaleMonth,
    m.NetAmount AS MonthlyNetAmount,
    m.MoMGrowthPercent,
    q.SaleQuarter,
    q.NetAmount AS QuarterlyNetAmount,
    q.QoQGrowthPercent
FROM MoMGrowth m
FULL OUTER JOIN QoQGrowth q
    ON m.SaleYear = q.SaleYear;

select * from [dbo].[vw_GrowthMetrics]