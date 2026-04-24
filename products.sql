CREATE TABLE Products(
product_id text,
product_name text,
supplier_id text,
unit text,
price int
);

INSERT INTO Products(product_id, product_name, supplier_id, unit, price)
VALUES
('1', 'Laptop', '001', '10*20', 25000),
('4', 'Mouse', '002', '8*10', 2500),
('3', 'Keyboard', '004', '10*20', 3700),
('2', 'Book', '001', '10*20', 250),
('5', 'Laptop', '001', '10*20', 20000);

SELECT * FROM Products;
SELECT Count(product_name) AS productcount FROM Products;
SELECT count(DISTINCT(product_name)) AS product FROM Products;
SELECT Avg(price) AS averageprice FROM Products;
SELECT Sum(price) as addedprice FROM Products;
