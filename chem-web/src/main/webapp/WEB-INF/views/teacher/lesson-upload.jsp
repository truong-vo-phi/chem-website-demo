<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Tải bài học - Giáo viên</title>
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
                <h1><i class="material-symbols-outlined">upload_file</i> Tải Bài Học Mới</h1>
                <form id="lessonForm" class="admin-form" onsubmit="saveLesson(event)">
                    <div class="form-group"><label>Khóa học *</label><select id="lessonCourse" required>
                            <option value="">-- Chọn khóa học --</option>
                        </select></div>
                    <div class="form-group"><label>Tiêu đề bài học *</label><input type="text" id="lessonTitle" required
                            placeholder="VD: Bài 1 - Cấu tạo nguyên tử"></div>
                    <div class="form-group"><label>Nội dung</label><textarea id="lessonContent" rows="6"
                            placeholder="Nội dung bài học..."></textarea></div>
                    <div class="form-row">
                        <div class="form-group"><label>Video URL</label><input type="url" id="lessonVideo"
                                placeholder="https://..."></div>
                        <div class="form-group"><label>Thời lượng</label><input type="text" id="lessonDuration"
                                placeholder="30 phút"></div>
                        <div class="form-group"><label>Thứ tự</label><input type="number" id="lessonOrder" value="0"
                                min="0"></div>
                    </div>
                    <div class="form-group"><label><input type="checkbox" id="lessonFreePreview"> Cho phép xem trước
                            miễn phí</label></div>
                    <div id="lessonMsg" style="display:none;"></div>
                    <button type="submit" class="btn-primary"><i class="material-symbols-outlined">save</i> Lưu bài
                        học</button>
                </form>
            </div>
        </main>
        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
        <script>
            const user = JSON.parse(localStorage.getItem('user') || '{}');
            fetch('/api/courses/teacher/' + (user.id || 0), { headers: { 'Authorization': 'Bearer ' + localStorage.getItem('token') } }).then(r => r.json()).then(courses => { const sel = document.getElementById('lessonCourse'); courses.forEach(c => { const opt = document.createElement('option'); opt.value = c.id; opt.textContent = c.title; sel.appendChild(opt); }); });
            function saveLesson(e) {
                e.preventDefault(); const body = { title: document.getElementById('lessonTitle').value, content: document.getElementById('lessonContent').value, videoUrl: document.getElementById('lessonVideo').value, duration: document.getElementById('lessonDuration').value, sortOrder: parseInt(document.getElementById('lessonOrder').value) || 0, isFreePreview: document.getElementById('lessonFreePreview').checked, course: { id: parseInt(document.getElementById('lessonCourse').value) } };
                fetch('/api/lessons', { method: 'POST', headers: { 'Content-Type': 'application/json', 'Authorization': 'Bearer ' + localStorage.getItem('token') }, body: JSON.stringify(body) }).then(r => r.json()).then(() => { const msg = document.getElementById('lessonMsg'); msg.className = 'success-message'; msg.textContent = 'Tạo bài học thành công!'; msg.style.display = 'block'; });
            }
        </script>
    </body>

    </html>