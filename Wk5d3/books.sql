-- Database Project Brief
-- You’re now the database team behind a real-world system.​

-- You’ll work in a small team to plan, build, and present a working MySQL database.​

-- Please manage your time over the day in consultation with your partner/group. You should aim for two (2) short breaks and an hour for lunch.

-- Team Formation
-- You will be randomly allocated into teams.​ Each team will also be randomly assigned a project topic.​

-- Scenarios Include:​ Bookstore, Hospital, Library, Car Dealership, School System​

-- Your challenge is to build a fully functioning MySQL database in VS Code that fits your scenario. It needs to include realistic data, key relationships, and meaningful queries.​ At the end of the day, a handful of randomly selected teams will present their project.

-- Key Objectives
-- Plan your database using an ERD (Entity Relationship Diagram)​.
-- Build tables with the right data types, primary keys, and foreign keys​
-- Insert realistic sample data into your tables​
-- Write SQL queries that demonstrate:​
-- CRUD operations (Create, Read, Update, Delete)​
-- JOINS to combine related data​
-- Present your finished solution and explain your choices to the class​. You may wish to create a short slide deck.

-- Project TimeLine
-- ERDs
-- By presentation time, please ensure your ERD is a working document. Make sure to include - at least three tables - include primary and foreign keys - demonstrate how your tables are related with any required one-to-many lines - has been updated to reflect what your database is actually doing

-- Presentation Checklist
-- We'll re-group at 3.45pm for presentations.

-- Presentations should take no longer than 10 minutes. Please time yourselves on a run-through.

-- Chosen teams will:

-- present their system
-- explain their design
-- walk through their queries
-- reflect on how they worked together to build it

USE book_db;

-- DROP TABLES
DROP TABLE IF EXISTS customer_orders;
DROP TABLE IF EXISTS staff;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS books;

-- CREATE TABLES

CREATE TABLE books(
    book_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    price FLOAT,
    blurb TEXT
)

CREATE TABLE customers(
    customer_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(75),
    address VARCHAR (150) 
)

CREATE TABLE staff(
    staff_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    address VARCHAR(150),
    salary INT
)

CREATE TABLE customer_orders(
    order_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,

    customer_id INT NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE,

    book_id INT NOT NULL,
    FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE,

    staff_id INT NOT NULL,
    FOREIGN KEY (staff_id) REFERENCES staff(staff_id) ON DELETE CASCADE
)

-- CRUD operations (Create, Read, Update, Delete)​
-- Create
 INSERT INTO `books` (`name`, `price`, `blurb`)
VALUES
    ('Thomas The Tank Engine', 1.99, 'A brave little engine going through the world' ),
    ('Harry Potter', 15.99, 'Harry Potter doing his magical thing'),
    ('Winnieh the Pooh', 7.99, 'Will Winnie finally fiend his friends?');
 
 
INSERT INTO `customers` (`name`, `email`, `address`)
VALUES
    ('Jack', 'jack@gmail.com', '1 example drive, Newcastle, NE1 3JF'),
    ('Efrain', 'efrain@gmail.com', '2 example road, Birmingham, B15 2DX'),
    ('Yusuf', 'yusuf@yahoo.co.uk', '3, sample crescent, London, SE1 8AN');
 
INSERT INTO `staff` (`name`, `address`, `salary`)
VALUES
    ('John Jones', "123 Falkland Avenue, London SE1 1JD", 34000),
    ('Joanne McCloud', "12 Ross Road, Stirling ST4 7GH", 37000),
    ('Juan Gonzalez', "34, Springbok Drive, B15 2DX", 18000);

 
INSERT INTO `customer_orders` (`customer_id`, `book_id`, `staff_id`)
VALUES
    (1, 2, 3),
    (3, 2, 1),
    (2, 1, 3);

-- Read
SELECT * FROM books;
SELECT * FROM customers;
SELECT * FROM staff;
SELECT * FROM customer_orders;

-- Update
UPDATE books
SET name = "Thomas The Tank Engine"
WHERE name = "Thomas The Tank Engine 2";

UPDATE customers
SET name = "Jack"
WHERE name = "Alvin";

UPDATE staff
SET name = "John Jones"
WHERE name = "Jacob Jones";

UPDATE customer_orders
SET staff_id = 1
WHERE staff_id = 2;

-- Delete
DELETE FROM books
WHERE name = 'Thomas The Tank Engine 2';
SELECT * FROM books;

DELETE FROM customers 
WHERE name = 'Efrain';
SELECT * FROM customers;

DELETE FROM staff
WHERE name = 'Jacob Jones';
SELECT * FROM staff;

DELETE FROM customer_orders 
WHERE order_id = 1;
SELECT * FROM customer_orders;

-- JOINS to combine related data​
SELECT * FROM customers
LEFT JOIN customer_orders
ON customers.customer_id = customer_orders.customer_id;

SELECT * FROM customer_orders
INNER JOIN staff
ON customer_orders.staff_id = staff.staff_id; 