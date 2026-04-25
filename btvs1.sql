CREATE DATABASE mini_mart;
USE mini_mart;
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    address VARCHAR(200),
    customer_type ENUM('Normal','VIP') DEFAULT 'Normal'
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) CHECK (price >= 0),
    stock INT DEFAULT 0 CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE DEFAULT CURRENT_DATE,
    status ENUM('completed','cancelled') DEFAULT 'completed',

    FOREIGN KEY (customer_id)
        REFERENCES customers(id)
);
CREATE TABLE order_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    total_price DECIMAL(10,2),

    FOREIGN KEY (order_id)
        REFERENCES orders(id),

    FOREIGN KEY (product_id)
        REFERENCES products(id)
);
INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A','0901111111','Ha Noi','VIP'),
('Tran Thi B','0902222222','Hai Phong','Normal'),
('Le Van C','0903333333','Da Nang','VIP'),
('Pham Thi D','0904444444','Hue','Normal'),
('Hoang Van E','0905555555','Hai Duong','Normal'),
('Do Thi F','0906666666','Nam Dinh','Normal'),
('Vu Van G','0907777777','Quang Ninh','Normal');
INSERT INTO products (product_name, category, price, stock) VALUES
('Sua tuoi','Food',25000,50),
('Mi tom','Food',5000,100),
('Banh quy','Food',30000,40),
('Nuoc ngot','Drink',15000,70),
('Ca phe lon','Drink',20000,60),
('Tra sua chai','Drink',35000,0),
('Dau goi','Household',80000,25),
('Nuoc rua chen','Household',45000,30),
('Giay ve sinh','Household',55000,80),
('Bot giat','Household',120000,20);
INSERT INTO orders (customer_id, order_date, status) VALUES
(1,'2026-04-01','completed'),
(2,'2026-04-02','completed'),
(3,'2026-04-03','cancelled'),
(4,'2026-04-04','completed'),
(5,'2026-04-05','completed');
INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1,1,2,50000),
(1,2,3,15000),
(2,3,1,30000),
(2,4,2,30000),
(2,5,1,20000),
(3,6,1,35000),
(3,1,2,50000),
(4,7,1,80000),
(4,8,2,90000),
(5,9,3,165000),
(5,10,1,120000),
(5,2,5,25000);
UPDATE products
SET stock = stock - 5
WHERE id = 1;

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_details;