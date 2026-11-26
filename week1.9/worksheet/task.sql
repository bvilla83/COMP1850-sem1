.headers on
.mode column

-- add tasks below
-- sqlite3 database_file.db to open the database
-- .read sql_file.sql to run the queries

SELECT COUNT(*) FROM STATIONS;

SELECT capacity FROM stations WHERE name == 'Royal Armouries';

SELECT * FROM bikes WHERE bike_id == 27;

SELECT COUNT(*) FROM STATIONS WHERE capacity == 16;
SELECT COUNT(*) FROM STATIONS WHERE capacity < 12;
