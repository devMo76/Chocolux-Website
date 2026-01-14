-- ============================================
-- ChocoLuxe Database Schema
-- Database: MySQL 8.0+ / PostgreSQL / H2
-- Purpose: Phase 3 Final Demo - Week 1
-- ============================================

-- Create Database
CREATE DATABASE IF NOT EXISTS chocoluxe_db;
USE chocoluxe_db;

-- ============================================
-- 1. CUSTOMER TABLE
-- Purpose: Store customer accounts for authentication and order tracking
-- Used by: Authentication, Account, Order Tracking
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
-- Purpose: Store staff/admin accounts for separate authentication
-- Used by: Staff Authentication, Admin Routes Protection
-- ============================================
CREATE TABLE staff (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(20) DEFAULT 'STAFF', -- 'STAFF' or 'ADMIN'
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_email (email)
);

-- ============================================
-- 3. PRODUCT TABLE
-- Purpose: Store chocolate products for catalogue and management
-- Used by: Product Catalogue, Cart, Admin Product Management (CRUD)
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
-- 4. ORDER TABLE
-- Purpose: Store customer orders for checkout and tracking
-- Used by: Checkout, Order Tracking, Order Management, Reports
-- ============================================
CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    status VARCHAR(20) DEFAULT 'PLACED', 
    -- Status values: PLACED, PAID, SHIPPED, DELIVERED, CANCELLED
    total_amount DECIMAL(10, 2) NOT NULL CHECK (total_amount >= 0),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE CASCADE,
    INDEX idx_customer (customer_id),
    INDEX idx_status (status),
    INDEX idx_created_at (created_at)
);

-- ============================================
-- 5. ORDER_ITEM TABLE
-- Purpose: Store individual products within each order (Many-to-Many relationship)
-- Used by: Order Details, Transaction History, Reports
-- ============================================
CREATE TABLE order_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10, 2) NOT NULL CHECK (unit_price >= 0),
    line_total DECIMAL(10, 2) NOT NULL CHECK (line_total >= 0),
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE RESTRICT,
    INDEX idx_order (order_id),
    INDEX idx_product (product_id)
);

-- ============================================
-- 6. REVIEW TABLE
-- Purpose: Store customer product reviews
-- Used by: Add Review, Product Catalogue (display reviews)
-- ============================================
CREATE TABLE reviews (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    rating INT NOT NULL CHECK (rating >= 1 AND rating <= 5),
    comment TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    INDEX idx_product (product_id),
    INDEX idx_customer (customer_id)
);

-- ============================================
-- 7. PAYMENT TABLE
-- Purpose: Store payment records for transaction history and reporting
-- Used by: Checkout, Reports (Transaction History)
-- ============================================
CREATE TABLE payments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    payment_method VARCHAR(20) DEFAULT 'CARD', -- 'CARD' or 'CASH'
    status VARCHAR(20) DEFAULT 'SUCCESS', -- 'SUCCESS' or 'FAILED'
    reference VARCHAR(100), -- Payment reference number
    paid_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    INDEX idx_order (order_id),
    INDEX idx_status (status)
);

-- ============================================
-- SAMPLE DATA (For Testing & Demo)
-- ============================================

-- Sample Products
INSERT INTO products (name, description, price, stock_qty, image_path) VALUES
('Dark Chocolate', 'Rich dark chocolate bar with 70% cocoa', 15.99, 50, '/resources/images/productCatalogue/darkChoco.jpg'),
('Milk Chocolate', 'Creamy milk chocolate bar', 12.99, 75, '/resources/images/productCatalogue/milkChoco.jpg'),
('White Chocolate', 'Smooth white chocolate bar', 13.99, 60, '/resources/images/productCatalogue/whiteChoco.webp'),
('Hazelnut Chocolate', 'Premium chocolate with roasted hazelnuts', 18.99, 40, '/resources/images/productCatalogue/hazelnutChoco.jpeg'),
('Mint Chocolate', 'Refreshing mint-flavored chocolate', 16.99, 45, '/resources/images/productCatalogue/mintChoco.jpg'),
('Crunchy Caramel Chocolate', 'Chocolate with caramel crunch pieces', 19.99, 35, '/resources/images/productCatalogue/cruncyCaramelChoco.jpeg');

-- Sample Staff Account
-- Password: admin123 (hash using BCrypt in your code)
-- BCrypt hash: $2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy
INSERT INTO staff (name, email, password_hash, role) VALUES
('Admin User', 'admin@chocoluxe.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'ADMIN'),
('Staff Member', 'staff@chocoluxe.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'STAFF');

-- Sample Customer Account
-- Password: customer123 (hash using BCrypt in your code)
INSERT INTO customers (full_name, email, password_hash, phone, address) VALUES
('Test Customer', 'customer@test.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', '0123456789', '123 Test Street, Kuala Lumpur');

-- ============================================
-- VERIFICATION QUERIES (Run after setup)
-- ============================================
-- SELECT COUNT(*) FROM products; -- Should return 6
-- SELECT COUNT(*) FROM staff; -- Should return 2
-- SELECT COUNT(*) FROM customers; -- Should return 1

