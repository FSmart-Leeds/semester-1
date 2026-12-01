SELECT count(cuisine) FROM restaurants

SELECT restaurant_id, count(*) FROM menu_items
GROUP BY restaurant_id

SELECT restaurant_id, avg(price) FROM menu_items
GROUP BY restaurant_id

SELECT restaurant_id, count(*) FROM menu_items
GROUP BY restaurant_id
ORDER BY count(*) DESC
LIMIT 1

SELECT status, count(*) from orders
GROUP BY status

SELECT driver_id, count(*) from orders
GROUP BY driver_id

SELECT restaurant_id, count(*) as vegitarian_options
from menu_items
WHERE is_vegetarian = 1
GROUP BY restaurant_id
ORDER BY vegitarian_options desc