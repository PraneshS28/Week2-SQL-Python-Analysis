-- WEEK 2 SQL ASSIGNMENT

-- 1. Display all records
SELECT * FROM orders;

-- 2. Display total number of orders
SELECT COUNT(*) AS total_orders
FROM orders;

-- 3. Calculate total revenue
SELECT SUM(total_price) AS total_revenue
FROM orders;

-- 4. Calculate average order value
SELECT ROUND(AVG(total_price), 2) AS average_order_value
FROM orders;

-- 5. Calculate revenue by category
SELECT
    category,
    SUM(total_price) AS total_revenue
FROM orders
GROUP BY category
ORDER BY total_revenue DESC;

-- 6. Find top 10 customers
SELECT
    customer_name,
    SUM(total_price) AS total_spent
FROM orders
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 10;

-- 7. Calculate average order value by category
SELECT
    category,
    ROUND(AVG(total_price), 2) AS average_order_value
FROM orders
GROUP BY category
ORDER BY average_order_value DESC;

-- 8. Sort orders by quantity and total price
SELECT *
FROM orders
ORDER BY quantity DESC, total_price DESC;

--9.  Subquery
SELECT *
FROM orders
WHERE total_price > (
    SELECT AVG(total_price)
    FROM orders
);

--10. Customers above average subquery
SELECT
    customer_name,
    SUM(total_price) AS total_spent
FROM orders
GROUP BY customer_name
HAVING SUM(total_price) > (
    SELECT AVG(customer_total)
    FROM (
        SELECT SUM(total_price) AS customer_total
        FROM orders
        GROUP BY customer_name
    ) AS customer_spending
)
ORDER BY total_spent DESC;

--11. Innerjoin
SELECT
    o.order_id,
    c.customer_name,
    o.total_price
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id;

--12. Leftjoin
SELECT
    o.order_id,
    c.customer_name,
    o.total_price
FROM orders o
LEFT JOIN customers c
ON o.customer_id = c.customer_id;

--13. Rightjoin
SELECT
    o.order_id,
    c.customer_name,
    o.total_price
FROM orders o
RIGHT JOIN customers c
ON o.customer_id = c.customer_id

--14. FullOuterjoin
SELECT
    o.order_id,
    c.customer_name,
    o.total_price
FROM orders o
FULL OUTER JOIN customers c
ON o.customer_id = c.customer_id;

--15. CASE statement
SELECT
    order_id,
    customer_name,
    total_price,
    CASE
        WHEN total_price >= 10000 THEN 'High Value'
        WHEN total_price >= 5000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS order_category
FROM orders;

--16. Customer Spending Subquery
SELECT
    order_id,
    customer_name,
    total_price,
    CASE
        WHEN total_price >= 10000 THEN 'High Value'
        WHEN total_price >= 5000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS order_category
FROM orders;