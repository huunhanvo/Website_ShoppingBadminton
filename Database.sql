-- Tạo database
CREATE DATABASE ShoppingBadminton;
GO

USE ShoppingBadminton;
GO

-- Bảng users
CREATE TABLE users (
    user_id INT PRIMARY KEY IDENTITY(1,1),
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    full_name NVARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    avatar VARCHAR(255),
    created_at DATETIME DEFAULT GETDATE(),
    is_active BIT DEFAULT 1
);
GO

-- Bảng categories
CREATE TABLE categories (
    category_id INT PRIMARY KEY IDENTITY(1,1),
    parent_id INT FOREIGN KEY REFERENCES categories(category_id),
    name NVARCHAR(100) NOT NULL,
    slug VARCHAR(100) UNIQUE NOT NULL
);
GO

-- Bảng brands
CREATE TABLE brands (
    brand_id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(100) UNIQUE NOT NULL,
    logo VARCHAR(255),
    description TEXT
);
GO

-- Bảng products
CREATE TABLE products (
    product_id INT PRIMARY KEY IDENTITY(1,1),
    category_id INT FOREIGN KEY REFERENCES categories(category_id) NOT NULL,
    brand_id INT FOREIGN KEY REFERENCES brands(brand_id) NOT NULL,
    name NVARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(12,2) NOT NULL,
    sale_price DECIMAL(12,2),
    status VARCHAR(20) CHECK (status IN ('new', 'used', 'refurbished')) NOT NULL,
    is_bestseller BIT DEFAULT 0,
    created_at DATETIME DEFAULT GETDATE()
);
GO

-- Bảng colors
CREATE TABLE colors (
    color_id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(50) NOT NULL,
    hex_code VARCHAR(7)
);
GO

-- Bảng sizes
CREATE TABLE sizes (
    size_id INT PRIMARY KEY IDENTITY(1,1),
    type VARCHAR(20) CHECK (type IN ('apparel', 'shoe', 'grip', 'accessory')) NOT NULL,
    value VARCHAR(20) NOT NULL
);
GO

-- Bảng product_variants
CREATE TABLE product_variants (
    variant_id INT PRIMARY KEY IDENTITY(1,1),
    product_id INT FOREIGN KEY REFERENCES products(product_id) NOT NULL,
    color_id INT FOREIGN KEY REFERENCES colors(color_id),
    size_id INT FOREIGN KEY REFERENCES sizes(size_id),
    stock INT NOT NULL,
    sku VARCHAR(50) UNIQUE NOT NULL
);
GO

-- Bảng product_images
CREATE TABLE product_images (
    image_id INT PRIMARY KEY IDENTITY(1,1),
    product_id INT FOREIGN KEY REFERENCES products(product_id) NOT NULL,
    image_url VARCHAR(255) NOT NULL,
    is_thumbnail BIT DEFAULT 0
);
GO

-- Unique constraint cho ảnh đại diện
CREATE UNIQUE INDEX idx_thumbnail 
ON product_images(product_id, is_thumbnail) 
WHERE is_thumbnail = 1;
GO

-- Bảng product_specs
CREATE TABLE product_specs (
    spec_id INT PRIMARY KEY IDENTITY(1,1),
    product_id INT FOREIGN KEY REFERENCES products(product_id) NOT NULL,
    spec_name NVARCHAR(100) NOT NULL,
    spec_value NVARCHAR(255) NOT NULL
);
GO

-- Bảng reviews
CREATE TABLE reviews (
    review_id INT PRIMARY KEY IDENTITY(1,1),
    product_id INT FOREIGN KEY REFERENCES products(product_id) NOT NULL,
    user_id INT FOREIGN KEY REFERENCES users(user_id) NOT NULL,
    rating TINYINT CHECK (rating BETWEEN 1 AND 5) NOT NULL,
    comment TEXT,
    created_at DATETIME DEFAULT GETDATE()
);
GO

-- Bảng user_addresses
CREATE TABLE user_addresses (
    address_id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT FOREIGN KEY REFERENCES users(user_id) NOT NULL,
    full_name NVARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    address NVARCHAR(255) NOT NULL,
    city NVARCHAR(50) NOT NULL,
    district NVARCHAR(50) NOT NULL,
    is_default BIT DEFAULT 0
);
GO

-- Bảng wishlists
CREATE TABLE wishlists (
    wishlist_id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT FOREIGN KEY REFERENCES users(user_id) NOT NULL,
    product_id INT FOREIGN KEY REFERENCES products(product_id) NOT NULL,
    added_at DATETIME DEFAULT GETDATE()
);
GO

-- Bảng orders
CREATE TABLE orders (
    order_id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT FOREIGN KEY REFERENCES users(user_id) NOT NULL,
    total DECIMAL(12,2) NOT NULL,
    payment_method VARCHAR(20) CHECK (payment_method IN ('COD', 'VNPay')) NOT NULL,
    status VARCHAR(20) CHECK (status IN ('pending', 'completed', 'cancelled')) NOT NULL,
    created_at DATETIME DEFAULT GETDATE()
);
GO

-- Bảng order_items
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY IDENTITY(1,1),
    order_id INT FOREIGN KEY REFERENCES orders(order_id) NOT NULL,
    product_id INT FOREIGN KEY REFERENCES products(product_id) NOT NULL,
    variant_id INT FOREIGN KEY REFERENCES product_variants(variant_id),
    quantity INT NOT NULL,
    price DECIMAL(12,2) NOT NULL,
    total DECIMAL(12,2) NOT NULL
);
GO

-- Bảng coupons
CREATE TABLE coupons (
    coupon_id INT PRIMARY KEY IDENTITY(1,1),
    code VARCHAR(50) UNIQUE NOT NULL,
    discount_type VARCHAR(10) CHECK (discount_type IN ('percent', 'fixed')) NOT NULL,
    discount_value DECIMAL(12,2) NOT NULL,
    max_usage INT,
    start_date DATETIME NOT NULL,
    end_date DATETIME NOT NULL,
    is_active BIT DEFAULT 1
);
GO

-- Bảng coupon_usage
CREATE TABLE coupon_usage (
    usage_id INT PRIMARY KEY IDENTITY(1,1),
    coupon_id INT FOREIGN KEY REFERENCES coupons(coupon_id) NOT NULL,
    user_id INT FOREIGN KEY REFERENCES users(user_id) NOT NULL,
    order_id INT FOREIGN KEY REFERENCES orders(order_id) NOT NULL,
    used_at DATETIME DEFAULT GETDATE()
);
GO

-- Bảng cart_items
CREATE TABLE cart_items (
    cart_item_id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT FOREIGN KEY REFERENCES users(user_id) NOT NULL,
    variant_id INT FOREIGN KEY REFERENCES product_variants(variant_id) NOT NULL,
    quantity INT NOT NULL
);
GO

-- Bảng news
CREATE TABLE news (
    news_id INT PRIMARY KEY IDENTITY(1,1),
    type VARCHAR(20) CHECK (type IN ('trận đấu', 'kiến thức', 'VĐV')) NOT NULL,
    title NVARCHAR(255) NOT NULL,
    thumbnail VARCHAR(255),
    content TEXT NOT NULL,
    created_at DATETIME DEFAULT GETDATE()
);
GO

-- Bảng contacts
CREATE TABLE contacts (
    contact_id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    message TEXT NOT NULL,
    created_at DATETIME DEFAULT GETDATE()
);
GO

-- Bảng statistic
CREATE TABLE statistic (
    stat_id INT PRIMARY KEY IDENTITY(1,1),
    date DATE UNIQUE NOT NULL,
    daily_sales DECIMAL(12,2) DEFAULT 0,
    total_orders INT DEFAULT 0,
    product_views INT DEFAULT 0,
    new_users INT DEFAULT 0
);
GO