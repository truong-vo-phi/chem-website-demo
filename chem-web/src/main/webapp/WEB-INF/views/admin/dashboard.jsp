<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin Dashboard</title>
        <link rel="stylesheet"
            href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap">
        <link rel="stylesheet"
            href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@24,400,0,0" />
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/dark-mode.css">
    </head>

    <body>
        <jsp:include page="../shared/header.jsp">
            <jsp:param name="page" value="admin" />
        </jsp:include>
        <main class="main-content">
            <div class="container">
                <div class="dashboard-header">
                    <h1><i class="material-symbols-outlined">admin_panel_settings</i> Bảng Quản Trị</h1>
                    <p>Tổng quan hệ thống</p>
                </div>
                <div class="dashboard-stats">
                    <div class="stat-card bg-blue"><i class="material-symbols-outlined">person</i>
                        <div><span class="stat-num" id="totalUsers">-</span><span>Người dùng</span></div>
                    </div>
                    <div class="stat-card bg-green"><i class="material-symbols-outlined">school</i>
                        <div><span class="stat-num" id="totalCourses">-</span><span>Khóa học</span></div>
                    </div>
                    <div class="stat-card bg-orange"><i class="material-symbols-outlined">group</i>
                        <div><span class="stat-num" id="totalEnrollments">-</span><span>Đăng ký</span></div>
                    </div>
                    <div class="stat-card bg-purple"><i class="material-symbols-outlined">star</i>
                        <div><span class="stat-num" id="totalFeedbacks">-</span><span>Đánh giá</span></div>
                    </div>
                </div>
                <div class="admin-grid"><a href="/admin/user-management" class="admin-card"><i
                            class="material-symbols-outlined">manage_accounts</i>
                        <h4>Quản lý người dùng</h4>
                        <p>Xem, sửa, xóa tài khoản</p>
                    </a><a href="/admin/course-management" class="admin-card"><i
                            class="material-symbols-outlined">library_books</i>
                        <h4>Quản lý khóa học</h4>
                        <p>CRUD khóa học & bài giảng</p>
                    </a><a href="/admin/category-management" class="admin-card"><i
                            class="material-symbols-outlined">category</i>
                        <h4>Quản lý danh mục</h4>
                        <p>Phân loại khóa học</p>
                    </a><a href="/admin/feedback-management" class="admin-card"><i
                            class="material-symbols-outlined">reviews</i>
                        <h4>Quản lý đánh giá</h4>
                        <p>Kiểm duyệt phản hồi</p>
                    </a><a href="/admin/enrollment-management" class="admin-card"><i
                            class="material-symbols-outlined">how_to_reg</i>
                        <h4>Quản lý đăng ký</h4>
                        <p>Theo dõi tình trạng</p>
                    </a><a href="/admin/system-settings" class="admin-card"><i
                            class="material-symbols-outlined">settings</i>
                        <h4>Cài đặt hệ thống</h4>
                        <p>Cấu hình chung</p>
                    </a></div>
            </div>
        </main>
        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
        <script>
            const token = localStorage.getItem('token');
            const h = { 'Authorization': 'Bearer ' + token };
            fetch('/api/courses', { headers: h }).then(r => r.json()).then(d => document.getElementById('totalCourses').textContent = d.length).catch(() => { });
            fetch('/api/users', { headers: h }).then(r => r.json()).then(d => document.getElementById('totalUsers').textContent = d.length).catch(() => { });
        </script>
    </body>

    </html>