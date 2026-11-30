CREATE TABLE products (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2),
    quantity INT
);

INSERT INTO products VALUES
(1, 'Laptop', 'Electronics', 800, 10),
(2, 'Mouse', 'Accessories', 20, 50),
(3, 'Keyboard', 'Accessories', 45, 30),
(4, 'Monitor', 'Electronics', 200, 15),
(5, 'Headphones', 'Accessories', 60, 25);

SELECT * FROM products;

SELECT * FROM products
WHERE price > 100;

SELECT * FROM products
WHERE quantity < 20;

SELECT * FROM products
WHERE name LIKE 'L%';

SELECT MIN(price) FROM products;

SELECT MAX(price) FROM products;

UPDATE products
SET price = 750
WHERE id = 1;

DELETE FROM products
WHERE id = 5;

SELECT * FROM products;