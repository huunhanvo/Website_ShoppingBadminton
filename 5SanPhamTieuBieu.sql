USE ShoppingBadminton;
GO

-- Thêm danh mục
INSERT INTO categories (parent_id, name, type) 
VALUES
(1, 'Vợt cầu lông', 'vot-cau-long'),
(2, 'Cầu lông', 'cau-long'),
(2, 'Giày cầu lông', 'giay-cau-long'),
(6, 'Áo thun', 'ao-thun'),
(3, 'Băng đô', 'bang-do'),
(3, 'Túi đựng vợt', 'tui-dung-vot');
GO

-- Thêm thương hiệu
INSERT INTO brands (name, logo, description) 
VALUES
('Yonex', 'yonex-logo.png', 'Thương hiệu Nhật Bản, số 1 về dụng cụ cầu lông'),
('Victor', 'victor-logo.png', 'Thương hiệu Đài Loan, nổi tiếng về vợt cao cấp'),
('Li-Ning', 'lining-logo.png', 'Thương hiệu Trung Quốc, chuyên giày và quần áo');
GO

-- Thêm màu sắc
INSERT INTO colors (name, hex_code) 
VALUES
('Đỏ', '#FF0000'),
('Xanh Navy', '#000080'), 
('Đen', '#000000'),
('Trắng', '#FFFFFF'),
('Xanh Ngọc', '#00FFFF');
GO

-- Thêm kích thước
INSERT INTO sizes (type, value) 
VALUES
('shoe', '40'),
('shoe', '41'),
('shoe', '42'),
('apparel', 'S'),
('apparel', 'M'),
('apparel', 'L'),
('grip', 'G4'),
('grip', 'G5'),
('accessory', 'Free Size');
GO

-- 1. Vợt Yonex Astrox 99 Pro
INSERT INTO products (category_id, brand_id, name, description, price, sale_price, status, is_bestseller)
VALUES 
(4, 1, N'Vợt Yonex Astrox 99 Pro', N'Vợt đơn mạnh mẽ với công nghệ Rotational Generator System', 4500000, 3990000, 'new', 1);

INSERT INTO product_variants (product_id, color_id, size_id, stock, sku)
VALUES 
(1, 1, NULL, 10, 'VOT-YONEX-99-RED'),
(1, 2, NULL, 5, 'VOT-YONEX-99-NAVY');

INSERT INTO product_images (product_id, image_url, is_thumbnail)
VALUES
(1, 'vot_yonex_99_1.jpg', 1),
(1, 'vot_yonex_99_2.jpg', 0);

INSERT INTO product_specs (product_id, spec_name, spec_value)
VALUES
(1, N'Trọng lượng', '88g'),
(1, N'Lực căng tối đa', '28 lbs'),
(1, N'Chất liệu', 'Graphite + Namd');
GO

-- 2. Giày Li-Ning AYZG037
INSERT INTO products (category_id, brand_id, name, description, price, sale_price, status, is_bestseller)
VALUES 
(6, 3, N'Giày Li-Ning AYZG037', N'Giày chuyên nghiệp công nghệ đệm BOOM', 2200000, NULL, 'new', 0);

INSERT INTO product_variants (product_id, color_id, size_id, stock, sku)
VALUES 
(2, 3, 3, 8, 'GIAY-LINING-AYZG037-40'),
(2, 3, 4, 5, 'GIAY-LINING-AYZG037-41'),
(2, 3, 5, 3, 'GIAY-LINING-AYZG037-42');

INSERT INTO product_images (product_id, image_url, is_thumbnail)
VALUES
(2, 'giay_lining_1.jpg', 1),
(2, 'giay_lining_2.jpg', 0);
GO

-- 3. Balo Victor BAG8200
INSERT INTO products (category_id, brand_id, name, description, price, sale_price, status, is_bestseller)
VALUES 
(9, 2, N'Túi đựng vợt Victor BAG8200', N'Túi 6 vợt chống nước, 2 ngăn phụ', 850000, 750000, 'new', 1);

INSERT INTO product_variants (product_id, color_id, size_id, stock, sku)
VALUES 
(3, 4, 9, 15, 'BALO-VICTOR-BAG8200');

INSERT INTO product_images (product_id, image_url, is_thumbnail)
VALUES
(3, 'balo_victor_1.jpg', 1);
GO

-- 4. Băng đô Yonex
INSERT INTO products (category_id, brand_id, name, description, price, sale_price, status, is_bestseller)
VALUES 
(8, 1, N'Băng đô Yonex DR354', N'Băng đô thấm hút mồ hôi, co giãn tốt', 120000, NULL, 'new', 0);

INSERT INTO product_variants (product_id, color_id, size_id, stock, sku)
VALUES 
(4, 1, 9, 20, 'BANGDO-YONEX-RED'),
(4, 3, 9, 25, 'BANGDO-YONEX-BLACK');

INSERT INTO product_images (product_id, image_url, is_thumbnail)
VALUES
(4, 'bandana_yonex_red.jpg', 1),
(4, 'bandana_yonex_black.jpg', 0);
GO

-- 5. Vợt Victor Thruster K 9900
INSERT INTO products (category_id, brand_id, name, description, price, sale_price, status, is_bestseller)
VALUES 
(4, 2, N'Vợt Victor Thruster K 9900', N'Công nghệ NanoTec, phù hợp đánh đơn', 3800000, 3500000, 'new', 1);

INSERT INTO product_variants (product_id, color_id, size_id, stock, sku)
VALUES 
(5, 5, NULL, 7, 'VOT-VICTOR-TK9900-TQ'),
(5, 2, NULL, 4, 'VOT-VICTOR-TK9900-NAVY');

INSERT INTO product_specs (product_id, spec_name, spec_value)
VALUES
(5, N'Trọng lượng', '87g'),
(5, N'Chất liệu', 'Full Graphite'),
(5, N'Cân bằng', 'Đầu nặng');
GO