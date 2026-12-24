SELECT * FROM campus_x.smartphones;

-- sorting 
-- ORDER BY using model name
SELECT * 
FROM smartphones
ORDER BY model DESC;
-- FIND TOP 5 EXPENSIVE PHONE
SELECT * 
FROM smartphones
WHERE os = 'android'
ORDER BY price DESC
LIMIT 5;
-- TAKE OUT LAST 8 EXPENSIVE PHONE FROM TOP 10 EXPENSIVE PHONE
SELECT *
FROM smartphones
WHERE os= 'android'
ORDER BY price DESC
LIMIT 2,8;

-- find the top 5 samsung phones with biggest screen size 
SELECT * 
FROM smartphones
WHERE brand_name = 'samsung'
ORDER BY screen_size DESC
LIMIT 5;

-- sort all the phone with in descending order of number of total cameras
SELECT brand_name, model, num_rear_cameras + num_front_cameras AS 'total_num_cameras'
FROM smartphones
ORDER BY total_num_cameras DESC;


-- sort data on the basis of ppi in decreasing order
SELECT brand_name, model, (SQRT(resolution_width * resolution_width + resolution_height * resolution_height)) / screen_size AS 'ppi'
FROM smartphones
ORDER BY ppi DESC;

-- find the phone with 2nd largest battery 
SELECT brand_name, model, battery_capacity
FROM smartphones
ORDER BY battery_capacity DESC
LIMIT 1,1;

-- find the name and rating of the worst rated apple phone 
SELECT brand_name, model, rating 
FROM smartphones
WHERE brand_name = "apple"
ORDER BY rating
LIMIT 2,1;

-- sort the phones alphabetically and then on the basis of rating in desc order
SELECT brand_name, model, rating
FROM smartphones
ORDER BY brand_name, rating DESC;


-- sort phones alphabetically and then on the basis of price in asc order
SELECT *
FROM smartphones
ORDER BY brand_name ASC, price ASC;


-- find the phone name , price of the costliest phone
SELECT brand_name, model, price 
FROM smartphones
ORDER BY price DESC
LIMIT 1;


-- GROUP BY 
-- group smartphones by brand and get the count, average price, max rating, avg screen size and avg battery capacity
SELECT brand_name, 
COUNT(*) AS 'no_of_phones', ROUND(AVG(price)) AS 'avg_price', MAX(rating) AS 'max_rating', ROUND(AVG(screen_size)) AS 'max_screen_size', ROUND(AVG(battery_capacity)) AS 'avg_bat_capacity'
FROM smartphones
GROUP BY brand_name;

-- group smartphones by whether they have an NFC and get the average price and rating
select * from smartphones;

SELECT has_nfc, AVG(price), AVG(rating)
FROM smartphones
GROUP BY has_nfc;


-- group smartphones by the extended memory available and get the average price
SELECT extended_memory_available, AVG(price), AVG(rating)
FROM smartphones
GROUP BY extended_memory_available;


-- group smartphones by the brand and processor brand and get the count of models and the average primary camera resolution(rear)
SELECT brand_name, processor_brand, COUNT(*), ROUND(AVG(primary_camera_rear))
FROM smartphones
GROUP BY brand_name, processor_brand;


-- find top 5 most costly phone brands
SELECT brand_name, AVG(price) as 'avg_price'
FROM smartphones
GROUP BY brand_name
ORDER BY avg_price DESC
LIMIT 5;


-- which brand makes the smallest screen smartphones
SELECT brand_name, ROUND(AVG(screen_size)) AS 'avg_screen_size'
FROM smartphones
GROUP BY brand_name
ORDER BY avg_screen_size DESC
LIMIT 10;


-- average price of 5g phone vs average price of non 5g phone
SELECT has_5g , ROUND(AVG(price)) AS 'avg_price', ROUND(AVG(rating)) AS 'rating'
FROM smartphones
GROUP BY has_5g;

-- group smartphones by the brand, and find the brand with the highest number of models that have both NFC and an IR blaster
SELECT brand_name, 
COUNT(DISTINCT(model)) AS 'num_models'
FROM smartphones
WHERE has_nfc = 'True' AND has_ir_blaster = 'True'
GROUP BY brand_name
ORDER BY num_models DESC 
LIMIT 0,1;


-- find all samsung 5g enabled smartphones and find out the avg price for NFC and Non- NFC phones
SELECT has_nfc, ROUND(AVG(price)) AS 'avg_price', ROUND(AVG(rating)) AS 'avg_rating'
FROM smartphones
WHERE brand_name = 'samsung' AND has_5g = 'True'
GROUP BY has_nfc;

-- having

-- find the avg rating of smartphone brands which have more than 20 phones
SELECT brand_name, ROUND(AVG(rating)) AS 'avg_rating'
FROM smartphones
GROUP BY brand_name
HAVING COUNT(*) > 20;


-- find the top 3 brands with the highest avg ram that have a refresth rate of at least 90 hx and fast charging availbale and dont consider brands which have less 
-- than 10 phones
SELECT brand_name, ROUND(AVG(ram_capacity)) AS 'avg_ram'
FROM smartphones
WHERE refresh_rate >= 90  AND fast_charging_available = 1
GROUP BY brand_name
HAVING COUNT(*) < 10
ORDER BY avg_ram DESC 
LIMIT 3;


-- find the avg price of all the phone brands with avg rating > 70 and num_phones more than 10 among all 5g enabled phones
SELECT brand_name, ROUND(AVG(price)) AS 'avg_price'
FROM smartphones
WHERE has_5g = 'True'
GROUP BY brand_name
HAVING COUNT(*) > 10 AND AVG(rating) > 70;




























