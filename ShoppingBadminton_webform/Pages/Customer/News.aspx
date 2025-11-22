<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Customer.Master" AutoEventWireup="true" CodeBehind="News.aspx.cs" Inherits="ShoppingBadminton_webform.Pages.Customer.News" %>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <link rel="stylesheet" type="text/css" href="../../Assets/Css/Customer/News.css" />
    <script src="../../Assets/Js/Customer/ResponsiveSidebar.js"></script>
    <section class="news">
        <aside class="news-filters">
        </aside>
        <main class="news-grid">
            <%for (int i = 0; i < listNews.Count; i++)
                { %>
            <div class="news-item">
                <a href="#">
                    <div class="news-image">
                        <img src="../../Img/Img_news/1.jpg" alt="Ảnh in tức">
                    </div>
                    <div class="news-content">
                        <div class="news-title">
                            <h3><%=listNews[i].title %></h3>
                        </div>
                        <div class="datetime">
                            <span><%= listNews[i].created_at %></span>
                            <span><%= listNews[i].created_at %></span>
                        </div>
                        <div class="news-excerpt">
                            <p><%=listNews[i].content %></p>
                        </div>
                    </div>
                </a>
            </div>
            <%} %>
        </main>

    </section>

</asp:Content>
