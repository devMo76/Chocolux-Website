-- ============================================
-- ChocoLuxe Database Schema (UPDATED)
-- Database: MySQL 8.0+
-- Purpose: Phase 3 Final Demo - Week 1
-- Design Rule: Only SUCCESSFUL orders are stored
-- ============================================

CREATE DATABASE IF NOT EXISTS chocoluxe_db;
USE chocoluxe_db;

-- ============================================
-- 1. CUSTOMER TABLE
-- ============================================
CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_email (email)
);

-- ============================================
-- 2. STAFF TABLE
-- ============================================
CREATE TABLE staff (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(20) DEFAULT 'STAFF', -- STAFF / ADMIN
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_email (email)
);

-- ============================================
-- 3. PRODUCT TABLE
-- ============================================
CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2) NOT NULL CHECK (price >= 0),
    stock_qty INT DEFAULT 0 CHECK (stock_qty >= 0),
    image_path VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_active (is_active)
);

-- ============================================
-- 4. ORDER TABLE (SUCCESSFUL ORDERS ONLY)
-- created_at = payment success time
-- ============================================
CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    status VARCHAR(20) DEFAULT 'PLACED', -- PLACED, PAID, SHIPPED, DELIVERED, CANCELLED
    total_amount DECIMAL(10, 2) NOT NULL CHECK (total_amount >= 0),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id)
        REFERENCES customers(id)
        ON DELETE CASCADE,
    INDEX idx_customer (customer_id),
    INDEX idx_created_at (created_at)
);

-- ============================================
-- 5. ORDER_ITEM TABLE
-- ============================================
CREATE TABLE order_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10, 2) NOT NULL CHECK (unit_price >= 0),
    line_total DECIMAL(10, 2) NOT NULL CHECK (line_total >= 0),
    FOREIGN KEY (order_id)
        REFERENCES orders(id)
        ON DELETE CASCADE,
    FOREIGN KEY (product_id)
        REFERENCES products(id)
        ON DELETE RESTRICT,
    INDEX idx_order (order_id),
    INDEX idx_product (product_id)
);

-- ============================================
-- 6. PAYMENT TABLE
-- ============================================
CREATE TABLE payments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    payment_method VARCHAR(20) NOT NULL, -- CARD, CASH
    status VARCHAR(20) DEFAULT 'SUCCESS', -- SUCCESS, FAILED, PENDING
    reference VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id)
        REFERENCES orders(id)
        ON DELETE CASCADE,
    INDEX idx_order (order_id)
);

-- ============================================
-- 7. REVIEW TABLE
-- ============================================
CREATE TABLE reviews (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    rating INT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id)
        REFERENCES customers(id)
        ON DELETE CASCADE,
    FOREIGN KEY (product_id)
        REFERENCES products(id)
        ON DELETE CASCADE,
    INDEX idx_product (product_id),
    INDEX idx_customer (customer_id)
);

-- ============================================
-- SAMPLE DATA (UNCHANGED)
-- ============================================

INSERT INTO products (name, description, price, stock_qty, image_path) VALUES
('Dark Chocolate', 'Rich dark chocolate bar with 70% cocoa', 15.99, 50, '/resources/images/productCatalogue/darkChoco.jpg'),
('Milk Chocolate', 'Creamy milk chocolate bar', 12.99, 75, '/resources/images/productCatalogue/milkChoco.jpg'),
('White Chocolate', 'Smooth white chocolate bar', 13.99, 60, '/resources/images/productCatalogue/whiteChoco.webp'),
('Hazelnut Chocolate', 'Premium chocolate with roasted hazelnuts', 18.99, 40, '/resources/images/productCatalogue/hazelnutChoco.jpeg'),
('Mint Chocolate', 'Refreshing mint-flavored chocolate', 16.99, 45, '/resources/images/productCatalogue/mintChoco.jpg'),
('Crunchy Caramel Chocolate', 'Chocolate with caramel crunch pieces', 19.99, 35, '/resources/images/productCatalogue/cruncyCaramelChoco.jpeg');

INSERT INTO staff (name, email, password_hash, role) VALUES
('Admin User', 'admin@chocoluxe.com',
 '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'ADMIN'),
('Staff Member', 'staff@chocoluxe.com',
 '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'STAFF');

INSERT INTO customers (full_name, email, password_hash, phone, address) VALUES
('Test Customer', 'customer@test.com',
 '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy',
 '0123456789', '123 Test Street, Kuala Lumpur');

-- ============================================
-- VERIFICATION
-- ============================================
-- SELECT COUNT(*) FROM products;
-- SELECT COUNT(*) FROM staff;
-- SELECT COUNT(*) FROM customers;
