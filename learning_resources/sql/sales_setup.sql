-- SQLite: run this once in a new, empty database.
CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,
    city TEXT NOT NULL
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL,
    category TEXT NOT NULL,
    price REAL NOT NULL
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    order_date TEXT NOT NULL,
    status TEXT NOT NULL
);

CREATE TABLE order_items (
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price REAL NOT NULL,
    PRIMARY KEY (order_id, product_id)
);

INSERT INTO customers VALUES
    (1, 'Ava Patel', 'Seattle'),
    (2, 'Noah Chen', 'Austin'),
    (3, 'Maya Smith', 'Seattle'),
    (4, 'Leo Garcia', 'Boston'),
    (5, 'Zoe Lee', 'Austin');

INSERT INTO products VALUES
    (1, 'Notebook', 'Stationery', 8.00),
    (2, 'Pen Set', 'Stationery', 12.00),
    (3, 'Desk Lamp', 'Office', 35.00),
    (4, 'Water Bottle', 'Accessories', 20.00),
    (5, 'Desk Organizer', 'Office', 25.00);

INSERT INTO orders VALUES
    (101, 1, '2026-01-05', 'completed'),
    (102, 2, '2026-01-06', 'completed'),
    (103, 1, '2026-01-09', 'completed'),
    (104, 3, '2026-01-10', 'cancelled'),
    (105, 4, '2026-02-02', 'completed'),
    (106, 2, '2026-02-05', 'completed');

INSERT INTO order_items VALUES
    (101, 1, 2, 8.00),
    (101, 2, 1, 12.00),
    (102, 3, 1, 35.00),
    (103, 4, 2, 20.00),
    (104, 2, 2, 12.00),
    (105, 1, 3, 8.00),
    (105, 3, 1, 35.00),
    (106, 4, 1, 20.00);
