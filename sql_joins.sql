-- joins
-- SELECT * 
-- FROM sql_cx_live.users t1
-- CROSS JOIN sql_cx_live.groups t2

-- SELECT * 
-- FROM sql_cx_live.membership t1
-- INNER JOIN sql_cx_live.users t2
-- ON t1.user_id = t2.user_id


-- SELECT *
-- FROM sql_cx_live.membership t1
-- LEFT JOIN sql_cx_live.users t2
-- ON t1.user_id = t2.user_id


-- SELECT *
-- FROM sql_cx_live.membership t1
-- RIGHT JOIN sql_cx_live.users t2
-- ON t1.user_id = t2.user_id


-- this doesn't work on mysql we use set operation idea to obtain the result of full outer join
-- SELECT *
-- FROM sql_cx_live.membership t1
-- FULL OUTER JOIN sql_cx_live.users t2
-- ON t1.user_id = t2.user_id


-- set operations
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


-- SELECT *
-- FROM sql_cx_live.membership t1
-- LEFT JOIN sql_cx_live.users t2
-- ON t1.user_id = t2.user_id
-- UNION
-- SELECT *
-- FROM sql_cx_live.membership t1
-- RIGHT JOIN sql_cx_live.users t2
-- ON t1.user_id = t2.user_id

-- self joins
-- SELECT *
-- FROM sql_cx_live.users1 t1
-- JOIN sql_cx_live.users1 t2
-- ON t1.emergency_contact = t2.user_id


-- joining using more than one column
-- SELECT * 
-- FROM sql_cx_live.students t1
-- JOIN sql_cx_live.class t2
-- ON t1.class_id = t2.class_id
-- AND t1.enrollment_year = t2.class_year


-- joining in more than 2 tables
-- SELECT * 
-- FROM flipkart.order_details t1
-- JOIN flipkart.orders t2
-- ON t1.order_id = t2.order_id
-- JOIN flipkart.users t3
-- ON t2.user_id = t3.user_id

-- filtering columns
-- find order_id, name and city by joining users and orders
-- SELECT t2.order_id, t1.name , t1.city
-- FROM flipkart.users t1
-- JOIN flipkart.orders t2
-- ON t1.user_id = t2.user_id


-- find order_id, product vertical by joining order_details and category
-- SELECT t1.order_id, t2.category
-- FROM flipkart.order_details t1
-- JOIN flipkart.category t2
-- ON t1.category_id = t2.category_id


-- filtering rows
-- find all the orders placed in pune
-- SELECT * 
-- FROM flipkart.orders t1
-- JOIN flipkart.users t2
-- ON t1.user_id = t2.user_id
-- WHERE city = 'Pune'

-- find all orders under chairs category
-- SELECT *
-- FROM flipkart.order_details t1
-- JOIN flipkart.category t2
-- ON t1.category_id = t2.category_id
-- WHERE vertical = 'Chairs'

-- practice questions
-- find all profitable orders
-- SELECT order_id, SUM(profit)
-- FROM flipkart.order_details
-- GROUP BY order_id
-- HAVING SUM(profit) > 0;


-- find the customer who has placed max number of orders
-- SELECT t1.name , COUNT(order_id) AS 'num_orders'
-- FROM flipkart.users t1
-- JOIN flipkart.orders t2
-- ON t1.user_id = t2.user_id
-- GROUP BY t1.name
-- ORDER BY num_orders DESC
-- LIMIT 1

-- find the most profitable category
-- SELECT vertical, SUM(profit) AS 'total_profit'
-- FROM flipkart.order_details t1
-- JOIN flipkart.category t2 
-- ON t1.category_id = t2.category_id
-- GROUP BY t2.vertical
-- ORDER BY total_profit DESC
-- LIMIT 1

-- which is the most profitable state
-- SELECT t1.state,SUM(t3.profit) AS 'total_profit'
-- FROM flipkart.users t1
-- JOIN flipkart.orders t2
-- ON t1.user_id = t2.user_id
-- JOIN flipkart.order_details t3
-- ON t2.order_id = t3.order_id
-- GROUP BY t1.state
-- ORDER BY total_profit DESC
-- LIMIT 1

-- find all categories with profit higher than 5000
-- SELECT t2.vertical, SUM(t1.profit)
-- FROM flipkart.order_details t1
-- JOIN flipkart.category t2
-- ON t1.category_id = t2.category_id
-- GROUP BY t2.vertical
-- HAVING SUM(t1.profit) > 5000














