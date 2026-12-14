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
-- Usage of avg func in window 
SELECT *,AVG(marks) OVER(PARTITION BY branch)
FROM marks;
SELECT *, 
MIN(marks) OVER(),
MAX(marks) OVER(),
AVG(marks) OVER(),
MIN(marks) OVER(PARTITION BY branch),
MAX(marks) OVER(PARTITION BY branch),
AVG(marks) OVER(PARTITION BY branch)
FROM marks;

-- find all the students who have marks higher than their avg marks of their respective branch
-- NOTE : this question can be solved using correlated query but that query is n't efficient than the below code 
SELECT * FROM (SELECT *, 
				AVG(marks) OVER(PARTITION BY branch) AS 'avg_marks'
				FROM marks) t
WHERE t.marks > t.avg_marks;

-- giving rank to the students of entire branch on the basis of their marks
SELECT *,
RANK() OVER(ORDER BY marks DESC) 
FROM marks;


-- giving rank to the students of each branch on the basis of their marks
SELECT *,
RANK() OVER(PARTITION BY branch ORDER BY marks DESC) 
FROM marks;

-- rank hides the sequence of number. if two data have same value it will give same rank and escape the number of rank and give another data another rank
-- so we have dense_rank
SELECT *,
RANK() OVER(PARTITION BY branch ORDER BY marks DESC),
DENSE_RANK() OVER(PARTITION  BY branch ORDER BY marks DESC)
FROM marks;

-- giving numbers to rows of the table using ROW_NUMBER()
SELECT *, 
ROW_NUMBER() OVER()
FROM marks;

-- creating another column of roll_no using ROW_NUMBER() 
SELECT *, 
CONCAT(branch, "-", ROW_NUMBER() OVER(PARTITION BY branch)) AS 'roll_no'
FROM marks;

-- rank function
-- find the top 2 most paying customer of each month
USE zomato;
SELECT * FROM (SELECT MONTHNAME(date) AS 'month', user_id, SUM(amount) AS 'total',
				RANK() OVER(PARTITION BY MONTHNAME(date) ORDER BY SUM(amount) DESC) AS 'month_rank'
				FROM orders
				GROUP BY MONTHNAME(date), user_id
				ORDER BY MONTHNAME(date)) t
                WHERE t.month_rank < 3;


USE campusx;
-- first_value, last_value, nth_value
-- taking out the highest value of marks for each row of the table
SELECT *,
FIRST_VALUE(marks) OVER(ORDER BY marks DESC)
FROM marks;

-- taking out the highest value of marks securing name of student for each row of the table
SELECT *,
FIRST_VALUE(name) OVER(ORDER BY marks DESC)
FROM marks;

-- taking out the highest value of marks for each branch of the table
SELECT *,
FIRST_VALUE(marks) OVER(PARTITION BY branch ORDER BY marks DESC)
FROM marks;

-- last_value
-- taking out the lowest marks for each row in the table
SELECT *, 
LAST_VALUE(marks) OVER(ORDER BY marks DESC)
FROM marks;
-- this code won't work out because the exact marks will appear in the same row as the frame is set in such a way that we see from the first row to the current row
-- so last value becomes the value of the current row

-- using frame different settings to solve another problem
SELECT *, 
LAST_VALUE(marks) OVER(ORDER BY marks DESC 
                       ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)
FROM marks;

-- ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING
SELECT *, 
LAST_VALUE(name) OVER(ORDER BY marks DESC 
					  ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING)
FROM marks;

-- nth_value
-- finding the second highest marks from each branch
SELECT *, 
NTH_VALUE(marks,2) OVER(PARTITION BY branch
                        ORDER BY marks DESC
                        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS 'second_highest'
FROM marks;

-- find the branch topper
SELECT DISTINCT branch, branch_topper
FROM (SELECT *,
		FIRST_VALUE(name) OVER(PARTITION BY branch
							   ORDER BY marks DESC) AS 'branch_topper'
		FROM marks) AS temp;-- as temp is necessary because subquery table is temporary and we need to give it the name

-- printing the name, branch and marks of the topper from each branch
SELECT name, branch, marks
FROM (SELECT *,
		FIRST_VALUE(name) OVER(PARTITION BY branch
							   ORDER BY marks DESC) AS 'topper_name',
		FIRST_VALUE(marks) OVER(PARTITION BY branch
								ORDER BY marks DESC) AS 'topper_marks'
		FROM marks) AS t
WHERE t.name = t.topper_name AND t.marks = t.topper_marks;
      
        
-- printing the name, branch and marks of the lowest scorer student from each branch
SELECT name, branch, marks
FROM (SELECT *,
		LAST_VALUE(name) OVER(PARTITION BY branch
							   ORDER BY marks DESC
                               ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS 'low_scorer_name',
		LAST_VALUE(marks) OVER(PARTITION BY branch
								ORDER BY marks DESC
                                ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS 'low_scorer_marks'
		FROM marks) AS t
WHERE t.name = t.low_scorer_name AND t.marks = t.low_scorer_marks;

-- printing the name, branch and marks of the lowest scorer student from each branch using different way of writing window specification
SELECT name, branch, marks
FROM (SELECT *,
		LAST_VALUE(name) OVER w AS 'low_scorer_name',
		LAST_VALUE(marks) OVER w AS 'low_scorer_marks'
		FROM marks
        WINDOW w AS (PARTITION BY branch
							   ORDER BY marks DESC
                               ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)
        ) AS t
WHERE t.name = t.low_scorer_name AND t.marks = t.low_scorer_marks;

-- find the 2nd last guy of each branch, 5th topper of each branch 
SELECT name, branch, marks 
FROM (SELECT *,
		NTH_VALUE(name,2) OVER w AS "second_last",
		NTH_VALUE(marks, 2) OVER w AS "second_last_marks"
		FROM marks
        WINDOW w AS (PARTITION BY branch
							 ORDER BY marks
							 ROWS BETWEEN UNBOUNDED PRECEDING 
							 AND UNBOUNDED FOLLOWING)
        ) AS t
WHERE t.name = t.second_last AND t.marks = t.second_last_marks;

-- find the 5th topper of each branch 
SELECT name, branch, marks 
FROM (SELECT *,
		NTH_VALUE(name,5) OVER w AS "fifth_topper",
		NTH_VALUE(marks, 5) OVER w AS "fifth_topper_marks"
		FROM marks
        WINDOW w AS (PARTITION BY branch
							 ORDER BY marks DESC
							 ROWS BETWEEN UNBOUNDED PRECEDING 
							 AND UNBOUNDED FOLLOWING)
        ) AS t
WHERE t.name = t.fifth_topper AND t.marks = t.fifth_topper_marks;
-- this returns null as there are only 4 students in each branch

-- usage of lead and lag window function in column marks
SELECT *, 
LAG(marks) OVER(ORDER BY student_id),
LEAD(marks) OVER(ORDER BY student_id)
FROM marks;

SELECT *,
LAG(marks) OVER(PARTITION BY branch ORDER BY student_id),
LEAD(marks) OVER(PARTITION BY branch ORDER BY student_id)
FROM marks;


-- find the MOM (MONTH ON MONTH) revenue growth of zomato
USE zomato;

SELECT MONTHNAME(date) AS 'month', SUM(amount) AS 'total_month',
((SUM(amount) - LAG(SUM(amount)) OVER(ORDER BY MONTH(date)))/ LAG(SUM(amount)) OVER(ORDER BY MONTH(date))) * 100 AS 'growth_percent'
FROM orders
GROUP BY MONTH(date),MONTHNAME(date)
ORDER BY MONTH(date);

