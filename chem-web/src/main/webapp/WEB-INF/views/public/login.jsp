<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Đăng nhập - Hóa Học Education</title>
        <link rel="stylesheet"
            href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap">
        <link rel="stylesheet"
            href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@24,400,0,0" />
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/dark-mode.css">
    </head>

    <body>
        <jsp:include page="../shared/header.jsp">
            <jsp:param name="page" value="login" />
        </jsp:include>

        <main class="main-content">
            <div class="container">
                <div class="auth-container">
                    <div class="auth-card">
                        <div class="auth-header">
                            <div class="auth-icon"><i class="material-symbols-outlined">login</i></div>
                            <h1>Đăng Nhập</h1>
                            <p>Chào mừng bạn quay trở lại!</p>
                        </div>
                        <form id="loginForm" class="auth-form" onsubmit="handleLogin(event)">
                            <div class="form-group">
                                <label for="username"><i class="material-symbols-outlined">person</i> Tên đăng
                                    nhập</label>
                                <input type="text" id="username" name="username" required
                                    placeholder="Nhập tên đăng nhập">
                            </div>
                            <div class="form-group">
                                <label for="password"><i class="material-symbols-outlined">lock</i> Mật khẩu</label>
                                <input type="password" id="password" name="password" required
                                    placeholder="Nhập mật khẩu">
                            </div>
                            <div class="form-options">
                                <label class="checkbox-label">
                                    <input type="checkbox" name="remember"> Ghi nhớ đăng nhập
                                </label>
                                <a href="#" class="forgot-link">Quên mật khẩu?</a>
                            </div>
                            <div id="loginError" class="error-message" style="display:none;"></div>
                            <button type="submit" class="btn-primary full-width" id="loginBtn">
                                <i class="material-symbols-outlined">login</i> Đăng Nhập
                            </button>
                        </form>
                        <div class="auth-footer">
                            <p>Chưa có tài khoản? <a href="${pageContext.request.contextPath}/register">Đăng ký ngay</a>
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </main>

        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
        <script src="${pageContext.request.contextPath}/assets/js/validation.js"></script>
        <script>
            function handleLogin(e) {
                e.preventDefault();
                const username = document.getElementById('username').value;
                const password = document.getElementById('password').value;
                const errorDiv = document.getElementById('loginError');
                const btn = document.getElementById('loginBtn');

                btn.disabled = true;
                btn.innerHTML = '<i class="material-symbols-outlined spin">progress_activity</i> Đang xử lý...';

                fetch('/api/auth/login', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify({ username, password })
                })
                    .then(r => r.json())
                    .then(data => {
                        if (data.token) {
                            localStorage.setItem('token', data.token);
                            localStorage.setItem('user', JSON.stringify(data.user));
                            document.cookie = "jwtToken=" + data.token + "; path=/; max-age=86400";
                            const redirect = new URLSearchParams(window.location.search).get('redirect');
                            window.location.href = redirect || '/student/dashboard';
                        } else {
                            throw new Error(data.message || 'Đăng nhập thất bại');
                        }
                    })
                    .catch(err => {
                        errorDiv.textContent = err.message || 'Sai tên đăng nhập hoặc mật khẩu!';
                        errorDiv.style.display = 'block';
                        btn.disabled = false;
                        btn.innerHTML = '<i class="material-symbols-outlined">login</i> Đăng Nhập';
                    });
            }
        </script>
    </body>

    </html>