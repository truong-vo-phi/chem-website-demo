<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Bảng điều khiển - Học sinh</title>
        <link rel="stylesheet"
            href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap">
        <link rel="stylesheet"
            href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@24,400,0,0" />
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/dark-mode.css">
    </head>

    <body>
        <jsp:include page="../shared/header.jsp">
            <jsp:param name="page" value="student" />
        </jsp:include>
        <main class="main-content">
            <div class="container">
                <div class="dashboard-header">
                    <h1><i class="material-symbols-outlined">dashboard</i> Bảng Điều Khiển</h1>
                    <p>Chào mừng bạn quay lại, <span id="studentName">Học sinh</span></p>
                </div>
                <div class="dashboard-stats">
                    <div class="stat-card"><i class="material-symbols-outlined">school</i>
                        <div><span class="stat-num" id="enrolledCount">0</span><span>Khóa học đã đăng ký</span></div>
                    </div>
                    <div class="stat-card"><i class="material-symbols-outlined">check_circle</i>
                        <div><span class="stat-num" id="completedCount">0</span><span>Đã hoàn thành</span></div>
                    </div>
                    <div class="stat-card"><i class="material-symbols-outlined">trending_up</i>
                        <div><span class="stat-num" id="avgProgress">0%</span><span>Tiến độ trung bình</span></div>
                    </div>
                    <div class="stat-card"><i class="material-symbols-outlined">workspace_premium</i>
                        <div><span class="stat-num" id="certCount">0</span><span>Chứng chỉ</span></div>
                    </div>
                </div>
                <h3>Khóa học đang học</h3>
                <div class="course-grid" id="myCoursesGrid">
                    <div class="loading-placeholder">Đang tải...</div>
                </div>
            </div>
        </main>
        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
        <script src="${pageContext.request.contextPath}/assets/js/main.js"></script>
        <script>
            const user = JSON.parse(localStorage.getItem('user') || '{}');
            if (user.fullName) document.getElementById('studentName').textContent = user.fullName;
            if (user.id) {
                fetch('/api/enrollments/user/' + user.id, {
                    headers: { 'Authorization': 'Bearer ' + localStorage.getItem('token') }
                }).then(r => r.json()).then(enrollments => {
                    document.getElementById('enrolledCount').textContent = enrollments.length;
                    document.getElementById('completedCount').textContent = enrollments.filter(e => e.status === 'COMPLETED').length;
                    const avg = enrollments.length ? Math.round(enrollments.reduce((s, e) => s + e.progress, 0) / enrollments.length) : 0;
                    document.getElementById('avgProgress').textContent = avg + '%';
                }).catch(() => { });
            }
        </script>
    </body>

    </html>