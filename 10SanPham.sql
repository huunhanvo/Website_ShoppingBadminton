USE ShoppingBadminton;
GO

-- Thêm dữ liệu mẫu vào bảng products
INSERT INTO products (category_id, brand_id, name, description, price, sale_price, status, is_bestseller)
VALUES
-- Vợt cầu lông (category_id = 1)
(1, 1, N'Vợt Yonex Nanoflare 800', N'Vợt đánh đôi tốc độ cao', 3200000, 2990000, 'new', 1),
(1, 2, N'Vợt Victor Thruster F', N'Công nghệ vật liệu cao cấp', 2800000, NULL, 'new', 0),

-- Giày cầu lông (category_id = 2)
(2, 3, N'Giày Li-Ning AYZT017', N'Đế bền chống trượt', 1500000, 1350000, 'new', 1),
(2, 1, N'Giày Yonex Power Cushion', N'Đệm êm chấn thương', 1800000, NULL, 'new', 0),

-- Balo cầu lông (category_id = 3)
(3, 2, N'Balo Victor BR365', N'Balo 6 vợt chống nước', 650000, 590000, 'new', 1),
(3, 3, N'Túi đựng Li-Ning GZ212', N'Thiết kế đa ngăn tiện dụng', 550000, NULL, 'new', 0),

-- Phụ kiện (category_id = 4)
(4, 1, N'Băng đô Yonex DR125', N'Chất liệu thấm hút tốt', 85000, 75000, 'new', 1),
(4, 2, N'Vợt Victor GR233', N'Dây cước cao cấp 0.65mm', 120000, NULL, 'new', 0),

-- Quần cầu lông (category_id = 5)
(5, 3, N'Quần Li-Ning LN982', N'Thoáng khí co giãn 4 chiều', 350000, 315000, 'new', 1),

-- Áo cầu lông (category_id = 6)
(6, 1, N'Áo Yonex 2190WB', N'Thấm hút mồ hôi nhanh', 250000, 225000, 'new', 1);
GO

-- Thêm hình ảnh sản phẩm
INSERT INTO product_images (product_id, image_url, is_thumbnail)
VALUES
(1, 'vot_yonex_nanoflare.jpg', 1),
(2, 'vot_victor_thruster.jpg', 1),
(3, 'giay_lining_ayzt.jpg', 1),
(4, 'giay_yonex_power.jpg', 1),
(5, 'balo_victor_br365.jpg', 1),
(6, 'tui_lining_gz212.jpg', 1),
(7, 'bangdo_yonex.jpg', 1),
(8, 'vot_victor_gr233.jpg', 1),
(9, 'quan_lining_ln982.jpg', 1),
(10, 'ao_yonex_2190wb.jpg', 1);
GO

-- Thêm thông số kỹ thuật
INSERT INTO product_specs (product_id, spec_name, spec_value)
VALUES
-- Thông số vợt
(1, N'Trọng lượng', '85g'),
(1, N'Chất liệu', 'Graphite + HM Carbon'),
(2, N'Lực căng tối đa', '30 lbs'),

-- Thông số giày
(3, N'Trọng lượng', '320g/cặp'),
(3, N'Mặt đế', 'Cao su tổng hợp'),
(4, N'Công nghệ', 'Power Cushion+'),

-- Thông số balo
(5, N'Chất liệu', 'Polyester chống nước'),
(5, N'Số ngăn', '2 ngăn chính + 3 phụ'),

-- Thông số phụ kiện
(7, N'Chất liệu', 'Polyester + Spandex'),
(8, N'Độ dày', '0.65mm'),

-- Thông số quần
(9, N'Co giãn', '4 chiều'),
(9, N'Chống UV', 'UPF 50+'),

-- Thông số áo
(10, N'Chất liệu', 'Polyester Quick Dry');
GO

-- Thêm biến thể sản phẩm
INSERT INTO product_variants (product_id, color_id, size_id, stock, sku)
VALUES
-- Vợt (không size)
(1, 1, NULL, 15, 'VOT-YONEX-NF800-RED'),
(1, 3, NULL, 10, 'VOT-YONEX-NF800-BLACK'),

-- Giày
(3, 3, 3, 8, 'GIAY-LINING-AYZT-BLACK-40'),
(3, 3, 4, 5, 'GIAY-LINING-AYZT-BLACK-41'),

-- Balo (free size)
(5, 4, 9, 20, 'BALO-VICTOR-BR365-WHITE'),

-- Băng đô (free size)
(7, 1, 9, 30, 'BANGDO-YONEX-RED'),
(7, 3, 9, 25, 'BANGDO-YONEX-BLACK'),

-- Quần
(9, 2, 6, 12, 'QUAN-LINING-NAVY-L'),

-- Áo
(10, 4, 5, 18, 'AO-YONEX-WHITE-M');
GO