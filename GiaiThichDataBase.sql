Dưới đây là giải thích chi tiết về **chức năng của từng bảng và trường** trong cơ sở dữ liệu ShoppingBadminton:

---

### **1. Bảng `users` (Người dùng)**
| Trường          | Chức năng                                                                 |
|------------------|---------------------------------------------------------------------------|
| `user_id`        | ID duy nhất tự tăng, khóa chính của người dùng.                          |
| `email`          | Email đăng nhập (duy nhất), dùng để xác thực tài khoản.                  |
| `password`       | Mật khẩu đã được mã hóa (hash) để bảo mật.                               |
| `full_name`      | Tên đầy đủ của người dùng.                                               |
| `phone`          | Số điện thoại liên hệ.                                                   |
| `avatar`         | Đường dẫn đến ảnh đại diện của người dùng.                               |
| `created_at`     | Thời gian tạo tài khoản (mặc định là thời điểm hiện tại).                |
| `is_active`      | Trạng thái tài khoản (1: kích hoạt, 0: vô hiệu hóa).                    |

**Chức năng chính**: Quản lý thông tin đăng nhập và hồ sơ cá nhân của người dùng.

---

### **2. Bảng `categories` (Danh mục sản phẩm)**
| Trường         | Chức năng                                                                 |
|----------------|---------------------------------------------------------------------------|
| `category_id`  | ID duy nhất tự tăng, khóa chính của danh mục.                            |
| `parent_id`    | ID danh mục cha (tham chiếu chính bảng), tạo danh mục đa cấp.            |
| `name`         | Tên danh mục (Ví dụ: "Vợt cầu lông", "Giày", "Balo").                   |
| `slug`         | URL thân thiện cho danh mục (Ví dụ: `/thiet-bi/vot-cau-long`).           |

**Chức năng chính**: Phân loại sản phẩm theo cấp bậc (ví dụ: Thiết Bị → Vợt → Vợt Yonex).

---

### **3. Bảng `brands` (Thương hiệu)**
| Trường         | Chức năng                                                                 |
|----------------|---------------------------------------------------------------------------|
| `brand_id`     | ID duy nhất tự tăng, khóa chính của thương hiệu.                         |
| `name`         | Tên thương hiệu (Ví dụ: Yonex, Victor).                                  |
| `logo`         | Đường dẫn đến logo thương hiệu.                                          |
| `description`  | Mô tả ngắn về thương hiệu.                                               |

**Chức năng chính**: Quản lý thông tin các thương hiệu sản phẩm.

---

### **4. Bảng `products` (Sản phẩm)**
| Trường          | Chức năng                                                                 |
|-----------------|---------------------------------------------------------------------------|
| `product_id`    | ID duy nhất tự tăng, khóa chính của sản phẩm.                            |
| `category_id`   | ID danh mục sản phẩm (tham chiếu bảng `categories`).                     |
| `brand_id`      | ID thương hiệu (tham chiếu bảng `brands`).                               |
| `name`          | Tên sản phẩm (Ví dụ: "Vợt Yonex Astrox 99 Pro").                        |
| `description`   | Mô tả chi tiết sản phẩm.                                                 |
| `price`         | Giá gốc của sản phẩm.                                                   |
| `sale_price`    | Giá khuyến mãi (nếu có).                                                |
| `status`        | Tình trạng sản phẩm: **new** (mới), **used** (đã qua sử dụng), **refurbished** (tân trang). |
| `is_bestseller` | Đánh dấu sản phẩm bán chạy (1: có, 0: không).                           |
| `created_at`    | Thời gian thêm sản phẩm vào hệ thống.                                   |

**Chức năng chính**: Lưu trữ thông tin chung của sản phẩm, liên kết với danh mục và thương hiệu.

---

### **5. Bảng `colors` (Màu sắc)**
| Trường       | Chức năng                                                                 |
|--------------|---------------------------------------------------------------------------|
| `color_id`   | ID duy nhất tự tăng, khóa chính của màu.                                 |
| `name`       | Tên màu (Ví dụ: "Đỏ", "Xanh Navy").                                      |
| `hex_code`   | Mã màu hex (Ví dụ: `#FF0000`).                                           |

**Chức năng chính**: Chuẩn hóa màu sắc để quản lý biến thể sản phẩm.

---

### **6. Bảng `sizes` (Kích thước)**
| Trường       | Chức năng                                                                 |
|--------------|---------------------------------------------------------------------------|
| `size_id`    | ID duy nhất tự tăng, khóa chính của kích thước.                          |
| `type`       | Loại kích thước: **apparel** (quần áo), **shoe** (giày), **grip** (cán vợt), **accessory** (phụ kiện). |
| `value`      | Giá trị kích thước (Ví dụ: "S", "M", "42", "G5").                        |

**Chức năng chính**: Chuẩn hóa kích thước cho các loại sản phẩm khác nhau.

---

### **7. Bảng `product_variants` (Biến thể sản phẩm)**
| Trường        | Chức năng                                                                 |
|---------------|---------------------------------------------------------------------------|
| `variant_id`  | ID duy nhất tự tăng, khóa chính của biến thể.                            |
| `product_id`  | ID sản phẩm (tham chiếu bảng `products`).                                |
| `color_id`    | ID màu sắc (tham chiếu bảng `colors`).                                   |
| `size_id`     | ID kích thước (tham chiếu bảng `sizes`).                                 |
| `stock`       | Số lượng tồn kho của biến thể.                                           |
| `sku`         | Mã SKU duy nhất (Ví dụ: "VOT-YONEX-99-RED").                            |

**Chức năng chính**: Quản lý các phiên bản khác nhau của sản phẩm (màu sắc, kích thước) và số lượng tồn kho.

---

### **8. Bảng `product_images` (Ảnh sản phẩm)**
| Trường          | Chức năng                                                                 |
|-----------------|---------------------------------------------------------------------------|
| `image_id`      | ID duy nhất tự tăng, khóa chính của ảnh.                                 |
| `product_id`    | ID sản phẩm (tham chiếu bảng `products`).                                |
| `image_url`     | Đường dẫn đến ảnh sản phẩm.                                              |
| `is_thumbnail`  | Xác định ảnh đại diện (1: là thumbnail, 0: không).                       |

**Chức năng chính**: Lưu trữ nhiều ảnh cho một sản phẩm, chỉ một ảnh làm đại diện.

---

### **9. Bảng `product_specs` (Thông số kỹ thuật)**
| Trường        | Chức năng                                                                 |
|---------------|---------------------------------------------------------------------------|
| `spec_id`     | ID duy nhất tự tăng, khóa chính của thông số.                            |
| `product_id`  | ID sản phẩm (tham chiếu bảng `products`).                                |
| `spec_name`   | Tên thông số (Ví dụ: "Trọng lượng", "Chất liệu").                        |
| `spec_value`  | Giá trị thông số (Ví dụ: "85g", "Vải polyester").                        |

**Chức năng chính**: Lưu trữ thông số chi tiết của sản phẩm (phù hợp cho vợt, giày, phụ kiện).

---

### **10. Bảng `reviews` (Đánh giá)**
| Trường        | Chức năng                                                                 |
|---------------|---------------------------------------------------------------------------|
| `review_id`   | ID duy nhất tự tăng, khóa chính của đánh giá.                            |
| `product_id`  | ID sản phẩm (tham chiếu bảng `products`).                                |
| `user_id`     | ID người dùng (tham chiếu bảng `users`).                                 |
| `rating`      | Điểm đánh giá từ 1 đến 5 sao.                                            |
| `comment`     | Nhận xét của người dùng về sản phẩm.                                     |
| `created_at`  | Thời gian đăng đánh giá.                                                 |

**Chức năng chính**: Quản lý phản hồi và đánh giá của khách hàng về sản phẩm.

---

### **11. Bảng `user_addresses` (Địa chỉ người dùng)**
| Trường        | Chức năng                                                                 |
|---------------|---------------------------------------------------------------------------|
| `address_id`  | ID duy nhất tự tăng, khóa chính của địa chỉ.                             |
| `user_id`     | ID người dùng (tham chiếu bảng `users`).                                 |
| `full_name`   | Tên người nhận hàng.                                                     |
| `phone`       | Số điện thoại người nhận.                                                |
| `address`     | Địa chỉ chi tiết (số nhà, đường).                                        |
| `city`        | Thành phố.                                                              |
| `district`    | Quận/Huyện.                                                             |
| `is_default`  | Đánh dấu địa chỉ mặc định (1: mặc định, 0: không).                       |

**Chức năng chính**: Lưu trữ địa chỉ giao hàng của người dùng, hỗ trợ nhiều địa chỉ.

---

### **12. Bảng `wishlists` (Sản phẩm yêu thích)**
| Trường          | Chức năng                                                                 |
|-----------------|---------------------------------------------------------------------------|
| `wishlist_id`   | ID duy nhất tự tăng, khóa chính của wishlist.                            |
| `user_id`       | ID người dùng (tham chiếu bảng `users`).                                 |
| `product_id`    | ID sản phẩm (tham chiếu bảng `products`).                                |
| `added_at`      | Thời gian thêm sản phẩm vào danh sách yêu thích.                         |

**Chức năng chính**: Theo dõi các sản phẩm được người dùng yêu thích.

---

### **13. Bảng `orders` (Đơn hàng)**
| Trường             | Chức năng                                                                 |
|---------------------|---------------------------------------------------------------------------|
| `order_id`          | ID duy nhất tự tăng, khóa chính của đơn hàng.                            |
| `user_id`           | ID người mua (tham chiếu bảng `users`).                                  |
| `total`             | Tổng tiền của đơn hàng.                                                 |
| `payment_method`    | Phương thức thanh toán (**COD** - Tiền mặt, **VNPay** - Chuyển khoản).  |
| `status`            | Trạng thái đơn hàng: **pending** (chờ xử lý), **completed** (hoàn thành), **cancelled** (đã hủy). |
| `created_at`        | Thời gian tạo đơn hàng.                                                 |

**Chức năng chính**: Quản lý thông tin đơn hàng, thanh toán và trạng thái.

---

### **14. Bảng `order_items` (Chi tiết đơn hàng)**
| Trường           | Chức năng                                                                 |
|-------------------|---------------------------------------------------------------------------|
| `order_item_id`   | ID duy nhất tự tăng, khóa chính của chi tiết đơn hàng.                   |
| `order_id`        | ID đơn hàng (tham chiếu bảng `orders`).                                  |
| `product_id`      | ID sản phẩm (tham chiếu bảng `products`).                                |
| `variant_id`      | ID biến thể (tham chiếu bảng `product_variants`).                        |
| `quantity`        | Số lượng sản phẩm được mua.                                              |
| `price`           | Giá sản phẩm tại thời điểm mua.                                          |
| `total`           | Tổng tiền cho sản phẩm này (`price * quantity`).                         |

**Chức năng chính**: Lưu trữ chi tiết từng sản phẩm trong đơn hàng.

---

### **15. Bảng `coupons` (Mã giảm giá)**
| Trường             | Chức năng                                                                 |
|---------------------|---------------------------------------------------------------------------|
| `coupon_id`         | ID duy nhất tự tăng, khóa chính của coupon.                              |
| `code`              | Mã coupon (Ví dụ: "SALE20").                                             |
| `discount_type`     | Loại giảm giá: **percent** (phần trăm), **fixed** (tiền mặt).            |
| `discount_value`    | Giá trị giảm (Ví dụ: 20% hoặc 50,000đ).                                 |
| `max_usage`         | Số lượt sử dụng tối đa.                                                  |
| `start_date`        | Ngày bắt đầu áp dụng coupon.                                             |
| `end_date`          | Ngày hết hạn coupon.                                                     |
| `is_active`         | Trạng thái hoạt động (1: kích hoạt, 0: vô hiệu hóa).                    |

**Chức năng chính**: Quản lý mã giảm giá và điều kiện sử dụng.

---

### **16. Bảng `coupon_usage` (Lượt dùng coupon)**
| Trường         | Chức năng                                                                 |
|-----------------|---------------------------------------------------------------------------|
| `usage_id`      | ID duy nhất tự tăng, khóa chính của lượt dùng.                           |
| `coupon_id`     | ID coupon (tham chiếu bảng `coupons`).                                   |
| `user_id`       | ID người dùng (tham chiếu bảng `users`).                                 |
| `order_id`      | ID đơn hàng (tham chiếu bảng `orders`).                                  |
| `used_at`       | Thời gian sử dụng coupon.                                                |

**Chức năng chính**: Theo dõi lượt sử dụng coupon của người dùng.

---

### **17. Bảng `cart_items` (Giỏ hàng)**
| Trường           | Chức năng                                                                 |
|-------------------|---------------------------------------------------------------------------|
| `cart_item_id`    | ID duy nhất tự tăng, khóa chính của giỏ hàng.                            |
| `user_id`         | ID người dùng (tham chiếu bảng `users`).                                 |
| `variant_id`      | ID biến thể (tham chiếu bảng `product_variants`).                        |
| `quantity`        | Số lượng sản phẩm trong giỏ hàng.                                        |

**Chức năng chính**: Lưu trữ sản phẩm tạm thời trong giỏ hàng trước khi thanh toán.

---

### **18. Bảng `news` (Tin tức)**
| Trường         | Chức năng                                                                 |
|-----------------|---------------------------------------------------------------------------|
| `news_id`       | ID duy nhất tự tăng, khóa chính của tin tức.                             |
| `type`          | Loại tin: **trận đấu**, **kiến thức**, **VĐV**.                          |
| `title`         | Tiêu đề tin tức.                                                         |
| `thumbnail`     | Đường dẫn đến ảnh đại diện của tin.                                      |
| `content`       | Nội dung chi tiết của tin.                                               |
| `created_at`    | Thời gian đăng tin.                                                      |

**Chức năng chính**: Quản lý tin tức, bài viết liên quan đến cầu lông.

---

### **19. Bảng `contacts` (Liên hệ)**
| Trường         | Chức năng                                                                 |
|-----------------|---------------------------------------------------------------------------|
| `contact_id`    | ID duy nhất tự tăng, khóa chính của liên hệ.                             |
| `name`          | Tên người liên hệ.                                                       |
| `email`         | Email người liên hệ.                                                     |
| `phone`         | Số điện thoại liên hệ.                                                   |
| `message`       | Nội dung tin nhắn.                                                       |
| `created_at`    | Thời gian gửi liên hệ.                                                   |

**Chức năng chính**: Lưu trữ thông tin phản hồi, liên hệ từ khách hàng.

---

### **20. Bảng `statistic` (Thống kê)**
| Trường           | Chức năng                                                                 |
|-------------------|---------------------------------------------------------------------------|
| `stat_id`         | ID duy nhất tự tăng, khóa chính của thống kê.                            |
| `date`            | Ngày thống kê.                                                           |
| `daily_sales`     | Tổng doanh thu trong ngày.                                               |
| `total_orders`    | Tổng số đơn hàng trong ngày.                                             |
| `product_views`   | Tổng lượt xem sản phẩm trong ngày.                                       |
| `new_users`       | Số người dùng mới đăng ký trong ngày.                                    |

**Chức năng chính**: Thống kê hiệu suất kinh doanh hàng ngày.

---

### **Tổng kết chức năng hệ thống**:
1. **Quản lý người dùng**: Đăng ký, đăng nhập, địa chỉ giao hàng, sản phẩm yêu thích.
2. **Quản lý sản phẩm**: Đa dạng biến thể (màu/size), thông số kỹ thuật, hình ảnh.
3. **Quản lý đơn hàng**: Thanh toán, trạng thái, áp dụng mã giảm giá.
4. **Phân tích dữ liệu**: Thống kê doanh thu, đơn hàng, lượt xem sản phẩm.
5. **Nội dung**: Tin tức, đánh giá sản phẩm, liên hệ khách hàng.

Hệ thống được thiết kế linh hoạt để hỗ trợ đa dạng sản phẩm cầu lông (vợt, giày, phụ kiện) và mở rộng trong tương lai.