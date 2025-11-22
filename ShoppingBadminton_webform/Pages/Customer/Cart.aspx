<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Customer.Master" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="ShoppingBadminton_webform.Pages.Customer.Cart" %>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <link rel="stylesheet" type="text/css" href="../../Assets/Css/Customer/Cart.css" />
    <div class="cart-container">
        <h1 class="cart-title">GIỎ HÀNG CỦA BẠN</h1>

        <div class="cart-items">
            <!-- Item 1 -->
            <div class="cart-item">
                <img src="../../Img/Img_vot/v3.jpg" alt="Vợt cầu lông" class="item-image">
                <div class="item-info">
                    <h3 class="item-name">Vợt cầu lông Apace Fantala Pro 101 - Có bảo hành</h3>
                    <p class="item-detail">Size: 40</p>
                    <p class="item-price">2.500.000 đ</p>
                </div>
            </div>

            <!-- Item 2 -->
            <div class="cart-item">
                <img src="../../Img/Img_vot/v8.jpg" alt="Giày cầu lông" class="item-image">
                <div class="item-info">
                    <h3 class="item-name">Giày Cầu Lông Victor P8500TD - Xanh - Có bảo hành</h3>
                    <p class="item-detail">Size: 40</p>
                    <p class="item-price">1.490.000 đ</p>
                </div>
            </div>
        </div>

        <div class="total-section">
            <span class="total-label">TỔNG TIỀN:</span>
            <span class="total-price">6.439.000 đ</span>
        </div>

        <button class="checkout-btn">
            <i class="fa fa-shopping-bag"></i>ĐẶT HÀNG
        </button>
    </div>
</asp:Content>
