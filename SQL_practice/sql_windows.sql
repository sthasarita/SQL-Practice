USE campusx;
CREATE TABLE marks(
student_id INTEGER PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(255),
branch VARCHAR(255),
marks INTEGER
);

INSERT INTO marks(name, branch, marks)
VALUES
('Nitish','EEE',82),
('Rishabh','EEE',91),
('Anukant','EEE',69),
('Rupesh','EEE',55),
('Shubham','CSE',78),
('Ved','CSE',43),
('Deepak','CSE',98),
('Arpan','CSE',95),
('Vinay','ECE',95),
('Ankit','ECE',88),
('Anand','ECE',81),
('Rohit','ECE',95),
('Prashant','MECH',75),
('Amit','MECH',69),
('Sunny','MECH',39),
('Gautam','MECH',51);
select * from marks;
-- Usage of avg func in window 
SELECT *, 
AVG(marks) OVER(PARTITION BY branch) 
FROM marks;

-- find all the students who have marks higher than their avg marks of their respective branch
SELECT * 
FROM (SELECT *,
		AVG(marks) OVER(PARTITION BY branch) AS 'avg_marks'
		FROM marks) AS t
WHERE t.marks > t.avg_marks;

SELECT *,
MAX(marks) OVER(),
MIN(marks) OVER(),
AVG(marks) OVER(),
MAX(marks) OVER(PARTITION BY branch),
MIN(marks) OVER(PARTITION BY branch),
AVG(marks) OVER(PARTITION BY branch)
FROM marks; 


-- giving rank to the students of entire branch on the basis of their marks
SELECT *, 
RANK() OVER(ORDER BY marks DESC)
FROM marks;




-- giving rank to the students of each branch on the basis of their marks
SELECT *,
RANK() OVER(PARTITION BY branch ORDER BY marks DESC)
FROM marks;

-- giving rank to the students of each branch on the basis of their marks using dense_rank
SELECT *,
RANK() OVER(PARTITION BY branch ORDER BY marks DESC),
DENSE_RANK() OVER(PARTITION BY branch ORDER BY marks DESC)
FROM marks;


-- giving numbers to rows of the table using ROW_NUMBER()
SELECT *,
ROW_NUMBER() OVER()
FROM marks;

SELECT *, 
ROW_NUMBER() OVER(PARTITION BY branch)
FROM marks;

-- creating another column of roll_no using ROW_NUMBER() 
SELECT *,
CONCAT(branch, "-", ROW_NUMBER() OVER(PARTITION BY branch)) AS 'roll_no'
FROM marks;

-- rank function
-- find the top 2 most paying customer of each month
SELECT * FROM(SELECT MONTHNAME(date), user_id, SUM(amount) AS 'total_sum',
				RANK() OVER(PARTITION BY MONTHNAME(date) ORDER BY SUM(amount) DESC) AS 'month_rank'
				FROM orders
				GROUP BY MONTHNAME(date), user_id
				ORDER BY MONTHNAME(date) DESC) AS t
WHERE t.month_rank < 3;


USE campus_x;
-- first_value, last_value, nth_value
-- taking out the highest value of marks for each row of the table
SELECT *,
FIRST_VALUE(marks) OVER(ORDER BY marks DESC)
FROM marks;

SELECT *,
FIRST_VALUE(name) OVER(ORDER BY marks DESC)
FROM marks;

-- taking out the highest value of marks for each branch of the table
SELECT *,
FIRST_VALUE(marks) OVER(PARTITION BY branch ORDER BY marks DESC)
FROM marks;

SELECT *,
LAST_VALUE(marks) OVER(ORDER BY marks DESC)
FROM marks;

SELECT *,
LAST_VALUE(marks) OVER(PARTITION BY branch ORDER BY marks DESC)
FROM marks;

-- doing the correction using the frame 
SELECT *, 
LAST_VALUE(marks) OVER(PARTITION BY branch ORDER BY marks DESC 
                       ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS 'rank'
FROM marks;

SELECT *,
LAST_VALUE(marks) OVER(ORDER BY marks DESC ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS 'rank'
FROM marks;

-- nth value
SELECT *,
NTH_VALUE(marks, 5) OVER(ORDER BY marks DESC ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)
FROM marks;

-- finding the last 5th value of marks 
SELECT *,
NTH_VALUE(marks, 5) OVER (ORDER BY marks ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)
FROM marks;

-- find the branch topper
SELECT DISTINCT branch, branch_topper
FROM (SELECT *,
		FIRST_VALUE(name) OVER(PARTITION BY branch ORDER BY marks DESC ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS 'branch_topper'
		FROM marks) AS temp;
 
 -- printing the name, branch and marks of the topper from each branch
SELECT name, branch, marks
FROM (SELECT *,
		FIRST_VALUE(marks) OVER(PARTITION BY branch ORDER BY marks DESC ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS 'top_marks',
		FIRST_VALUE(name) OVER(PARTITION BY branch ORDER BY marks DESC ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS 'branch_topper'
		FROM marks) AS t
WHERE t.name = t.branch_topper AND t.marks = t.top_marks;


        
-- printing the name, branch and marks of the lowest scorer student from each branch
SELECT name, branch, marks
FROM (SELECT *,
		LAST_VALUE(name) OVER(PARTITION BY branch ORDER BY marks DESC ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS 'lowest_scorer',
		LAST_VALUE(marks) OVER(PARTITION BY branch ORDER BY marks DESC ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS 'lowest_score'
		FROM marks) AS t
WHERE t.name = t.lowest_scorer AND t.marks = t.lowest_score;


-- printing the name, branch and marks of the lowest scorer student from each branch using different way of writing window specification
SELECT name, branch, marks
FROM (SELECT *,
		LAST_VALUE(name) OVER w AS 'lowest_scorer',
		LAST_VALUE(marks) OVER w AS 'lowest_score'
		FROM marks
        WINDOW w AS (PARTITION BY branch ORDER BY marks DESC ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)
        ) AS t
WHERE t.name = t.lowest_scorer AND t.marks = t.lowest_score;
-- find the 2nd last guy of each branch, 5th topper of each branch 
SELECT *,
NTH_VALUE(name, 2) OVER(PARTITION BY branch ORDER BY marks ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS '2nd_last'
FROM marks;

SELECT *,
NTH_VALUE(name, 5) OVER(PARTITION BY branch ORDER BY marks DESC ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS '5th_topper'
FROM marks;


-- use of lead and lag
SELECT *,
LEAD(marks) OVER(ORDER BY student_id),
LAG(marks) OVER(ORDER BY student_id)
FROM marks;

SELECT *,
LEAD(marks) OVER(PARTITION BY branch ORDER BY student_id),
LAG(marks) OVER(PARTITION BY branch ORDER BY student_id)
FROM marks;


-- find the MOM (MONTH ON MONTH) revenue growth of zomato
SELECT MONTHNAME(date) AS 'month', SUM(amount) AS 'total_month',
((SUM(amount) - LAG(SUM(amount)) OVER(ORDER BY MONTH(date))) / LAG(SUM(amount)) OVER(ORDER BY MONTH(date))) * 100 AS 'growth_percent'
FROM orders
GROUP BY MONTH(date)
ORDER BY MONTH(date);


