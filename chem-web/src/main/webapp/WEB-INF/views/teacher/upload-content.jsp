<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Tạo khóa học - Giáo viên</title>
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
                <h1><i class="material-symbols-outlined">add_circle</i> Tạo / Chỉnh Sửa Khóa Học</h1>
                <form id="courseForm" class="admin-form" onsubmit="saveCourse(event)">
                    <div class="form-group"><label>Tiêu đề khóa học *</label><input type="text" id="courseTitle"
                            required placeholder="VD: Hóa học hữu cơ lớp 11"></div>
                    <div class="form-group"><label>Mô tả</label><textarea id="courseDesc" rows="4"
                            placeholder="Mô tả chi tiết khóa học..."></textarea></div>
                    <div class="form-row">
                        <div class="form-group"><label>Danh mục</label><select id="courseCat">
                                <option value="">-- Chọn --</option>
                            </select></div>
                        <div class="form-group"><label>Giá (VNĐ)</label><input type="number" id="coursePrice" value="0"
                                min="0"></div>
                        <div class="form-group"><label>Thời lượng</label><input type="text" id="courseDuration"
                                placeholder="VD: 60 phút"></div>
                    </div>
                    <div class="form-group"><label>Ảnh thumbnail</label><input type="file" id="courseThumbnail"
                            accept="image/*"></div>
                    <div id="courseMsg" style="display:none;"></div>
                    <button type="submit" class="btn-primary"><i class="material-symbols-outlined">save</i> Lưu khóa
                        học</button>
                </form>
            </div>
        </main>
        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
        <script>
            fetch('/api/categories').then(r => r.json()).then(cats => { const sel = document.getElementById('courseCat'); cats.forEach(c => { const opt = document.createElement('option'); opt.value = c.id; opt.textContent = c.name; sel.appendChild(opt); }); });
            function saveCourse(e) {
                e.preventDefault(); const body = { title: document.getElementById('courseTitle').value, description: document.getElementById('courseDesc').value, price: parseFloat(document.getElementById('coursePrice').value) || 0, duration: document.getElementById('courseDuration').value };
                fetch('/api/courses', { method: 'POST', headers: { 'Content-Type': 'application/json', 'Authorization': 'Bearer ' + localStorage.getItem('token') }, body: JSON.stringify(body) }).then(r => r.json()).then(() => { const msg = document.getElementById('courseMsg'); msg.className = 'success-message'; msg.textContent = 'Tạo khóa học thành công!'; msg.style.display = 'block'; }).catch(() => { const msg = document.getElementById('courseMsg'); msg.className = 'error-message'; msg.textContent = 'Lỗi!'; msg.style.display = 'block'; });
            }
        </script>
    </body>

    </html>