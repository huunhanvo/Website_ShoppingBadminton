//Thay đổi vị trí của Sidebar khi kích thước nhỏ hơn 768px
// Xử lý responsive sidebar
window.addEventListener('resize', function () {
    if (window.innerWidth < 768) {
        document.querySelector('.news-sidebar').insertBefore(
            document.querySelector('.news-main'),
            document.querySelector('.news-sidebar').firstChild
        );
    }
});