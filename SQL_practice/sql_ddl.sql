CREATE DATABASE global_bank_db;

DROP DATABASE global_bank_db;
USE global_bank_db;
CREATE TABLE customers(
id INTEGER,
c_name VARCHAR(255),
reg_date DATETIME,
balance INTEGER
);
DROP TABLE customers;
INSERT INTO customers
VALUES (1, "Sarita", '2026-12-18 23:26:00', 50000),
(2, "Sujan", "2026-10-2 10:00:09", 60000);
 
TRUNCATE TABLE customers;
SELECT * FROM customers;

-- CONSTRAINTS 
-- not null
CREATE TABLE employee(
e_id INTEGER NOT NULL,
name VARCHAR(255) 
);

INSERT INTO employee
VALUES(1, "Sarita"),
( NULL, "Sujan");


-- unique
CREATE TABLE employee(
e_id INTEGER UNIQUE,
name VARCHAR(255) 
);

INSERT INTO employee
VALUES(1, "Sarita"),
( NULL, "Sujan"),
(1, "Sabina");

-- primary key 
CREATE TABLE employee(
e_id INTEGER PRIMARY KEY,
name VARCHAR(255) 
);

INSERT INTO employee
VALUES(1, "Sarita"),
( NULL, "Sujan"),
(1, "Sabina");

-- AUTO_INCREMENT
CREATE TABLE employee(
e_id INTEGER PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(255) 
);

INSERT INTO employee
VALUES(1,"Sarita"),
(2, "Sujan"),
(3, "Sabina");


-- check table
CREATE TABLE employee(
e_id INTEGER PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(255),
age INTEGER CHECK (age > 18 AND age < 55)
);

INSERT INTO employee
VALUES(1,"Sarita", 34),
(2, "Sujan", 2),
(3, "Sabina", 23);


-- DEFAULT
CREATE TABLE employee(
e_id INTEGER PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(255),
country VARCHAR(255) DEFAULT 'Nepal'
);

INSERT INTO employee
VALUES(1,"Sarita", "USA"),
(2, "Sujan",DEFAULT),
(3, "Sabina",DEFAULT);



-- ALTERNATIVE METHOD TO WRITE CONSTRAINTS
-- DEFAULT
CREATE TABLE users(
u_id INTEGER NOT NULL,
name VARCHAR(255),
email VARCHAR(255) NOT NULL,
CONSTRAINT users_email_unique UNIQUE (name, email)
);

INSERT INTO employee
VALUES(1,"Sarita", "stha123@gmail.com"),
(2, "Sarita", "stha123@gmail.com"),
(3, "Sabina","u@gmail.com");

-- FOREIGN KEY

CREATE TABLE customers(
c_id INTEGER PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(255),
email VARCHAR(255) 
);

CREATE TABLE orders(
order_id INTEGER PRIMARY KEY AUTO_INCREMENT,
amount VARCHAR(255),
c_id INTEGER,
FOREIGN KEY (c_id) 
REFERENCES customers(c_id)
ON DELETE CASCADE
ON UPDATE CASCADE
);

INSERT INTO orders
VALUES(1,1000, 1),
(2, 300,1),
(3, 2000,2);

INSERT INTO customers
VALUES(1,"sarita", "stha123@gmail.com"),
(2, "sujan","stha@gmail.com");

DELETE FROM customers
WHERE c_id = 2;

DELETE FROM orders
WHERE order_id = 3;

UPDATE customers
SET c_id = 5
WHERE c_id = 1;  


-- ON DELETE NULL
CREATE TABLE customers(
c_id INTEGER PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(255),
email VARCHAR(255) 
);

CREATE TABLE orders(
order_id INTEGER PRIMARY KEY AUTO_INCREMENT,
amount VARCHAR(255),
c_id INTEGER,
FOREIGN KEY (c_id) 
REFERENCES customers(c_id)
ON DELETE SET NULL
ON UPDATE SET NULL
);

INSERT INTO orders
VALUES(1,1000, 1),
(2, 300,1),
(3, 2000,2);

INSERT INTO customers
VALUES(1,"sarita", "stha123@gmail.com"),
(2, "sujan","stha@gmail.com");

DELETE FROM customers
WHERE c_id = 2;

DELETE FROM orders
WHERE order_id = 3;

UPDATE customers
SET c_id = 5
WHERE c_id = 1;

SELECT * FROM orders;
SELECT * FROM customers;
DROP TABLE orders;
DROP TABLE customers;

CREATE DATABASE pathao_db;

USE pathao_db;

CREATE TABLE users(
user_id INTEGER PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(255) NOT NULL,
email VARCHAR(255) NOT NULL,
password VARCHAR(255) NOT NULL
);

SELECT * FROM users;
-- adding 

INSERT INTO users
VALUES( 1, "Sarita", "stha1@gmail.com", "hello"),
(2, "Rita", "rita1@gmail.com", "hi");

-- ALTER
ALTER TABLE users 
ADD COLUMN phone_no INTEGER NOT NULL AFTER name;

ALTER TABLE users 
DROP column phone_no;

ALTER TABLE users
MODIFY COLUMN phone_no VARCHAR(255);

ALTER TABLE users
ADD COLUMN age INTEGER NOT NULL;

ALTER TABLE users
ADD CONSTRAINT user_age_check 
CHECK (age > 18);

ALTER TABLE users
DROP CONSTRAINT user_age_check;

UPDATE users
SET name = "sarita",phone_no = 666666, age = 23 WHERE user_id = 1;

UPDATE users
SET name = "luna" , phone_no = 8888888, age = 25 WHERE user_id = 2;

DELETE FROM users
WHERE age IN (24,23);

INSERT INTO users
VALUES(3, "sunita", 988888, "uni133@gmail.com", "khoor", 12);

