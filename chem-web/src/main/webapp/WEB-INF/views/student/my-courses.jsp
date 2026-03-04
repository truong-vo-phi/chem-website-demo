<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Khóa học của tôi - Học sinh</title>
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
                <h1><i class="material-symbols-outlined">collections_bookmark</i> Khóa Học Của Tôi</h1>
                <div class="tabs"><button class="tab active" onclick="filterTab('all',this)">Tất cả</button><button
                        class="tab" onclick="filterTab('ACTIVE',this)">Đang học</button><button class="tab"
                        onclick="filterTab('COMPLETED',this)">Hoàn thành</button></div>
                <div id="myCoursesList" class="course-list">
                    <div class="loading-placeholder">Đang tải...</div>
                </div>
            </div>
        </main>
        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
        <script>
            let allEnrollments = [];
            const user = JSON.parse(localStorage.getItem('user') || '{}');
            if (user.id) {
                fetch('/api/enrollments/user/' + user.id, { headers: { 'Authorization': 'Bearer ' + localStorage.getItem('token') } })
                    .then(r => r.json()).then(data => { allEnrollments = data; renderEnrollments(data); });
            }
            function renderEnrollments(list) {
                const container = document.getElementById('myCoursesList');
                if (!list.length) { container.innerHTML = '<div class="empty-state"><i class="material-symbols-outlined">inbox</i><p>Chưa có khóa học nào.</p></div>'; return; }
                container.innerHTML = list.map(e => `<div class="enrollment-card"><div class="enrollment-info"><h4>${e.courseTitle}</h4><div class="progress-bar"><div class="progress-fill" style="width:${e.progress}%"></div></div><span>${e.progress}% - ${e.status === 'COMPLETED' ? 'Hoàn thành' : 'Đang học'}</span></div><a href="/student/learn?courseId=${e.courseId}" class="btn-sm">Tiếp tục học</a></div>`).join('');
            }
            function filterTab(status, btn) {
                document.querySelectorAll('.tab').forEach(t => t.classList.remove('active'));
                btn.classList.add('active');
                renderEnrollments(status === 'all' ? allEnrollments : allEnrollments.filter(e => e.status === status));
            }
        </script>
    </body>

    </html>