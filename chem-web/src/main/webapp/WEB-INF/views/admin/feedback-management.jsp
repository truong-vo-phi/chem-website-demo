<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Quản lý đánh giá - Admin</title>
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
                <h1><i class="material-symbols-outlined">reviews</i> Quản Lý Đánh Giá</h1>
                <div id="feedbacksContainer">
                    <div class="loading-placeholder">Đang tải...</div>
                </div>
            </div>
        </main>
        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
        <script>
            const token = localStorage.getItem('token');
            fetch('/api/feedbacks', { headers: { 'Authorization': 'Bearer ' + token } }).then(r => r.json()).then(feedbacks => {
                document.getElementById('feedbacksContainer').innerHTML = feedbacks.length ? '<table class="data-table"><thead><tr><th>ID</th><th>Học sinh</th><th>Khóa học</th><th>Đánh giá</th><th>Nhận xét</th><th>Hành động</th></tr></thead><tbody>' + feedbacks.map(f => `<tr><td>${f.id}</td><td>${f.fullName || f.username}</td><td>${f.courseTitle}</td><td>${'★'.repeat(f.rating)}${'☆'.repeat(5 - f.rating)}</td><td>${f.comment || '-'}</td><td><button class="btn-icon danger" onclick="deleteFeedback(${f.id})"><i class="material-symbols-outlined">delete</i></button></td></tr>`).join('') + '</tbody></table>' : '<p class="empty">Chưa có đánh giá.</p>';
            });
            function deleteFeedback(id) { if (confirm('Xóa đánh giá?')) { fetch('/api/feedbacks/' + id, { method: 'DELETE', headers: { 'Authorization': 'Bearer ' + token } }).then(() => location.reload()); } }
        </script>
    </body>

    </html>