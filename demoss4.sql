CREATE DATABASE ShopManager;
USE ShopManager;

CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(255) NOT NULL
);

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(255) NOT NULL,
    product_price DECIMAL(12,2) NOT NULL CHECK (product_price > 0),
    product_stock INT DEFAULT 0,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

INSERT INTO categories (category_name)
VALUES 
('Điện tử'),
('Thời trang');

INSERT INTO products (product_name, product_price, product_stock, category_id)
VALUES
('iPhone 15', 25000000, 10, 1),
('Samsung S23', 20000000, 5, 1),
('Áo sơ mi nam', 500000, 50, 2),
('Giày thể thao', 1200000, 20, 2);

UPDATE products
SET product_price = 26000000
WHERE product_name = 'iPhone 15';

UPDATE products
SET product_stock = product_stock + 10
WHERE category_id = (
    SELECT category_id FROM categories 
    WHERE category_name = 'Điện tử'
);

DELETE FROM products
WHERE product_id = 4;

DELETE FROM products
WHERE product_price < 1000000;

SELECT * FROM products;

SELECT * FROM products
WHERE product_stock > 15;

SELECT * FROM products
WHERE product_price BETWEEN 1000000 AND 25000000;

SELECT * FROM products
WHERE product_name <> 'iPhone 15'
AND product_stock > 0;

SELECT * FROM products
WHERE category_id <> 1
AND product_price > 500000;
