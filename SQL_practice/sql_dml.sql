CREATE DATABASE patan_db;
USE patan_db;
CREATE TABLE patients(
p_id INTEGER PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(255)NOT NULL,
age INTEGER NOT NULL,
d_id INTEGER,
FOREIGN KEY (d_id) 
REFERENCES doctor(d_id),
CONSTRAINT patient_age_check 
CHECK (age > 18 AND age < 50)
);
ALTER TABLE patients 
ADD COLUMN phone_no INTEGER NOT NULL AFTER name;

CREATE TABLE doctor(
d_id INTEGER PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(255) NOT NULL
);

-- INSERT INTO patients 
-- VALUES("Ritu", 34, 1);
-- AUTO_INCREMENT does not mean MySQL automatically ignores that column when counting the values in an INSERT statement.
-- It means MySQL automatically generates its value when you omit it from the column list or provide NULL.



INSERT INTO doctor(name)
VALUES ("Tushar");

INSERT INTO patients(name, age, d_id)
VALUES ("Oman", 23, 1);


INSERT INTO patients(p_id, name, age, d_id)
VALUES (NULL, "Yubraj", 23,1);

select * from patients;

select * from doctor;

INSERT INTO patients(name,age)
VALUES ("hemanta",  19);-- as the d_id is not given , mysql tries to insert null values in it but, there is no any doctor record for d_id = NULL so it is error
drop database patan_db;-- if you allow null values in d_id of patients table then it works



ALTER TABLE patients 
DROP COLUMN phone_no;

INSERT INTO patients(name,age)
VALUES ("hemanta",  19); -- not null column of patients which is phone number is not specified and its data is also not inserted in such case mysql understand that
-- we can't keep null values so it keep default value which is also not present so it insert 0 with a disclaimer

INSERT INTO patients(phone_no, name, age)
VALUES (999, "tarun", 23); -- zigzag naming of the column name and entering its data works


INSERT INTO doctor(name)
VALUES ("unika");




USE patan_db;

-- phone_no is INTEGER (max 2,147,483,647) so 10-digit numbers won't fit; widen it first
ALTER TABLE patients MODIFY phone_no BIGINT NOT NULL;

-- 1) doctors first (patients.d_id references doctor.d_id)
INSERT INTO doctor (name) VALUES
('Dr. Rojina Joshi'),
('Dr. Sarita Rai'),
('Dr. Ganesh Tamang'),
('Dr. Hari Koirala'),
('Dr. Suresh Limbu'),
('Dr. Chandra Sharma'),
('Dr. Nabin Tamang'),
('Dr. Sabina Basnet'),
('Dr. Krishna Joshi'),
('Dr. Chandra Joshi'),
('Dr. Mina Lama'),
('Dr. Yogesh Gurung'),
('Dr. Prakash Regmi'),
('Dr. Dipika Gurung'),
('Dr. Aarav Shrestha'),
('Dr. Sanjay Regmi'),
('Dr. Madan Limbu'),
('Dr. Suresh Adhikari'),
('Dr. Laxmi Pandey'),
('Dr. Anil Pandey'),
('Dr. Laxmi Lama'),
('Dr. Rajesh Khadka'),
('Dr. Bimala Shrestha'),
('Dr. Ujjwal Subedi'),
('Dr. Madan Dahal'),
('Dr. Hari Shrestha'),
('Dr. Sabina Thapa'),
('Dr. Bimala Adhikari'),
('Dr. Anil Rai'),
('Dr. Sushila Bhandari'),
('Dr. Kiran Subedi'),
('Dr. Bimala Thapa'),
('Dr. Bikash Poudel'),
('Dr. Tara Khadka'),
('Dr. Anil Koirala'),
('Dr. Kamal Adhikari'),
('Dr. Kabita Joshi'),
('Dr. Kabita Neupane'),
('Dr. Shyam Acharya'),
('Dr. Anisha Thapa'),
('Dr. Bimala Basnet'),
('Dr. Sarita Poudel'),
('Dr. Bikash Neupane'),
('Dr. Janak Adhikari'),
('Dr. Chandra Karki'),
('Dr. Uma Pandey'),
('Dr. Nisha Adhikari'),
('Dr. Rojina Rai'),
('Dr. Pratima Shrestha'),
('Dr. Elina Magar');

-- 2) patients (age 19-49 to satisfy the CHECK constraint)
INSERT INTO patients (name, phone_no, age, d_id) VALUES
('Rojina Joshi', 9859891463, 42, 33),
('Nisha Tamang', 9850789897, 37, 15),
('Kamal Neupane', 9752241943, 33, 15),
('Prakash Dahal', 9863750522, 19, 42),
('Barsha Sharma', 9819584498, 47, 30),
('Hari Gurung', 9725242544, 45, 15),
('Bimala Pandey', 9864887918, 43, 38),
('Sabina Bista', 9759222638, 47, 38),
('Anisha Rai', 9745338059, 42, 6),
('Ujjwal Bhandari', 9852161207, 30, 32),
('Ujjwal Tamang', 9818006716, 23, 11),
('Sanjay Dahal', 9802288633, 19, 18),
('Gita Gurung', 9758700527, 29, 45),
('Ujjwal Gurung', 9809773082, 29, 20),
('Barsha Pandey', 9701300603, 25, 4),
('Bikash Joshi', 9705136925, 33, 12),
('Aarav Khadka', 9869539646, 25, 10),
('Sanjay Gurung', 9703107275, 19, 40),
('Sushila Khadka', 9700525677, 24, 10),
('Krishna Koirala', 9819709116, 26, 36),
('Janak Shrestha', 9843584633, 22, 11),
('Madan Dahal', 9859462676, 36, 42),
('Janak Neupane', 9712069031, 22, 41),
('Anil Bhandari', 9852404601, 31, 8),
('Rita Tamang', 9742097462, 43, 8),
('Dipesh Acharya', 9823977888, 25, 45),
('Sarita Lama', 9823495036, 41, 14),
('Sabina Khadka', 9841424856, 36, 2),
('Nisha Gurung', 9841281354, 21, 50),
('Kiran Thapa', 9864713951, 26, 15),
('Sanjay Thapa', 9850550189, 38, 37),
('Isha Koirala', 9705697914, 22, 16),
('Kamal Pandey', 9725052949, 25, 28),
('Puja Maharjan', 9818584123, 37, 34),
('Sunita Subedi', 9849535156, 41, 43),
('Isha Subedi', 9709426941, 45, 1),
('Nabin Regmi', 9717733426, 31, 20),
('Binita Bhandari', 9757740873, 49, 21),
('Anil Sharma', 9722182184, 44, 44),
('Kamal Regmi', 9716802534, 30, 27),
('Prabin Thapa', 9857730585, 20, 37),
('Ramesh Poudel', 9869742326, 34, 3),
('Suman Adhikari', 9841789077, 47, 26),
('Kamal Limbu', 9845772704, 43, 38),
('Isha Magar', 9809943776, 34, 12),
('Dipesh Gurung', 9710436683, 20, 41),
('Tara Pandey', 9729667366, 21, 50),
('Bimala Regmi', 9727126355, 49, 17),
('Binita Maharjan', 9800094973, 43, 31),
('Sunita Gurung', 9861058428, 42, 17);

SELECT COUNT(*) FROM doctor;
SELECT COUNT(*) FROM patients;


-- Filtering columns 
SELECT name, age 
FROM patients;
SELECT * FROM patients;
-- (AS For renaming columns)
SELECT p_id AS 'Patient_id', name , d_id AS 'Doctor_id'
FROM patients;
-- INSERTING SAME DATA IN ALL RECORDS
SELECT p_id, name, 'Patan Hospital' AS 'hospital_name'
FROM patients;

-- DISTINCT 
SELECT COUNT(DISTINCT(d_id)) FROM patients;
-- 34 doctors out of 52 are working

select * from patients;
SELECT DISTINCT age, d_id 
FROM patients
ORDER BY age;

-- CREATE TABLE demo(
-- col1 VARCHAR(255) NOT NULL,
-- col2 VARCHAR(255) NOT NULL);

-- INSERT INTO demo(col1, col2)
-- VALUES (12,12), (12,13), (12,14), (69,12), (69,13),(69,13);

-- select * from demo;
-- SELECT DISTINCT col1,col2 FROM demo;

-- DROP TABLE demo;



-- FILTERING ROWS
SELECT name, age
FROM patients
WHERE age > 25;

-- update 
SELECT DISTINCT(d_id), COUNT(*) FROM patients GROUP BY d_id;
SELECT name, age, d_id 
FROM patients
WHERE d_id = 1;

UPDATE patients
SET age = 23 
WHERE d_id = 1;

-- delete 
DELETE FROM patients
WHERE d_id IS NULL;-- (funny mistake - don't use d_id = NULL this means d_id is equals to nothing which doesn't say whether the condition is true or not )

SELECT * FROM patients;


-- functions in SQL 
-- aggregate functions

CREATE DATABASE zomato;

SELECT * FROM orders;

-- max amount of bill
SELECT MAX(amount) FROM orders;

-- min amount of bill
SELECT MIN(amount) FROM orders;

-- average of total bill amount
SELECT AVG(amount) FROM orders;

-- total no of bill 
SELECT COUNT(*) FROM orders;

SELECT COUNT(DISTINCT(amount)) FROM orders;

SELECT COUNT(amount) FROM orders;

SELECT STD(amount) FROM orders;

SELECT VARIANCE(amount) FROM orders;



-- Scalar functions 
-- ABS
SELECT ABS(amount-500) AS 'amount' 
FROM orders;

-- ROUND
SELECT ROUND(amount / 100) 
FROM orders;

SELECT ROUND(amount / 100, 2) 
FROM orders;


-- CEIL/ FLOOR
SELECT CEIL(amount/100) 
FROM orders;

SELECT FLOOR(amount/100) 
FROM orders;


-- 

