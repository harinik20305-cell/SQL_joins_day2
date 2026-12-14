-- 1. INNER JOIN
SELECT c.customer_id, c.name, o.order_id, o.amount
FROM customers AS c
INNER JOIN orders AS o
  ON c.customer_id = o.customer_id;

-- 2. LEFT JOIN
SELECT c.customer_id, c.name, o.order_id, o.amount
FROM customers AS c
LEFT JOIN orders AS o
  ON c.customer_id = o.customer_id;

-- 3. RIGHT JOIN
SELECT c.customer_id, c.name, o.order_id, o.amount
FROM customers AS c
RIGHT JOIN orders AS o
  ON c.customer_id = o.customer_id;

-- 4. FULL OUTER JOIN
SELECT c.customer_id, c.name, o.order_id, o.amount
FROM customers AS c
FULL OUTER JOIN orders AS o
  ON c.customer_id = o.customer_id;

-- 5. SELF JOIN
SELECT e.name AS employee_name,
       m.name AS manager_name
FROM employees AS e
LEFT JOIN employees AS m
  ON e.manager_id = m.emp_id;

-- 6. DUPLICATE ROWS EXPLANATION & FIX
-- Cause: Duplicate rows happen when joining on a one-to-many relationship (one parent matches multiple child rows).
-- Fix: Aggregate before joining or use DISTINCT.
SELECT c.customer_id, c.name, COUNT(o.order_id) AS total_orders
FROM customers AS c
LEFT JOIN orders AS o
  ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name;
