-- DATA EXPLORATION

SELECT State, City, COUNT(DISTINCT City)
FROM swiggy_staging
GROUP BY State, City
;
SELECT COUNT(DISTINCT City)
FROM swiggy_staging
;
-- Data contains the capitals of each state
-- Therefore total 28 cities from 28 states/UTs


SELECT MAX(`Order Date`), MIN(`Order Date`)
FROM swiggy_staging
;
-- The data ranges from 01 Jan to 31 Aug 2025

SELECT DISTINCT City, COUNT(*) AS cnt
FROM swiggy_staging
GROUP  BY `City`
ORDER BY cnt DESC
;
-- Max orders in Bengaluru, Mumbai, Hyderabad
-- Min orders in Gangtok

SELECT City, COUNT(DISTINCT Restaurant) AS cnt
FROM swiggy_staging
GROUP  BY `City`
ORDER BY cnt DESC
;
-- Maximum restaurants are in Jaipur, Bangalore 2nd, Chandigarh 3rd
-- Minimum restaurants are in Gangtok


-- Revenues
SELECT DISTINCT City, SUM(`Price (INR)`) as revenue
FROM swiggy_staging
GROUP  BY `City`
ORDER BY revenue DESC
;
-- Bengaluru genrates max revenue of 54.5 lakhs in less than an year

-- Total revenue
SELECT SUM(`Price (INR)`) AS total_revenue
FROM swiggy_staging
;
-- 5.3 crores worth of total revenue in 8 months


-- A COMPREHENSIVE TABLE SHOWING restaurants, orders, revenue over the 8 months
SELECT DISTINCT City, COUNT(DISTINCT Restaurant) AS restaurants, COUNT(*) AS orders, SUM(`Price (INR)`) as revenue
FROM swiggy_staging
GROUP  BY `City`
ORDER BY revenue DESC
;

-- Most popular restaurant per city
WITH restaurant_count AS
(
SELECT City, Restaurant, COUNT(Restaurant) AS cnt
FROM swiggy_staging
GROUP BY City, Restaurant
), 
max_restaurant AS
(
SELECT *, MAX(cnt) OVER(PARTITION BY City) AS max_cnt
FROM restaurant_count
)
SELECT City, Restaurant, max_cnt
FROM max_restaurant
WHERE cnt = max_cnt
ORDER BY max_cnt DESC
;
-- McDonald's is dominating this table so much. This clearly proves that McD has most nummber of outlets compared with other big food giant franchises

-- In terms of revenue
WITH restaurant_count AS
(
SELECT City, Restaurant, SUM(`Price (INR)`) AS revenue
FROM swiggy_staging
GROUP BY City, Restaurant
), 
max_restaurant AS
(
SELECT *, MAX(revenue) OVER(PARTITION BY City) AS max_rev
FROM restaurant_count
)
SELECT City, Restaurant, max_rev
FROM max_restaurant
WHERE revenue = max_rev
ORDER BY max_rev DESC
;
-- McDonald and KFC again


-- This arises a need to explore which restaurants are the major contributors in revenue
WITH restaurant_count AS
(
SELECT Restaurant, SUM(`Price (INR)`) AS revenue
FROM swiggy_staging
GROUP BY Restaurant
), 
max_restaurant AS
(
SELECT *, MAX(revenue) OVER(PARTITION BY Restaurant) AS max_rev
FROM restaurant_count
)
SELECT Restaurant, max_rev
FROM max_restaurant
WHERE revenue = max_rev
ORDER BY max_rev DESC
;
-- And here we are big chains domainating the list again with KFC and McD on top


-- Wait is this order data or just a commpilation of menu listings. Let's check
SELECT *
FROM swiggy_staging
ORDER BY City, Restaurant, `Order Date`
;

WITH duplicate_cte AS
(
SELECT *, ROW_NUMBER() OVER (PARTITION BY `Order Date`, Restaurant) AS row_num
FROM swiggy_staging
)
SELECT *
FROM duplicate_cte
WHERE row_num>1;


-- Do high-rated restauraunts actually earn more?


SELECT *
FROM swiggy_staging
WHERE `Dish Name` LIKE '%Roti%'
;



