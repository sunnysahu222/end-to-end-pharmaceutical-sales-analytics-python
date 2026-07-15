use drug_sales;
select * from pharmaceutical_sales;
-- Total Refenue --
SELECT SUM(Revenue) AS Total_Revenue
FROM pharmaceutical_sales;

SELECT SUM(Revenue) AS Total_Revenue

FROM pharmaceutical_sales;

-- 4. Now your Total Revenue query will work perfectly!
-- SELECT SUM(Revenue) AS Total_Revenue FROM pharmaceutical_sales;

-- 1. Temporarily turn off safe update mode
-- SET SQL_SAFE_UPDATES = 0;

-- 2. Run your clean and copy query (this will work now)
-- UPDATE pharmaceutical_sales 
-- SET Revenue_Clean = CAST(REPLACE(REPLACE(Revenue, '$', ''), ',', '') AS DECIMAL(15,2));

-- 3. Turn safe update mode back on for your security
-- SET SQL_SAFE_UPDATES = 1; 

DESCRIBE pharmaceutical_sales;
-- ALTER TABLE pharmaceutical_sales 
-- RENAME COLUMN `Units_Sold` TO `Units Sold`;
-- ALTER TABLE pharmaceutical_sales 
-- RENAME COLUMN `Drug_Name` TO `Drug Name`;
-- ALTER TABLE pharmaceutical_sales 
-- RENAME COLUMN `Dosage_Form` TO `Dosage Form`;
-- ALTER TABLE pharmaceutical_sales 
-- RENAME COLUMN `Package_Size` TO `Package Size`;
-- ALTER TABLE pharmaceutical_sales 
-- RENAME COLUMN `Sales_Date` TO `Sale Date`;
-- ALTER TABLE pharmaceutical_sales 
-- RENAME COLUMN `Sales_Representative` TO `Sales Representative`;

-- total Revenue --
SELECT SUM(Revenue) AS Total_Revenue
FROM pharmaceutical_sales;

-- 2 Total Units Sold
SELECT SUM(`Units Sold`) AS Total_Units_Sold
FROM pharmaceutical_sales;

-- 3 Top 10 Drugs
SELECT
`Drug Name`,
SUM(Revenue) Revenue
FROM pharmaceutical_sales

GROUP BY `Drug Name`

ORDER BY Revenue DESC

LIMIT 10;
-- 4 Bottom 10 Drugs
SELECT
`Drug Name`,
SUM(Revenue) Revenue

FROM pharmaceutical_sales

GROUP BY `Drug Name`

ORDER BY Revenue

LIMIT 10;

-- 5 Revenue by Manufacturer
SELECT

Manufacturer,

SUM(Revenue) Revenue

FROM pharmaceutical_sales

GROUP BY Manufacturer

ORDER BY Revenue DESC;
 -- 6 Units Sold by Manufacturer
 SELECT

Manufacturer,

SUM(`Units Sold`) Units

FROM pharmaceutical_sales

GROUP BY Manufacturer;
-- 7 Revenue by Region
SELECT
Region,
SUM(Revenue) Revenue

FROM pharmaceutical_sales

GROUP BY Region

ORDER BY Revenue DESC;
-- 8 Units Sold by Region
SELECT
Region,
SUM(`Units Sold`) Units

FROM pharmaceutical_sales

GROUP BY Region;
-- 9 Revenue by Dosage Form
SELECT
`Dosage Form`,
SUM(Revenue) Revenue

FROM pharmaceutical_sales

GROUP BY `Dosage Form`;

-- 10 Revenue by Package Size
SELECT
`Package Size`,
SUM(Revenue)

FROM pharmaceutical_sales

GROUP BY `Package Size`;
-- 11 Best Sales Representative-- 
SELECT
`Sales Representative`,
SUM(Revenue) Revenue

FROM pharmaceutical_sales

GROUP BY `Sales Representative`

ORDER BY Revenue DESC

LIMIT 1;
-- 12 Lowest Sales Representative
SELECT
`Sales Representative`,
SUM(Revenue) Revenue

FROM pharmaceutical_sales

GROUP BY `Sales Representative`

ORDER BY Revenue

LIMIT 1;


-- 13 Monthly Revenue
SELECT 
    YEAR(`Sale Date`) AS Year, 
    MONTH(`Sale Date`) AS Month, 
    SUM(Revenue) AS TotalRevenue
FROM pharmaceutical_sales
GROUP BY 
    YEAR(`Sale Date`), 
    MONTH(`Sale Date`);
-- 14 Quarterly Revenu     
SELECT
Quarter,
SUM(Revenue)

FROM pharmaceutical_sales

GROUP BY Quarter;