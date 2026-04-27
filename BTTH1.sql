CREATE DATABASE mini_mart;
USE mini_mart;

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
   order_date DATE DEFAULT (CURRENT_DATE),
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    total_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '0901111111', 'Ha Noi', 'VIP'),
('Tran Thi B', '0902222222', 'Nam Dinh', 'Normal'),
('Le Van C', '0903333333', 'Hai Phong', 'VIP'),
('Pham Thi D', '0904444444', 'Ha Noi', 'Normal'),
('Hoang Van E', '0905555555', 'Da Nang', 'Normal'),
('Do Thi F', '0906666666', 'HCM', 'Normal'), -- chưa mua
('Bui Van G', '0907777777', 'Hue', 'Normal'); -- chưa mua

INSERT INTO products (product_name, category, price, stock) VALUES
('Sua tuoi', 'Food', 20000, 50),
('Banh mi', 'Food', 10000, 100),
('Nuoc ngot', 'Drink', 15000, 80),
('Cafe', 'Drink', 30000, 60),
('Mi goi', 'Food', 5000, 200),
('Xa phong', 'Household', 25000, 40),
('Nuoc rua chen', 'Household', 35000, 30),
('Kem danh rang', 'Household', 20000, 20),
('Tra sua', 'Drink', 40000, 0), -- stock = 0
('Banh keo', 'Food', 15000, 70);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2026-04-01', 'completed'),
(2, '2026-04-02', 'completed'),
(3, '2026-04-03', 'cancelled'),
(4, '2026-04-04', 'completed'),
(5, '2026-04-05', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 40000),
(1, 2, 3, 30000),

(2, 3, 1, 15000),
(2, 4, 2, 60000),
(2, 5, 5, 25000),

(3, 6, 1, 25000),
(3, 7, 2, 70000),

(4, 8, 1, 20000),
(4, 9, 2, 80000),

(5, 1, 5, 100000),
(5, 10, 2, 30000),
(5, 3, 1, 15000);

UPDATE products
SET stock = stock - 5
WHERE id = 1;

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_details;