//Thay đổi sản phẩm khi nhấn vào ảnh sản phẩm nhỏ (Thumbnail)
function changeImage(newSrc, clickedElement) {
    const mainImg = document.getElementById('mainImage');
    const thumbnails = document.querySelectorAll('.thumbnail-item');

    // Thêm hiệu ứng fade
    mainImg.style.opacity = 0;

    setTimeout(() => {
        mainImg.src = newSrc;
        mainImg.style.opacity = 1;
        mainImg.classList.remove('zoomed'); // Reset zoom khi chuyển ảnh
    }, 300);

    // Xóa active class từ tất cả thumbnail
    thumbnails.forEach(thumb => thumb.classList.remove('active'));
    document.querySelectorAll('.thumbnail-item').forEach(item => {
        item.classList.remove('active');
    });
    // Thêm active class vào thumbnail được click
    clickedElement.classList.add('active');

    // Thêm hiệu ứng zoom nhẹ
    mainImg.classList.remove('zoomed');
    setTimeout(() => {
        mainImg.classList.add('zoomed');
    }, 50);
}