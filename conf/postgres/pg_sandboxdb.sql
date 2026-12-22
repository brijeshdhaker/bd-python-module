-- 



--
--
CREATE TABLE departments (
  department_id serial PRIMARY KEY,
  department_name VARCHAR (255) NOT NULL
);

INSERT INTO departments (department_name)
VALUES
  ('Sales'),
  ('Marketing'),
  ('HR'),
  ('IT'),
  ('Production');

--
--
CREATE TABLE employees (
  employee_id serial PRIMARY KEY,
  employee_name VARCHAR (255),
  department_id INTEGER
);

INSERT INTO employees (employee_name, department_id)
VALUES
  ('Bette Nicholson', 1),
  ('Christian Gable', 1),
  ('Joe Swank', 2),
  ('Fred Costner', 3),
  ('Sandra Kilmer', 4),
  ('Julia Mcqueen', NULL);

-- 1) Basic PostgreSQL NATURAL JOIN example
SELECT

FROM products
NATURAL JOIN categories

SELECT	*
FROM products
INNER JOIN categories USING (category_id);

-- 2) Using PostgreSQL NATURAL JOIN to perform a LEFT JOIN

SELECT *
FROM categories
NATURAL LEFT JOIN products;