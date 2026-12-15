-- ============================================================================
-- Data Analyst Internship - Task 3 (task 34): E-Commerce Dataset SQL Analysis
-- Schema Source: ecommerce-dataset-analysis-with-sql.ipynb
-- Database: SQLite (ecommerce.db)
-- Run via:  sqlite3 ecommerce.db < task3_queries.sql
-- ============================================================================

PRAGMA foreign_keys = ON;

DROP VIEW IF EXISTS v_ecommerce_analytics;
DROP INDEX IF EXISTS idx_orders_country_date;
DROP INDEX IF EXISTS idx_orders_customer;
DROP INDEX IF EXISTS idx_orders_product;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

-- ============================================================================
-- 1. SCHEMA CREATION
-- ============================================================================

-- Normalized customers dimension (includes 4 NULL countries & 4 zero-order users)
CREATE TABLE customers (
    customer_id TEXT PRIMARY KEY,
    first_name  TEXT NOT NULL,
    last_name   TEXT NOT NULL,
    country     TEXT,
    signup_date TEXT NOT NULL
);

-- Normalized products dimension (includes 2 unsold products for RIGHT JOIN)
CREATE TABLE products (
    product_id   TEXT PRIMARY KEY,
    product_name TEXT NOT NULL,
    category     TEXT NOT NULL,
    price        REAL NOT NULL CHECK (price >= 0)
);

-- Core orders table matching ecommerce-dataset-analysis-with-sql.ipynb columns
CREATE TABLE orders (
    order_id       TEXT PRIMARY KEY,
    customer_id    TEXT NOT NULL,
    first_name     TEXT NOT NULL,
    last_name      TEXT NOT NULL,
    country        TEXT,
    signup_date    TEXT NOT NULL,
    order_date     TEXT NOT NULL,
    product_id     TEXT NOT NULL,
    product_name   TEXT NOT NULL,
    category       TEXT NOT NULL,
    quantity       INTEGER NOT NULL CHECK (quantity > 0),
    unit_price     REAL,
    rating         INTEGER CHECK (rating BETWEEN 1 AND 5),
    payment_method TEXT NOT NULL,
    status         TEXT NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id)  REFERENCES products(product_id)
);

-- ============================================================================
-- 2. DATA INSERTION (60 customers, 16 products, 180 orders)
-- ============================================================================

INSERT INTO customers (customer_id, first_name, last_name, country, signup_date) VALUES
    ('CUST1001', 'Ravi', 'Taylor', 'Germany', '2022-04-28'),
    ('CUST1002', 'Luke', 'Brown', 'Canada', '2024-02-03'),
    ('CUST1003', 'Maya', 'Mueller', 'Canada', '2022-09-19'),
    ('CUST1004', 'Priya', 'Edwards', 'France', '2022-01-01'),
    ('CUST1005', 'Priya', 'Kim', 'India', '2024-07-08'),
    ('CUST1006', 'Lucas', 'Gupta', 'China', '2024-03-26'),
    ('CUST1007', 'Kenji', 'Mueller', 'France', '2022-04-19'),
    ('CUST1008', 'Marcus', 'Martin', NULL, '2023-11-07'),
    ('CUST1009', 'Priya', 'Clark', 'Brazil', '2023-05-01'),
    ('CUST1010', 'Hana', 'Edwards', 'Germany', '2023-02-08'),
    ('CUST1011', 'Ethan', 'Dupont', 'Brazil', '2022-05-25'),
    ('CUST1012', 'Marcus', 'Patel', 'Brazil', '2024-06-24'),
    ('CUST1013', 'Ethan', 'Robinson', 'UK', '2023-08-31'),
    ('CUST1014', 'Maya', 'Martin', 'Canada', '2022-05-21'),
    ('CUST1015', 'Priya', 'Sato', 'Japan', '2022-02-05'),
    ('CUST1016', 'Chloe', 'Kim', 'India', '2023-06-02'),
    ('CUST1017', 'Maya', 'Sato', 'Brazil', '2024-06-07'),
    ('CUST1018', 'Neha', 'Taylor', 'Germany', '2024-08-21'),
    ('CUST1019', 'Jennifer', 'Robinson', NULL, '2023-06-22'),
    ('CUST1020', 'Maya', 'Silva', 'Japan', '2024-07-31'),
    ('CUST1021', 'Noah', 'Lee', 'Canada', '2023-01-02'),
    ('CUST1022', 'Claire', 'Dupont', 'UK', '2023-01-30'),
    ('CUST1023', 'Elena', 'Dupont', 'India', '2023-02-13'),
    ('CUST1024', 'Neha', 'Martin', 'Japan', '2022-03-20'),
    ('CUST1025', 'Ethan', 'Patel', 'Canada', '2023-07-12'),
    ('CUST1026', 'Priya', 'Edwards', 'USA', '2022-03-30'),
    ('CUST1027', 'Priya', 'Dupont', 'USA', '2023-10-11'),
    ('CUST1028', 'Claire', 'Clark', 'UK', '2024-01-12'),
    ('CUST1029', 'Maya', 'Martin', 'Germany', '2023-07-20'),
    ('CUST1030', 'Elena', 'Sharma', 'India', '2022-09-24'),
    ('CUST1031', 'Chloe', 'Patel', 'UK', '2023-04-22'),
    ('CUST1032', 'Maya', 'Clark', 'France', '2023-05-17'),
    ('CUST1033', 'Neha', 'Lewis', NULL, '2024-12-08'),
    ('CUST1034', 'Hana', 'Sharma', 'UK', '2023-12-10'),
    ('CUST1035', 'Aarav', 'Dupont', 'China', '2024-08-18'),
    ('CUST1036', 'Zoe', 'Lee', 'UK', '2022-09-30'),
    ('CUST1037', 'Ravi', 'Taylor', 'India', '2024-06-23'),
    ('CUST1038', 'Chloe', 'Taylor', 'China', '2022-03-29'),
    ('CUST1039', 'Liam', 'Kim', 'USA', '2022-02-02'),
    ('CUST1040', 'Aarav', 'Clark', 'Germany', '2023-02-19'),
    ('CUST1041', 'Kenji', 'Dupont', 'Brazil', '2024-01-19'),
    ('CUST1042', 'Elena', 'Martin', 'Brazil', '2022-08-25'),
    ('CUST1043', 'Chloe', 'Patel', 'China', '2022-09-29'),
    ('CUST1044', 'Maya', 'Taylor', 'Australia', '2022-02-26'),
    ('CUST1045', 'Ethan', 'Brown', 'Japan', '2024-04-11'),
    ('CUST1046', 'Jennifer', 'Gupta', 'Australia', '2022-01-15'),
    ('CUST1047', 'Lucas', 'Taylor', 'Australia', '2022-06-06'),
    ('CUST1048', 'Sofia', 'Martin', 'Japan', '2023-06-05'),
    ('CUST1049', 'Kenji', 'Martin', 'France', '2023-09-16'),
    ('CUST1050', 'Claire', 'Silva', 'Canada', '2023-02-10'),
    ('CUST1051', 'Louis', 'Sharma', 'Australia', '2022-09-02'),
    ('CUST1052', 'Maya', 'Edwards', NULL, '2023-04-18'),
    ('CUST1053', 'Neha', 'Lee', 'Japan', '2024-05-08'),
    ('CUST1054', 'Priya', 'Robinson', 'USA', '2022-05-20'),
    ('CUST1055', 'Kenji', 'Silva', 'UK', '2024-03-13'),
    ('CUST1056', 'Lucas', 'Brown', 'India', '2022-08-16'),
    ('CUST1057', 'Lucas', 'Kim', 'India', '2024-07-23'),
    ('CUST1058', 'Marcus', 'Clark', 'India', '2024-03-31'),
    ('CUST1059', 'Kenji', 'Robinson', 'Canada', '2023-06-05'),
    ('CUST1060', 'Luke', 'Hernandez', 'China', '2024-06-03');

INSERT INTO products (product_id, product_name, category, price) VALUES
    ('PROD100', 'iPhone 14', 'Electronics', 999.0),
    ('PROD101', 'Samsung Galaxy S23', 'Electronics', 899.0),
    ('PROD102', 'Sony Headphones', 'Electronics', 249.0),
    ('PROD103', 'Levi''s Jeans', 'Apparel', 69.5),
    ('PROD104', 'Nike Air Max', 'Apparel', 145.0),
    ('PROD105', 'Adidas Running Shoes', 'Apparel', 125.0),
    ('PROD106', 'Kindle Paperwhite', 'Books', 139.0),
    ('PROD107', 'Dyson Vacuum', 'Home & Kitchen', 499.0),
    ('PROD108', 'Fitbit Versa 3', 'Electronics', 229.0),
    ('PROD109', 'Instant Pot Duo', 'Home & Kitchen', 99.0),
    ('PROD110', 'LEGO Star Wars Set', 'Toys', 89.99),
    ('PROD111', 'Atomic Habits', 'Books', 18.5),
    ('PROD112', 'Wilson Tennis Racket', 'Sports', 165.0),
    ('PROD113', 'Yoga Mat Pro', 'Sports', 42.0),
    ('PROD114', 'Smart Air Monitor', 'Electronics', 179.0),
    ('PROD115', 'Wooden Chess Set', 'Toys', 64.0);

INSERT INTO orders (order_id, customer_id, first_name, last_name, country, signup_date, order_date, product_id, product_name, category, quantity, unit_price, rating, payment_method, status) VALUES
    ('ORD2001', 'CUST1018', 'Neha', 'Taylor', 'Germany', '2024-08-21', '2025-10-23', 'PROD113', 'Yoga Mat Pro', 'Sports', 1, 42.0, 4, 'PayPal', 'completed'),
    ('ORD2002', 'CUST1014', 'Maya', 'Martin', 'Canada', '2022-05-21', '2023-11-02', 'PROD112', 'Wilson Tennis Racket', 'Sports', 2, 148.5, 4, 'Cash on Delivery', 'completed'),
    ('ORD2003', 'CUST1014', 'Maya', 'Martin', 'Canada', '2022-05-21', '2023-04-18', 'PROD101', 'Samsung Galaxy S23', 'Electronics', 2, 854.05, 5, 'Credit Card', 'completed'),
    ('ORD2004', 'CUST1005', 'Priya', 'Kim', 'India', '2024-07-08', '2024-12-09', 'PROD102', 'Sony Headphones', 'Electronics', 2, 224.1, 5, 'Credit Card', 'completed'),
    ('ORD2005', 'CUST1018', 'Neha', 'Taylor', 'Germany', '2024-08-21', '2025-03-11', 'PROD111', 'Atomic Habits', 'Books', 1, 18.5, 5, 'Credit Card', 'completed'),
    ('ORD2006', 'CUST1002', 'Luke', 'Brown', 'Canada', '2024-02-03', '2025-04-11', 'PROD113', 'Yoga Mat Pro', 'Sports', 2, 37.8, 5, 'Credit Card', 'completed'),
    ('ORD2007', 'CUST1006', 'Lucas', 'Gupta', 'China', '2024-03-26', '2025-08-16', 'PROD110', 'LEGO Star Wars Set', 'Toys', 4, 89.99, 5, 'Credit Card', 'completed'),
    ('ORD2008', 'CUST1018', 'Neha', 'Taylor', 'Germany', '2024-08-21', '2025-03-27', 'PROD108', 'Fitbit Versa 3', 'Electronics', 1, 229.0, 5, 'PayPal', 'completed'),
    ('ORD2009', 'CUST1015', 'Priya', 'Sato', 'Japan', '2022-02-05', '2023-12-18', 'PROD110', 'LEGO Star Wars Set', 'Toys', 1, 80.99, 5, 'PayPal', 'pending'),
    ('ORD2010', 'CUST1014', 'Maya', 'Martin', 'Canada', '2022-05-21', '2023-01-31', 'PROD112', 'Wilson Tennis Racket', 'Sports', 4, 156.75, 2, 'Credit Card', 'completed'),
    ('ORD2011', 'CUST1024', 'Neha', 'Martin', 'Japan', '2022-03-20', '2023-07-11', 'PROD106', 'Kindle Paperwhite', 'Books', 1, 139.0, 1, 'Cash on Delivery', 'completed'),
    ('ORD2012', 'CUST1051', 'Louis', 'Sharma', 'Australia', '2022-09-02', '2023-11-09', 'PROD101', 'Samsung Galaxy S23', 'Electronics', 1, 809.1, NULL, 'Debit Card', 'completed'),
    ('ORD2013', 'CUST1019', 'Jennifer', 'Robinson', NULL, '2023-06-22', '2024-01-21', 'PROD100', 'iPhone 14', 'Electronics', 1, 949.05, 5, 'Cash on Delivery', 'completed'),
    ('ORD2014', 'CUST1053', 'Neha', 'Lee', 'Japan', '2024-05-08', '2025-06-29', 'PROD113', 'Yoga Mat Pro', 'Sports', 1, 39.9, 4, 'Cash on Delivery', 'pending'),
    ('ORD2015', 'CUST1032', 'Maya', 'Clark', 'France', '2023-05-17', '2025-07-03', 'PROD103', 'Levi''s Jeans', 'Apparel', 4, 62.55, 2, 'PayPal', 'completed'),
    ('ORD2016', 'CUST1007', 'Kenji', 'Mueller', 'France', '2022-04-19', '2024-03-25', 'PROD105', 'Adidas Running Shoes', 'Apparel', 1, 125.0, 5, 'Cash on Delivery', 'completed'),
    ('ORD2017', 'CUST1010', 'Hana', 'Edwards', 'Germany', '2023-02-08', '2024-10-30', 'PROD109', 'Instant Pot Duo', 'Home & Kitchen', 2, 89.1, 1, 'Debit Card', 'pending'),
    ('ORD2018', 'CUST1041', 'Kenji', 'Dupont', 'Brazil', '2024-01-19', '2025-06-04', 'PROD110', 'LEGO Star Wars Set', 'Toys', 1, NULL, 3, 'Cash on Delivery', 'completed'),
    ('ORD2019', 'CUST1047', 'Lucas', 'Taylor', 'Australia', '2022-06-06', '2024-09-02', 'PROD112', 'Wilson Tennis Racket', 'Sports', 1, 165.0, 1, 'PayPal', 'completed'),
    ('ORD2020', 'CUST1045', 'Ethan', 'Brown', 'Japan', '2024-04-11', '2025-07-15', 'PROD108', 'Fitbit Versa 3', 'Electronics', 1, 206.1, 5, 'Cash on Delivery', 'completed'),
    ('ORD2021', 'CUST1006', 'Lucas', 'Gupta', 'China', '2024-03-26', '2024-09-30', 'PROD112', 'Wilson Tennis Racket', 'Sports', 1, 165.0, 5, 'Credit Card', 'completed'),
    ('ORD2022', 'CUST1043', 'Chloe', 'Patel', 'China', '2022-09-29', '2024-10-20', 'PROD103', 'Levi''s Jeans', 'Apparel', 2, 69.5, 1, 'Cash on Delivery', 'shipped'),
    ('ORD2023', 'CUST1022', 'Claire', 'Dupont', 'UK', '2023-01-30', '2024-11-21', 'PROD110', 'LEGO Star Wars Set', 'Toys', 3, 89.99, 5, 'Cash on Delivery', 'completed'),
    ('ORD2024', 'CUST1015', 'Priya', 'Sato', 'Japan', '2022-02-05', '2023-07-14', 'PROD106', 'Kindle Paperwhite', 'Books', 4, 132.05, 4, 'Credit Card', 'completed'),
    ('ORD2025', 'CUST1023', 'Elena', 'Dupont', 'India', '2023-02-13', '2024-01-05', 'PROD103', 'Levi''s Jeans', 'Apparel', 1, 62.55, 3, 'Credit Card', 'completed'),
    ('ORD2026', 'CUST1020', 'Maya', 'Silva', 'Japan', '2024-07-31', '2025-04-02', 'PROD112', 'Wilson Tennis Racket', 'Sports', 4, 156.75, 4, 'Debit Card', 'shipped'),
    ('ORD2027', 'CUST1021', 'Noah', 'Lee', 'Canada', '2023-01-02', '2024-07-06', 'PROD104', 'Nike Air Max', 'Apparel', 2, 145.0, 3, 'Cash on Delivery', 'pending'),
    ('ORD2028', 'CUST1029', 'Maya', 'Martin', 'Germany', '2023-07-20', '2024-01-01', 'PROD107', 'Dyson Vacuum', 'Home & Kitchen', 1, 499.0, 5, 'PayPal', 'completed'),
    ('ORD2029', 'CUST1034', 'Hana', 'Sharma', 'UK', '2023-12-10', '2024-04-21', 'PROD100', 'iPhone 14', 'Electronics', 2, 999.0, 4, 'Credit Card', 'completed'),
    ('ORD2030', 'CUST1022', 'Claire', 'Dupont', 'UK', '2023-01-30', '2023-11-10', 'PROD112', 'Wilson Tennis Racket', 'Sports', 1, 165.0, 4, 'Cash on Delivery', 'completed'),
    ('ORD2031', 'CUST1005', 'Priya', 'Kim', 'India', '2024-07-08', '2025-05-17', 'PROD102', 'Sony Headphones', 'Electronics', 2, 249.0, 4, 'PayPal', 'completed'),
    ('ORD2032', 'CUST1001', 'Ravi', 'Taylor', 'Germany', '2022-04-28', '2023-04-14', 'PROD109', 'Instant Pot Duo', 'Home & Kitchen', 4, 94.05, 3, 'Debit Card', 'cancelled'),
    ('ORD2033', 'CUST1026', 'Priya', 'Edwards', 'USA', '2022-03-30', '2023-05-19', 'PROD111', 'Atomic Habits', 'Books', 1, 18.5, 4, 'Cash on Delivery', 'completed'),
    ('ORD2034', 'CUST1024', 'Neha', 'Martin', 'Japan', '2022-03-20', '2023-11-19', 'PROD111', 'Atomic Habits', 'Books', 1, 18.5, 2, 'Credit Card', 'completed'),
    ('ORD2035', 'CUST1055', 'Kenji', 'Silva', 'UK', '2024-03-13', '2024-08-12', 'PROD105', 'Adidas Running Shoes', 'Apparel', 2, 118.75, 5, 'Cash on Delivery', 'completed'),
    ('ORD2036', 'CUST1012', 'Marcus', 'Patel', 'Brazil', '2024-06-24', '2025-11-03', 'PROD108', 'Fitbit Versa 3', 'Electronics', 2, 229.0, 3, 'Debit Card', 'completed'),
    ('ORD2037', 'CUST1032', 'Maya', 'Clark', 'France', '2023-05-17', '2023-11-29', 'PROD102', 'Sony Headphones', 'Electronics', 1, 249.0, 3, 'PayPal', 'completed'),
    ('ORD2038', 'CUST1010', 'Hana', 'Edwards', 'Germany', '2023-02-08', '2025-03-09', 'PROD100', 'iPhone 14', 'Electronics', 2, 899.1, 4, 'Cash on Delivery', 'pending'),
    ('ORD2039', 'CUST1045', 'Ethan', 'Brown', 'Japan', '2024-04-11', '2024-07-26', 'PROD102', 'Sony Headphones', 'Electronics', 2, 236.55, 4, 'Cash on Delivery', 'completed'),
    ('ORD2040', 'CUST1027', 'Priya', 'Dupont', 'USA', '2023-10-11', '2025-10-14', 'PROD107', 'Dyson Vacuum', 'Home & Kitchen', 1, 449.1, 5, 'PayPal', 'completed'),
    ('ORD2041', 'CUST1017', 'Maya', 'Sato', 'Brazil', '2024-06-07', '2025-07-15', 'PROD108', 'Fitbit Versa 3', 'Electronics', 4, 229.0, 5, 'Credit Card', 'completed'),
    ('ORD2042', 'CUST1024', 'Neha', 'Martin', 'Japan', '2022-03-20', '2023-06-21', 'PROD101', 'Samsung Galaxy S23', 'Electronics', 2, 899.0, 4, 'PayPal', 'completed'),
    ('ORD2043', 'CUST1038', 'Chloe', 'Taylor', 'China', '2022-03-29', '2022-07-03', 'PROD108', 'Fitbit Versa 3', 'Electronics', 3, 229.0, 5, 'PayPal', 'completed'),
    ('ORD2044', 'CUST1017', 'Maya', 'Sato', 'Brazil', '2024-06-07', '2025-04-02', 'PROD107', 'Dyson Vacuum', 'Home & Kitchen', 4, 499.0, 1, 'Debit Card', 'completed'),
    ('ORD2045', 'CUST1033', 'Neha', 'Lewis', NULL, '2024-12-08', '2025-01-17', 'PROD109', 'Instant Pot Duo', 'Home & Kitchen', 2, 94.05, NULL, 'Cash on Delivery', 'completed'),
    ('ORD2046', 'CUST1008', 'Marcus', 'Martin', NULL, '2023-11-07', '2025-06-03', 'PROD109', 'Instant Pot Duo', 'Home & Kitchen', 4, 99.0, 4, 'Credit Card', 'completed'),
    ('ORD2047', 'CUST1002', 'Luke', 'Brown', 'Canada', '2024-02-03', '2024-10-15', 'PROD109', 'Instant Pot Duo', 'Home & Kitchen', 2, 89.1, 4, 'Credit Card', 'completed'),
    ('ORD2048', 'CUST1036', 'Zoe', 'Lee', 'UK', '2022-09-30', '2023-03-23', 'PROD113', 'Yoga Mat Pro', 'Sports', 4, 37.8, 2, 'Cash on Delivery', 'completed'),
    ('ORD2049', 'CUST1014', 'Maya', 'Martin', 'Canada', '2022-05-21', '2023-10-24', 'PROD111', 'Atomic Habits', 'Books', 1, 18.5, 1, 'Debit Card', 'shipped'),
    ('ORD2050', 'CUST1056', 'Lucas', 'Brown', 'India', '2022-08-16', '2024-12-21', 'PROD103', 'Levi''s Jeans', 'Apparel', 1, 69.5, 4, 'Credit Card', 'completed'),
    ('ORD2051', 'CUST1002', 'Luke', 'Brown', 'Canada', '2024-02-03', '2024-06-01', 'PROD103', 'Levi''s Jeans', 'Apparel', 1, 69.5, 5, 'PayPal', 'completed'),
    ('ORD2052', 'CUST1026', 'Priya', 'Edwards', 'USA', '2022-03-30', '2023-03-04', 'PROD101', 'Samsung Galaxy S23', 'Electronics', 4, 899.0, 2, 'Cash on Delivery', 'completed'),
    ('ORD2053', 'CUST1026', 'Priya', 'Edwards', 'USA', '2022-03-30', '2023-12-27', 'PROD109', 'Instant Pot Duo', 'Home & Kitchen', 2, 89.1, 4, 'Credit Card', 'completed'),
    ('ORD2054', 'CUST1007', 'Kenji', 'Mueller', 'France', '2022-04-19', '2023-06-17', 'PROD107', 'Dyson Vacuum', 'Home & Kitchen', 3, 449.1, 2, 'Cash on Delivery', 'completed'),
    ('ORD2055', 'CUST1025', 'Ethan', 'Patel', 'Canada', '2023-07-12', '2024-03-30', 'PROD101', 'Samsung Galaxy S23', 'Electronics', 1, 899.0, 4, 'Cash on Delivery', 'completed'),
    ('ORD2056', 'CUST1024', 'Neha', 'Martin', 'Japan', '2022-03-20', '2023-08-20', 'PROD103', 'Levi''s Jeans', 'Apparel', 1, 62.55, 2, 'PayPal', 'completed'),
    ('ORD2057', 'CUST1046', 'Jennifer', 'Gupta', 'Australia', '2022-01-15', '2023-03-04', 'PROD113', 'Yoga Mat Pro', 'Sports', 3, 37.8, 2, 'Debit Card', 'shipped'),
    ('ORD2058', 'CUST1049', 'Kenji', 'Martin', 'France', '2023-09-16', '2023-11-04', 'PROD112', 'Wilson Tennis Racket', 'Sports', 1, 156.75, 3, 'PayPal', 'completed'),
    ('ORD2059', 'CUST1046', 'Jennifer', 'Gupta', 'Australia', '2022-01-15', '2023-11-23', 'PROD101', 'Samsung Galaxy S23', 'Electronics', 1, 809.1, 1, 'Cash on Delivery', 'completed'),
    ('ORD2060', 'CUST1027', 'Priya', 'Dupont', 'USA', '2023-10-11', '2024-06-19', 'PROD100', 'iPhone 14', 'Electronics', 3, 999.0, 4, 'Credit Card', 'completed'),
    ('ORD2061', 'CUST1034', 'Hana', 'Sharma', 'UK', '2023-12-10', '2025-10-15', 'PROD105', 'Adidas Running Shoes', 'Apparel', 1, 118.75, 5, 'Debit Card', 'completed'),
    ('ORD2062', 'CUST1036', 'Zoe', 'Lee', 'UK', '2022-09-30', '2023-03-10', 'PROD103', 'Levi''s Jeans', 'Apparel', 1, 69.5, 1, 'PayPal', 'completed'),
    ('ORD2063', 'CUST1008', 'Marcus', 'Martin', NULL, '2023-11-07', '2024-07-25', 'PROD107', 'Dyson Vacuum', 'Home & Kitchen', 4, 449.1, 1, 'Cash on Delivery', 'completed'),
    ('ORD2064', 'CUST1054', 'Priya', 'Robinson', 'USA', '2022-05-20', '2024-10-19', 'PROD102', 'Sony Headphones', 'Electronics', 1, 236.55, 3, 'Credit Card', 'completed'),
    ('ORD2065', 'CUST1021', 'Noah', 'Lee', 'Canada', '2023-01-02', '2023-10-08', 'PROD111', 'Atomic Habits', 'Books', 4, 18.5, 5, 'PayPal', 'completed'),
    ('ORD2066', 'CUST1056', 'Lucas', 'Brown', 'India', '2022-08-16', '2024-02-19', 'PROD108', 'Fitbit Versa 3', 'Electronics', 1, 206.1, 4, 'Cash on Delivery', 'completed'),
    ('ORD2067', 'CUST1039', 'Liam', 'Kim', 'USA', '2022-02-02', '2022-08-28', 'PROD108', 'Fitbit Versa 3', 'Electronics', 1, 217.55, 5, 'Credit Card', 'shipped'),
    ('ORD2068', 'CUST1014', 'Maya', 'Martin', 'Canada', '2022-05-21', '2023-12-25', 'PROD105', 'Adidas Running Shoes', 'Apparel', 1, 118.75, 4, 'Credit Card', 'completed'),
    ('ORD2069', 'CUST1005', 'Priya', 'Kim', 'India', '2024-07-08', '2025-01-16', 'PROD101', 'Samsung Galaxy S23', 'Electronics', 2, 854.05, 1, 'PayPal', 'completed'),
    ('ORD2070', 'CUST1006', 'Lucas', 'Gupta', 'China', '2024-03-26', '2024-05-21', 'PROD101', 'Samsung Galaxy S23', 'Electronics', 3, 809.1, 1, 'Credit Card', 'completed'),
    ('ORD2071', 'CUST1046', 'Jennifer', 'Gupta', 'Australia', '2022-01-15', '2023-02-20', 'PROD108', 'Fitbit Versa 3', 'Electronics', 1, 229.0, 4, 'PayPal', 'pending'),
    ('ORD2072', 'CUST1051', 'Louis', 'Sharma', 'Australia', '2022-09-02', '2023-09-07', 'PROD106', 'Kindle Paperwhite', 'Books', 1, 132.05, 4, 'Debit Card', 'completed'),
    ('ORD2073', 'CUST1002', 'Luke', 'Brown', 'Canada', '2024-02-03', '2025-08-12', 'PROD112', 'Wilson Tennis Racket', 'Sports', 1, 156.75, 2, 'Cash on Delivery', 'completed'),
    ('ORD2074', 'CUST1052', 'Maya', 'Edwards', NULL, '2023-04-18', '2023-08-18', 'PROD102', 'Sony Headphones', 'Electronics', 2, 249.0, 3, 'Cash on Delivery', 'pending'),
    ('ORD2075', 'CUST1044', 'Maya', 'Taylor', 'Australia', '2022-02-26', '2023-05-28', 'PROD109', 'Instant Pot Duo', 'Home & Kitchen', 2, 89.1, 5, 'PayPal', 'cancelled'),
    ('ORD2076', 'CUST1017', 'Maya', 'Sato', 'Brazil', '2024-06-07', '2024-08-01', 'PROD104', 'Nike Air Max', 'Apparel', 1, 145.0, 4, 'Credit Card', 'completed'),
    ('ORD2077', 'CUST1018', 'Neha', 'Taylor', 'Germany', '2024-08-21', '2025-11-25', 'PROD104', 'Nike Air Max', 'Apparel', 3, NULL, 5, 'Credit Card', 'completed'),
    ('ORD2078', 'CUST1029', 'Maya', 'Martin', 'Germany', '2023-07-20', '2024-04-24', 'PROD107', 'Dyson Vacuum', 'Home & Kitchen', 4, 449.1, 5, 'Debit Card', 'completed'),
    ('ORD2079', 'CUST1035', 'Aarav', 'Dupont', 'China', '2024-08-18', '2025-06-27', 'PROD103', 'Levi''s Jeans', 'Apparel', 1, 66.02, 5, 'PayPal', 'completed'),
    ('ORD2080', 'CUST1029', 'Maya', 'Martin', 'Germany', '2023-07-20', '2024-02-13', 'PROD111', 'Atomic Habits', 'Books', 3, 18.5, 3, 'PayPal', 'completed'),
    ('ORD2081', 'CUST1006', 'Lucas', 'Gupta', 'China', '2024-03-26', '2024-12-09', 'PROD108', 'Fitbit Versa 3', 'Electronics', 2, 206.1, 3, 'Cash on Delivery', 'completed'),
    ('ORD2082', 'CUST1049', 'Kenji', 'Martin', 'France', '2023-09-16', '2024-10-17', 'PROD108', 'Fitbit Versa 3', 'Electronics', 3, 229.0, 3, 'PayPal', 'completed'),
    ('ORD2083', 'CUST1023', 'Elena', 'Dupont', 'India', '2023-02-13', '2024-05-02', 'PROD110', 'LEGO Star Wars Set', 'Toys', 1, 89.99, 5, 'Cash on Delivery', 'pending'),
    ('ORD2084', 'CUST1036', 'Zoe', 'Lee', 'UK', '2022-09-30', '2023-05-25', 'PROD107', 'Dyson Vacuum', 'Home & Kitchen', 1, 499.0, 3, 'PayPal', 'completed'),
    ('ORD2085', 'CUST1003', 'Maya', 'Mueller', 'Canada', '2022-09-19', '2023-08-13', 'PROD106', 'Kindle Paperwhite', 'Books', 2, 132.05, 4, 'Credit Card', 'completed'),
    ('ORD2086', 'CUST1038', 'Chloe', 'Taylor', 'China', '2022-03-29', '2024-04-14', 'PROD105', 'Adidas Running Shoes', 'Apparel', 2, 125.0, 1, 'Credit Card', 'completed'),
    ('ORD2087', 'CUST1005', 'Priya', 'Kim', 'India', '2024-07-08', '2025-06-19', 'PROD103', 'Levi''s Jeans', 'Apparel', 1, 62.55, 4, 'PayPal', 'shipped'),
    ('ORD2088', 'CUST1003', 'Maya', 'Mueller', 'Canada', '2022-09-19', '2023-03-10', 'PROD110', 'LEGO Star Wars Set', 'Toys', 2, 85.49, 2, 'Credit Card', 'completed'),
    ('ORD2089', 'CUST1053', 'Neha', 'Lee', 'Japan', '2024-05-08', '2025-11-26', 'PROD108', 'Fitbit Versa 3', 'Electronics', 2, 217.55, 3, 'Cash on Delivery', 'completed'),
    ('ORD2090', 'CUST1003', 'Maya', 'Mueller', 'Canada', '2022-09-19', '2023-10-08', 'PROD104', 'Nike Air Max', 'Apparel', 2, 145.0, 4, 'PayPal', 'cancelled'),
    ('ORD2091', 'CUST1040', 'Aarav', 'Clark', 'Germany', '2023-02-19', '2025-06-01', 'PROD101', 'Samsung Galaxy S23', 'Electronics', 2, 899.0, 5, 'Cash on Delivery', 'completed'),
    ('ORD2092', 'CUST1012', 'Marcus', 'Patel', 'Brazil', '2024-06-24', '2025-03-18', 'PROD112', 'Wilson Tennis Racket', 'Sports', 1, 148.5, 2, 'Debit Card', 'completed'),
    ('ORD2093', 'CUST1044', 'Maya', 'Taylor', 'Australia', '2022-02-26', '2023-03-17', 'PROD105', 'Adidas Running Shoes', 'Apparel', 2, 125.0, 2, 'Cash on Delivery', 'completed'),
    ('ORD2094', 'CUST1011', 'Ethan', 'Dupont', 'Brazil', '2022-05-25', '2024-05-10', 'PROD106', 'Kindle Paperwhite', 'Books', 3, 125.1, 5, 'Cash on Delivery', 'completed'),
    ('ORD2095', 'CUST1019', 'Jennifer', 'Robinson', NULL, '2023-06-22', '2023-10-19', 'PROD106', 'Kindle Paperwhite', 'Books', 1, 125.1, 1, 'Cash on Delivery', 'pending'),
    ('ORD2096', 'CUST1001', 'Ravi', 'Taylor', 'Germany', '2022-04-28', '2023-07-09', 'PROD113', 'Yoga Mat Pro', 'Sports', 1, 37.8, 3, 'Credit Card', 'completed'),
    ('ORD2097', 'CUST1032', 'Maya', 'Clark', 'France', '2023-05-17', '2025-02-12', 'PROD110', 'LEGO Star Wars Set', 'Toys', 2, 85.49, 4, 'Debit Card', 'completed'),
    ('ORD2098', 'CUST1004', 'Priya', 'Edwards', 'France', '2022-01-01', '2023-10-22', 'PROD103', 'Levi''s Jeans', 'Apparel', 3, 62.55, NULL, 'Debit Card', 'completed'),
    ('ORD2099', 'CUST1044', 'Maya', 'Taylor', 'Australia', '2022-02-26', '2023-12-27', 'PROD100', 'iPhone 14', 'Electronics', 1, 949.05, 5, 'PayPal', 'shipped'),
    ('ORD2100', 'CUST1005', 'Priya', 'Kim', 'India', '2024-07-08', '2024-08-31', 'PROD107', 'Dyson Vacuum', 'Home & Kitchen', 4, 449.1, 1, 'Debit Card', 'pending'),
    ('ORD2101', 'CUST1053', 'Neha', 'Lee', 'Japan', '2024-05-08', '2025-01-02', 'PROD112', 'Wilson Tennis Racket', 'Sports', 3, 156.75, 5, 'Debit Card', 'completed'),
    ('ORD2102', 'CUST1010', 'Hana', 'Edwards', 'Germany', '2023-02-08', '2024-01-26', 'PROD101', 'Samsung Galaxy S23', 'Electronics', 1, 809.1, 5, 'Credit Card', 'completed'),
    ('ORD2103', 'CUST1035', 'Aarav', 'Dupont', 'China', '2024-08-18', '2025-03-16', 'PROD106', 'Kindle Paperwhite', 'Books', 1, 139.0, 5, 'PayPal', 'pending'),
    ('ORD2104', 'CUST1050', 'Claire', 'Silva', 'Canada', '2023-02-10', '2024-07-26', 'PROD102', 'Sony Headphones', 'Electronics', 2, 249.0, 1, 'Cash on Delivery', 'completed'),
    ('ORD2105', 'CUST1014', 'Maya', 'Martin', 'Canada', '2022-05-21', '2023-01-06', 'PROD111', 'Atomic Habits', 'Books', 2, 16.65, 1, 'Debit Card', 'completed'),
    ('ORD2106', 'CUST1050', 'Claire', 'Silva', 'Canada', '2023-02-10', '2025-07-15', 'PROD105', 'Adidas Running Shoes', 'Apparel', 1, 125.0, 3, 'Debit Card', 'shipped'),
    ('ORD2107', 'CUST1027', 'Priya', 'Dupont', 'USA', '2023-10-11', '2025-09-22', 'PROD103', 'Levi''s Jeans', 'Apparel', 1, 62.55, 5, 'PayPal', 'cancelled'),
    ('ORD2108', 'CUST1036', 'Zoe', 'Lee', 'UK', '2022-09-30', '2023-04-08', 'PROD107', 'Dyson Vacuum', 'Home & Kitchen', 2, 449.1, 4, 'PayPal', 'completed'),
    ('ORD2109', 'CUST1018', 'Neha', 'Taylor', 'Germany', '2024-08-21', '2025-11-26', 'PROD113', 'Yoga Mat Pro', 'Sports', 4, 42.0, 3, 'Debit Card', 'completed'),
    ('ORD2110', 'CUST1002', 'Luke', 'Brown', 'Canada', '2024-02-03', '2024-08-12', 'PROD108', 'Fitbit Versa 3', 'Electronics', 2, 217.55, 4, 'Debit Card', 'shipped'),
    ('ORD2111', 'CUST1034', 'Hana', 'Sharma', 'UK', '2023-12-10', '2025-03-03', 'PROD102', 'Sony Headphones', 'Electronics', 3, 249.0, 5, 'Credit Card', 'completed'),
    ('ORD2112', 'CUST1028', 'Claire', 'Clark', 'UK', '2024-01-12', '2025-10-04', 'PROD112', 'Wilson Tennis Racket', 'Sports', 1, 156.75, 1, 'Credit Card', 'cancelled'),
    ('ORD2113', 'CUST1025', 'Ethan', 'Patel', 'Canada', '2023-07-12', '2024-01-04', 'PROD112', 'Wilson Tennis Racket', 'Sports', 4, 156.75, 4, 'PayPal', 'completed'),
    ('ORD2114', 'CUST1008', 'Marcus', 'Martin', NULL, '2023-11-07', '2024-01-08', 'PROD103', 'Levi''s Jeans', 'Apparel', 1, 69.5, 3, 'Debit Card', 'completed'),
    ('ORD2115', 'CUST1019', 'Jennifer', 'Robinson', NULL, '2023-06-22', '2025-05-19', 'PROD100', 'iPhone 14', 'Electronics', 2, 999.0, 5, 'Cash on Delivery', 'completed'),
    ('ORD2116', 'CUST1052', 'Maya', 'Edwards', NULL, '2023-04-18', '2025-08-11', 'PROD111', 'Atomic Habits', 'Books', 1, 17.57, 5, 'Cash on Delivery', 'completed'),
    ('ORD2117', 'CUST1029', 'Maya', 'Martin', 'Germany', '2023-07-20', '2025-06-16', 'PROD101', 'Samsung Galaxy S23', 'Electronics', 2, 899.0, 1, 'Credit Card', 'completed'),
    ('ORD2118', 'CUST1039', 'Liam', 'Kim', 'USA', '2022-02-02', '2023-12-15', 'PROD105', 'Adidas Running Shoes', 'Apparel', 1, 125.0, 4, 'Cash on Delivery', 'completed'),
    ('ORD2119', 'CUST1018', 'Neha', 'Taylor', 'Germany', '2024-08-21', '2024-12-03', 'PROD108', 'Fitbit Versa 3', 'Electronics', 1, 217.55, 3, 'Cash on Delivery', 'completed'),
    ('ORD2120', 'CUST1012', 'Marcus', 'Patel', 'Brazil', '2024-06-24', '2025-11-02', 'PROD101', 'Samsung Galaxy S23', 'Electronics', 4, 899.0, 4, 'Cash on Delivery', 'cancelled'),
    ('ORD2121', 'CUST1026', 'Priya', 'Edwards', 'USA', '2022-03-30', '2024-06-18', 'PROD106', 'Kindle Paperwhite', 'Books', 4, 125.1, 4, 'Cash on Delivery', 'completed'),
    ('ORD2122', 'CUST1039', 'Liam', 'Kim', 'USA', '2022-02-02', '2023-03-08', 'PROD108', 'Fitbit Versa 3', 'Electronics', 2, 229.0, 5, 'PayPal', 'completed'),
    ('ORD2123', 'CUST1023', 'Elena', 'Dupont', 'India', '2023-02-13', '2024-06-13', 'PROD101', 'Samsung Galaxy S23', 'Electronics', 2, 899.0, 4, 'Debit Card', 'completed'),
    ('ORD2124', 'CUST1032', 'Maya', 'Clark', 'France', '2023-05-17', '2024-07-16', 'PROD112', 'Wilson Tennis Racket', 'Sports', 2, 165.0, 2, 'Debit Card', 'completed'),
    ('ORD2125', 'CUST1048', 'Sofia', 'Martin', 'Japan', '2023-06-05', '2024-01-28', 'PROD106', 'Kindle Paperwhite', 'Books', 1, 139.0, 5, 'Cash on Delivery', 'completed'),
    ('ORD2126', 'CUST1031', 'Chloe', 'Patel', 'UK', '2023-04-22', '2023-09-11', 'PROD104', 'Nike Air Max', 'Apparel', 1, 145.0, 4, 'Debit Card', 'completed'),
    ('ORD2127', 'CUST1023', 'Elena', 'Dupont', 'India', '2023-02-13', '2024-12-13', 'PROD113', 'Yoga Mat Pro', 'Sports', 1, 37.8, 3, 'PayPal', 'pending'),
    ('ORD2128', 'CUST1055', 'Kenji', 'Silva', 'UK', '2024-03-13', '2025-11-23', 'PROD104', 'Nike Air Max', 'Apparel', 2, 130.5, 4, 'PayPal', 'shipped'),
    ('ORD2129', 'CUST1043', 'Chloe', 'Patel', 'China', '2022-09-29', '2023-04-14', 'PROD113', 'Yoga Mat Pro', 'Sports', 2, 42.0, 5, 'PayPal', 'pending'),
    ('ORD2130', 'CUST1029', 'Maya', 'Martin', 'Germany', '2023-07-20', '2024-03-23', 'PROD108', 'Fitbit Versa 3', 'Electronics', 2, 206.1, 3, 'Cash on Delivery', 'completed'),
    ('ORD2131', 'CUST1023', 'Elena', 'Dupont', 'India', '2023-02-13', '2024-04-03', 'PROD100', 'iPhone 14', 'Electronics', 1, 949.05, 4, 'Cash on Delivery', 'pending'),
    ('ORD2132', 'CUST1007', 'Kenji', 'Mueller', 'France', '2022-04-19', '2023-11-10', 'PROD104', 'Nike Air Max', 'Apparel', 1, 137.75, 1, 'Cash on Delivery', 'completed'),
    ('ORD2133', 'CUST1035', 'Aarav', 'Dupont', 'China', '2024-08-18', '2025-01-19', 'PROD100', 'iPhone 14', 'Electronics', 1, 899.1, 1, 'Debit Card', 'cancelled'),
    ('ORD2134', 'CUST1045', 'Ethan', 'Brown', 'Japan', '2024-04-11', '2025-03-31', 'PROD101', 'Samsung Galaxy S23', 'Electronics', 4, 854.05, 4, 'Debit Card', 'completed'),
    ('ORD2135', 'CUST1048', 'Sofia', 'Martin', 'Japan', '2023-06-05', '2025-01-07', 'PROD104', 'Nike Air Max', 'Apparel', 2, 145.0, 2, 'Debit Card', 'completed'),
    ('ORD2136', 'CUST1027', 'Priya', 'Dupont', 'USA', '2023-10-11', '2025-09-13', 'PROD113', 'Yoga Mat Pro', 'Sports', 1, 37.8, 3, 'Debit Card', 'completed'),
    ('ORD2137', 'CUST1006', 'Lucas', 'Gupta', 'China', '2024-03-26', '2025-08-15', 'PROD105', 'Adidas Running Shoes', 'Apparel', 1, 118.75, 4, 'Credit Card', 'completed'),
    ('ORD2138', 'CUST1055', 'Kenji', 'Silva', 'UK', '2024-03-13', '2025-01-09', 'PROD103', 'Levi''s Jeans', 'Apparel', 1, 69.5, 3, 'PayPal', 'completed'),
    ('ORD2139', 'CUST1004', 'Priya', 'Edwards', 'France', '2022-01-01', '2024-06-09', 'PROD110', 'LEGO Star Wars Set', 'Toys', 1, 89.99, 1, 'PayPal', 'completed'),
    ('ORD2140', 'CUST1054', 'Priya', 'Robinson', 'USA', '2022-05-20', '2023-10-03', 'PROD103', 'Levi''s Jeans', 'Apparel', 3, 69.5, 2, 'PayPal', 'shipped'),
    ('ORD2141', 'CUST1001', 'Ravi', 'Taylor', 'Germany', '2022-04-28', '2023-01-14', 'PROD105', 'Adidas Running Shoes', 'Apparel', 2, 112.5, 4, 'PayPal', 'completed'),
    ('ORD2142', 'CUST1003', 'Maya', 'Mueller', 'Canada', '2022-09-19', '2024-10-23', 'PROD109', 'Instant Pot Duo', 'Home & Kitchen', 4, 99.0, 4, 'Credit Card', 'completed'),
    ('ORD2143', 'CUST1035', 'Aarav', 'Dupont', 'China', '2024-08-18', '2025-01-30', 'PROD101', 'Samsung Galaxy S23', 'Electronics', 2, 809.1, 5, 'Cash on Delivery', 'completed'),
    ('ORD2144', 'CUST1050', 'Claire', 'Silva', 'Canada', '2023-02-10', '2024-06-21', 'PROD100', 'iPhone 14', 'Electronics', 1, NULL, 1, 'Cash on Delivery', 'cancelled'),
    ('ORD2145', 'CUST1019', 'Jennifer', 'Robinson', NULL, '2023-06-22', '2024-10-10', 'PROD105', 'Adidas Running Shoes', 'Apparel', 3, 125.0, 4, 'Credit Card', 'pending'),
    ('ORD2146', 'CUST1031', 'Chloe', 'Patel', 'UK', '2023-04-22', '2025-01-04', 'PROD111', 'Atomic Habits', 'Books', 2, 18.5, 4, 'Debit Card', 'completed'),
    ('ORD2147', 'CUST1002', 'Luke', 'Brown', 'Canada', '2024-02-03', '2024-04-15', 'PROD101', 'Samsung Galaxy S23', 'Electronics', 2, 809.1, 3, 'PayPal', 'completed'),
    ('ORD2148', 'CUST1056', 'Lucas', 'Brown', 'India', '2022-08-16', '2023-10-18', 'PROD112', 'Wilson Tennis Racket', 'Sports', 2, 165.0, 2, 'Cash on Delivery', 'completed'),
    ('ORD2149', 'CUST1012', 'Marcus', 'Patel', 'Brazil', '2024-06-24', '2025-03-09', 'PROD112', 'Wilson Tennis Racket', 'Sports', 2, 165.0, 5, 'PayPal', 'completed'),
    ('ORD2150', 'CUST1042', 'Elena', 'Martin', 'Brazil', '2022-08-25', '2023-10-06', 'PROD100', 'iPhone 14', 'Electronics', 4, 899.1, 4, 'Debit Card', 'shipped'),
    ('ORD2151', 'CUST1025', 'Ethan', 'Patel', 'Canada', '2023-07-12', '2025-11-09', 'PROD107', 'Dyson Vacuum', 'Home & Kitchen', 1, 449.1, 1, 'Credit Card', 'completed'),
    ('ORD2152', 'CUST1006', 'Lucas', 'Gupta', 'China', '2024-03-26', '2025-02-16', 'PROD105', 'Adidas Running Shoes', 'Apparel', 2, 118.75, 5, 'PayPal', 'completed'),
    ('ORD2153', 'CUST1001', 'Ravi', 'Taylor', 'Germany', '2022-04-28', '2023-12-15', 'PROD112', 'Wilson Tennis Racket', 'Sports', 2, 156.75, 3, 'Debit Card', 'completed'),
    ('ORD2154', 'CUST1032', 'Maya', 'Clark', 'France', '2023-05-17', '2025-04-22', 'PROD110', 'LEGO Star Wars Set', 'Toys', 1, 85.49, 5, 'Debit Card', 'pending'),
    ('ORD2155', 'CUST1017', 'Maya', 'Sato', 'Brazil', '2024-06-07', '2024-11-15', 'PROD112', 'Wilson Tennis Racket', 'Sports', 3, 165.0, NULL, 'PayPal', 'completed'),
    ('ORD2156', 'CUST1042', 'Elena', 'Martin', 'Brazil', '2022-08-25', '2023-08-26', 'PROD107', 'Dyson Vacuum', 'Home & Kitchen', 1, 474.05, 5, 'Cash on Delivery', 'pending'),
    ('ORD2157', 'CUST1025', 'Ethan', 'Patel', 'Canada', '2023-07-12', '2023-07-23', 'PROD110', 'LEGO Star Wars Set', 'Toys', 3, 89.99, 4, 'Debit Card', 'completed'),
    ('ORD2158', 'CUST1024', 'Neha', 'Martin', 'Japan', '2022-03-20', '2023-12-21', 'PROD113', 'Yoga Mat Pro', 'Sports', 1, 37.8, 3, 'PayPal', 'completed'),
    ('ORD2159', 'CUST1047', 'Lucas', 'Taylor', 'Australia', '2022-06-06', '2023-02-21', 'PROD111', 'Atomic Habits', 'Books', 1, 18.5, 1, 'Credit Card', 'completed'),
    ('ORD2160', 'CUST1050', 'Claire', 'Silva', 'Canada', '2023-02-10', '2024-01-03', 'PROD112', 'Wilson Tennis Racket', 'Sports', 1, 148.5, 2, 'Cash on Delivery', 'shipped'),
    ('ORD2161', 'CUST1045', 'Ethan', 'Brown', 'Japan', '2024-04-11', '2025-09-22', 'PROD101', 'Samsung Galaxy S23', 'Electronics', 2, 809.1, 1, 'PayPal', 'completed'),
    ('ORD2162', 'CUST1036', 'Zoe', 'Lee', 'UK', '2022-09-30', '2023-10-03', 'PROD113', 'Yoga Mat Pro', 'Sports', 1, 39.9, 1, 'Debit Card', 'pending'),
    ('ORD2163', 'CUST1054', 'Priya', 'Robinson', 'USA', '2022-05-20', '2023-04-27', 'PROD101', 'Samsung Galaxy S23', 'Electronics', 1, 899.0, 4, 'Credit Card', 'completed'),
    ('ORD2164', 'CUST1045', 'Ethan', 'Brown', 'Japan', '2024-04-11', '2025-04-14', 'PROD102', 'Sony Headphones', 'Electronics', 3, 236.55, 4, 'Credit Card', 'shipped'),
    ('ORD2165', 'CUST1020', 'Maya', 'Silva', 'Japan', '2024-07-31', '2025-02-25', 'PROD107', 'Dyson Vacuum', 'Home & Kitchen', 1, 449.1, 5, 'Cash on Delivery', 'pending'),
    ('ORD2166', 'CUST1053', 'Neha', 'Lee', 'Japan', '2024-05-08', '2025-02-09', 'PROD101', 'Samsung Galaxy S23', 'Electronics', 1, 899.0, 4, 'Debit Card', 'completed'),
    ('ORD2167', 'CUST1016', 'Chloe', 'Kim', 'India', '2023-06-02', '2023-07-01', 'PROD108', 'Fitbit Versa 3', 'Electronics', 2, 217.55, 3, 'Cash on Delivery', 'completed'),
    ('ORD2168', 'CUST1015', 'Priya', 'Sato', 'Japan', '2022-02-05', '2023-04-10', 'PROD100', 'iPhone 14', 'Electronics', 3, 999.0, 3, 'Cash on Delivery', 'pending'),
    ('ORD2169', 'CUST1031', 'Chloe', 'Patel', 'UK', '2023-04-22', '2024-07-13', 'PROD103', 'Levi''s Jeans', 'Apparel', 1, 62.55, 2, 'Credit Card', 'shipped'),
    ('ORD2170', 'CUST1053', 'Neha', 'Lee', 'Japan', '2024-05-08', '2025-10-15', 'PROD105', 'Adidas Running Shoes', 'Apparel', 3, 118.75, 3, 'PayPal', 'completed'),
    ('ORD2171', 'CUST1032', 'Maya', 'Clark', 'France', '2023-05-17', '2025-03-21', 'PROD103', 'Levi''s Jeans', 'Apparel', 1, 69.5, 1, 'Cash on Delivery', 'completed'),
    ('ORD2172', 'CUST1030', 'Elena', 'Sharma', 'India', '2022-09-24', '2024-04-29', 'PROD103', 'Levi''s Jeans', 'Apparel', 1, 66.02, 4, 'Cash on Delivery', 'completed'),
    ('ORD2173', 'CUST1031', 'Chloe', 'Patel', 'UK', '2023-04-22', '2024-01-16', 'PROD108', 'Fitbit Versa 3', 'Electronics', 1, 229.0, 5, 'PayPal', 'pending'),
    ('ORD2174', 'CUST1049', 'Kenji', 'Martin', 'France', '2023-09-16', '2025-07-22', 'PROD106', 'Kindle Paperwhite', 'Books', 1, 139.0, 3, 'Debit Card', 'completed'),
    ('ORD2175', 'CUST1047', 'Lucas', 'Taylor', 'Australia', '2022-06-06', '2023-02-23', 'PROD112', 'Wilson Tennis Racket', 'Sports', 1, 165.0, 4, 'PayPal', 'completed'),
    ('ORD2176', 'CUST1050', 'Claire', 'Silva', 'Canada', '2023-02-10', '2023-10-07', 'PROD102', 'Sony Headphones', 'Electronics', 1, 236.55, 3, 'Cash on Delivery', 'completed'),
    ('ORD2177', 'CUST1010', 'Hana', 'Edwards', 'Germany', '2023-02-08', '2024-01-27', 'PROD105', 'Adidas Running Shoes', 'Apparel', 2, 125.0, 4, 'Debit Card', 'completed'),
    ('ORD2178', 'CUST1054', 'Priya', 'Robinson', 'USA', '2022-05-20', '2023-07-03', 'PROD103', 'Levi''s Jeans', 'Apparel', 1, 62.55, 3, 'PayPal', 'completed'),
    ('ORD2179', 'CUST1020', 'Maya', 'Silva', 'Japan', '2024-07-31', '2025-06-17', 'PROD105', 'Adidas Running Shoes', 'Apparel', 2, 125.0, 5, 'PayPal', 'completed'),
    ('ORD2180', 'CUST1033', 'Neha', 'Lewis', NULL, '2024-12-08', '2025-11-30', 'PROD113', 'Yoga Mat Pro', 'Sports', 2, 42.0, 3, 'PayPal', 'completed');

-- ============================================================================
-- 3. ANALYTICAL QUERIES
-- ============================================================================

-- Q01: Row count check across all tables
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'orders', COUNT(*) FROM orders;

-- Q02: SELECT, WHERE, ORDER BY — Top 10 highest-value completed orders
SELECT
    order_id,
    customer_id,
    product_name,
    COALESCE(country, 'Unknown') AS country,
    order_date,
    quantity,
    ROUND(quantity * unit_price, 2) AS total_value
FROM orders
WHERE status = 'completed'
  AND unit_price IS NOT NULL
ORDER BY total_value DESC
LIMIT 10;

-- Q03: GROUP BY, HAVING, SUM, AVG — Category quantity, revenue & avg rating
SELECT
    category,
    COUNT(order_id) AS total_orders,
    SUM(quantity) AS total_qty_sold,
    ROUND(SUM(quantity * COALESCE(unit_price, 0)), 2) AS total_revenue,
    ROUND(AVG(rating), 2) AS avg_rating
FROM orders
GROUP BY category
HAVING COUNT(order_id) >= 10
ORDER BY total_revenue DESC;

-- Q04: Orders placed each year (2022–2025) & unique customers
SELECT
    strftime('%Y', order_date) AS year,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS unique_customers,
    ROUND(SUM(quantity * COALESCE(unit_price, 0)), 2) AS annual_revenue
FROM orders
GROUP BY year
ORDER BY year;

-- Q05: INNER JOIN — Top 5 products by total revenue
SELECT
    p.product_id,
    p.product_name,
    p.category,
    SUM(o.quantity) AS units_sold,
    ROUND(SUM(o.quantity * COALESCE(o.unit_price, p.price)), 2) AS total_revenue
FROM orders o
INNER JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY total_revenue DESC
LIMIT 5;

-- Q06: LEFT JOIN — Customers who have never placed an order
SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    COALESCE(c.country, 'Unknown') AS country,
    c.signup_date,
    COUNT(o.order_id) AS order_count
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.country, c.signup_date
HAVING COUNT(o.order_id) = 0
ORDER BY c.customer_id;

-- Q07: RIGHT JOIN (native SQLite 3.39+) — Unsold products in catalog
SELECT
    p.product_id,
    p.product_name,
    p.category,
    ROUND(p.price, 2) AS list_price,
    COUNT(o.order_id) AS times_ordered
FROM orders o
RIGHT JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category, p.price
HAVING COUNT(o.order_id) = 0
ORDER BY p.product_id;

-- Q08a: Subqueries — Overall AOV + Repeat vs One-Time Customer %
SELECT
    ROUND((SELECT SUM(quantity * COALESCE(unit_price, 0)) * 1.0 / COUNT(DISTINCT order_id) FROM orders), 2) AS overall_aov,
    ROUND(100.0 * SUM(CASE WHEN total_orders = 1 THEN 1 ELSE 0 END) / COUNT(*), 2) AS pct_one_time,
    ROUND(100.0 * SUM(CASE WHEN total_orders > 1 THEN 1 ELSE 0 END) / COUNT(*), 2) AS pct_repeat
FROM (
    SELECT customer_id, COUNT(DISTINCT order_id) AS total_orders
    FROM orders
    GROUP BY customer_id
);

-- Q08b: Derived-table subquery — Avg Customer Lifetime Value (CLV / ARPU) by Country
SELECT
    COALESCE(country, 'Unknown') AS country,
    COUNT(customer_id) AS unique_customers,
    ROUND(AVG(total_spent), 2) AS avg_clv_arpu,
    ROUND(SUM(total_spent), 2) AS country_revenue
FROM (
    SELECT o.customer_id, o.country, SUM(o.quantity * COALESCE(o.unit_price, p.price)) AS total_spent
    FROM orders o
    INNER JOIN products p ON o.product_id = p.product_id
    GROUP BY o.customer_id, o.country
)
GROUP BY COALESCE(country, 'Unknown')
ORDER BY avg_clv_arpu DESC;

-- Q09: Window Function — Rank products by revenue within each category
SELECT
    p.product_id,
    p.product_name,
    p.category,
    ROUND(SUM(o.quantity * COALESCE(o.unit_price, p.price)), 2) AS total_revenue,
    RANK() OVER (PARTITION BY p.category ORDER BY SUM(o.quantity * COALESCE(o.unit_price, p.price)) DESC) AS revenue_rank
FROM orders o
INNER JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.category
ORDER BY p.category, revenue_rank;

-- Q10: NULL Handling & 2022 -> 2023 Customer Churn Rate (LEFT JOIN)
WITH customers_2022 AS (
    SELECT DISTINCT customer_id FROM orders WHERE strftime('%Y', signup_date) = '2022'
),
customers_ordered_2023 AS (
    SELECT DISTINCT customer_id FROM orders WHERE strftime('%Y', order_date) = '2023'
)
SELECT
    COUNT(c.customer_id) AS cohort_2022_customers,
    COUNT(co.customer_id) AS retained_in_2023,
    COUNT(c.customer_id) - COUNT(co.customer_id) AS churned_customers,
    ROUND(100.0 * (COUNT(c.customer_id) - COUNT(co.customer_id)) / COUNT(c.customer_id), 2) AS churn_rate_pct
FROM customers_2022 c
LEFT JOIN customers_ordered_2023 co ON c.customer_id = co.customer_id;

-- Q11: CREATE VIEW — Reusable analytics view + Repeat loyal customers
CREATE VIEW v_ecommerce_analytics AS
SELECT
    o.order_id,
    o.order_date,
    strftime('%Y', o.order_date) AS order_year,
    o.customer_id,
    o.first_name || ' ' || o.last_name AS customer_name,
    COALESCE(o.country, 'Unknown') AS country,
    o.product_id,
    o.product_name,
    o.category,
    o.quantity,
    COALESCE(o.unit_price, p.price) AS effective_price,
    ROUND(o.quantity * COALESCE(o.unit_price, p.price), 2) AS line_total,
    o.rating,
    o.payment_method,
    o.status
FROM orders o
INNER JOIN products p ON o.product_id = p.product_id;

-- Query the view: Payment method summary
SELECT
    payment_method,
    COUNT(*) AS order_count,
    ROUND(SUM(line_total), 2) AS total_revenue,
    ROUND(AVG(line_total), 2) AS avg_order_value,
    ROUND(AVG(rating), 2) AS avg_rating
FROM v_ecommerce_analytics
GROUP BY payment_method
ORDER BY total_revenue DESC;

-- Q12: Indexes & EXPLAIN QUERY PLAN (BEFORE vs AFTER)
EXPLAIN QUERY PLAN
SELECT order_id, customer_id, order_date, quantity, unit_price
FROM orders
WHERE country = 'USA'
  AND order_date BETWEEN '2023-01-01' AND '2025-12-31'
ORDER BY order_date;

CREATE INDEX idx_orders_country_date ON orders(country, order_date);
CREATE INDEX idx_orders_customer     ON orders(customer_id);
CREATE INDEX idx_orders_product      ON orders(product_id);

EXPLAIN QUERY PLAN
SELECT order_id, customer_id, order_date, quantity, unit_price
FROM orders
WHERE country = 'USA'
  AND order_date BETWEEN '2023-01-01' AND '2025-12-31'
ORDER BY order_date;
