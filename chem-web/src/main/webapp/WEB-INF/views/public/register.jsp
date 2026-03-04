<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Đăng ký - Hóa Học Education</title>
        <link rel="stylesheet"
            href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap">
        <link rel="stylesheet"
            href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@24,400,0,0" />
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/dark-mode.css">
    </head>

    <body>
        <jsp:include page="../shared/header.jsp">
            <jsp:param name="page" value="register" />
        </jsp:include>

        <main class="main-content">
            <div class="container">
                <div class="auth-container">
                    <div class="auth-card">
                        <div class="auth-header">
                            <div class="auth-icon"><i class="material-symbols-outlined">person_add</i></div>
                            <h1>Đăng Ký Tài Khoản</h1>
                            <p>Tham gia cộng đồng học Hóa học cùng hàng triệu học sinh</p>
                        </div>
                        <form id="registerForm" class="auth-form" onsubmit="handleRegister(event)">
                            <div class="form-group">
                                <label for="fullName"><i class="material-symbols-outlined">badge</i> Họ và tên</label>
                                <input type="text" id="fullName" name="fullName" required placeholder="Nguyễn Văn A">
                            </div>
                            <div class="form-group">
                                <label for="username"><i class="material-symbols-outlined">person</i> Tên đăng
                                    nhập</label>
                                <input type="text" id="username" name="username" required placeholder="nguyenvana">
                            </div>
                            <div class="form-group">
                                <label for="email"><i class="material-symbols-outlined">mail</i> Email</label>
                                <input type="email" id="email" name="email" required placeholder="email@example.com">
                            </div>
                            <div class="form-group">
                                <label for="password"><i class="material-symbols-outlined">lock</i> Mật khẩu</label>
                                <input type="password" id="password" name="password" required
                                    placeholder="Ít nhất 6 ký tự" minlength="6">
                            </div>
                            <div class="form-group">
                                <label for="confirmPassword"><i class="material-symbols-outlined">lock</i> Xác nhận mật
                                    khẩu</label>
                                <input type="password" id="confirmPassword" required placeholder="Nhập lại mật khẩu">
                            </div>
                            <div id="registerError" class="error-message" style="display:none;"></div>
                            <div id="registerSuccess" class="success-message" style="display:none;"></div>
                            <button type="submit" class="btn-primary full-width" id="registerBtn">
                                <i class="material-symbols-outlined">person_add</i> Đăng Ký
                            </button>
                        </form>
                        <div class="auth-footer">
                            <p>Đã có tài khoản? <a href="${pageContext.request.contextPath}/login">Đăng nhập</a></p>
                        </div>
                    </div>
                </div>
            </div>
        </main>

        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
        <script src="${pageContext.request.contextPath}/assets/js/validation.js"></script>
        <script>
            function handleRegister(e) {
                e.preventDefault();
                const fullName = document.getElementById('fullName').value;
                const username = document.getElementById('username').value;
                const email = document.getElementById('email').value;
                const password = document.getElementById('password').value;
                const confirmPassword = document.getElementById('confirmPassword').value;
                const errorDiv = document.getElementById('registerError');
                const successDiv = document.getElementById('registerSuccess');

                errorDiv.style.display = 'none';
                successDiv.style.display = 'none';

                if (password !== confirmPassword) {
                    errorDiv.textContent = 'Mật khẩu xác nhận không khớp!';
                    errorDiv.style.display = 'block';
                    return;
                }

                fetch('/api/auth/register', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify({ fullName, username, email, password })
                })
                    .then(r => r.json())
                    .then(data => {
                        if (data.id) {
                            successDiv.textContent = 'Đăng ký thành công! Đang chuyển hướng...';
                            successDiv.style.display = 'block';
                            setTimeout(() => window.location.href = '/login', 2000);
                        } else {
                            throw new Error(data.message || 'Đăng ký thất bại');
                        }
                    })
                    .catch(err => {
                        errorDiv.textContent = err.message;
                        errorDiv.style.display = 'block';
                    });
            }
        </script>
    </body>

    </html>