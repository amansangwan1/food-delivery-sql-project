-- Get all users
SELECT * FROM Users;

-- Top restaurant by revenue
SELECT r.name, SUM(o.total_amount) AS revenue
FROM Restaurants r
JOIN Orders o ON r.restaurant_id = o.restaurant_id
GROUP BY r.name;

-- Most ordered item
SELECT m.item_name, SUM(oi.quantity) AS total
FROM Order_Items oi
JOIN Menu m ON oi.item_id = m.item_id
GROUP BY m.item_name;

SELECT u.name, SUM(o.total_amount) AS total_spent
FROM Users u
JOIN Orders o ON u.user_id = o.user_id
GROUP BY u.name
ORDER BY total_spent DESC
LIMIT 5;

SELECT r.name, AVG(o.total_amount) AS avg_order
FROM Restaurants r
JOIN Orders o ON r.restaurant_id = o.restaurant_id
GROUP BY r.name;

SELECT u.name
FROM Users u
LEFT JOIN Orders o ON u.user_id = o.user_id
WHERE o.order_id IS NULL;

SELECT m.item_name, SUM(oi.quantity) AS total_orders
FROM Order_Items oi
JOIN Menu m ON oi.item_id = m.item_id
GROUP BY m.item_name
ORDER BY total_orders DESC
LIMIT 1;

DROP VIEW IF EXISTS top_restaurants;

CREATE VIEW top_restaurants AS
SELECT r.name, SUM(o.total_amount) AS revenue
FROM Restaurants r
JOIN Orders o ON r.restaurant_id = o.restaurant_id
GROUP BY r.name;
SELECT * FROM top_restaurants;

SELECT name
FROM Users
WHERE user_id IN (
    SELECT user_id
    FROM Orders
    GROUP BY user_id
    HAVING SUM(total_amount) > 400
);

SELECT u.name, o.total_amount,
RANK() OVER (ORDER BY o.total_amount DESC) AS rank_order
FROM Orders o
JOIN Users u ON o.user_id = u.user_id;