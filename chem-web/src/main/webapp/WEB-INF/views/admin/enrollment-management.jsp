<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Quản lý đăng ký - Admin</title>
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
                <h1><i class="material-symbols-outlined">how_to_reg</i> Quản Lý Đăng Ký</h1>
                <div class="form-group"><label>Chọn khóa học</label><select id="courseSelect"
                        onchange="loadEnrollments()">
                        <option value="">-- Tất cả --</option>
                    </select></div>
                <div id="enrollContainer">
                    <div class="loading-placeholder">Đang tải...</div>
                </div>
            </div>
        </main>
        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
        <script>
            const token = localStorage.getItem('token');
            fetch('/api/courses', { headers: { 'Authorization': 'Bearer ' + token } }).then(r => r.json()).then(courses => { const sel = document.getElementById('courseSelect'); courses.forEach(c => { const opt = document.createElement('option'); opt.value = c.id; opt.textContent = c.title; sel.appendChild(opt); }); });
            function loadEnrollments() {
                const courseId = document.getElementById('courseSelect').value; if (!courseId) { document.getElementById('enrollContainer').innerHTML = '<p>Vui lòng chọn khóa học.</p>'; return; }
                fetch('/api/enrollments/course/' + courseId, { headers: { 'Authorization': 'Bearer ' + token } }).then(r => r.json()).then(enrollments => {
                    document.getElementById('enrollContainer').innerHTML = enrollments.length ? '<table class="data-table"><thead><tr><th>#</th><th>Học sinh</th><th>Tiến độ</th><th>Trạng thái</th><th>Ngày ĐK</th></tr></thead><tbody>' + enrollments.map((e, i) => `<tr><td>${i + 1}</td><td>${e.fullName || e.username}</td><td>${e.progress}%</td><td><span class="badge-${e.status.toLowerCase()}">${e.status === 'COMPLETED' ? 'Hoàn thành' : 'Đang học'}</span></td><td>${new Date(e.enrolledAt).toLocaleDateString('vi-VN')}</td></tr>`).join('') + '</tbody></table>' : '<p class="empty">Chưa có học sinh đăng ký.</p>';
                });
            }
        </script>
    </body>

    </html>