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
