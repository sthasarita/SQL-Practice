-- JOINS (CROSS JOIN)
SELECT * 
FROM users1;

SELECT * 
FROM sql_cx_live.groups;

SELECT * 
FROM users1 t1
CROSS JOIN groups t2;

-- INNER JOIN
SELECT t2.membership_id, t2.group_id, t2.user_id , t1.name
FROM users1 t1
INNER JOIN membership t2
ON t1.user_id = t2.user_id;

-- left outer join
SELECT *
FROM users1 t1 
LEFT JOIN membership t2
ON t1.user_id = t2.user_id;


-- right outer join
SELECT *
FROM users1 t1
RIGHT JOIN membership t2
ON t1.user_id = t2.user_id;

-- set operations 
-- union
SELECT * 
FROM person1
UNION 
SELECT * 
FROM person2;

-- unionall
SELECT *
FROM person1
UNION ALL
SELECT * 
FROM person2;


-- INTERSECT 
SELECT *
FROM person1
INTERSECT 
SELECT * 
FROM person2;

-- EXCEPT
SELECT * 
FROM person1
EXCEPT
SELECT * 
FROM person2;


-- full join using set operation union
SELECT * 
FROM users1 t1 
LEFT JOIN membership t2
ON t1.user_id = t2.user_id
UNION 
SELECT * 
FROM users1 t1 
RIGHT JOIN membership t2
ON t1.user_id = t2.user_id;


-- SELF JOIN
SELECT *
FROM users1 t1 
JOIN users1 t2
ON t1.emergency_contact = t2.user_id;


-- JOINING MORE THAN TWO COLUMNS 
SELECT * 
FROM students t1 
INNER JOIN class t2
ON t1.class_id = t2.class_id 
AND t1.enrollment_year = t2.class_year;


-- joining more than two tables
SELECT *
FROM order_details t1
INNER JOIN orders t2
ON t1.order_id = t2.order_id 
INNER JOIN users t3
ON t2.user_id = t3.user_id;


-- filtering columns
-- find order_id, name and city by joining users and orders
SELECT order_id,name, city
FROM orders t1
INNER JOIN users t2
ON t1.user_id = t2.user_id;


-- find order_id, product vertical by joining order_details and category
SELECT order_id , category
FROM order_details t1
INNER JOIN category t2
ON t1.category_id = t2.category_id;


-- filtering rows
-- find all the orders placed in pune
SELECT *
FROM orders t1
INNER JOIN users t2
ON t1.user_id = t2.user_id
WHERE city = 'Pune';


-- find all orders under chairs category
SELECT * 
FROM order_details t1
INNER JOIN category t2
ON t1.category_id = t2.category_id
WHERE vertical = "Chairs";

-- practice questions
-- find all profitable orders
SELECT * FROM order_details;
SELECT order_id , SUM(profit)
FROM order_details
GROUP BY order_id
HAVING SUM(profit) > 0;



-- find the customer who has placed max number of orders
SELECT * FROM (SELECT t1.user_id,t1.name, COUNT(DISTINCT(t2.order_id)) AS 'no_orders'
FROM users t1
INNER JOIN orders t2
ON t1.user_id = t2.user_id
GROUP BY t1.user_id
ORDER BY no_orders DESC) as t
LIMIT 1;



-- find the most profitable category
SELECT t2.vertical, SUM(profit)
FROM order_details t1
INNER JOIN category t2
ON t1.category_id = t2.category_id
GROUP BY t2.vertical
HAVING SUM(profit) > 0 
ORDER BY SUM(profit) DESC
LIMIT 1;

-- which is the most profitable state
SELECT t1.state, SUM(profit) AS 'total_profit'
FROM users t1
INNER JOIN orders t2
ON t1.user_id = t2.user_id
INNER JOIN order_details t3
ON t2.order_id = t3.order_id
GROUP BY t1.state
HAVING total_profit > 0
ORDER BY total_profit DESC
LIMIT 1;


-- find all categories with profit higher than 5000
SELECT t2.vertical, SUM(profit) AS 'total_profit'
FROM order_details t1
INNER JOIN category t2
ON t1.category_id = t2.category_id
GROUP BY t2.vertical
HAVING total_profit > 5000;
























