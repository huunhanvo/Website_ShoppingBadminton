<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Customer.Master" AutoEventWireup="true" CodeBehind="ProductDetail.aspx.cs" Inherits="ShoppingBadminton_webform.Pages.Customer.ProductDetail" %>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <link rel="stylesheet" type="text/css" href="../../Assets/Css/Customer/ProductDetail.css" />
    <script src="../../Assets/Js/Customer/ImageChanger.js"></script>
    <script src="../../Assets/Js/Customer/ZoomImage.js"></script>
    <div class="product-container">
        <!-- Main Content -->
        <div class="main-content">
            <!-- Phần HTML -->
            <div class="product-header">
                <div class="product-gallery">
                    <div class="main-image">
                        <img src="../../../Img/Img_vot/v1.jpg" alt="Main Product Image" id="mainImage" class="zoomable">
                    </div>
                    <div class="thumbnail-list">
                        <div class="thumbnail-item active"
                            onclick="changeImage('../../../Img/Img_vot/v6.jpg', this)">
                            <img src="../../../Img/Img_vot/v6.jpg" alt="Thumbnail 1">
                        </div>
                        <div class="thumbnail-item"
                            onclick="changeImage('../../../Img/Img_vot/v10.jpg', this)">
                            <img src="../../../Img/Img_vot/v10.jpg" alt="Thumbnail 2">
                        </div>
                        <div class="thumbnail-item"
                            onclick="changeImage('../../../Img/Img_vot/v8.jpg', this)">
                            <img src="../../../Img/Img_vot/v8.jpg" alt="Thumbnail 3">
                        </div>
                    </div>
                </div>
                <h1 class="product-title"><%=infoProduct.name %></h1>
            </div>

            <div class="benefits-section">
                <h2>Ưu đãi đặc biệt</h2>
                <ul class="benefits-list">
                    <li>Tặng cước vận chuyển miễn phí</li>
                    <li>Tặng bao vợt/bao đơn bảo vệ vợt</li>
                    <li>Tặng quấn cán vợt cao cấp</li>
                    <li>Freeship với đơn hàng trên 1 triệu</li>
                    <li>Kiểm tra hàng trước khi thanh toán</li>
                    <li>Bảo hành 90 ngày từ nhà sản xuất</li>
                    <li>Nhận voucher cho đơn hàng tiếp theo</li>
                </ul>
            </div>
            <div class="product-description">
                <h2>Mô tả sản phẩm</h2>
                <div id="editor">
                    <!-- Đây là nơi sẽ dán nội dung từ FCKeditor -->
                    <p><%=infoProduct.description %></p>
                </div>
            </div>
            <div class="review-section">
                <div class="section-header">
                    <h2>Đánh giá sản phẩm <span class="review-count">(0)</span></h2>
                    <div class="average-rating">
                        <div class="stars">★★★★★</div>
                        <span>0/5</span>
                    </div>
                </div>

                <div class="reviews-container">
                    <div class="no-reviews">
                        <i class="fa fa-comment-o"></i>
                        <p>Chưa có đánh giá nào cho sản phẩm này</p>
                    </div>
                </div>

                <form class="review-form">
                    <div class="form-group">
                        <label>Chất lượng sản phẩm</label>
                        <div class="rating-stars">
                            ★★★★★
                        </div>
                    </div>

                    <div class="form-group">
                        <input type="text" placeholder="Họ và tên" required>
                    </div>

                    <div class="form-group">
                        <input type="email" placeholder="Email" required>
                    </div>

                    <div class="form-group">
                        <textarea placeholder="Đánh giá của bạn" rows="4" required></textarea>
                    </div>

                    <button type="submit" class="btn">Gửi đánh giá</button>
                </form>
            </div>
        </div>

        <!-- Sidebar -->
        <div class="sidebar">
            <div class="purchase-box">
                <h3>Thông tin đặt hàng</h3>
                <div class="price"><%=infoProduct.price %> đ</div>

                <!-- Phần chọn size -->
                <div class="form-group">
                    <label>Kích thước</label>
                    <select class="size-select">
                        <option value="">-- Chọn size --</option>
                        <option value="s">Size S</option>
                        <option value="m">Size M</option>
                        <option value="l">Size L</option>
                        <option value="xl">Size XL</option>
                    </select>
                </div>

                <!-- Phần chọn màu -->
                <div class="form-group">
                    <label>Màu sắc</label>
                    <div class="color-options">
                        <div class="color-option" style="background-color: #ff0000" data-color="red"></div>
                        <div class="color-option" style="background-color: #0000ff" data-color="blue"></div>
                        <div class="color-option" style="background-color: #00ff00" data-color="green"></div>
                        <div class="color-option" style="background-color: #000000" data-color="black"></div>
                    </div>
                </div>

                <div class="form-group">
                    <label>Số lượng</label>
                    <input type="number" value="1" min="1">
                </div>

                <button class="btn" style="width: 100%; margin-top: 20px;">
                    <i class="fa fa-shopping-cart"></i>Mua ngay
                </button>
            </div>
        </div>

    </div>

    <!-- Similar Products -->
    <div class="similar-products">
        <div class="product-card">
            <h3>Vợt Apoca Power Max Nano Particles 1000</h3>
            <p>Phiên bản Best Seller</p>
            <div class="product-price">1.200.000đ</div>
        </div>

        <div class="product-card">
            <h3>Vợt Apoca Power Max Warriner 58 II</h3>
            <p>Thiết kế cho người mới chơi</p>
            <div class="product-price">1.050.000đ</div>
        </div>

        <div class="product-card">
            <h3>Vợt APACA POWER MAX BALLISTIC 20</h3>
            <p>Công thủ toàn diện</p>
            <div class="product-price">1.050.000đ</div>
        </div>

        <div class="product-card">
            <h3>Vợt APACA POWER MAX BALLISTIC 60</h3>
            <p>Cải thiện kỹ năng</p>
            <div class="product-price">1.050.000đ</div>
        </div>
    </div>
</asp:Content>
