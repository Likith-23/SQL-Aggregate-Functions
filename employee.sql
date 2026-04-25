CREATE TABLE Employee1(
id int,
name text,
department text,
salary int,
age int
);

INSERT INTO Employee1(id, name, department, salary, age)
VALUES
(1, 'A', 'HR', 30000, 25),
(2, 'B', 'IT', 50000, 30),
(5, 'C', 'IT', 60000, 28),
(3, 'D', 'HR', 35000, 26),
(4, 'E', 'Sales', 40000, 32);

SELECT * FROM Employee1;
SELECT sum(salary) AS totalsalary FROM Employee1;
SELECT avg(salary) AS averagesalary FROM Employee1;
SELECT min(salary) AS minsalary FROM Employee1;
SELECT max(salary) AS maxsalary FROM Employee1;
SELECT DISTINCT(department) AS departments FROM Employee1;
SELECT DISTINCT(department) , count(DISTINCT(department)) AS total FROM Employee1;
SELECT Count(*) AS counthighsalary FROM Employee1 WHERE salary>40000;
SELECT max(salary) from Employee1 where salary<(SELECT max(salary) FROM Employee1);
SELECT max(age)-min(age) as agedifference FROM Employee1;
SELECT max(salary)-min(salary) as salaryrange FROM Employee1;
