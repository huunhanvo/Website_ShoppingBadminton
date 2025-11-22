//Đóng bộ lọc khi người dùng nhấn ra ngoài bộ lộc
// Close filter when clicking outside
document.addEventListener('click', (e) => {
    if (!productFilters.contains(e.target) &&
        !filterToggle.contains(e.target) &&
        productFilters.classList.contains('active')) {
        productFilters.classList.remove('active');
    }
});