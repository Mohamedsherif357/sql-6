create schema employee ;
use employee;
CREATE TABLE products (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    price DECIMAL(10,2)
);

--Add new column stock
ALTER TABLE products
ADD stock INT;

---Rename price to unit_price
ALTER TABLE products
RENAME COLUMN price TO unit_price;

-- 4. Insert 5 products
INSERT INTO products (id, name, unit_price, stock) VALUES
(1, 'Keyboard', 29.99, 50),
(2, 'Mouse', 19.99, 80),
(3, 'Monitor', 149.99, 20),
(4, 'USB Cable', 5.99, 200),
(5, 'Laptop Stand', 39.99, 30);

-- 5. Update stock of one product
UPDATE products
SET stock = 100
WHERE id = 3;

-- 6. Delete one product
DELETE FROM products
WHERE id = 5;



