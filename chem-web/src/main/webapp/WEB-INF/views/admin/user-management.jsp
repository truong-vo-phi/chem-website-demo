<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Quản lý người dùng - Admin</title>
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
                <h1><i class="material-symbols-outlined">manage_accounts</i> Quản Lý Người Dùng</h1>
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Username</th>
                            <th>Email</th>
                            <th>Họ tên</th>
                            <th>Vai trò</th>
                            <th>Trạng thái</th>
                            <th>Hành động</th>
                        </tr>
                    </thead>
                    <tbody id="userTableBody">
                        <tr>
                            <td colspan="7">Đang tải...</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </main>
        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
        <script>
            const token = localStorage.getItem('token');
            fetch('/api/users', { headers: { 'Authorization': 'Bearer ' + token } }).then(r => r.json()).then(users => {
                document.getElementById('userTableBody').innerHTML = users.map(u => `<tr><td>${u.id}</td><td>${u.username}</td><td>${u.email}</td><td>${u.fullName || '-'}</td><td><span class="badge">${u.roleName}</span></td><td><span class="badge-${u.enabled ? 'active' : 'inactive'}">${u.enabled ? 'Hoạt động' : 'Bị khóa'}</span></td><td><button class="btn-icon" onclick="toggleUser(${u.id})"><i class="material-symbols-outlined">${u.enabled ? 'block' : 'check_circle'}</i></button><button class="btn-icon danger" onclick="deleteUser(${u.id})"><i class="material-symbols-outlined">delete</i></button></td></tr>`).join('');
            });
            function toggleUser(id) { fetch('/api/users/' + id + '/toggle-status', { method: 'PUT', headers: { 'Authorization': 'Bearer ' + token } }).then(() => location.reload()); }
            function deleteUser(id) { if (confirm('Xóa người dùng này?')) { fetch('/api/users/' + id, { method: 'DELETE', headers: { 'Authorization': 'Bearer ' + token } }).then(() => location.reload()); } }
        </script>
    </body>

    </html>