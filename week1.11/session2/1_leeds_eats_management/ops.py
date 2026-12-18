"""Operations: keeping orders moving between restaurants, drivers and customers.

Main tables: orders, restaurants, drivers, menu_items.
"""

# You can use this in the form: ask_int("Please enter the customer id: ") and it will gather the user input safely for you
from db import ask_int


def restaurants_with_no_orders(conn):
    """List every restaurant that has never received an order.

    Shows each restaurant's ID and name, sorted by name. If there are none,
    says so instead of printing an empty list.

    FINISHED: use this as a model for the others.
    """
    query = """
        SELECT r.restaurant_id, r.name
        FROM restaurants r
        LEFT JOIN orders o ON r.restaurant_id = o.restaurant_id
        WHERE o.order_id IS NULL
        ORDER BY r.name;
    """
    rows = conn.execute(query).fetchall()

    if not rows:
        print("Every restaurant has had at least one order.")
        return

    print(f"{len(rows)} restaurant(s) with no orders:")
    for restaurant_id, name in rows:
        print(f"  {restaurant_id:>4}  {name}") # :>4 is a formatter which makes sure the id is always padded to 4 wide - useful for displaying IDs :)


def busiest_restaurants(conn):
    """Show the 5 restaurants with the most orders.

    Shows each restaurant's name and number of orders, busiest first.
    """
    query = """
        SELECT r.name, count(*)
        FROM restaurants r JOIN orders o ON r.restaurant_id = o.restaurant_id
        GROUP BY o.restaurant_id
        ORDER BY count(*) DESC
        LIMIT 5
    """
    rows = conn.execute(query).fetchall()
    for name, count in rows:
        print(f"  {count:>5}  {name}")


def orders_waiting_for_a_driver(conn):
    """List the orders that don't have a driver yet.

    Shows the order ID, the restaurant's name and the order time, oldest
    first, so the longest-waiting orders are at the top.
    """
    query = """
        SELECT o.order_id, r.name, order_time
        FROM orders o JOIN restaurants r ON o.restaurant_id = r.restaurant_id
        WHERE driver_id IS NULL
        ORDER BY order_time
    """
    rows = conn.execute(query).fetchall()
    max_len = 0
    for order_id, name, order_time in rows:
        if len(name) > max_len:
            max_len = len(name)

    for order_id, name, order_time in rows:
        print(f"  {order_id:>4}  {name:>{max_len}}  {order_time}")


def assign_driver(conn):
    """Assign a driver to an order.

    Asks for an order ID and a driver ID, updates the order and saves the
    change. Confirms it worked. If the order or driver doesn't exist, tells
    the user instead of crashing.
    """
    order_id = input("order_ID: ")
    driver_id = input("driver_ID: ")

    try:
        conn.execute(f"""
            UPDATE orders
            SET driver_id = {driver_id}
            WHERE order_id = {order_id}
        """)
        conn.commit()
    except:
        print("The driver_id or order_id does not exist.")
        return
    print("success")


def mark_delivered(conn):
    """Set an order's status to delivered.

    Asks for an order ID, updates it and saves the change. If no order has
    that ID, tells the user nothing was changed.
    """
    order_id = input("order_id: ")
    query = f"""
        UPDATE orders
        SET status = 'delivered'
        WHERE order_id = {order_id}    
    """
    try:
        conn.execute(query)
        conn.commit()
    except:
        print("no order has that ID --> nothing was changed")
        return
    print("success")


def add_menu_item(conn):
    """Add a new dish to a restaurant's menu.

    Asks for the restaurant ID, the dish name, the price and whether it's
    vegetarian. Adds the dish, saves it and shows its new item ID. If the
    restaurant doesn't exist or the price isn't above 0, tells the user.
    """
    restaurant_id = input("restaurant_ID: ")
    dish = input("name of dish: ")
    price = input("price: ")
    isvegetarian = input("vegetarian? [1/0]: ")

    query = """
        select item_id
        FROM menu_items
        ORDER BY item_id DESC
        LIMIT 1
        """
    item_id = conn.execute(query).fetchall()[0]9


MENU = [
    ("Restaurants with no orders", restaurants_with_no_orders),
    ("Busiest restaurants", busiest_restaurants),
    ("Orders waiting for a driver", orders_waiting_for_a_driver),
    ("Assign a driver to an order", assign_driver),
    ("Mark an order as delivered", mark_delivered),
    ("Add a menu item", add_menu_item),
]
