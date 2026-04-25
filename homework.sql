CREATE TABLE Students1 (
Roll_no int, 
name text,
phone_number text,
city text,
age int
);

INSERT INTO Students1 (Roll_no, name, phone_number, city, age) 
VALUES 
(1, 'Arlo', '****', 'Buenos Aires', 15),
(3, 'Elara', '****', 'Cape Town', 17),
(6, 'Jasper', '****', 'Buenos Aires', 14),
(5, 'Lyra', '****', 'Melbourne', 16),
(7, 'Felix', '****', 'Seoul', 18),
(9, 'Nadia', '****', 'Buenos Aires', 17),
(8, 'Sloane', '****', 'Melbourne', 14),
(10, 'Harry', '****', 'Melbourne', 16),
(4, 'Amara', '****', 'Mumbai', 16);

CREATE TABLE Student_Donations (
Roll_no int, 
name text,
total_donated int
);

INSERT INTO Student_Donations (Roll_no, name, total_donated) 
VALUES 
(1, 'Arlo', 25),
(3, 'Elara', 300),
(6, 'Jasper', 15),
(5, 'Lyra', 35),
(7, 'Felix', 45),
(9, 'Nadia', 50),
(8, 'Sloane', 95),
(10, 'Harry', 95),
(4, 'Amara', 150);

SELECT * FROM Students1 
WHERE age = 16 
AND city = 'Melbourne' 
AND Roll_no IN (SELECT Roll_no FROM Student_Donations WHERE total_donated >= 50);
SELECT * FROM Students1 WHERE city = 'Melbourne' ;
SELECT * FROM Student_Donations WHERE Roll_no>5 AND total_donated>50;
SELECT min(total_donated) FROM Student_Donations;
SELECT max(total_donated) FROM Student_Donations;
SELECT Count(name) AS noofpeople FROM Students1;
SELECT max(age)-min(age) as agedifference FROM Students1;
SELECT max(total_donated)-min(total_donated) as rangeofdonations FROM Student_Donations;
SELECT sum(total_donated) FROM Student_Donations;
SELECT avg(total_donated) FROM Student_Donations;
SELECT avg(age) FROM Students1;
SELECT DISTINCT(city) FROM Students1;