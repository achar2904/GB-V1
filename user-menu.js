document.addEventListener('DOMContentLoaded', () => {
    const userMenu = document.querySelector('.user-menu');
    if (!userMenu) {
        return;
    }

    const toggle = userMenu.querySelector('.pill-toggle');
    const dropdown = userMenu.querySelector('.dropdown-menu');
    const logoutBtn = userMenu.querySelector('.logout-btn');

    if (toggle && dropdown) {
        toggle.addEventListener('click', (event) => {
            event.stopPropagation();
            dropdown.classList.toggle('show');
        });

        document.addEventListener('click', () => {
            dropdown.classList.remove('show');
        });
    }

    if (logoutBtn) {
        logoutBtn.addEventListener('click', () => {
            localStorage.removeItem('pbAdminAuth');
            window.location.href = 'login.html';
        });
    }
});
