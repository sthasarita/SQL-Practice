USE sql_cx_live;
-- find the movie with highest rating 
-- this approach don't work 
-- SELECT name, MAX(score)
-- FROM movies


-- using order by 
-- SELECT name,score 
-- FROM movies
-- ORDER BY score DESC
-- LIMIT 1


-- also we can do this first finding the highest rating
SELECT MAX(score) FROM movies;
-- find the name of the highest rated movie
SELECT name FROM movies WHERE score = 9.3;


-- using subquery
SELECT name, score
FROM movies
WHERE score = ( SELECT MAX(score) FROM movies);

-- the difference between them is that first approach is not dynamic 
-- however the second approach using subquery is dynamic

-- independent subquery - scalar subquery
-- find the movie with highest profit 
SELECT *
FROM movies 
WHERE (gross - budget) = (SELECT MAX(gross - budget) FROM movies);

-- Same order by 
SELECT name, (gross - budget) AS 'profit'
FROM movies
ORDER BY profit DESC
LIMIT 1;

-- find how many movies have a rating > the avg of all the movie ratings(Find the count of above average movies)
SELECT COUNT(*)
FROM movies
WHERE score > (SELECT AVG(score)
               FROM movies);

-- find the highest rated movie of 2000
SELECT * 
FROM movies
WHERE score = (SELECT MAX(score) 
				FROM movies
				WHERE year = 2000)
AND year = 2000;

-- find the highest rated movie among all movies whose number of votes are > the dataset avg votes
SELECT * 
FROM movies 
WHERE score = (SELECT MAX(score) 
				FROM movies 
				WHERE votes > (SELECT AVG(votes)
							   FROM movies));
                               
                               
                               
                               
-- independent subquery - row subquery
-- find all users who never ordered
USE zomato;
SELECT *
FROM users 
WHERE user_id NOT IN (SELECT DISTINCT user_id 
                      FROM orders);



-- find all the movies made by top 3 directors(in terms of total gross income)
USE sql_cx_live;
WITH top_directors AS (SELECT director 
						FROM movies
                        GROUP BY director
						ORDER BY SUM(gross) DESC
						LIMIT 3)
SELECT *
FROM movies
WHERE director IN (SELECT * FROM top_directors);

-- find all the movies of all those actors whose filmography's avg rating > 8.5(take 25000 votes as cutoff)
SELECT * 
FROM movies 
WHERE star IN (SELECT star 
				FROM movies
				WHERE votes > 25000
				GROUP BY star
				HAVING AVG(score) > 8.5) 
AND votes > 25000;

-- independent subquery - table subquery
-- find the most profitable movie of each year
SELECT * 
FROM movies 
WHERE (year, gross - budget) IN (SELECT year, MAX(gross - budget) AS 'profit' 
								    FROM movies
									GROUP BY year);

-- find the highest rated movie of each genre votes cutoff of 25000
SELECT * 
FROM movies
WHERE (genre, score) IN (SELECT genre,MAX(score) 
							FROM movies
							WHERE votes > 25000
							GROUP BY genre)
AND votes > 25000;

-- find the highest grossing movies of top 5 actor/ director combo in terms of total gross income
WITH top_dir_star AS (SELECT director, star, MAX(gross)
						FROM movies
						GROUP BY director, star 
						ORDER BY SUM(gross) DESC
						LIMIT 5)
SELECT * 
FROM movies
WHERE (director, star, gross) IN (SELECT * FROM top_dir_star);                        
                        
-- correlated subquery
-- find all the movies that have a rating higher than the average rating of movies in the same genre.
SELECT * 
FROM movies m1
WHERE score > (SELECT AVG(score) 
				FROM movies m2 
				WHERE m2.genre = m1.genre);
                
-- find the favorite food of each customer.
USE zomato;
WITH fav_food AS (SELECT t1.user_id,t1.name, t4.f_name, COUNT(*) AS 'frequency'
					FROM users t1
					JOIN orders t2 ON t1.user_id = t2.user_id
					JOIN order_details t3 ON t2.order_id = t3.order_id
					JOIN food t4 ON t3.f_id = t4.f_id
					GROUP BY t1.user_id,t1.name, t3.f_id, t4.f_name)

SELECT *
FROM fav_food f1
WHERE frequency = (SELECT MAX(frequency) FROM fav_food f2 WHERE f2.user_id = f1.user_id);

-- usage with select
-- get the percentage of votes for each movie compared to the total number of votes.
USE sql_cx_live;
SELECT name, (votes/(SELECT SUM(votes) FROM movies)) * 100 AS 'vote_percent' 
FROM movies;


-- display all movie names, genre, score, and avg(score) of genre
SELECT name, genre, score, (SELECT AVG(score) 
							FROM movies m2 
							WHERE m2.genre = m1.genre)
FROM movies m1;

-- usage with from
-- display average rating of all the restaurants
USE zomato;
SELECT r_name, avg_rating
FROM (SELECT r_id, AVG(restaurant_rating) AS 'avg_rating'
		FROM orders
		GROUP BY r_id) t1 JOIN restaurants t2
		ON t1.r_id = t2.r_id;
        
-- usage with having
-- find genres having avg score > avg score of all the movies
USE sql_cx_live;
SELECT genre, AVG(score)
FROM movies
GROUP BY genre
HAVING AVG(score) > (SELECT AVG(score) FROM movies);

-- subquery in insert
-- loyal_customer_table
CREATE TABLE loyal_users(user_id INTEGER PRIMARY KEY,
name VARCHAR(255) NOT NULL, 
money INTEGER NOT NULL DEFAULT 0);


-- populate a already created loyal_customers table with records of only those customers who have ordered food more than 3 times.
INSERT INTO loyal_users
(user_id, name)
SELECT t1.user_id, t1.name
FROM users t1
JOIN orders t2 ON t1.user_id = t2.user_id
GROUP BY t1.user_id, t1.name
HAVING COUNT(*) > 3;

SELECT * FROM loyal_users;

-- subquery in delete
-- delete all the customers record who have never ordered
DELETE FROM users
WHERE user_id NOT IN  (SELECT DISTINCT(user_id) FROM orders);

-- subquery in update
-- populate the money col of  loyal_customer table using the orders table. Provise a 10 % app money to all customers based on therir order value.
UPDATE loyal_users t1
SET money = (SELECT SUM(amount)* 0.1
				FROM orders t2
				WHERE t2.user_id = t1.user_id);


					



                        


