<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Quản lý bài học - Admin</title>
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
                <h1><i class="material-symbols-outlined">play_lesson</i> Quản Lý Bài Học</h1>
                <div class="form-group"><label>Chọn khóa học</label><select id="courseSelect" onchange="loadLessons()">
                        <option value="">-- Chọn --</option>
                    </select></div>
                <div id="lessonsContainer">
                    <p class="empty">Chọn khóa học để xem bài học.</p>
                </div>
            </div>
        </main>
        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
        <script>
            const token = localStorage.getItem('token');
            fetch('/api/courses', { headers: { 'Authorization': 'Bearer ' + token } }).then(r => r.json()).then(courses => { const sel = document.getElementById('courseSelect'); courses.forEach(c => { const opt = document.createElement('option'); opt.value = c.id; opt.textContent = c.title; sel.appendChild(opt); }); });
            function loadLessons() {
                const id = document.getElementById('courseSelect').value; if (!id) return;
                fetch('/api/lessons/course/' + id, { headers: { 'Authorization': 'Bearer ' + token } }).then(r => r.json()).then(lessons => {
                    document.getElementById('lessonsContainer').innerHTML = lessons.length ? '<table class="data-table"><thead><tr><th>#</th><th>Tiêu đề</th><th>Thời lượng</th><th>Xem trước</th><th>Hành động</th></tr></thead><tbody>' + lessons.map((l, i) => `<tr><td>${l.sortOrder || i + 1}</td><td>${l.title}</td><td>${l.duration || '-'}</td><td>${l.isFreePreview ? '✅' : '❌'}</td><td><button class="btn-icon danger" onclick="deleteLesson(${l.id})"><i class="material-symbols-outlined">delete</i></button></td></tr>`).join('') + '</tbody></table>' : '<p class="empty">Chưa có bài học.</p>';
                });
            }
            function deleteLesson(id) { if (confirm('Xóa bài học?')) { fetch('/api/lessons/' + id, { method: 'DELETE', headers: { 'Authorization': 'Bearer ' + token } }).then(() => loadLessons()); } }
        </script>
    </body>

    </html>