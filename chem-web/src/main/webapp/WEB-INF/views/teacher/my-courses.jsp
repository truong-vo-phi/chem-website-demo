<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Khóa học của tôi - Giáo viên</title>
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
                <div class="page-title-area">
                    <h1><i class="material-symbols-outlined">collections_bookmark</i> Khóa Học Của Tôi</h1><a
                        href="/teacher/upload-content" class="btn-primary"><i class="material-symbols-outlined">add</i>
                        Tạo mới</a>
                </div>
                <div class="course-grid" id="teacherCourses">
                    <div class="loading-placeholder">Đang tải...</div>
                </div>
            </div>
        </main>
        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
        <script src="${pageContext.request.contextPath}/assets/js/main.js"></script>
        <script>const user = JSON.parse(localStorage.getItem('user') || '{}'); if (user.id) { fetch('/api/courses/teacher/' + user.id, { headers: { 'Authorization': 'Bearer ' + localStorage.getItem('token') } }).then(r => r.json()).then(c => { document.getElementById('teacherCourses').innerHTML = c.length ? c.map(x => createCourseCard(x)).join('') : '<div class="empty-state"><p>Chưa có khóa học.</p></div>'; }); }</script>
    </body>

    </html>