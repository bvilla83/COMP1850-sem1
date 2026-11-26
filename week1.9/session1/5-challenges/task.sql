.headers on
.mode column

-- Write your sql for each task here - you can use comment (start with --) to add notes or number them. Remember your ; at the end of each query!
-- with multiple queries in the file, sql will run then one after the other and print them all out, so I recommend testing after each one.

-- Bronze

SELECT * FROM drivers;

SELECT name, price FROM menu_items WHERE restaurant_id = 3;

SELECT name FROM restaurants WHERE cuisine = 'Indian';

SELECT COUNT(*) FROM customers;

-- Silver

-- **A student:** "I'm vegetarian and I've only got £8. What could I order? Cheapest first, please."

SELECT name, price FROM menu_items WHERE is_vegetarian == 1 AND price < 8
ORDER BY price;

-- **A food safety officer from Leeds City Council:** "Which restaurants have a hygiene rating below 4? Show the worst first."

SELECT name, hygiene_rating FROM restaurants WHERE hygiene_rating < 4
ORDER BY hygiene_rating;

-- **A student who lives in LS6:** "Which restaurants are near me, best rated first?" Does a matching postcode really mean a restaurant is near? What could go wrong?

SELECT name, postcode, hygiene_rating FROM restaurants WHERE postcode LIKE 'LS6 %' 
ORDER BY hygiene_rating DESC;

-- **The marketing team:** "We want to email everyone who signed up with a University of Leeds email address, newest members first." Write the query, then say whether Leeds Eats should actually send this email.

SELECT customer_id, email, joined_date FROM customers WHERE email LIKE '%@leeds.ac.uk'
ORDER BY joined_date DESC;
-- No, some people may not be using the service anymore

-- **The operations manager:** "Show me the 10 most recent cancelled orders."

SELECT * FROM orders WHERE status = 'cancelled'
ORDER BY order_time DESC LIMIT 10;

-- **The owner of Pasta Pronto (restaurant 4):** "Which of my dishes are vegetarian? And what's my most expensive dish?" (Two queries.)
SELECT * FROM menu_items WHERE is_vegetarian == 1 AND restaurant_id == 4;

SELECT * FROM menu_items WHERE restaurant_id == 4
ORDER BY price DESC LIMIT 1;