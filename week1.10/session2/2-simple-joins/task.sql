-- How many loyalty account holders are there in each tier? Show the tier and the count.
SELECT tier, COUNT(*) FROM loyalty_accounts GROUP BY tier;

-- Show each order's ID next to the name of the restaurant it came from.

SELECT restaurants.name, orders.order_id FROM restaurants JOIN orders 
    ON restaurants.restaurant_id = orders.restaurant_id;

-- Show each menu item's name next to its restaurant's name.

SELECT restaurants.name, menu_items.name FROM restaurants JOIN menu_items
    ON restaurants.restaurant_id = menu_items.restaurant_id;

-- Show each loyalty account's tier next to the customer's name.

SELECT customers.name, loyalty_accounts.tier FROM customers JOIN loyalty_accounts
    ON customers.customer_id = loyalty_accounts.customer_id;

-- List all orders from Italian restaurants, newest first.

SELECT orders.order_time, orders.order_id FROM orders JOIN restaurants 
    ON orders.restaurant_id = restaurants.restaurant_id
    WHERE cuisine == 'Italian'
    ORDER BY orders.order_time DESC;

-- Show every reward transaction with the reward's name instead of its ID.

SELECT rewards.name, reward_transactions.points_cost
    FROM rewards JOIN reward_transactions
    ON rewards.reward_id = reward_transactions.reward_id;

-- How many menu items does each restaurant offer? Show the restaurant's name.

SELECT restaurants.name, COUNT(*) FROM menu_items JOIN restaurants
    ON menu_items.restaurant_id = restaurants.restaurant_id
    GROUP BY restaurants.name;

-- How many orders has each driver delivered? Show the driver's name, busiest first.

SELECT drivers.name, COUNT(*) as orders_delivered 
FROM orders JOIN drivers
ON orders.driver_id = drivers.driver_id 
WHERE orders.status == 'delivered'
GROUP BY drivers.name
ORDER BY orders_delivered DESC;

-- Which reward has been used the most? Show its name.

SELECT rewards.name, COUNT(reward_transactions.reward_id) AS transaction_count
FROM rewards JOIN reward_transactions
    ON rewards.reward_id = reward_transactions.reward_id
GROUP BY reward_transactions.reward_id
ORDER BY transaction_count DESC
LIMIT 1;

-- Challenge: What is the average rating of reviews for each restaurant? Show the restaurant's name, rounded to 1 decimal place.
