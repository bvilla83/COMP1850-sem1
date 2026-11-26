.headers on
.mode column

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries

SELECT name FROM drivers;

SELECT name FROM menu_items WHERE price > 10;

SELECT postcode FROM restaurants WHERE postcode LIKE 'LS2%';

-- ORDER BY should be the final part of the query

-- 3