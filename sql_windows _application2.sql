 -- session - 37 part 3 (application of windows function)
 -- percent change in view month by month
USE campusx;
SELECT YEAR(date), MONTHNAME(date), SUM(views) AS 'total_views',
(SUM(views) - LAG(SUM(views)) OVER(ORDER BY YEAR(date), MONTH(date)))/ LAG(SUM(views)) OVER(ORDER BY YEAR(date), MONTH(date)) * 100 AS 'percent_change'
FROM youtube_views
GROUP BY YEAR(date), MONTH(date),MONTHNAME(date);


 -- percent change in view according to quarter 
USE campusx;
SELECT YEAR(date), QUARTER(date), SUM(views) AS 'total_views',
(SUM(views) - LAG(SUM(views)) OVER(ORDER BY YEAR(date), QUARTER(date)))/ LAG(SUM(views)) OVER(ORDER BY YEAR(date), QUARTER(date)) * 100 AS 'percent_change'
FROM youtube_views
GROUP BY YEAR(date), QUARTER(date);

-- LAG can be used to keep the values of 7 rows before also
SELECT *,
((views - LAG(views, 7) OVER(ORDER BY date))/LAG(views, 7) OVER(ORDER BY date)) * 100 AS 'percent_change_in_7_days'
FROM youtube_views;

-- percentile and quantile
-- find the median marks of all the students
-- USE campusx;
-- SELECT *,
-- PERCENTILE_CONT(0.5) WITHIN GROUP(ORDER BY marks) OVER() AS 'median_marks'
-- FROM marks;
-- PERCENTILE_DISC IS NOT SUPPORTED
-- Instead of percentile_disc following code can be used
-- WITH ranked AS (
--     SELECT
--         marks,
--         ROW_NUMBER() OVER(ORDER BY marks) AS rn,
--         COUNT(*) OVER() AS total_rows
--     FROM marks
-- )
-- SELECT AVG(marks) AS median_marks
-- FROM ranked
-- WHERE rn IN (
--     FLOOR((total_rows + 1) / 2),
--     FLOOR((total_rows + 2) / 2)
-- );

-- -- instead of percentile_cont folllowing code can be used
-- WITH ranked AS (
--     SELECT
--         marks,
--         ROW_NUMBER() OVER(ORDER BY marks) AS rn,
--         COUNT(*) OVER() AS n
--     FROM marks
-- ),
-- positions AS (
--     SELECT
--         marks,
--         rn,
--         n,
--         (n - 1) * 0.5 + 1 AS pos
--     FROM ranked
-- )
-- SELECT
--     MAX(CASE WHEN rn = FLOOR(pos) THEN marks END)
--     + 
--     (MAX(CASE WHEN rn = CEIL(pos) THEN marks END)
--     - MAX(CASE WHEN rn = FLOOR(pos) THEN marks END))
--     * (pos - FLOOR(pos)) AS percentile_cont
-- FROM positions
-- GROUP BY pos;
-- -- still the result is not coming in each row so leave it we need another version of mysql
-- -- removing outliers (this code is alos not accurate leave it )
-- WITH ranked AS (
--     SELECT
--         marks,
--         ROW_NUMBER() OVER(ORDER BY marks) AS rn,
--         COUNT(*) OVER() AS n
--     FROM marks
-- ),
-- quartiles AS (
--     SELECT
--         AVG(CASE WHEN rn IN (FLOOR(1 + (n-1)*0.25),
--                               CEIL(1 + (n-1)*0.25))
--                  THEN marks END) AS Q1,

--         AVG(CASE WHEN rn IN (FLOOR(1 + (n-1)*0.75),
--                               CEIL(1 + (n-1)*0.75))
--                  THEN marks END) AS Q3
--     FROM ranked
-- ),
-- bounds AS (
--     SELECT
--         Q1,
--         Q3,
--         Q3-Q1 AS IQR,
--         Q1-1.5*(Q3-Q1) AS lower_bound,
--         Q3+1.5*(Q3-Q1) AS upper_bound
--     FROM quartiles
-- )
-- SELECT m.*
-- FROM marks m
-- CROSS JOIN bounds b
-- WHERE m.marks < b.lower_bound
--    OR m.marks > b.upper_bound;
--    
-- SELECT * FROM marks;


-- segmentation
SELECT *,
NTILE(3) OVER(ORDER BY marks DESC) AS 'bucket'
FROM marks;

-- giving categories to those phones which may be premium , budget and mid-range
SELECT brand_name, model, price,
CASE
    WHEN bucket = 1 THEN 'budget'
    WHEN bucket = 2 THEN 'mid-range'
    WHEN bucket = 3 THEN 'premium'
END AS 'phone_type'
FROM (SELECT brand_name, model, price,
NTILE(3) OVER(ORDER BY price) AS 'bucket'
FROM smartphones
) AS t;
-- giving such categories to each brand phone
SELECT brand_name, model, price,
CASE
    WHEN bucket = 1 THEN 'budget'
    WHEN bucket = 2 THEN 'mid-range'
    WHEN bucket = 3 THEN 'premium'
END AS 'phone_type'
FROM (SELECT brand_name, model, price,
NTILE(3) OVER(PARTITION BY brand_name ORDER BY price) AS 'bucket'
FROM smartphones
) AS t;


-- cumulative distribution function is also window function
SELECT *
FROM (SELECT *,
CUME_DIST() OVER(ORDER BY marks) AS 'Percentile_Score'
FROM marks) t
WHERE t.Percentile_Score > 0.90;

-- partition by multiple columns
-- airlines dataset 
CREATE DATABASE airlines_db;
USE airlines_db;
SELECT * FROM compressed_airlines_data;
-- the following code shows how we can do partition by multiple columns
SELECT * FROM(SELECT source_city, destination_city,airline, AVG(price) AS 'avg_fare',
DENSE_RANK() OVER(PARTITION BY source_city, destination_city ORDER BY AVG(price)) AS 'rank'
FROM compressed_airlines_data
GROUP BY source_city, destination_city, airline) AS t
WHERE t.rank <= 2;





