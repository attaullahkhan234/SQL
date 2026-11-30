CREATE TABLE marine_observations (
    id INT PRIMARY KEY,
    animal_name VARCHAR(50),
    animal_group VARCHAR(50),
    quantity INT,
    weight DECIMAL(10,2),
    depth DECIMAL(10,2)
);

INSERT INTO marine_observations VALUES
(1, 'Shark', 'Fish', 5, 500, 20),
(2, 'Dolphin', 'Mammal', 3, 300, 15),
(3, 'Turtle', 'Reptile', 4, 200, 10),
(4, 'Whale', 'Mammal', 2, 1000, 30),
(5, 'Shark', 'Fish', 6, 600, 25);

SELECT DISTINCT animal_group FROM marine_observations;

SELECT COUNT(*) FROM marine_observations;

SELECT SUM(weight) FROM marine_observations;

SELECT AVG(depth) FROM marine_observations;

SELECT
    COUNT(*) AS total_observations,
    SUM(weight) AS total_weight,
    AVG(depth) AS average_depth
FROM marine_observations;