// Basic front-end guard to ensure only authenticated admins can view pages.
(function () {
    const isLoginPage = /login\.html$/.test(location.pathname);
    if (isLoginPage) {
        return;
    }

    const hasAccess = localStorage.getItem('pbAdminAuth') === 'true';
    if (!hasAccess) {
        window.location.href = 'login.html';
    }
})();
