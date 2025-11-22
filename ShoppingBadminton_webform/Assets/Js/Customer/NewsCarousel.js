//XỬ LÝ CAROUSEL TIN TỨC
document.addEventListener("DOMContentLoaded", function (e) {
    e.preventDefault(); // Ngăn hành vi mặc định
    const productList = document.querySelector('.news-list');
    const newsItems = document.querySelectorAll('.news-item');
    const maxVisibleItems = 4;
    let currentIndex = 0;

    // Hàm cập nhật hiển thị tin tức theo index hiện tại
    function updatenewsVisibility() {
        newsItems.forEach((item, index) => {
            item.style.display = (index >= currentIndex && index < currentIndex + maxVisibleItems)
                ? 'block'
                : 'none';
        });
    }

    // Sự kiện click nút cuộn trái
    document.getElementById('scroll-left-news').addEventListener('click', function (e) {
        e.preventDefault(); // Ngăn hành vi mặc định
        if (currentIndex > 0) {
            currentIndex--;
            updatenewsVisibility();
        }
    });

    // Sự kiện click nút cuộn phải
    document.getElementById('scroll-right-news').addEventListener('click', function (e) {
        e.preventDefault(); // Ngăn hành vi mặc định
        if (currentIndex < newsItems.length - maxVisibleItems) {
            currentIndex++;
            updatenewsVisibility();
        }
    });

    updatenewsVisibility(); // Khởi tạo ban đầu
});