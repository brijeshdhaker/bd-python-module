
-- psql -h postgres.sandbox.net -d dvdrental -U postgres -W

set search_path TO public;
show search_path;

select current_user;
select session_user;

SELECT current_role;

SET dvdrental.user_id = 'pgadmin';
select current_setting('dvdrental.user_id');
select current_setting('dvdrental.user_id', true);

SELECT datname FROM pg_database;

SELECT table_catalog, table_name, table_schema, table_type 
FROM information_schema.tables 
WHERE table_schema = 'public' 
AND table_type = 'BASE TABLE';

SELECT *
FROM pg_catalog.pg_tables
WHERE schemaname != 'pg_catalog' AND
    schemaname != 'information_schema';

SELECT
  column_name,
  data_type,
  character_maximum_length,
  is_nullable,
  column_default
FROM
  information_schema.columns
WHERE
  table_name = 'film';

SELECT
  title,
  length,
  CASE WHEN length > 0
    AND length <= 50 THEN 'Short' WHEN length > 50
    AND length <= 120 THEN 'Medium' WHEN length > 120 THEN 'Long' 
  END duration
FROM
  film
ORDER BY
  title;

SELECT
  SUM (
    CASE WHEN rental_rate = 0.99 THEN 1 ELSE 0 END
  ) AS "Economy",
  SUM (
    CASE WHEN rental_rate = 2.99 THEN 1 ELSE 0 END
  ) AS "Mass",
  SUM (
    CASE WHEN rental_rate = 4.99 THEN 1 ELSE 0 END
  ) AS "Premium"
FROM
  film;  

SELECT title,
       rating,
       CASE rating
           WHEN 'G' THEN 'General Audiences'
           WHEN 'PG' THEN 'Parental Guidance Suggested'
           WHEN 'PG-13' THEN 'Parents Strongly Cautioned'
           WHEN 'R' THEN 'Restricted'
           WHEN 'NC-17' THEN 'Adults Only'
       END rating_description
FROM film
ORDER BY title;


SELECT
  SUM(CASE rating WHEN 'G' THEN 1 ELSE 0 END) "General Audiences",
  SUM(CASE rating WHEN 'PG' THEN 1 ELSE 0 END) "Parental Guidance Suggested",
  SUM(CASE rating WHEN 'PG-13' THEN 1 ELSE 0 END) "Parents Strongly Cautioned",
  SUM(CASE rating WHEN 'R' THEN 1 ELSE 0 END) "Restricted",
  SUM(CASE rating WHEN 'NC-17' THEN 1 ELSE 0 END) "Adults Only"
FROM
  film;

SELECT
    f.film_id,
    title,
    name category_name
FROM
    film f
    INNER JOIN film_category fc
        ON fc.film_id = f.film_id
    INNER JOIN category c
        ON c.category_id = fc.category_id
ORDER BY
    title;

---
--- series
---
SELECT generate_series(1,20,2);

SELECT * FROM generate_series(
    '2024-03-29 00:00:00'::timestamp,
    '2024-03-29 23:00:00'::timestamp,
    '1 hour'::interval
);

SELECT * FROM generate_series(
   '2024-11-02 00:00 -04:00'::timestamptz,
   '2024-11-05 00:00 -05:00'::timestamptz,
   '1 day'::interval,
   'America/New_York'
);

---
--- uuid
---
SELECT gen_random_uuid();


---
--- TIME
---
CREATE TABLE shifts (
    id serial PRIMARY KEY,
    shift_name VARCHAR NOT NULL,
    start_at TIME NOT NULL,
    end_at TIME NOT NULL
);
INSERT INTO shifts(shift_name, start_at, end_at)
VALUES('Morning', '08:00:00', '12:00:00'),
      ('Afternoon', '13:00:00', '17:00:00'),
      ('Night', '18:00:00', '22:00:00');


SELECT CURRENT_TIME;
SELECT CURRENT_TIME(5);

SELECT LOCALTIME;
SELECT LOCALTIME(0);


SELECT LOCALTIME AT TIME ZONE 'UTC-5:30';
SELECT LOCALTIME AT TIME ZONE 'Asia/Kolkata';


SELECT
    LOCALTIME,
    EXTRACT (HOUR FROM LOCALTIME) as hour,
    EXTRACT (MINUTE FROM LOCALTIME) as minute,
    EXTRACT (SECOND FROM LOCALTIME) as second,
    EXTRACT (milliseconds FROM LOCALTIME) as milliseconds;

SELECT time '10:00' - time '02:00' AS result;

SELECT LOCALTIME + interval '2 hours' AS result;

---
--- DATE
---
SELECT NOW();

SELECT NOW()::date;

SELECT NOW() AT TIME ZONE 'UTC-5:30';
SELECT NOW() AT TIME ZONE 'Asia/Kolkata';

SELECT CURRENT_DATE;

CREATE TABLE hires (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR (255) NOT NULL,
  last_name VARCHAR (255) NOT NULL,
  birth_date DATE NOT NULL,
  hire_date DATE NOT NULL
);
INSERT INTO hires (first_name, last_name, birth_date, hire_date)
VALUES ('Shannon','Freeman','1980-01-01','2005-01-01'),
       ('Sheila','Wells','1978-02-05','2003-01-01'),
       ('Ethel','Webb','1975-01-01','2001-01-01')
RETURNING *;

SELECT
	employee_id,
	first_name,
	last_name,
  AGE('2026-01-01', '1983-05-05'::date) AS age_on_2026,
  AGE('1983-05-05'::date) AS age_on_today,
	EXTRACT (YEAR FROM birth_date) AS YEAR,
	EXTRACT (MONTH FROM birth_date) AS MONTH,
	EXTRACT (DAY FROM birth_date) AS DAY
FROM
	hires;

---
--- PostgreSQL common table expression (CTE)
--- 
WITH action_films AS (
  SELECT
    f.title,
    f.length
  FROM
    film f
    INNER JOIN film_category fc USING (film_id)
    INNER JOIN category c USING(category_id)
  WHERE
    c.name = 'Action'
)
SELECT * FROM action_films;

---
--- PostgreSQL recursive query example
---

-- Use the WITH RECURSIVE syntax to define a recursive query.
-- Use a recursive query to deal with hierarchical or nested data structures such as trees or graphs.

WITH RECURSIVE subordinates AS (
  SELECT
    employee_id,
    manager_id,
    first_name || ' ' ||last_name AS full_name
  FROM
    employee
  WHERE
    employee_id = 2
  UNION
  SELECT
    e.employee_id,
    e.manager_id,
    e.first_name || ' ' || e.last_name AS full_name
  FROM
    employee e
    INNER JOIN subordinates s ON s.employee_id = e.manager_id
)
SELECT * FROM subordinates;

---
--- Use INNER JOIN clauses to select data from two or more related tables and return rows that have matching values in all tables.
---

-- 1
SELECT
  c.customer_id,
  c.first_name,
  c.last_name,
  p.amount,
  p.payment_date
FROM
  customer c
  INNER JOIN payment p ON p.customer_id = c.customer_id
ORDER BY
  p.payment_date;

-- 2
SELECT
  customer_id,
  first_name,
  last_name,
  amount,
  payment_date
FROM
  customer
  INNER JOIN payment USING(customer_id)
ORDER BY
  payment_date;

-- 3

SELECT
  c.customer_id,
  c.first_name || ' ' || c.last_name AS customer_name,
  s.first_name || ' ' || s.last_name AS staff_name,
  p.amount,
  p.payment_date
FROM
  customer c
  INNER JOIN payment p USING(customer_id)
  INNER JOIN staff s USING(staff_id)
ORDER BY
  payment_date;


--
-- Use the PostgreSQL LEFT JOIN clause to select rows from one table that may or may not have corresponding rows in other tables.
-- 

-- 1) Basic PostgreSQL LEFT JOIN examples
SELECT
  f.film_id,
  f.title,
  i.inventory_id
FROM
  film f
  LEFT JOIN inventory i ON i.film_id = f.film_id
ORDER BY
  i.inventory_id;

-- Because the film and inventory tables share the same film_id column, you can use the USING syntax:

SELECT
  f.film_id,
  f.title,
  i.inventory_id
FROM
  film f
  LEFT JOIN inventory i USING (film_id)
ORDER BY
  i.inventory_id;

-- 2) Using PostgreSQL LEFT JOIN with WHERE clause
SELECT
  f.film_id,
  f.title,
  i.inventory_id
FROM
  film f
  LEFT JOIN inventory i USING (film_id)
WHERE
  i.inventory_id IS NULL
ORDER BY
  f.title;



--
-- PostgreSQL RIGHT JOIN examples
--

-- Use the PostgreSQL RIGHT JOIN clause to join a right table with a left table and return rows from the right table that may or may not have corresponding rows in the left table.
-- The RIGHT JOIN is also known as RIGHT OUTER JOIN.

-- 1) The following example uses the RIGHT JOIN clause to retrieve all rows from the film table that may or may not have corresponding rows in the inventory table:

SELECT
  film.film_id,
  film.title,
  inventory.inventory_id
FROM
  inventory
RIGHT JOIN film
  ON film.film_id = inventory.film_id
ORDER BY
  film.title;

-- Since the film and inventory table has the film_id column, you can use the USING syntax:
SELECT
  f.film_id,
  f.title,
  i.inventory_id
FROM
  inventory i
RIGHT JOIN film f USING(film_id)
ORDER BY
  f.title;


-- The following query uses a RIGHT JOIN clause with a WHERE clause to retrieve the films that have no inventory:

SELECT
  f.film_id,
  f.title,
  i.inventory_id
FROM
  inventory i
RIGHT JOIN film f USING(film_id)
WHERE i.inventory_id IS NULL
ORDER BY
  f.title;


---
--- Self Join : 
---

-- A PostgreSQL self-join is a regular join that joins a table to itself using the INNER JOIN or LEFT JOIN.
-- Self-joins are very useful for querying hierarchical data or comparing rows within the same table.

CREATE TABLE department (
  department_id serial PRIMARY KEY,
  department_name VARCHAR (255) NOT NULL
);

INSERT INTO department (department_name)
VALUES
  ('Sales'),
  ('Marketing'),
  ('HR'),
  ('IT'),
  ('Security'),
  ('Admin'),
  ('Production')
RETURNING *;

SELECT * FROM department;

DROP TABLE employee;

CREATE TABLE employee (
  employee_id INT PRIMARY KEY,
  first_name VARCHAR (255) NOT NULL,
  last_name VARCHAR (255) NOT NULL,
  manager_id INT,
  department_id INTEGER,
  FOREIGN KEY (manager_id) REFERENCES employee (employee_id) ON DELETE CASCADE
);

INSERT INTO employee (employee_id, first_name, last_name, manager_id, department_id)
VALUES
  (1, 'Windy', 'Hays', NULL, 1),
  (2, 'Ava', 'Christensen', 1, 1),
  (3, 'Hassan', 'Conner', 1, 2),
  (4, 'Anna', 'Reeves', 2, 3),
  (5, 'Sau', 'Norman', 2, 4),
  (6, 'Kelsie', 'Hays', 3, NULL),
  (7, 'Tory', 'Goff', 3, 4),
  (8, 'Salley', 'Lester', 3, 5)
  RETURNING *;

SELECT * FROM employee;

--  1) Querying hierarchical data example
SELECT
  e.first_name || ' ' || e.last_name employee,
  m.first_name || ' ' || m.last_name manager
FROM
  employee e
  INNER JOIN employee m ON m.employee_id = e.manager_id
ORDER BY
  manager;

-- To include the top manager in the result set, you use the LEFT JOIN instead of INNER JOIN clause as shown in the following query:
SELECT
  e.first_name || ' ' || e.last_name employee,
  m.first_name || ' ' || m.last_name manager
FROM
  employee e
  LEFT JOIN employee m ON m.employee_id = e.manager_id
ORDER BY
  manager;

-- 2) Comparing the rows with the same table

-- The following query finds all pairs of films that have the same length,
SELECT
  f1.title,
  f2.title,
  f1.length
FROM
  film f1
  INNER JOIN film f2 ON f1.film_id > f2.film_id
  AND f1.length = f2.length;

--
-- Full Outer JOIN
--

-- The following query uses the FULL OUTER JOIN to query data from both employees and departments tables:

SELECT
  first_name,
  department_name
FROM
  employee e
FULL OUTER JOIN department d
  ON d.department_id = e.department_id;

-- The following example uses the FULL OUTER JOIN with a WHERE clause to find the department that does not have any employees:
SELECT
  first_name,
  department_name
FROM
  employee e
FULL OUTER JOIN department d
  ON d.department_id = e.department_id
WHERE
  first_name IS NULL;


-- The following example uses the FULL OUTER JOIN clause with a WHERE clause to find employees who do not belong to any department:
SELECT
  first_name,
  department_name
FROM
  employee e
FULL OUTER JOIN department d
  ON d.department_id = e.department_id
WHERE
  department_name IS NULL;


--
-- The following shows the syntax of the PostgreSQL NATURAL JOIN clause:
--

SELECT *
FROM employee
NATURAL INNER JOIN department;


SELECT *
FROM film_category
NATURAL INNER JOIN category;

SELECT *
FROM category
NATURAL JOIN film_category;

SELECT *
FROM category
JOIN film_category USING (category_id);

SELECT *
FROM category
JOIN film_category ON category.category_id = film_category.category_id


SELECT	*
FROM film_category
INNER JOIN category USING (category_id);

SELECT *
FROM category
NATURAL LEFT JOIN film_category


SELECT *
FROM category
JOIN film_category USING (category_id);