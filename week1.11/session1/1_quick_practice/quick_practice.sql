SELECT * 
FROM drivers LEFT JOIN orders ON drivers.driver_id = orders.driver_id
WHERE order_id is null

SELECT *
FROM menu_items LEFT JOIN order_items ON menu_items.item_id = order_items.item_id
WHERE order_items.order_id is NULL