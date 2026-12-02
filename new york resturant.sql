DROP TABLE IF EXISTS Restaurant;
CREATE TABLE IF NOT EXISTS Restaurant (
    name TEXT,
    neighborhood TEXT,
    cuisine TEXT,
    review REAL,
    price TEXT,
    health TEXT
);

INSERT INTO Restaurant (name, neighborhood, cuisine, review, price, health) VALUES
('Joe Pizza', 'Manhattan', 'Italian', 4.5, '$$', 'A'),
('Sushi House', 'Brooklyn', 'Japanese', 4.0, '$$$', 'B'),
('Taco Town', 'Queens', 'Mexican', 3.5, '$', 'C'),
('Burger Joint', 'Bronx', 'American', 4.2, '$$', 'A'),
('Curry Palace', 'Staten Island', 'Indian', 4.8, '$$$$', 'A'),
('Pasta Paradise', 'Manhattan', 'Italian', 4.3, '$$', 'B'),
('Ramen Ramen', 'Brooklyn', 'Japanese', 4.1, '$$', 'A'),
('Burrito Bros', 'Queens', 'Mexican', 3.8, '$', 'B'),
('Steakhouse Supreme', 'Bronx', 'American', 4.6, '$$$$', 'A');
SELECT * 
FROM Restaurant;


SELECT neighborhood 
FROM Restaurant;

SELECT DISTINCT cuisine 
FROM Restaurant;

SELECT *
FROM Restaurant
WHERE cuisine = 'Italian';

SELECT *
FROM Restaurant
WHERE review >= 4.0;

SELECT *
FROM Restaurant
WHERE cuisine = 'Japanese' 
 AND price IN ('$$', '$$$');

SELECT *
FROM Restaurant
WHERE price = '$$$$';
 
SELECT *
FROM Restaurant
WHERE name LIKE '%Pizza%';

SELECT *
FROM Restaurant
WHERE neighborhood IN ('Manhattan', 'Brooklyn');

SELECT *
FROM Restaurant
WHERE health = 'A';
 
SELECT *
FROM Restaurant
ORDER BY review DESC
LIMIT 4;