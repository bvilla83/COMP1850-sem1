SELECT cuisine, COUNT(*) FROM restaurants GROUP BY cuisine;

SELECT restaurant_id, COUNT(*) FROM menu_items GROUP BY restaurant_id;

SELECT restaurant_id, ROUND(AVG(price), 2) FROM menu_items GROUP BY restaurant_id;

SELECT restaurant_id, COUNT(*) FROM menu_items GROUP BY restaurant_id;

SELECT status, COUNT(*) FROM orders GROUP BY status;

SELECT driver_id, COUNT(*) FROM orders GROUP BY driver_id; -- NULL means they haven't been assigned a driver yet

SELECT restaurant_id, COUNT(*), COUNT(driver_id) FROM orders GROUP BY restaurant_id; -- not all the orders from each restaurant have been assigned a driver

SELECT cuisine, name, COUNT(*) FROM restaurants GROUP BY cuisine; -- this seems like there is only one restaurant for each cuisine
SELECT cuisine, GROUP_CONCAT(name, ', ') AS restaurant_names, COUNT(*) FROM restaurants GROUP BY cuisine; -- FIX
