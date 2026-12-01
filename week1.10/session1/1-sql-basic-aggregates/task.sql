SELECT COUNT(*) from restaurants; -- 30

SELECT MAX(price) from menu_items; -- 15.95
SELECT MIN(price) from menu_items; -- 3.5

SELECT ROUND(AVG(rating), 2) AS avg_rating FROM reviews; -- 3.81

SELECT COUNT(*) from menu_items WHERE is_vegetarian == 1; -- 144

SELECT SUM(delivery_fee) from orders; -- 3083.24

SELECT COUNT(*) from orders WHERE order_time LIKE '2026-11-%'; 

SELECT COUNT(*), COUNT(phone) FROM customers; -- no, suggests 2 or more customers are using the same phone number

SELECT COUNT(DISTINCT cuisine) FROM restaurants; -- 13