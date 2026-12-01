SELECT round(avg(delivery_fee),2) from orders

SELECT count(*) from customers
WHERE phone is NULL

SELECT cuisine, count(*) from restaurants
group by cuisine

SELECT restaurant_id, count(*) from orders
GROUP by restaurant_id
ORDER by count(*) DESC
LIMIT 1

SELECT count(*) 
FROM orders
GROUP BY driver_id
ORDER BY count(*) DESC
LIMIT 1

SELECT cuisine from restaurants
group by cuisine
HAVING count(*) > 2

SELECT count(*) 
FROM menu_items
GROUP BY restaurant_id
HAVING count(*) < 1
###############################
SELECT count(*), restaurant_id
FROM menu_items
GROUP BY restaurant_id
ORDER BY count(*) ASC
LIMIT 1