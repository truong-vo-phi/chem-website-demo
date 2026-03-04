<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Bảng điều khiển - Giáo viên</title>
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
                <div class="dashboard-header">
                    <h1><i class="material-symbols-outlined">school</i> Bảng Điều Khiển Giáo Viên</h1>
                    <p>Chào mừng, <span id="teacherName">Giáo viên</span></p>
                </div>
                <div class="dashboard-stats">
                    <div class="stat-card"><i class="material-symbols-outlined">play_lesson</i>
                        <div><span class="stat-num" id="courseCount">0</span><span>Khóa học</span></div>
                    </div>
                    <div class="stat-card"><i class="material-symbols-outlined">group</i>
                        <div><span class="stat-num" id="studentCount">0</span><span>Học sinh</span></div>
                    </div>
                    <div class="stat-card"><i class="material-symbols-outlined">star</i>
                        <div><span class="stat-num" id="avgRating">0</span><span>Đánh giá TB</span></div>
                    </div>
                    <div class="stat-card"><i class="material-symbols-outlined">visibility</i>
                        <div><span class="stat-num" id="totalViews">0</span><span>Lượt xem</span></div>
                    </div>
                </div>
                <div class="quick-actions"><a href="/teacher/upload-content" class="action-card"><i
                            class="material-symbols-outlined">add_circle</i> Tạo khóa học mới</a><a
                        href="/teacher/lesson-upload" class="action-card"><i
                            class="material-symbols-outlined">upload_file</i> Tải bài học</a><a
                        href="/teacher/student-list" class="action-card"><i class="material-symbols-outlined">groups</i>
                        Xem học sinh</a><a href="/teacher/statistics" class="action-card"><i
                            class="material-symbols-outlined">analytics</i> Thống kê</a></div>
                <h3>Khóa học của tôi</h3>
                <div class="course-grid" id="teacherCourses">
                    <div class="loading-placeholder">Đang tải...</div>
                </div>
            </div>
        </main>
        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
        <script src="${pageContext.request.contextPath}/assets/js/main.js"></script>
        <script>
            const user = JSON.parse(localStorage.getItem('user') || '{}');
            if (user.fullName) document.getElementById('teacherName').textContent = user.fullName;
            if (user.id) { fetch('/api/courses/teacher/' + user.id, { headers: { 'Authorization': 'Bearer ' + localStorage.getItem('token') } }).then(r => r.json()).then(courses => { document.getElementById('courseCount').textContent = courses.length; const views = courses.reduce((s, c) => s + (c.views || 0), 0); document.getElementById('totalViews').textContent = views.toLocaleString(); document.getElementById('teacherCourses').innerHTML = courses.length ? courses.map(c => createCourseCard(c)).join('') : '<div class="empty-state"><p>Chưa có khóa học nào.</p></div>'; }); }
        </script>
    </body>

    </html>