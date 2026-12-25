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



















