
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

--
-- Full Outer JOIN
--

-- The following query uses the FULL OUTER JOIN to query data from both employees and departments tables:

SELECT
  employee_name,
  department_name
FROM
  employees e
FULL OUTER JOIN departments d
  ON d.department_id = e.department_id;

-- The following example uses the FULL OUTER JOIN with a WHERE clause to find the department that does not have any employees:
SELECT
  employee_name,
  department_name
FROM
  employees e
FULL OUTER JOIN departments d
  ON d.department_id = e.department_id
WHERE
  employee_name IS NULL;


-- The following example uses the FULL OUTER JOIN clause with a WHERE clause to find employees who do not belong to any department:
SELECT
  employee_name,
  department_name
FROM
  employees e
FULL OUTER JOIN departments d
  ON d.department_id = e.department_id
WHERE
  department_name IS NULL;


-- 1) Basic PostgreSQL NATURAL JOIN example
SELECT *
FROM products
NATURAL JOIN categories

SELECT	*
FROM products
INNER JOIN categories USING (category_id);

-- 2) Using PostgreSQL NATURAL JOIN to perform a LEFT JOIN

SELECT *
FROM categories
NATURAL LEFT JOIN products;