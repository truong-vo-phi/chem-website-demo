<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <aside class="sidebar">
        <div class="sidebar-card">
            <div class="sidebar-header"><i class="material-symbols-outlined">menu_book</i> Danh Mục</div>
            <ul class="sidebar-menu" id="sidebarCategories">
                <li><a href="${pageContext.request.contextPath}/courses" class="sidebar-link"><i
                            class="material-symbols-outlined">science</i> Tất cả khóa học</a></li>
            </ul>
        </div>
        <div class="sidebar-cta">
            <div>
                <h4>Học miễn phí!</h4>
                <p>Đăng ký ngay để trải nghiệm các khóa học miễn phí.</p>
                <button class="btn-cta" onclick="window.location.href='${pageContext.request.contextPath}/register'">Bắt
                    đầu</button>
            </div>
            <i class="material-symbols-outlined cta-icon">rocket_launch</i>
        </div>
    </aside>
    <script>
        (function () {
            fetch('/api/categories')
                .then(function (r) { return r.json(); })
                .then(function (cats) {
                    var ul = document.getElementById('sidebarCategories');
                    cats.forEach(function (cat) {
                        var li = document.createElement('li');
                        li.innerHTML = '<a href="/courses?category=' + cat.id + '" class="sidebar-link"><i class="material-symbols-outlined">' + (cat.iconUrl || 'science') + '</i> ' + cat.name + '</a>';
                        ul.appendChild(li);
                    });
                })
                .catch(function () { });
        })();
    </script>