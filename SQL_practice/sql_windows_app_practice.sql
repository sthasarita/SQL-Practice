select * from ipl;
-- application of window functions
-- ranking
-- find the top 5 batsman from each team based on number of runs they made

SELECT * 
FROM (SELECT BattingTeam,batter, SUM(batsman_run),
		DENSE_RANK() OVER(PARTITION BY BattingTeam ORDER BY SUM(batsman_run) DESC) AS 'rank'
		FROM ipl
		GROUP BY BattingTeam, batter) AS t
WHERE t.rank < 6
ORDER BY t.BattingTeam, t.rank;

-- info about hardik pandya
-- SELECT DISTINCT(batter)
-- FROM ipl
-- ORDER BY batter;
-- SELECT *
-- FROM ipl
-- WHERE batter = 'HH Pandya';


-- find the carrer_runs of V Kohli after 50th match , 100th match and so on(CUMULATIVE SUM)
SELECT * 
FROM (SELECT *,
		CONCAT("Match - ", CAST(ROW_NUMBER() OVER(ORDER BY ID) AS CHAR)) AS 'match_no',
		SUM(batsman_run) AS 'run_scored',
		SUM(SUM(batsman_run)) OVER(ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS 'cumulative_runs'
		FROM ipl
		WHERE batter = 'V kohli'
		GROUP BY ID) AS t
WHERE t.match_no IN ("Match - 50", "Match - 100", "Match - 120");



-- find the career_avg of V Kohli 
SELECT * 
FROM (SELECT *,
		CONCAT("Match - ", CAST(ROW_NUMBER() OVER(ORDER BY ID) AS CHAR)) AS 'match_no',
		SUM(batsman_run) AS 'run_scored',
		SUM(SUM(batsman_run)) OVER w AS 'cumulative_runs',
		AVG(SUM(batsman_run)) OVER w AS 'carrer_avg'
		FROM ipl
		WHERE batter = 'V kohli'
		GROUP BY ID
        WINDOW w AS (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)) AS t
;

-- percent of total
USE zomato;
SELECT t3.f_id,t3.f_name,
(total_value / SUM(total_value) OVER()) * 100 AS 'percent_of_total'
FROM (SELECT f_id, SUM(amount) AS 'total_value'
FROM orders t1
JOIN order_details t2
ON t1.order_id = t2.order_id
WHERE r_id  = 2
GROUP BY f_id) as t
JOIN food t3
ON t.f_id = t3.f_id
ORDER BY percent_of_total DESC

