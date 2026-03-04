<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Học bài - Hóa Học Education</title>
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
                <div class="learn-layout">
                    <div class="lesson-content" id="lessonContent">
                        <div class="loading-placeholder">Đang tải bài học...</div>
                    </div>
                    <div class="lesson-sidebar">
                        <h3>Danh sách bài học</h3>
                        <div id="lessonList" class="lesson-nav">
                            <div class="loading-placeholder">Đang tải...</div>
                        </div>
                    </div>
                </div>
            </div>
        </main>
        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
        <script>
            const courseId = new URLSearchParams(window.location.search).get('courseId');
            if (courseId) {
                fetch('/api/lessons/course/' + courseId, { headers: { 'Authorization': 'Bearer ' + localStorage.getItem('token') } })
                    .then(r => r.json()).then(lessons => {
                        const list = document.getElementById('lessonList');
                        list.innerHTML = lessons.map((l, i) => `<button class="lesson-nav-item ${i === 0 ? 'active' : ''}" onclick="loadLesson(${l.id}, this)"><span class="lesson-num">${i + 1}</span>${l.title}</button>`).join('');
                        if (lessons.length > 0) loadLesson(lessons[0].id);
                    });
            }
            function loadLesson(id, btn) {
                if (btn) { document.querySelectorAll('.lesson-nav-item').forEach(b => b.classList.remove('active')); btn.classList.add('active'); }
                fetch('/api/lessons/' + id, { headers: { 'Authorization': 'Bearer ' + localStorage.getItem('token') } })
                    .then(r => r.json()).then(lesson => {
                        document.getElementById('lessonContent').innerHTML = `
            <h2>${lesson.title}</h2>
            ${lesson.videoUrl ? `<div class="video-container"><video controls src="${lesson.videoUrl}" style="width:100%;border-radius:12px;"></video></div>` : ''}
            <div class="lesson-text">${lesson.content || '<p>Chưa có nội dung cho bài học này.</p>'}</div>
            <div class="lesson-meta"><span><i class="material-symbols-outlined">schedule</i> ${lesson.duration || 'N/A'}</span></div>`;
                    });
            }
        </script>
    </body>

    </html>