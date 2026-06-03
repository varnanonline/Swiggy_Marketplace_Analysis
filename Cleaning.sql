CREATE DATABASE swiggy_data;
USE swiggy_data;
CREATE TABLE swiggy
(
State text,
City text,
`Order Date` text,
Restaurant text,
Location text,
Category text,
`Dish Name` text,
`Price (INR)` text,
`Rating` double,
`Rating Count`int
)
;

SET GLOBAL local_infile=ON;

LOAD DATA LOCAL INFILE 'D:/Varnan/Data Analysis/Datasets/Swiggy/Swiggy Raw Data Excel.csv' INTO TABLE swiggy
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
;


-- STAGING

CREATE TABLE swiggy_staging
LIKE swiggy;

INSERT swiggy_staging
SELECT *
FROM swiggy
;

-- DATA CLEANING 



SHOW VARIABLES LIKE 'tmp_table_size';
SHOW VARIABLES LIKE 'max_heap_table_size';
SET GLOBAL tmp_table_size = 268435456;
SET GLOBAL max_heap_table_size = 268435456;



-- Checking duplicates

WITH duplicate_cte AS
(
SELECT *, ROW_NUMBER() OVER (PARTITION BY State, `Order Date`, Location, City, Restaurant, Category, `Price (INR)`, `Dish Name`, `Rating`, `Rating Count`) AS row_num
FROM swiggy_staging
)
SELECT *
FROM duplicate_cte
WHERE row_num>1;

SELECT *
FROM swiggy_staging
WHERE `Price (INR)` = '205' AND Location = 'Ghatlodia' AND Restaurant = 'McDonald''s Gourmet Burger Collection'
;
-- Even though few duplicates are found, it gets clear upon further observation that these are actually multiple orders from the same restaurant and therefore should not be deleted as duplicates

-- DATA TYPES

SELECT `Order Date`, STR_TO_DATE(`Order Date`, '%d-%m-%Y')
FROM swiggy_staging;

UPDATE swiggy_staging
SET `Order Date` = STR_TO_DATE(`Order Date`, '%d-%m-%Y')
;


ALTER TABLE swiggy_staging
MODIFY COLUMN `Price (INR)` INT
;


-- FIELD NAMES

-- Spelling of Paneer 
SELECT `Dish Name`
FROM swiggy_staging
WHERE `Dish Name` LIKE '%pan%'
;
-- Panneer, Panner, Paneer
