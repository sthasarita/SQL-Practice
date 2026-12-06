-- grouping 
-- group smartphones by brand and get the count, average price, max rating, avg screen size and avg battery capacity
-- SELECT brand_name, 
-- COUNT(*) AS 'num_phones', 
-- ROUND(AVG(price)) AS 'avg_price', 
-- MAX(rating) AS 'max_rating', 
-- ROUND(AVG(screen_size),2) AS 'avg_screen_size', 
-- ROUND(AVG(battery_capacity)) AS 'avg_battery_capacity'
-- FROM campusx.smartphones 
-- GROUP BY brand_name


-- group smartphones by whether they have an NFC and get the average price and rating
-- SELECT has_nfc, AVG(price) AS 'avg_price' , AVG(rating) AS 'avg_rating'
-- FROM campusx.smartphones
-- GROUP BY has_nfc

-- group smartphones by the extended memory available and get the average price
-- SELECT extended_memory_available, AVG(price) AS 'avg_price', AVG(rating) AS 'avg_rating'
-- FROM campusx.smartphones
-- GROUP BY extended_memory_available


-- group smartphones by the brand and processor brand and get the count of models and the average primary camera resolution(rear)
-- SELECT brand_name, processor_brand, COUNT(*) AS "num_phones", ROUND(AVG(primary_camera_rear)) AS 'primary_camera_resolution'
-- FROM campusx.smartphones
-- GROUP BY brand_name, processor_brand
-- ORDER BY brand_name ASC


-- find top 5 most costly phone brands
-- SELECT brand_name, AVG(price) AS 'avg_price'
-- FROM campusx.smartphones
-- GROUP BY brand_name
-- ORDER BY avg_price DESC
-- LIMIT 5

-- which brand makes the smallest screen smartphones
-- SELECT brand_name, AVG(screen_size) AS 'avg_screen_size'
-- FROM campusx.smartphones
-- GROUP BY brand_name
-- ORDER BY avg_screen_size 
-- LIMIT 1

-- averaage price of 5g phone vs average price of non 5g phone
-- SELECT has_5g, AVG(price) AS "avg_price"
-- FROM campusx.smartphones
-- GROUP BY has_5g


-- group smartphones by the brand, and find the brand with the highest number of models that have both NFC and an IR blaster
-- SELECT brand_name, COUNT(*) AS 'num_phones'
-- FROM campusx.smartphones
-- WHERE has_nfc = "True" AND has_ir_blaster = "True"
-- GROUP BY brand_name
-- ORDER BY num_phones DESC
-- LIMIT 1

-- find all samsung 5g enabled smartphones and find out the avg price for NFC and Non- NFC phones
SELECT has_nfc, AVG(price) AS 'avg_price'
FROM campusx.smartphones
WHERE brand_name = "samsung" AND has_5g = "True"
GROUP BY has_nfc





