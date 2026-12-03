-- How many loyalty account holders are there in each tier? Show the tier and the count.
SELECT tier, count(*) 
FROM loyalty_accounts
GROUP BY tier

-- Show each order's ID next to the name of the restaurant it came from.
SELECT order_id, restaurants.name
FROM orders JOIN restaurants ON orders.restaurant_id = restaurants.restaurant_id

-- Show each menu item's name next to its restaurant's name.
SELECT menu_items.name, restaurants.name
FROM menu_items JOIN restaurants ON menu_items.restaurant_id = restaurants.restaurant_id

-- Show each loyalty account's tier next to the customer's name.
SELECT customers.name, loyalty_accounts.tier
FROM customers JOIN loyalty_accounts ON customers.customer_id = loyalty_accounts.customer_id

-- List all orders from Italian restaurants, newest first.
SELECT orders.* 
FROM orders JOIN restaurants ON orders.restaurant_id = restaurants.restaurant_id
WHERE restaurants.cuisine = 'Italian'

-- Show every reward transaction with the reward's name instead of its ID.
SELECT rewards.name, reward_transactions.points_cost, reward_transactions.order_id
FROM reward_transactions JOIN rewards ON rewards.reward_id = reward_transactions.reward_id

-- How many menu items does each restaurant offer? Show the restaurant's name.
SELECT count(*), name
FROM orders JOIN restaurants ON orders.restaurant_id = restaurants.restaurant_id
GROUP BY orders.restaurant_id

-- How many orders has each driver delivered? Show the driver's name, busiest first.
SELECT count(*), name
FROM orders JOIN drivers ON orders.driver_id = drivers.driver_id
GROUP BY orders.driver_id

-- Which reward has been used the most? Show its name.
SELECT rewards.name, count(*)
FROM reward_transactions JOIN rewards ON rewards.reward_id = reward_transactions.reward_id
GROUP BY rewards.name
ORDER BY count(*) DESC

-- Challenge: What is the average rating of reviews for each restaurant? Show the restaurant's name, rounded to 1 decimal place.
