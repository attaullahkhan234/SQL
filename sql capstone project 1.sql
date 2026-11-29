DROP TABLE IF EXISTS Salesman;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS orders;
CREATE TABLE IF NOT EXISTS Salesman (
    salesman_id TEXT PRIMARY KEY,
    name TEXT,
    city TEXT,
    commission TEXT
);

INSERT INTO Salesman (salesman_id, name, city, commission) VALUES
('S001', 'John Doe', 'New York', '0.10'),
('S002', 'Jane Smith', 'Los Angeles', '0.12'),
('S003', 'Michael Johnson', 'Chicago', '0.15'),
('S004', 'Emily Davis', 'Houston', '0.08'),
('S005', 'William Brown', 'Phoenix', '0.11'),
('S006', 'Olivia Wilson', 'Philadelphia', '0.09');

CREATE TABLE IF NOT EXISTS customers (
    customer_id TEXT,
    customers_name TEXT PRIMARY KEY,
    city TEXT,
    grade TEXT,
    salesman_id TEXT
);

INSERT INTO customers (customer_id, customers_name, city, grade, salesman_id) VALUES
('C001', 'Alice Johnson', 'New York', 'A', 'S001'),
('C002', 'Bob Smith', 'Los Angeles', 'B', 'S002'),
('C003', 'Charlie Brown', 'Chicago', 'A', 'S003'),
('C004', 'Diana Prince', 'Houston', 'C', 'S004'),
('C005', 'Ethan Hunt', 'Phoenix', 'B', 'S005'),
('C006', 'Fiona Gallagher', 'Philadelphia', 'A', 'S006'),
('C007', 'George Martin', 'New York', 'B', 'S001'),
('C008', 'Hannah Baker', 'Los Angeles', 'C', 'S002');

CREATE TABLE IF NOT EXISTS orders (
    order_no TEXT PRIMARY KEY,
    purch_amt TEXT,
    order_date TEXT,
    customer_id TEXT,
    salesman_id TEXT
);

INSERT INTO orders (order_no, purch_amt, order_date, customer_id, salesman_id) VALUES
('O001', '1000.00', '2024-01-15', 'C001', 'S001'),
('O002', '1500.00', '2024-02-20', 'C002', 'S002'),
('O003', '2000.00', '2024-03-10', 'C003', 'S003'),
('O004', '2500.00', '2024-04-05', 'C004', 'S004'),
('O005', '3000.00', '2024-05-12', 'C005', 'S005'),
('O006', '3500.00', '2024-06-18', 'C006', 'S006');

SELECT customers_name, salesman.name, salesman.city
FROM customers
JOIN salesman ON customers.city = salesman.city

SELECT customers_name, salesman.name
FROM customers
JOIN salesman ON customers.salesman_id = salesman.salesman_id;

SELECT orders.order_no, customers_name, orders.customer_id, orders.salesman_id
FROM orders
JOIN customers ON orders.customer_id = customers.customer_id
JOIN salesman ON orders.salesman_id = salesman.salesman_id
WHERE customers.city <> salesman.city;

SELECT orders.order_no, customers_name
FROM orders
JOIN customers ON orders.customer_id = customers.customer_id

SELECT customers_name AS "Customer", salesman.grade AS "Grade"
FROM orders
JOIN salesman ON orders.salesman_id = salesman.salesman_id
JOIN customers ON orders.customer_id = customers.customer_id
WHERE customers.grade IS NOT NULL;

SELECT customers_name AS "Customer",
customers.city AS "City",
salesman.name AS "Salesman",
salesman.commission
FROM Customers
JOIN salesman ON customers.salesman_id = salesman.salesman_id
WHERE salesman.commission BETWEEN 0.12 AND 0.14;

SELECT Orders.order_no, customers_name, salesman.commission AS "Commission%",
orders.purch_amt * salesman.commission AS "Commission"
FROM Orders
JOIN salesman ON Orders.salesman_id = salesman.salesman_id
JOIN customers ON Orders.customer_id = customers.customer_id
WHERE customers.grade = 'A';

SELECT *
FROM customers
JOIN orders ON customers.customer_id = orders.customer_id
WHERE orders.order_date = '2024-03-10';