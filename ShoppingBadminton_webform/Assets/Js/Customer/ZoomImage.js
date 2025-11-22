//Tắt zoom ảnh sản phẩm khi nhấn vào ảnh sản phẩm
document.getElementById('mainImage').addEventListener('click', function () {
    this.classList.toggle('zoomed');
});