-- Data Cleaning
-- 1.Remove duplicats
-- 2.Standardizing data
-- 3.Remove any colums and rows

-- Importing the large dataset process
Create database if not exists analytics_projects;

CREATE TABLE RETAILSENSE (
    Invoice TEXT,
    Stockcode TEXT,
    Description TEXT,
    Quantity TEXT,
    InvoiceDate TEXT,
    Price DOUBLE,
    CustomerID TEXT,
    Count TEXT
);

Load data infile 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Sheet 1 2009.CSV'
into table RETAILSENSE
CHARACTER SET LATIN1
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
Ignore 1 lines;

-- 1.Remove duplicats
CREATE TABLE retailsense_staging LIKE retailsense;

SELECT 
    *
FROM
    retailsense_staging;
    
Truncate table retailsense_staging;
Insert retailsense_staging
Select * from retailSense;

SELECT * ,
ROW_NUMBER() OVER(
PARTITION BY invoice, stockcode, Quantity, InvoiceDate,price,CustomerID, Country)AS row_num
FROM retailsense;

SELECT 
    *
FROM
    retailsense_staging;

With duplicate_cte as 
    (
    SELECT * ,
 ROW_NUMBER() OVER(
  PARTITION BY invoice, stockcode, Quantity,InvoiceDate,price,CustomerID)AS row_num
 FROM retailsense_STAGING
 )
 select * from duplicate_cte
 where row_num > 1;

CREATE TABLE `retailsense_staging2` (
    `Invoice` TEXT,
    `StockCode` TEXT,
    `Description` TEXT,
    `Quantity` INT DEFAULT NULL,
    `InvoiceDate` TEXT,
    `Price` DOUBLE DEFAULT NULL,
    `CustomerID` TEXT,
    `Country` TEXT,
    `row_num` INT
)  ENGINE=INNODB DEFAULT CHARSET=UTF8MB4 COLLATE = UTF8MB4_0900_AI_CI;

 Insert into retailsense_staging2
SELECT *,
ROW_NUMBER() OVER(
PARTITION BY Invoice, Stockcode,`Description`,Quantity, InvoiceDate,Price,CustomerID, Country)AS row_num
FROM retailsense_staging;

SELECT 
    *
FROM
    retailsense;
    
DELETE FROM retailsense_staging2 
WHERE
    row_num > 1;
    
-- 2.Standardizing data
SELECT 
    CustomerID, TRIM(customerID)
FROM
    RETAILSENSE_STAGING2;

UPDATE RETAILSENSE_STAGING2 
SET 
    CustomerID = TRIM(CUSTOMERID);

DELETE FROM retailsense_staging2 
WHERE
    CustomerID IS NULL OR CustomerID = '';
    
Alter table retailsense_staging2
add column Date date,
add column Time time;

SELECT 
    DATE_FORMAT(Invoicedate, '%Y-%m-%d') AS DATE,
    DATE_FORMAT(Invoicedate, '%H:%i') AS TIME
FROM
    retailsense_staging2;
    
UPDATE retailsense_staging2 
SET 
    Date = DATE(Invoicedate),
    Time = TIME(Invoicedate);
    
SELECT 
    *
FROM
    retailsense_staging2;
    
DELETE FROM retailsense_staging2 
WHERE
    price <= 0 AND quantity <= 0;
    
-- 3.Remove any colums and rows
Alter table retailsense_staging2
Drop column row_num,
Drop column Invoicedate;


  







 

    

   







   







 
 




















	
























   


















 


 


 





 


 


















