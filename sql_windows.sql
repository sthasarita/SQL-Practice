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






