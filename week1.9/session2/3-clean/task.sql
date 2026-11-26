.headers on
.mode column

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries

-- YOU SHOULD RUN ANY 'UPDATES' AS SELECTS FIRST - it's very easy to accidentally update more than you intended..


-- UPDATE restaurants SET cuisine = UPPER(SUBSTR(cuisine, 1, 1)) || LOWER(SUBSTR(cuisine, 2, LENGTH(cuisine)));
-- UPDATE restaurants SET postcode = UPPER(TRIM(postcode));

-- SELECT * FROM orders WHERE delivery_fee IS NULL;
-- UPDATE orders SET delivery_fee = 2.49 WHERE delivery_fee IS NULL;

-- SELECT * FROM customers WHERE email LIKE '%@test.com';
-- DELETE FROM customers WHERE email LIKE '%test.com';

SELECT name, COUNT(*) FROM restaurants GROUP BY name;
DELETE FROM restaurants WHERE restaurant_id == 99;