-- ============================================================
-- CASE STUDY 11: ONLINE SHOPPING WEBSITE
-- Student: Sara Wadke | Roll No: 41
-- Database: PostgreSQL
-- Run this file from top to bottom in a NEW database.
-- ============================================================


-- 1. CREATE TABLES

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    phone VARCHAR(15)
);

CREATE TABLE addresses (
    address_id INT PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    line1 VARCHAR(150) NOT NULL,
    city VARCHAR(60) NOT NULL,
    state VARCHAR(60) NOT NULL,
    postal_code VARCHAR(10) NOT NULL,
    address_type VARCHAR(20) CHECK (address_type IN ('Home', 'Work'))
);

CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(60) UNIQUE NOT NULL
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    category_id INT NOT NULL REFERENCES categories(category_id),
    product_name VARCHAR(100) NOT NULL,
    price NUMERIC(10,2) NOT NULL CHECK (price > 0),
    stock_quantity INT NOT NULL CHECK (stock_quantity >= 0)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    shipping_address_id INT NOT NULL REFERENCES addresses(address_id),
    order_date DATE NOT NULL,
    order_status VARCHAR(30) NOT NULL
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id),
    product_id INT NOT NULL REFERENCES products(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price > 0),
    UNIQUE (order_id, product_id)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT UNIQUE NOT NULL REFERENCES orders(order_id),
    payment_date DATE NOT NULL,
    payment_mode VARCHAR(30) NOT NULL,
    amount NUMERIC(10,2) NOT NULL CHECK (amount >= 0),
    payment_status VARCHAR(30) NOT NULL
);

CREATE TABLE reviews (
    review_id INT PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    product_id INT NOT NULL REFERENCES products(product_id),
    rating INT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    review_text VARCHAR(250),
    review_date DATE NOT NULL,
    UNIQUE (customer_id, product_id)
);

CREATE TABLE returns (
    return_id INT PRIMARY KEY,
    order_item_id INT NOT NULL UNIQUE REFERENCES order_items(order_item_id),
    return_date DATE NOT NULL,
    reason VARCHAR(150),
    return_status VARCHAR(30) NOT NULL
);

-- 3. INSERT SAMPLE DATA

INSERT INTO customers VALUES
(1, 'Aarav Mehta', 'aarav@example.com', '9876500001'),
(2, 'Diya Shah', 'diya@example.com', '9876500002'),
(3, 'Kabir Rao', 'kabir@example.com', '9876500003'),
(4, 'Mira Joshi', 'mira@example.com', '9876500004'),
(5, 'Neel Patil', 'neel@example.com', '9876500005');

INSERT INTO addresses VALUES
(1, 1, '12 Lake Road', 'Mumbai', 'Maharashtra', '400001', 'Home'),
(2, 2, '24 Hill Street', 'Mumbai', 'Maharashtra', '400002', 'Home'),
(3, 3, '8 Park Avenue', 'Pune', 'Maharashtra', '411001', 'Home'),
(4, 4, '17 Green Lane', 'Nashik', 'Maharashtra', '422001', 'Work'),
(5, 5, '5 Station Road', 'Thane', 'Maharashtra', '400601', 'Home');

INSERT INTO categories VALUES
(1, 'Electronics'),
(2, 'Books'),
(3, 'Home'),
(4, 'Fashion'),
(5, 'Sports');

INSERT INTO products VALUES
(1, 1, 'Wireless Mouse', 799.00, 18),
(2, 1, 'USB Keyboard', 1199.00, 7),
(3, 2, 'SQL Basics', 450.00, 25),
(4, 3, 'Desk Lamp', 999.00, 9),
(5, 4, 'Cotton T-Shirt', 599.00, 30),
(6, 5, 'Yoga Mat', 699.00, 5),
(7, 1, 'USB Headphones', 1499.00, 14),
(8, 2, 'Python Guide', 550.00, 16),
(9, 3, 'Water Bottle', 299.00, 40),
(10, 4, 'Sports Shoes', 1899.00, 8);

-- All order dates below are in the current month for Q2.
INSERT INTO orders VALUES
(1, 1, 1, CURRENT_DATE - 2, 'Delivered'),
(2, 2, 2, CURRENT_DATE - 3, 'Delivered'),
(3, 3, 3, CURRENT_DATE - 4, 'Shipped'),
(4, 4, 4, CURRENT_DATE - 5, 'Delivered'),
(5, 5, 5, CURRENT_DATE - 6, 'Delivered');

INSERT INTO order_items VALUES
(1, 1, 1, 2, 799.00),
(2, 1, 3, 1, 450.00),
(3, 2, 2, 1, 1199.00),
(4, 2, 7, 1, 1499.00),
(5, 3, 4, 1, 999.00),
(6, 3, 8, 1, 550.00),
(7, 4, 5, 2, 599.00),
(8, 4, 9, 1, 299.00),
(9, 5, 6, 1, 699.00),
(10, 5, 10, 1, 1899.00);

INSERT INTO payments VALUES
(1, 1, CURRENT_DATE - 2, 'UPI', 2048.00, 'Paid'),
(2, 2, CURRENT_DATE - 3, 'Card', 2698.00, 'Paid'),
(3, 3, CURRENT_DATE - 4, 'UPI', 1549.00, 'Paid'),
(4, 4, CURRENT_DATE - 5, 'Cash on Delivery', 1497.00, 'Pending'),
(5, 5, CURRENT_DATE - 6, 'Card', 2598.00, 'Paid');

INSERT INTO reviews VALUES
(1, 1, 1, 5, 'Very useful mouse', CURRENT_DATE - 1),
(2, 2, 1, 4, 'Good quality', CURRENT_DATE - 1),
(3, 2, 2, 3, 'Average keyboard', CURRENT_DATE - 1),
(4, 3, 3, 5, 'Easy to understand', CURRENT_DATE - 1),
(5, 4, 4, 4, 'Good light', CURRENT_DATE - 1),
(6, 5, 5, 4, 'Comfortable fabric', CURRENT_DATE - 1),
(7, 1, 6, 5, 'Good for exercise', CURRENT_DATE - 1);

INSERT INTO returns VALUES
(1, 1, CURRENT_DATE, 'Changed mind', 'Requested'),
(2, 3, CURRENT_DATE, 'Wrong item', 'Approved'),
(3, 5, CURRENT_DATE, 'Damaged item', 'Requested'),
(4, 7, CURRENT_DATE, 'Size issue', 'Completed'),
(5, 9, CURRENT_DATE, 'Not required', 'Rejected');

-- 4. REQUIRED CASE-STUDY QUERIES

-- Q1. Products in Electronics with price and average rating.
SELECT p.product_name, p.price,
       ROUND(AVG(r.rating), 2) AS average_rating
FROM products p
JOIN categories c ON p.category_id = c.category_id
LEFT JOIN reviews r ON p.product_id = r.product_id
WHERE c.category_name = 'Electronics'
GROUP BY p.product_id, p.product_name, p.price
ORDER BY p.product_name;

-- Q2. Total sales of each category in the current month.
SELECT c.category_name,
       SUM(oi.quantity * oi.unit_price) AS total_sales
FROM categories c
JOIN products p ON c.category_id = p.category_id
JOIN order_items oi ON p.product_id = oi.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE EXTRACT(MONTH FROM o.order_date) = EXTRACT(MONTH FROM CURRENT_DATE)
  AND EXTRACT(YEAR FROM o.order_date) = EXTRACT(YEAR FROM CURRENT_DATE)
GROUP BY c.category_name
ORDER BY c.category_name;

-- Q3. Products with stock below 10.
SELECT product_name, stock_quantity
FROM products
WHERE stock_quantity < 10
ORDER BY stock_quantity;

-- Q4. Stock trigger is created below. Test it separately using the guide.

-- 5. EXTRA EASY QUERIES FOR PRACTICE / SCREENSHOTS

-- Q5. Display all customers.
SELECT * FROM customers ORDER BY customer_id;

-- Q6. Display all products with their category names.
SELECT p.product_name, c.category_name, p.price
FROM products p
JOIN categories c ON p.category_id = c.category_id
ORDER BY p.product_id;

-- Q7. Display products costing more than 700.
SELECT product_name, price
FROM products
WHERE price > 700
ORDER BY price;

-- Q8. Display products in ascending price order.
SELECT product_name, price
FROM products
ORDER BY price ASC;

-- Q9. Count the total number of products.
SELECT COUNT(*) AS total_products
FROM products;

-- Q10. Find the average product price.
SELECT ROUND(AVG(price), 2) AS average_product_price
FROM products;

-- Q11. Show each order with the customer's name.
SELECT o.order_id, c.full_name, o.order_date, o.order_status
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.order_id;

-- Q12. Calculate the total amount of every order.
SELECT o.order_id,
       SUM(oi.quantity * oi.unit_price) AS order_total
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id
ORDER BY o.order_id;

-- Q13. Show payment details with order number.
SELECT p.payment_id, p.order_id, p.payment_mode,
       p.amount, p.payment_status
FROM payments p
ORDER BY p.payment_id;

-- Q14. Find products with an average rating of 4 or more.
SELECT pr.product_name, ROUND(AVG(r.rating), 2) AS average_rating
FROM products pr
JOIN reviews r ON pr.product_id = r.product_id
GROUP BY pr.product_id, pr.product_name
HAVING AVG(r.rating) >= 4
ORDER BY average_rating DESC;

-- Q15. Count how many products are in each category.
SELECT c.category_name, COUNT(p.product_id) AS product_count
FROM categories c
LEFT JOIN products p ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name
ORDER BY c.category_id;

-- Q16. Show all return requests.
SELECT * FROM returns ORDER BY return_id;

-- 6. CREATE THE REQUIRED STOCK-REDUCTION TRIGGER

CREATE OR REPLACE FUNCTION reduce_stock()
RETURNS TRIGGER AS $$
BEGIN
    IF (SELECT stock_quantity
        FROM products
        WHERE product_id = NEW.product_id) < NEW.quantity THEN
        RAISE EXCEPTION 'Not enough stock for this product';
    END IF;

    UPDATE products
    SET stock_quantity = stock_quantity - NEW.quantity
    WHERE product_id = NEW.product_id;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER stock_update
BEFORE INSERT ON order_items
FOR EACH ROW
EXECUTE FUNCTION reduce_stock();

-- 7. FINAL CHECK: these should show 5 customers, 10 products, 5 orders.
SELECT COUNT(*) AS customer_count FROM customers;
SELECT COUNT(*) AS product_count FROM products;
SELECT COUNT(*) AS order_count FROM orders;
