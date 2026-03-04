<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Chứng chỉ</title>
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
                <h1><i class="material-symbols-outlined">workspace_premium</i> Chứng Chỉ Của Tôi</h1>
                <p>Các khóa học đã hoàn thành và nhận chứng chỉ.</p>
                <div id="certList" class="cert-grid">
                    <div class="loading-placeholder">Đang tải...</div>
                </div>
            </div>
        </main>
        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
        <script>
            const user = JSON.parse(localStorage.getItem('user') || '{}');
            if (user.id) {
                fetch('/api/enrollments/user/' + user.id, { headers: { 'Authorization': 'Bearer ' + localStorage.getItem('token') } })
                    .then(r => r.json()).then(enrollments => {
                        const completed = enrollments.filter(e => e.status === 'COMPLETED');
                        const container = document.getElementById('certList');
                        if (!completed.length) { container.innerHTML = '<div class="empty-state"><i class="material-symbols-outlined">workspace_premium</i><p>Hoàn thành khóa học để nhận chứng chỉ!</p></div>'; return; }
                        container.innerHTML = completed.map(e => `<div class="cert-card"><i class="material-symbols-outlined cert-icon">verified</i><h4>${e.courseTitle}</h4><p>Hoàn thành: ${new Date(e.completedAt).toLocaleDateString('vi-VN')}</p><button class="btn-sm">Tải chứng chỉ</button></div>`).join('');
                    });
            }
        </script>
    </body>

    </html>