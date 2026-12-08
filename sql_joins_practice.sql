-- SELECT * 
-- FROM sql_cx_live.users1 t1
-- CROSS JOIN sql_cx_live.groups t2 

-- SELECT * 
-- FROM sql_cx_live.membership t1
-- INNER JOIN sql_cx_live.users1 t2
-- ON t1.user_id = t2.user_id


-- SELECT * 
-- FROM sql_cx_live.membership t1
-- LEFT JOIN sql_cx_live.users1 t2
-- ON t1.user_id = t2.user_id


-- SELECT * 
-- FROM sql_cx_live.membership t1
-- RIGHT JOIN sql_cx_live.users1 t2
-- ON t1.user_id = t2.user_id

-- SELECT * 
-- FROM sql_cx_live.person1 
-- UNION 
-- SELECT * 
-- FROM sql_cx_live.person2

-- SELECT * 
-- FROM sql_cx_live.person1
-- UNION ALL
-- SELECT * 
-- FROM sql_cx_live.person2

-- SELECT * 
-- FROM sql_cx_live.person1
-- INTERSECT 
-- SELECT * 
-- FROM sql_cx_live.person2


-- SELECT * 
-- FROM sql_cx_live.person1
-- EXCEPT 
-- SELECT *
-- FROM sql_cx_live.person2

--  full outer join using set operations
-- SELECT * 
-- FROM sql_cx_live.membership t1
-- LEFT JOIN sql_cx_live.users1 t2
-- ON t1.user_id = t2.user_id
-- UNION 
-- SELECT * -- 
-- FROM sql_cx_live.membership t1
-- RIGHT JOIN sql_cx_live.users1 t2 
-- ON t1.user_id = t2.user_id

-- SELECT * 
-- FROM sql_cx_live.users1 t1 
-- JOIN sql_cx_live.users1 t2
-- ON t1.emergency_contact = t2.user_id


-- SELECT * 
-- FROM sql_cx_live.students t1
-- JOIN sql_cx_live.class t2
-- ON t1.class_id = t2.class_id
-- AND t1.enrollment_year = t2.class_year

-- SELECT *
-- FROM flipkart.order_details t1
-- JOIN flipkart.orders t2
-- ON t1.order_id = t2.order_id
-- JOIN flipkart.users t3 
-- ON t2.user_id = t3.user_id
-- WHERE city = 'Indore'















