//XỬ LÝ MENU MOBILE
document.addEventListener('DOMContentLoaded', function () {
    // Toggle menu chính
    const menuToggle = document.querySelector('.mobile-menu-toggle');
    const mobileMenu = document.querySelector('.mobile-menu');

    menuToggle.addEventListener('click', function () {
        mobileMenu.classList.toggle('active');
    });

    // Xử lý submenu
    document.querySelectorAll('.has-submenu > a').forEach(item => {
        item.addEventListener('click', function (e) {
            e.preventDefault();
            const parent = this.parentElement;
            const submenu = this.nextElementSibling;

            // Đóng các submenu cùng cấp
            parent.parentElement.querySelectorAll('.submenu, .submenu-lv2').forEach(menu => {
                if (menu !== submenu) menu.classList.remove('active');
            });

            // Toggle submenu hiện tại
            submenu.classList.toggle('active');
            parent.classList.toggle('active');

            // Xoay icon mũi tên
            const icon = this.querySelector('.fa-chevron-down');
            if (icon) {
                icon.style.transform = submenu.classList.contains('active')
                    ? 'translateY(-50%) rotate(180deg)'
                    : 'translateY(-50%)';
            }
        });
    });
});