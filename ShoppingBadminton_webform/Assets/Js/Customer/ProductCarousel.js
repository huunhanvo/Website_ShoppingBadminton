//XỬ LÝ CAROUSEL SẢN PHẨM MỚI
document.addEventListener("DOMContentLoaded", function () {
    const newproductList = document.querySelector('.new-product-list');
    const newproductItems = document.querySelectorAll('.product-item');
    const maxVisibleItems = 4;
    let currentIndex = 0;

    // Hàm cập nhật hiển thị sản phẩm theo index hiện tại
    function updateNewProductVisibility() {
        newproductItems.forEach((item, index) => {
            item.style.display = (index >= currentIndex && index < currentIndex + maxVisibleItems)
                ? 'block'
                : 'none';
        });
    }

    // Sự kiện click nút cuộn trái
    document.getElementById('scroll-left-new-product').addEventListener('click', function (e) {
        e.preventDefault(); // Ngăn hành vi mặc định
        if (currentIndex > 0) {
            currentIndex--;
            updateNewProductVisibility();
        }
    });

    // Sự kiện click nút cuộn phải
    document.getElementById('scroll-right-new-product').addEventListener('click', function (e) {
        e.preventDefault(); // Ngăn hành vi mặc định
        if (currentIndex < newproductItems.length - maxVisibleItems) {
            currentIndex++;
            updateNewProductVisibility();
        }
    });

    updateNewProductVisibility(); // Khởi tạo ban đầu
});