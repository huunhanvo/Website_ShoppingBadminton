<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Customer.Master" AutoEventWireup="true" CodeBehind="NewsDetail.aspx.cs" Inherits="ShoppingBadminton_webform.Pages.Customer.NewsDetail" %>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <link rel="stylesheet" type="text/css" href="../../Assets/Css/Customer/NewsDetail.css" />
    <script src="../../Assets/Js/Customer/NewsCategoryHandler.js"></script>
    <div class="newsdiscription">
        <!-- Phần 1/3: Danh mục tin tức -->
        <div class="sidebar">
            <h2>Danh Mục Tin Tức</h2>
            <ul class="category-list">
                <li><a href="#" class="active">Tin tức nổi bật</a></li>
                <li><a href="#">Tin tức xã hội</a></li>
                <li><a href="#">Tin kinh tế</a></li>
                <li><a href="#">Tin giáo dục</a></li>
                <li><a href="#">Tin thể thao</a></li>
                <li><a href="#">Tin giải trí</a></li>
                <li><a href="#">Tin công nghệ</a></li>
                <li><a href="#">Tin thế giới</a></li>
                <li><a href="#">Tin sức khỏe</a></li>
                <li><a href="#">Tin du lịch</a></li>
            </ul>
        </div>

        <!-- Phần 2/3: Nội dung tin tức -->
        <div class="content">
            <div class="news-header">
                <h1 class="news-title"><%=infoNews.title %></h1>
                <div class="news-meta">
                    <div class="news-date"><i>🕒</i> Ngày đăng: <%=infoNews.created_at %></div>
                    <div class="news-views"><i>👁️</i> Lượt xem: 1,234</div>
                </div>
            </div>

            <div class="news-intro">
                Đây là phần giới thiệu ngắn gọn về bài viết tin tức. Phần này thường tóm tắt nội dung chính của bài viết và thu hút sự chú ý của người đọc. Đoạn giới thiệu nên rõ ràng, súc tích và hấp dẫn để người đọc muốn đọc tiếp phần nội dung chính.
            </div>

            <div class="news-content">
                <p><%=infoNews.content %></p>
            </div>

            <div class="editor-container">
            </div>
        </div>
    </div>
</asp:Content>
