<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Customer.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="ShoppingBadminton_webform.Pages.Customer.Profile" %>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <link rel="stylesheet" type="text/css" href="../../Assets/Css/Customer/Profile.css" />
    <section class="profile-container">
        <div class="profile-wrapper">
            <h1 class="profile-title">THÔNG TIN TÀI KHOẢN</h1>
            <div class="welcome-message">Xin chào, <span class="user-name">Nhân</span></div>

            <!-- Customer Info Section -->
            <div class="info-section">
                <div class="section-header">
                    <h2 class="section-title">THÔNG TIN KHÁCH HÀNG</h2>
                    <a href="../7_Profile/Edit/Edit.html" class="edit-btn">
                        <i class="fa fa-pencil"></i>Sửa thông tin
                    </a>
                </div>
                <div class="info-grid">
                    <!-- Cột 1 -->
                    <div class="info-item">
                        <label>Họ tên:</label>
                        <span class="info-value">Nhân</span>
                    </div>
                    <div class="info-item">
                        <label>Email:</label>
                        <span class="info-value">customer@example.com</span>
                    </div>

                    <!-- Cột 2 -->
                    <div class="info-item">
                        <label>Số ĐT:</label>
                        <span class="info-value">0868237229</span>
                    </div>
                    <div class="info-item">
                        <label>Giới tính:</label>
                        <span class="info-value">Nam</span>
                    </div>

                    <!-- Hàng 3 -->
                    <div class="info-item full-width">
                        <label>Ngày sinh:</label>
                        <span class="info-value">17/02/2004</span>
                    </div>

                    <!-- Hàng 4 - Địa chỉ -->
                    <div class="info-item full-width">
                        <label>Địa chỉ:</label>
                        <span class="info-value">139 Đồng Văn Cống, An Thới, Ninh Kiều, Cần Thơ</span>
                    </div>
                </div>
            </div>

            <!-- Order History -->
            <div class="info-section">
                <h2 class="section-title">LỊCH SỬ ĐƠN HÀNG</h2>
                <table class="order-table">
                    <thead>
                        <tr>
                            <th>Đơn hàng</th>
                            <th>Ngày</th>
                            <th>Địa chỉ</th>
                            <th>Giá trị</th>
                            <th>Tình trạng</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td colspan="5" class="no-order">Không có đơn hàng nào.</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </section>
</asp:Content>
