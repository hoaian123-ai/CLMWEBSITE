document.addEventListener('DOMContentLoaded', () => {
    const menuItems = document.querySelectorAll('.admin-sidebar-content-ul-li-a');

    for (let index = 0; index < menuItems.length; index++) {
        menuItems[index].addEventListener('click', (e) => {
            e.preventDefault();

            // Đóng tất cả các sub-menu khác trước khi mở sub-menu mới
            const allSubMenus = document.querySelectorAll('.sub-menu');
            for (let i = 0; i < allSubMenus.length; i++) {
                allSubMenus[i].classList.remove('active');
            }

            // Xử lý sub-menu cho phần tử hiện tại
            const parentLi = menuItems[index].parentNode;
            const subMenu = parentLi.querySelector('.sub-menu');

            if (subMenu) {
                subMenu.classList.toggle('active');
                console.log(subMenu);
            }
        });
    }
});
