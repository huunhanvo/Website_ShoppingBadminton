<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Customer.Master" AutoEventWireup="true" CodeBehind="EditProfile.aspx.cs" Inherits="ShoppingBadminton_webform.Pages.Customer.EditProfile" %>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <link rel="stylesheet" type="text/css" href="../../Assets/Css/Customer/EditProfile.css" />
    <div class="edit-container">
        <h1 class="section-title">CHỈNH SỬA HỒ SƠ</h1>

        <!-- Thông tin cá nhân -->
        <div class="personal-info">
            <div class="form-group">
                <label>Email <span class="required"></span></label>
                <input type="email" value="huu.nhan.2004.02.17@gmail.com" readonly>
            </div>

            <div class="form-group">
                <label>Họ tên <span class="required"></span></label>
                <input type="text" value="Nhân">
            </div>

            <div class="form-group">
                <label>Số điện thoại <span class="required"></span></label>
                <input type="tel" value="0868237229">
            </div>

            <div class="form-group">
                <label>Giới tính</label>
                <select>
                    <option>Chọn giới tính</option>
                    <option>Nam</option>
                    <option>Nữ</option>
                    <option>Khác</option>
                </select>
            </div>

            <div class="form-group">
                <label>Ngày sinh</label>
                <input type="date" value="2004-02-17">
            </div>
        </div>

        <!-- Đổi mật khẩu -->
        <div class="password-section">
            <h2 class="section-title">ĐỔI MẬT KHẨU</h2>

            <div class="form-group">
                <label>Mật khẩu hiện tại <span class="required"></span></label>
                <input type="password" placeholder="Nhập mật khẩu hiện tại">
            </div>

            <div class="form-group">
                <label>Mật khẩu mới <span class="required"></span></label>
                <input type="password" placeholder="Nhập mật khẩu mới">
            </div>

            <div class="form-group">
                <label>Nhập lại mật khẩu mới <span class="required"></span></label>
                <input type="password" placeholder="Xác nhận mật khẩu mới">
            </div>
        </div>

        <button type="submit">CẬP NHẬT THÔNG TIN</button>
    </div>
</asp:Content>
