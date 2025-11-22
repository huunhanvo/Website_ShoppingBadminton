//Mở hoặc đóng bộ lọc sản phẩm khi nhấn nút toggle
// Toggle filter
const filterToggle = document.querySelector('.filter-toggle');
const productFilters = document.querySelector('.product-filters');
const filterClose = document.createElement('div');

filterClose.className = 'filter-close';
filterClose.innerHTML = '×';
productFilters.appendChild(filterClose);

filterToggle.addEventListener('click', () => {
    productFilters.classList.add('active');
});

filterClose.addEventListener('click', () => {
    productFilters.classList.remove('active');
});