.headers on
.mode column

-- Write your sql for each task here - you can use comment (start with --) to add notes or number them. Remember your ; at the end of each query!
-- with multiple queries in the file, sql will run then one after the other and print them all out, so I recommend testing after each one.

-- To see all the tables in a database
.tables

-- To see the attributes belonging to each table
.schema reviews

-- And to see a count of the total number of tuples
SELECT COUNT(*) as Cardinality FROM reviews; 

-- Table,       Degree,         Cardinality
-- Customers    8               180   
-- restaurants  5               30
-- menu_items   6               270
-- drivers      4               18
-- orders       10              1300
-- order_items  6               2693
-- reviews      5               412