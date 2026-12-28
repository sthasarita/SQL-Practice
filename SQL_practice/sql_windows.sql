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




 

