<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Customer.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="ShoppingBadminton_webform.Pages.Customer.Contact" %>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <link rel="stylesheet" type="text/css" href="../../Assets/Css/Customer/Contact.css" />
    <section class="contact">
        <div class="contact-container">
            <h1 class="contact-title">Gửi tin nhắn cho NhanShop</h1>
            <form>
                <div class="form-group">
                    <label class="required">Họ và tên</label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="Boxtxt"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Email</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="Boxtxt"></asp:TextBox>
                    <span class="input-hint">(Không bắt buộc)</span>
                </div>

                <div class="form-group">
                    <label class="required">Số điện thoại</label>
                    <asp:TextBox ID="txtSDT" runat="server" CssClass="Boxtxt"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label class="required">Nội dung tin nhắn</label>
                    <asp:TextBox ID="txtContent" runat="server" CssClass="Boxtxt" TextMode="MultiLine"></asp:TextBox>
                </div>

                <asp:Button ID="btnContact" runat="server" Text="Gửi tin nhắn" OnClick="Contact_Click" CssClass="btnContact" />
            </form>
        </div>
    </section>
</asp:Content>
