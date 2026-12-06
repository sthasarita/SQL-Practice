-- having

-- find the avg rating of smartphone brands which have more than 20 phones
-- SELECT brand_name, ROUND(AVG(rating),2) AS "avg_rating"
-- FROM campusx.smartphones
-- GROUP BY brand_name 
-- HAVING COUNT(*) > 20 

-- find the top 3 brands with the highest avg ram that have a refresth rate of at least 90 hx and fast charging availbale and dont consider brands which have less 
-- than 10 phones
-- SELECT brand_name, ROUND(AVG(ram_capacity),2) AS 'avg_ram'
-- FROM campusx.smartphones
-- WHERE refresh_rate >= 90 AND fast_charging_available = 1
-- GROUP BY brand_name
-- HAVING COUNT(*) > 10
-- ORDER BY avg_ram DESC
-- LIMIT 3



-- FIND THE AVG PRICE OF ALL THE PHONE BRANDS WITH AVG RATING > 70 AND NUM_PHONE MORE THAN 10 AMONG ALL 5G ENABLED PHONES
SELECT brand_name, ROUND(AVG(price)) AS 'avg_price'
FROM campusx.smartphones
WHERE has_5g = "True"
GROUP BY brand_name 
HAVING AVG(rating) > 70 AND COUNT(*) > 10
