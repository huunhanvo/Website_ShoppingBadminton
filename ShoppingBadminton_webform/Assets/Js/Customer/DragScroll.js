//XỬ LÝ KÉO/THẢ CHO DANH SÁCH TIN TỨC
const newsList = document.querySelector('.news-list');
let isDragging = false;
let startX;
let scrollLeft;

// Hàm bắt đầu kéo
const startDragging = (e) => {
    isDragging = true;
    startX = (e.pageX || e.touches[0].pageX) - newsList.offsetLeft;
    scrollLeft = newsList.scrollLeft;
    newsList.style.cursor = 'grabbing';
}

// Hàm dừng kéo
const stopDragging = () => {
    isDragging = false;
    newsList.style.cursor = 'grab';
}

// Hàm xử lý di chuyển khi kéo
const moveDragging = (e) => {
    if (!isDragging) return;
    e.preventDefault();
    const x = (e.pageX || e.touches[0].pageX) - newsList.offsetLeft;
    const walk = (x - startX) * 2;
    newsList.scrollLeft = scrollLeft - walk;
}

// Sự kiện desktop
newsList.addEventListener('mousedown', startDragging);
newsList.addEventListener('mousemove', moveDragging);
newsList.addEventListener('mouseup', stopDragging);
newsList.addEventListener('mouseleave', stopDragging);

// Sự kiện mobile
newsList.addEventListener('touchstart', startDragging);
newsList.addEventListener('touchmove', moveDragging);
newsList.addEventListener('touchend', stopDragging);