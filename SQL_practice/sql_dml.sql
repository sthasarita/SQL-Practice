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




