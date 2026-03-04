<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Thống kê - Giáo viên</title>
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
                <h1><i class="material-symbols-outlined">analytics</i> Thống Kê Giảng Dạy</h1>
                <div class="dashboard-stats">
                    <div class="stat-card"><i class="material-symbols-outlined">play_lesson</i>
                        <div><span class="stat-num" id="totalCourses">0</span><span>Tổng khóa học</span></div>
                    </div>
                    <div class="stat-card"><i class="material-symbols-outlined">group</i>
                        <div><span class="stat-num" id="totalStudents">0</span><span>Tổng học sinh</span></div>
                    </div>
                    <div class="stat-card"><i class="material-symbols-outlined">visibility</i>
                        <div><span class="stat-num" id="totalViews">0</span><span>Tổng lượt xem</span></div>
                    </div>
                </div>
                <h3>Chi tiết từng khóa học</h3>
                <div id="courseStats">
                    <div class="loading-placeholder">Đang tải...</div>
                </div>
            </div>
        </main>
        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
        <script>
            const user = JSON.parse(localStorage.getItem('user') || '{}'); const token = localStorage.getItem('token');
            fetch('/api/courses/teacher/' + (user.id || 0), { headers: { 'Authorization': 'Bearer ' + token } }).then(r => r.json()).then(courses => {
                document.getElementById('totalCourses').textContent = courses.length;
                document.getElementById('totalViews').textContent = courses.reduce((s, c) => s + (c.views || 0), 0).toLocaleString();
                document.getElementById('totalStudents').textContent = courses.reduce((s, c) => s + (c.enrollmentCount || 0), 0);
                document.getElementById('courseStats').innerHTML = courses.map(c => `<div class="stat-row"><h4>${c.title}</h4><div class="stat-details"><span><i class="material-symbols-outlined">visibility</i> ${(c.views || 0).toLocaleString()}</span><span><i class="material-symbols-outlined">group</i> ${c.enrollmentCount || 0} học sinh</span><span><i class="material-symbols-outlined">star</i> ${c.averageRating ? c.averageRating.toFixed(1) : 'N/A'}</span><span><i class="material-symbols-outlined">menu_book</i> ${c.lessonCount || 0} bài</span></div></div>`).join('');
            });
        </script>
    </body>

    </html>