DROP TABLE IF EXISTS customer_orders;
DROP TABLE IF EXISTS staff;
DROP TABLE IF EXISTS items;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers(  
    customer_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(30),
    email VARCHAR(60),
    address VARCHAR(100)
); 

CREATE TABLE items(
    item_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(30),
    price FLOAT,
    description TEXT
);

CREATE TABLE staff(
    staff_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(30),
    address VARCHAR(100),
    salary INT
);

CREATE TABLE customer_orders(
    order_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,                  -- ID for the each order

    customer_id INT NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),       -- ID for the customer placing the order 

    item_id INT NOT NULL,
    FOREIGN KEY (item_id) REFERENCES items(item_id),                   -- ID for the item in the order

    staff_id INT NOT NULL,
    FOREIGN KEY (staff_id) REFERENCES staff(staff_id)                  -- ID for staff member responsible for order
);

INSERT INTO customers(name, email, address)
VALUES
    ("Jack Laing", "JackLaing@justITbootcamp.co.uk", "Address 123"),
    ("Yusuf Ahmed", "YusufAhmed@justITbootcamp.co.uk", "Address 456"),
    ("Dercio Serrao", "DercioSerrao@justITbootcamp.co.uk", "Address 789")

INSERT INTO items(name, price, description)
VALUES
    ("Xbox", 399.99, "Xbox description Xbox description Xbox description Xbox description Xbox description Xbox description"),
    ("PS4", 499.99, "PS4 description PS4 description PS4 description PS4 description PS4 description PS4 description"),
    ("Laptop", 999.99, "Laptop description Laptop description Laptop description Laptop description Laptop description Laptop description")

INSERT INTO staff(name, address, salary)
VALUES
    ("Anna Henderson", "Address 123", 30000),
    ("Keira Jarvis", "Address 456", 27500)

INSERT INTO customer_orders(customer_id, item_id, staff_id)
VALUES
    (1, 3, 2),                     -- customer_id: 1 (Jack)   ordered item_id: 3 (Laptop) and staff_id: 2 (Keira) is responsbile for it
    (3, 1, 1),                     -- customer_id: 3 (Dercio) ordered item_id: 1 (Xbox)   and staff_id: 1 (Anna)  is responsible for it
    (2, 2, 2),                     -- customer_id: 1 (Yusuf)  ordered item_id: 2 (PS4)    and staff_id: 2 (Keira) is responsible for it
    (3, 2, 1)                      -- customer_id: 3 (Dercio) ordered item_id: 2 (PS4)    and staff_id: 1 (Anna)  is responsible for it