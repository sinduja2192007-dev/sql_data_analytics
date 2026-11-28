-- Week 2: SQL for Data Analysis
-- Task: Query a sample database to find top customers and average order values

-- 1. Create tables
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name        VARCHAR(50),
    city        VARCHAR(50)
);

CREATE TABLE orders (
    order_id    INT PRIMARY KEY,
    customer_id INT,
    order_date  DATE,
    amount      DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 2. Insert sample data
INSERT INTO customers VALUES
(1,'Arun','Chennai'),
(2,'Priya','Mumbai'),
(3,'Karthik','Chennai'),
(4,'Divya','Delhi'),
(5,'Meena','Mumbai');

INSERT INTO orders VALUES
(101,1,'2026-01-05',1200),
(102,1,'2026-02-10',800),
(103,2,'2026-01-15',2500),
(104,3,'2026-03-02',600),
(105,2,'2026-03-20',1800),
(106,1,'2026-04-11',2000),
(107,4,'2026-04-18',300);

-- 3. Basic query: orders above 1000, highest first
SELECT order_id, customer_id, amount
FROM orders
WHERE amount > 1000
ORDER BY amount DESC;

-- 4. Aggregations
SELECT COUNT(*) AS total_orders,
       SUM(amount) AS total_revenue,
       ROUND(AVG(amount), 2) AS avg_order_value
FROM orders;

-- 5. Top 3 customers by total spend
SELECT c.name,
       COUNT(o.order_id) AS num_orders,
       SUM(o.amount)     AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC
LIMIT 3;

-- 6. Average order value per customer
SELECT c.name,
       ROUND(AVG(o.amount), 2) AS avg_order_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY avg_order_value DESC;

-- 7. Average order value by city
SELECT c.city,
       ROUND(AVG(o.amount), 2) AS avg_order_value
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.city;

-- 8. Subquery: orders above the overall average
SELECT order_id, customer_id, amount
FROM orders
WHERE amount > (SELECT AVG(amount) FROM orders);

-- 9. CASE: customer spending tiers
SELECT c.name,
       SUM(o.amount) AS total_spent,
       CASE
           WHEN SUM(o.amount) >= 3000 THEN 'Gold'
           WHEN SUM(o.amount) >= 1000 THEN 'Silver'
           ELSE 'Bronze'
       END AS tier
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC;

-- 10. Bonus: customers with no orders
SELECT c.name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;
