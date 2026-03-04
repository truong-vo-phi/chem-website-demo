<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Quản lý khóa học - Admin</title>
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
                <div class="page-title-area">
                    <h1><i class="material-symbols-outlined">library_books</i> Quản Lý Khóa Học</h1>
                </div>
                <table class="data-table" id="courseTable">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Tiêu đề</th>
                            <th>Danh mục</th>
                            <th>Giáo viên</th>
                            <th>Giá</th>
                            <th>Lượt xem</th>
                            <th>Trạng thái</th>
                            <th>Hành động</th>
                        </tr>
                    </thead>
                    <tbody id="courseTableBody">
                        <tr>
                            <td colspan="8">Đang tải...</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </main>
        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
        <script>
            const token = localStorage.getItem('token');
            fetch('/api/courses', { headers: { 'Authorization': 'Bearer ' + token } }).then(r => r.json()).then(courses => {
                document.getElementById('courseTableBody').innerHTML = courses.map(c => `<tr><td>${c.id}</td><td>${c.title}</td><td>${c.categoryName || '-'}</td><td>${c.teacherName || '-'}</td><td>${c.price > 0 ? c.price.toLocaleString() + 'đ' : 'Miễn phí'}</td><td>${(c.views || 0).toLocaleString()}</td><td><span class="badge-${c.active ? 'active' : 'inactive'}">${c.active ? 'Hoạt động' : 'Ẩn'}</span></td><td><button class="btn-icon" onclick="deleteCourse(${c.id})"><i class="material-symbols-outlined">delete</i></button></td></tr>`).join('');
            });
            function deleteCourse(id) { if (confirm('Xóa khóa học này?')) { fetch('/api/courses/' + id, { method: 'DELETE', headers: { 'Authorization': 'Bearer ' + token } }).then(() => location.reload()); } }
        </script>
    </body>

    </html>