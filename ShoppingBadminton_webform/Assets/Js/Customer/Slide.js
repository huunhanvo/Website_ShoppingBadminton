//XỬ LÝ SLIDER HÌNH ẢNH
document.addEventListener("DOMContentLoaded", function () {
    const slideList = document.querySelector('.slide-list');
    const slideItems = document.querySelectorAll('.slide-item');
    let currentIndex = 0;
    const autoScrollInterval = 5000;
    let autoScroll = true;

    // Hàm cập nhật trạng thái nút điều hướng slider
    function updateNavButtons() {
        const leftBtn = document.getElementById('scroll-left-slide');
        const rightBtn = document.getElementById('scroll-right-slide');
        leftBtn.style.visibility = currentIndex === 0 ? 'hidden' : 'visible';
        rightBtn.style.visibility = currentIndex === slideItems.length - 1 ? 'hidden' : 'visible';
    }

    // Hàm chuyển đến slide cụ thể
    function goToSlide(index) {
        if (index < 0 || index >= slideItems.length) return;
        currentIndex = index;
        slideList.style.transform = `translateX(-${currentIndex * 100}%)`;
        updateNavButtons();
    }

    // Sự kiện click nút trái
    document.getElementById('scroll-left-slide').addEventListener('click', function (e) {
        e.preventDefault(); // Ngăn hành vi mặc định
        goToSlide(currentIndex - 1);
    });

    // Sự kiện click nút phải
    document.getElementById('scroll-right-slide').addEventListener('click', function (e) {
        e.preventDefault(); // Ngăn hành vi mặc định
        goToSlide(currentIndex + 1);
    });

    // Tự động chuyển slide
    setInterval(() => {
        if (!autoScroll) return;
        const nextIndex = currentIndex < slideItems.length - 1 ? currentIndex + 1 : 0;
        goToSlide(nextIndex);
    }, autoScrollInterval);

    // Tạm dừng khi hover
    slideList.parentElement.addEventListener('mouseenter', () => autoScroll = false);
    slideList.parentElement.addEventListener('mouseleave', () => autoScroll = true);

    updateNavButtons(); // Khởi tạo ban đầu
});