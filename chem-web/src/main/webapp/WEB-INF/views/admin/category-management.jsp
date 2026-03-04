<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Quản lý danh mục - Admin</title>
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
                <div class="page-title-area">
                    <h1><i class="material-symbols-outlined">category</i> Quản Lý Danh Mục</h1><button
                        class="btn-primary" onclick="document.getElementById('addCatForm').style.display='block'"><i
                            class="material-symbols-outlined">add</i> Thêm mới</button>
                </div>
                <div id="addCatForm" class="admin-form" style="display:none;margin-bottom:24px;">
                    <h3>Thêm danh mục</h3>
                    <div class="form-row">
                        <div class="form-group"><input type="text" id="catName" placeholder="Tên danh mục" required>
                        </div>
                        <div class="form-group"><input type="text" id="catDesc" placeholder="Mô tả"></div>
                        <div class="form-group"><input type="text" id="catIcon" placeholder="Icon (VD: science)"></div>
                    </div><button class="btn-primary" onclick="addCategory()">Lưu</button>
                </div>
                <div id="catContainer">
                    <div class="loading-placeholder">Đang tải...</div>
                </div>
            </div>
        </main>
        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
        <script>
            const token = localStorage.getItem('token'); loadCategories();
            function loadCategories() {
                fetch('/api/categories', { headers: { 'Authorization': 'Bearer ' + token } }).then(r => r.json()).then(cats => {
                    document.getElementById('catContainer').innerHTML = '<table class="data-table"><thead><tr><th>ID</th><th>Icon</th><th>Tên</th><th>Mô tả</th><th>Hành động</th></tr></thead><tbody>' + cats.map(c => `<tr><td>${c.id}</td><td><i class="material-symbols-outlined">${c.iconUrl || 'science'}</i></td><td>${c.name}</td><td>${c.description || '-'}</td><td><button class="btn-icon danger" onclick="deleteCat(${c.id})"><i class="material-symbols-outlined">delete</i></button></td></tr>`).join('') + '</tbody></table>';
                });
            }
            function addCategory() { fetch('/api/categories', { method: 'POST', headers: { 'Content-Type': 'application/json', 'Authorization': 'Bearer ' + token }, body: JSON.stringify({ name: document.getElementById('catName').value, description: document.getElementById('catDesc').value, iconUrl: document.getElementById('catIcon').value }) }).then(() => { loadCategories(); document.getElementById('addCatForm').style.display = 'none'; }); }
            function deleteCat(id) { if (confirm('Xóa?')) { fetch('/api/categories/' + id, { method: 'DELETE', headers: { 'Authorization': 'Bearer ' + token } }).then(() => loadCategories()); } }
        </script>
    </body>

    </html>