-- sorting data 
-- find the top 5 samsung phones with biggest screen size 

-- SELECT model,screen_size 
-- FROM campusx.smartphones
-- WHERE brand_name = "samsung"
-- ORDER BY screen_size DESC
-- LIMIT 5



-- sort all the phone with in descending order of number of total cameras
-- SELECT model, num_rear_cameras + num_front_cameras AS 'total_cameras'
-- FROM campusx.smartphones
-- ORDER BY total_cameras DESC  


-- sort data on the basis of ppi in decreasing order
-- SELECT model, ROUND(SQRT(resolution_width * resolution_width + resolution_height * resolution_height)/screen_size) AS "ppi"
-- FROM campusx.smartphones
-- ORDER BY ppi DESC

-- SELECT * FROM campusx.smartphones

-- find the phone with 2nd largest battery 
-- SELECT model, battery_capacity
-- FROM campusx.smartphones
-- ORDER BY battery_capacity DESC
-- LIMIT 4,1


-- find the name and rating of the worst rated apple phone 

-- SELECT model , rating
-- FROM campusx.smartphones
-- WHERE brand_name = "apple"
-- ORDER BY rating ASC
-- LIMIT 0,1


-- sort the phones alphabetically and then on the basis of rating in desc order
-- SELECT * 
-- FROM campusx.smartphones
-- ORDER BY brand_name ASC , rating DESC

-- SELECT * FROM campusx.smartphones

-- sort phones alphabetically and then on the basis of price in asc order
-- SELECT * 
-- FROM campusx.smartphones
-- ORDER BY brand_name ASC, price ASC

-- find the phone name , price of the costliest phone
SELECT model, price 
FROM campusx.smartphones
ORDER BY price DESC
LIMIT 1





