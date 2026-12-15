-- application of window functions
-- ranking
-- find the top 5 batsman from each team based on number of runs they made
USE campusx;
SELECT * FROM (SELECT BattingTeam, batter,SUM(batsman_run) AS 'total_runs',
				DENSE_RANK() OVER(PARTITION BY BattingTeam ORDER BY SUM(batsman_run) DESC ) AS 'rank_within_team'
				FROM ipl_ball_by_ball_2008_2022
				GROUP BY BattingTeam, batter) AS t
WHERE t.rank_within_team < 6;


-- find the carrer_runs of V Kohli after 50th match , 100th match and so on(CUMULATIVE SUM)
SELECT * FROM(SELECT 
				CONCAT("Match - ", CAST(ROW_NUMBER() OVER(ORDER BY ID) AS CHAR)) AS "match_no",
				SUM(batsman_run) AS 'runs_scored', 
				SUM(SUM(batsman_run)) OVER(ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS "Cumulative_runs"
				FROM ipl_ball_by_ball_2008_2022
				WHERE batter = "V Kohli"
				GROUP BY ID) AS t
WHERE t.match_no = "Match - 50" OR t.match_no = "Match - 100";

-- find the career_avg of V Kohli and running average taking 5 row as window_size
SELECT * FROM(SELECT 
				CONCAT("Match - ", CAST(ROW_NUMBER() OVER(ORDER BY ID) AS CHAR)) AS "match_no",
				SUM(batsman_run) AS 'runs_scored', 
				SUM(SUM(batsman_run)) OVER w AS "Cumulative_runs",
                AVG(SUM(batsman_run)) OVER w AS "Cumulative_avg",
                AVG(SUM(batsman_run)) OVER(ROWS BETWEEN 5 PRECEDING AND CURRENT ROW) AS 'rolling_avg'
				FROM ipl_ball_by_ball_2008_2022
				WHERE batter = "V Kohli"
				GROUP BY ID
                WINDOW w AS (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)) AS t;
			
            
-- percent of total
USE zomato;
SELECT t3.f_id,t3.f_name,
(total_value / SUM(total_value) OVER()) * 100 AS 'percent_of_total'
FROM (SELECT f_id, SUM(amount) AS 'total_value'
FROM orders t1
JOIN order_details t2
ON t1.order_id = t2.order_id
WHERE r_id  = 1
GROUP BY f_id) as t
JOIN food t3
ON t.f_id = t3.f_id
ORDER BY percent_of_total DESC



