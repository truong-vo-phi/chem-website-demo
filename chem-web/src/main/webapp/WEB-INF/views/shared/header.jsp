<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <% String activePage=request.getParameter("page"); if (activePage==null) activePage="" ; %>
            <!-- Top Bar -->
            <div class="top-bar">
                <div class="container">
                    <div class="top-bar-left">
                        <span><i class="material-symbols-outlined">call</i> Hotline: 1900 6933</span>
                        <span><i class="material-symbols-outlined">schedule</i> 8:00 - 22:00</span>
                    </div>
                    <div class="top-bar-right" id="topBarAuth">
                        <button class="btn-text" onclick="window.location.href='/login'"><i
                                class="material-symbols-outlined">login</i> Dang nhap</button>
                        <button class="btn-primary-sm" onclick="window.location.href='/register'">Dang ky</button>
                    </div>
                </div>
            </div>
            <!-- Main Nav -->
            <nav class="main-nav">
                <div class="container">
                    <div class="nav-content">
                        <a href="/" class="logo">
                            <div class="logo-icon"><i class="material-symbols-outlined">science</i></div>
                            <div><span class="logo-title">Hoa Hoc</span><span class="logo-subtitle">Education</span>
                            </div>
                        </a>
                        <div class="nav-links" id="navLinks">
                            <% if ("home".equals(activePage)) { %><a href="/" class="nav-link active"><i
                                        class="material-symbols-outlined">home</i> Trang chu</a>
                                <% } else { %><a href="/" class="nav-link"><i class="material-symbols-outlined">home</i>
                                        Trang chu</a>
                                    <% } %>
                                        <% if ("courses".equals(activePage)) { %><a href="/courses"
                                                class="nav-link active"><i class="material-symbols-outlined">school</i>
                                                Khoa hoc</a>
                                            <% } else { %><a href="/courses" class="nav-link"><i
                                                        class="material-symbols-outlined">school</i> Khoa hoc</a>
                                                <% } %>
                                                    <% if ("forum".equals(activePage)) { %><a href="/forum"
                                                            class="nav-link active"><i
                                                                class="material-symbols-outlined">forum</i> Dien Dan</a>
                                                        <% } else { %><a href="/forum" class="nav-link"><i
                                                                    class="material-symbols-outlined">forum</i> Dien
                                                                Dan</a>
                                                            <% } %>
                                                                <% if ("about".equals(activePage)) { %><a href="/about"
                                                                        class="nav-link active"><i
                                                                            class="material-symbols-outlined">info</i>
                                                                        Gioi
                                                                        thieu</a>
                                                                    <% } else { %><a href="/about" class="nav-link"><i
                                                                                class="material-symbols-outlined">info</i>
                                                                            Gioi
                                                                            thieu</a>
                                                                        <% } %>
                                                                            <% if ("contact".equals(activePage)) { %><a
                                                                                    href="/contact"
                                                                                    class="nav-link active"><i
                                                                                        class="material-symbols-outlined">mail</i>
                                                                                    Lien he</a>
                                                                                <% } else { %><a href="/contact"
                                                                                        class="nav-link"><i
                                                                                            class="material-symbols-outlined">mail</i>
                                                                                        Lien he</a>
                                                                                    <% } %>
                        </div>
                        <div class="search-box">
                            <form action="/search" method="get">
                                <input type="text" name="keyword" placeholder="Tim kiem khoa hoc...">
                                <button type="submit"><i class="material-symbols-outlined">search</i></button>
                            </form>
                        </div>
                        <button class="mobile-menu-btn"
                            onclick="document.getElementById('navLinks').classList.toggle('show')">
                            <i class="material-symbols-outlined">menu</i>
                        </button>
                    </div>
                </div>
            </nav>
            <script>
                (function () {
                    var user = JSON.parse(localStorage.getItem('user') || 'null');
                    var topBar = document.getElementById('topBarAuth');
                    if (user && localStorage.getItem('token')) {
                        var dashLink = '/student/dashboard';
                        if (user.roleName === 'ROLE_ADMIN') dashLink = '/admin/dashboard';
                        else if (user.roleName === 'ROLE_TEACHER') dashLink = '/teacher/dashboard';
                        topBar.innerHTML = '<a href="' + dashLink + '" class="btn-text"><i class="material-symbols-outlined">dashboard</i> ' + (user.fullName || user.username) + '</a>' +
                            '<button class="btn-text" onclick="logout()"><i class="material-symbols-outlined">logout</i> Dang xuat</button>';
                    }
                })();
                function logout() {
                    localStorage.removeItem('token');
                    localStorage.removeItem('user');
                    document.cookie = "jwtToken=; expires=Thu, 01 Jan 1970 00:00:00 UTC; path=/;";
                    window.location.href = '/';
                }
            </script>