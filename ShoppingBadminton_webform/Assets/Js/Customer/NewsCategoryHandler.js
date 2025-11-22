//xử lý sự kiện khi nhấn vào danh mục tin tức
document.addEventListener('DOMContentLoaded', function () {
    // Xử lý sự kiện khi click vào danh mục
    const categoryLinks = document.querySelectorAll('.category-list a');
    categoryLinks.forEach(link => {
        link.addEventListener('click', function (e) {
            e.preventDefault();
            // Xóa class active ở tất cả các liên kết
            categoryLinks.forEach(item => {
                item.classList.remove('active');
            });
            // Thêm class active cho liên kết được click
            this.classList.add('active');

            // Đây là nơi bạn có thể thêm code để tải nội dung mới dựa trên danh mục
            console.log('Đã chọn danh mục: ' + this.textContent);
        });
    });
});