<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Danh sách học sinh - Giáo viên</title>
        <link rel="stylesheet"
            href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap">
        <link rel="stylesheet"
            href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@24,400,0,0" />
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/dark-mode.css">
    </head>

    <body>
        <jsp:include page="../shared/header.jsp">
            <jsp:param name="page" value="teacher" />
        </jsp:include>
        <main class="main-content">
            <div class="container">
                <h1><i class="material-symbols-outlined">groups</i> Danh Sách Học Sinh</h1>
                <div class="form-group"><label>Chọn khóa học</label><select id="courseSelect" onchange="loadStudents()">
                        <option value="">-- Chọn --</option>
                    </select></div>
                <div id="studentTable">
                    <p class="empty">Chọn khóa học để xem danh sách học sinh.</p>
                </div>
            </div>
        </main>
        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
        <script>
            const user = JSON.parse(localStorage.getItem('user') || '{}'); const token = localStorage.getItem('token');
            fetch('/api/courses/teacher/' + (user.id || 0), { headers: { 'Authorization': 'Bearer ' + token } }).then(r => r.json()).then(courses => { const sel = document.getElementById('courseSelect'); courses.forEach(c => { const opt = document.createElement('option'); opt.value = c.id; opt.textContent = c.title; sel.appendChild(opt); }); });
            function loadStudents() {
                const courseId = document.getElementById('courseSelect').value; if (!courseId) return;
                fetch('/api/enrollments/course/' + courseId, { headers: { 'Authorization': 'Bearer ' + token } }).then(r => r.json()).then(enrollments => {
                    const container = document.getElementById('studentTable'); if (!enrollments.length) { container.innerHTML = '<p class="empty">Chưa có học sinh đăng ký.</p>'; return; }
                    container.innerHTML = '<table class="data-table"><thead><tr><th>#</th><th>Họ tên</th><th>Tên ĐN</th><th>Tiến độ</th><th>Trạng thái</th></tr></thead><tbody>' + enrollments.map((e, i) => `<tr><td>${i + 1}</td><td>${e.fullName || '-'}</td><td>${e.username}</td><td><div class="progress-bar-sm"><div style="width:${e.progress}%"></div></div> ${e.progress}%</td><td><span class="badge-${e.status.toLowerCase()}">${e.status === 'COMPLETED' ? 'Hoàn thành' : 'Đang học'}</span></td></tr>`).join('') + '</tbody></table>';
                });
            }
        </script>
    </body>

    </html>