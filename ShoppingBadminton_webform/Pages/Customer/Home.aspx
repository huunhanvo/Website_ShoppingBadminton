<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Customer.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="ShoppingBadminton_webform.Pages.Customer.Home" %>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <link rel="stylesheet" type="text/css" href="../../Assets/Css/Customer/Home.css" />
    <script src="../../Assets/Js/Customer/DragScroll.js"></script>
    <script src="../../Assets/Js/Customer/FilterProductsNew.js" defer></script>
    <script src="../../Assets/Js/Customer/NewsCarousel.js"></script>
    <script src="../../Assets/Js/Customer/ProductCarousel.js"></script>
    <script src="../../Assets/Js/Customer/Slide.js"></script>

    <section class="bodywrap">
        <!-- slide -->
        <div class="slide">
            <div class="container">
                <button class="scroll-button left" id="scroll-left-slide"><i class="fa fa-chevron-left" aria-hidden="true"></i></button>
                <div class="slide-list">
                    <div class="slide-item">
                        <a href="#">
                            <img src="../../Assets/Images/Slide/s1.jpg" alt=""></a>
                    </div>
                    <div class="slide-item">
                        <a href="#">
                            <img src="../../Assets/Images/Slide/s2.jpg" alt=""></a>
                    </div>
                    <div class="slide-item">
                        <a href="#">
                            <img src="../../Assets/Images/Slide/s3.jpg" alt=""></a>
                    </div>
                    <div class="slide-item">
                        <a href="#">
                            <img src="../../Assets/Images/Slide/s4.jpg" alt=""></a>
                    </div>
                </div>
                <button class="scroll-button right" id="scroll-right-slide"><i class="fa fa-chevron-right" aria-hidden="true"></i></button>
            </div>
        </div>
        <!-- New Products -->
        <div class="new-products">
            <div class="container">
                <h2>Sản phẩm mới</h2>
                <div class="new-product-filter">
                    <button type="button" class="active" onclick="filterProducts('all')">Tất cả</button>
                    <%for (int i=0; i < listCategories.Count; i++) { %>
                    <button type="button" onclick="filterProducts('<%= listCategories[i].type %>')"><%= listCategories[i].name %></button>
                    <%} %>
                </div>
                <div class="new-product-list-container">
                    <div class="new-product-list">
                        <button class="scroll-button left" id="scroll-left-new-product"><i class="fa fa-chevron-left" aria-hidden="true"></i></button>
                        <%for (int i = 0; i < listProductsNew.Count; i++)
                            {%>
                        <div class="product-item">
                            <a href="<%="ProductDetail.aspx?IDProduct=" + listProductsNew[i].product_id.ToString()%>">
                                <div class="product-image">
                                    <span class="product-badge">10%</span>
                                    <img src="../../Assets/Images/Products/Ao/ao3.jpg" alt="Vợt Yonex Astrox 88D">
                                </div>
                                <div class="product-info">
                                    <div class="reviews">
                                        <i class="fa fa-star" aria-hidden="true"></i>
                                        <i class="fa fa-star" aria-hidden="true"></i>
                                        <i class="fa fa-star" aria-hidden="true"></i>
                                        <i class="fa fa-star" aria-hidden="true"></i>
                                        <i class="fa fa-star" aria-hidden="true"></i>
                                    </div>
                                    <h4 class="product-title"><%= listProductsNew[i].name %></h4>
                                    <div class="product-price">
                                        <div class="price"><%= listProductsNew[i].price %> đ</div>
                                        <div class="discount"><%= listProductsNew[i].sale_price %></div>
                                    </div>
                                </div>
                            </a>
                        </div>
                        <%} %>
                        <!-- Thêm các sản phẩm khác -->
                        <button class="scroll-button right" id="scroll-right-new-product"><i class="fa fa-chevron-right" aria-hidden="true"></i></button>
                    </div>
                </div>
            </div>
        </div>

        <!-- Sale Off -->
        <div class="sale-off">
            <div class="container">
                <h2>Sale Off</h2>
                <div class="sale-list">
                    <div class="sale-item">
                        <a href="#">
                            <img src="../../Assets/Images/SaleOff/1.jpg" alt="">
                        </a>
                    </div>
                    <div class="sale-item">
                        <a href="#">
                            <img src="../../Assets/Images/SaleOff/2.jpg" alt="">
                        </a>
                    </div>
                    <div class="sale-item">
                        <a href="#">
                            <img src="../../Assets/Images/SaleOff/3.jpg" alt="">
                        </a>
                    </div>
                </div>
            </div>
        </div>
        <!-- All banner -->
        <div class="banner-product">
            <%for (int i = 0; i < listCategories.Count; i++)
                { %>
            <div class="container">
                <div class="title">
                    <h2><%= listCategories[i].name %></h2>
                    <div class="all-view-product"><a href="#">Xem tất cả</a></div>
                </div>
                <div class="banner-product-list">
                    <div class="banner">
                        <a href="#">
                            <img src="../../Assets/Images/Banners/1.jpg" alt="">
                        </a>
                    </div>
                    <div class="product-list">
                        <%var product = listProductsBanner.Where(p => p.category_id == listCategories[i].category_id).ToList(); %>
                        <%for (int j = 0; j < product.Count; j++)
                            { %>
                        <div class="banner-product-item">
                            <a href="<%="ProductDetail.aspx?IDProduct=" + product[j].product_id.ToString()%>">
                                <div class="product-image">
                                    <span class="product-badge">10%</span>
                                    <img src="../../Assets/Images/Products/Vot/vot3.jpg" alt="Vợt Yonex Astrox 88D">
                                </div>
                                <div class="product-info">
                                    <div class="reviews">
                                        <i class="fa fa-star" aria-hidden="true"></i>
                                        <i class="fa fa-star" aria-hidden="true"></i>
                                        <i class="fa fa-star" aria-hidden="true"></i>
                                        <i class="fa fa-star" aria-hidden="true"></i>
                                        <i class="fa fa-star" aria-hidden="true"></i>
                                    </div>
                                    <h4 class="product-title"><%= product[j].name %></h4>
                                    <div class="product-price">
                                        <div class="price"><%= product[j].price %> đ</div>
                                        <div class="discount"><%= product[j].sale_price %> đ</div>
                                    </div>
                                </div>
                            </a>
                        </div>
                        <%} %>
                    </div>
                </div>
            </div>
            <%} %>
        </div>
        <!-- New News -->
        <div class="new-news">
            <div class="container">
                <h2>Tin tức mới</h2>
                <div class="news-list-container">
                    <div class="news-list">
                        <button class="scroll-button left" id="scroll-left-news"><i class="fa fa-chevron-left" aria-hidden="true"></i></button>
                        <%for (int i = 0; i < listNews.Count; i++)
                            { %>
                        <div class="news-item">
                            <a href="<%="NewsDetail.aspx?IDNews=" + listNews[i].news_id.ToString()%>">
                                <div class="news-image">
                                    <img src="../../Assets/Images/News/news1.jpg" alt="tin tức">
                                    <div class="news-date"><%= listNews[i].created_at %></div>
                                </div>
                                <div class="news-content">
                                    <h3><%= listNews[i].title %></h3>
                                    <div class="news-meta">
                                        <span class="post-time">08:21</span>
                                        <span class="post-category"><%= listNews[i].type %></span>
                                    </div>
                                    <p class="news-excerpt">
                                        <%= listNews[i].content %>
                                    </p>
                                </div>
                            </a>
                        </div>
                        <%} %>
                        <button class="scroll-button right" id="scroll-right-news"><i class="fa fa-chevron-right" aria-hidden="true"></i></button>
                    </div>
                </div>
            </div>
        </div>
    </section>
</asp:Content>
