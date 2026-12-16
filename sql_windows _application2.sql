 -- session - 37 part 3 (application of windows function)
 -- percent change in view month by month
USE campusx;
SELECT YEAR(date), MONTHNAME(date), SUM(views) AS 'total_views',
(SUM(views) - LAG(SUM(views)) OVER(ORDER BY YEAR(date), MONTH(date)))/ LAG(SUM(views)) OVER(ORDER BY YEAR(date), MONTH(date)) * 100 AS 'percent_change'
FROM youtube_views
GROUP BY YEAR(date), MONTH(date),MONTHNAME(date);

