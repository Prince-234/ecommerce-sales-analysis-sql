-- E-Commerce Sales Analysis Project

CREATE DATABASE ecommerce_analysis;

USE ecommerce_analysis;

-- Customers table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    city VARCHAR(50)
);

-- Products table
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

-- Orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Insert sample customers
INSERT INTO customers (name, city) VALUES
('Rahul', 'Delhi'),
('Anjali', 'Mumbai'),
('Amit', 'Bangalore'),
('Priya', 'Kolkata');

-- Insert products
INSERT INTO products (product_name, category, price) VALUES
('Laptop','Electronics',60000),
('Phone','Electronics',25000),
('Headphones','Accessories',3000),
('Keyboard','Accessories',2000);

-- Insert orders
INSERT INTO orders (customer_id,product_id,quantity,order_date) VALUES
(1,1,1,'2024-01-10'),
(2,2,2,'2024-02-12'),
(3,3,3,'2024-03-05'),
(1,4,1,'2024-03-15'),
(4,2,1,'2024-04-01');

-- Total revenue
SELECT SUM(products.price * orders.quantity) AS total_revenue
FROM orders
JOIN products ON orders.product_id = products.product_id;

-- Top selling product
SELECT product_name, SUM(quantity) AS total_sold
FROM orders
JOIN products ON orders.product_id = products.product_id
GROUP BY product_name
ORDER BY total_sold DESC;

-- Revenue by category
SELECT category, SUM(price * quantity) AS revenue
FROM orders
JOIN products ON orders.product_id = products.product_id
GROUP BY category;

-- Orders with customer details
SELECT customers.name, products.product_name, quantity
FROM orders
JOIN customers ON orders.customer_id = customers.customer_id
JOIN products ON orders.product_id = products.product_id;