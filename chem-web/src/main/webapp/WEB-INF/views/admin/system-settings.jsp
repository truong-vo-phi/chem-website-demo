<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Cài đặt hệ thống - Admin</title>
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
                <h1><i class="material-symbols-outlined">settings</i> Cài Đặt Hệ Thống</h1>
                <div class="settings-grid">
                    <div class="settings-card">
                        <h3><i class="material-symbols-outlined">palette</i> Giao diện</h3>
                        <div class="form-group"><label>Dark Mode mặc định</label><select>
                                <option>Tắt</option>
                                <option>Bật</option>
                            </select></div>
                    </div>
                    <div class="settings-card">
                        <h3><i class="material-symbols-outlined">security</i> Bảo mật</h3>
                        <div class="form-group"><label>JWT Token Expiration (ms)</label><input type="number"
                                value="86400000"></div>
                        <div class="form-group"><label>Số lần đăng nhập sai tối đa</label><input type="number"
                                value="5"></div>
                    </div>
                    <div class="settings-card">
                        <h3><i class="material-symbols-outlined">mail</i> Email</h3>
                        <div class="form-group"><label>SMTP Host</label><input type="text" value="smtp.gmail.com"></div>
                        <div class="form-group"><label>SMTP Port</label><input type="number" value="587"></div>
                    </div>
                    <div class="settings-card">
                        <h3><i class="material-symbols-outlined">storage</i> Hệ thống</h3>
                        <div class="form-group"><label>Max file upload (MB)</label><input type="number" value="50">
                        </div>
                        <div class="form-group"><label>Phiên bản</label><input type="text" value="1.0.0" disabled></div>
                    </div>
                </div>
                <button class="btn-primary" style="margin-top:24px;"><i class="material-symbols-outlined">save</i> Lưu
                    cài đặt</button>
            </div>
        </main>
        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
    </body>

    </html>