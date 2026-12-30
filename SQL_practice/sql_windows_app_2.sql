USE campus_x;
SELECT Year(date), MONTHNAME(date), SUM(views) AS 'total_views',
(SUM(views) - LAG(SUM(views)) OVER(ORDER BY YEAR(date), MONTH(date))) / LAG(SUM(views)) OVER(ORDER BY YEAR(date), MONTH(date))  * 100 AS 'percent_change'
FROM youtube_views
GROUP BY YEAR(date), MONTH(date), MONTHNAME(date);

-- percentile and quantile
-- find the median marks of all the students
WITH ranked AS (
			SELECT marks,
			ROW_NUMBER() OVER(ORDER BY marks) AS rn,
			COUNT(*) OVER() AS 'total_rows'
			FROM marks)

SELECT AVG(marks) AS median_marks
FROM ranked 
WHERE rn IN (
			FLOOR((total_rows + 1)/2),
			FLOOR((total_rows+2)/ 2));


-- segmentation
SELECT *,
NTILE(3) OVER(ORDER BY marks DESC) AS 'bucket'
FROM marks;

SELECT brand_name, model,price,
CASE
WHEN bucket = 1 THEN 'budget'
WHEN bucket = 2 THEN 'mid_range'
WHEN bucket = 3 THEN 'premium'
END AS 'phone_type'
FROM (SELECT brand_name, model, price, NTILE(3) OVER(ORDER BY price) AS 'bucket' FROM smartphones) AS t;










