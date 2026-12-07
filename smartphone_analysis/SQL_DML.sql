-- DML Commands
-- CREATE TABLE users(
-- user_id INTEGER PRIMARY KEY AUTO_INCREMENT,
-- name VARCHAR(255) NOT NULL,
-- email VARCHAR(255) NOT NULL,
-- password VARCHAR(255) NOT NULL
-- );

-- INSERT INTO campusx.users
-- (user_id, name, email, password)
-- VALUES (NULL, "Aarav", "123445"),
-- ('',"Akriti", 'akriti@gmail.com', '')

-- INSERT INTO campusx.users(user_id, name , email , password)
-- VALUES (NULL, "SARITA", "SARITA@GMAIL.COM", '2222'),
-- (NULL, "RUHANA", 'RUHANA@GMAIL.COM', '65444'),
-- (NULL, "URMILA", 'URMILA@GMAIL.COM', '466666')


-- SELECT model,
-- round(SQRT(resolution_width * resolution_width + resolution_height * resolution_height) / screen_size, 1 ) AS 'ppi'
-- FROM campusx.smartphones


-- SELECT model, rating/10 FROM campusx.smartphones;


-- SELECT--  * 
-- FROM campusx.smartphones
-- WHERE price < 15000 AND rating > 80 AND processor_brand=  "snapdragon";

-- SELECT * 
-- FROM campusx.smartphones
-- WHERE ram_capacity > 8 AND brand_name = "samsung";

-- SELECT * 
-- FROM campusx.smartphones
-- WHERE brand_name = "samsung" AND processor_brand = "snapdragon";



-- find brands who sell phones with price > 50000
-- SELECT DISTINCT(brand_name)
-- FROM campusx.smartphones 
-- WHERE price > 50000;


-- SELECT brand_name, model 
-- FROM campusx.smartphones
-- WHERE processor_brand = 'snapdragon' OR processor_brand = 'exynos' OR processor_brand = 'bionic';


-- SELECT *
-- FROM campusx.smartphones
-- WHERE processor_brand NOT IN ('snapdragon','exynos','bionic','dimensity');


-- SELECT model,processor_brand
-- FROM campusx.smartphones
-- WHERE processor_brand = "mediatek";

-- SELECT * FROM campusx.users;-- 


-- UPDATE  campusx.users
-- SET email = "nitish01@gmail.com", password = "12345"
-- WHERE name = "Nitish";


-- SELECT * 
-- FROM campusx.smartphones
-- WHERE price > 200000;

-- DELETE FROM campusx.smartphones
-- WHERE price > 200000;


-- DELETE FROM campusx.smartphones WHERE primary_camera_rear > 150 AND brand_name = "samsung";

-- SELECT VARIANCE(screen_size)
-- FROM campusx.smartphones
-- WHERE brand_name = "xiaomi";


-- SELECT ABS(10000 - price) AS 'price'
-- FROM campusx.smartphones 
-- WHERE 1;

-- SELECT FLOOR(processor_speed) AS 'int_pspeed', processor_speed
-- FROM campusx.smartphones;

-- SELECT AVG(battery_capacity) AS 'avg_bat_capacity' , AVG(primary_camera_rear) AS 'avg_resolution' 
-- FROM campusx.smartphones
-- WHERE price >=100000;

-- SELECT AVG(internal_memory) 
-- FROM campusx.smartphones
-- WHERE refresh_rate >= 120 AND primary_camera_front >- 20;

-- SELECT * FROM campusx.smartphones; 


