<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Hồ sơ cá nhân</title>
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
                <div class="profile-layout">
                    <div class="profile-card">
                        <div class="profile-avatar"><img id="avatarImg" src="https://picsum.photos/seed/default/120/120"
                                alt="Avatar"><button class="btn-sm"
                                onclick="document.getElementById('avatarUpload').click()">Đổi ảnh</button><input
                                type="file" id="avatarUpload" style="display:none" accept="image/*"></div>
                        <h2 id="profileName">Đang tải...</h2>
                        <p id="profileRole" class="badge">Học sinh</p>
                    </div>
                    <div class="profile-form">
                        <h3>Thông tin cá nhân</h3>
                        <form id="profileForm" onsubmit="updateProfile(event)">
                            <div class="form-group"><label>Họ và tên</label><input type="text" id="fullName" required>
                            </div>
                            <div class="form-group"><label>Email</label><input type="email" id="email" disabled></div>
                            <div class="form-group"><label>Số điện thoại</label><input type="tel" id="phone"
                                    placeholder="0912345678"></div>
                            <div class="form-group"><label>Giới thiệu</label><textarea id="bio" rows="3"
                                    placeholder="Viết vài dòng về bạn..."></textarea></div>
                            <div id="profileMsg" class="success-message" style="display:none;"></div><button
                                type="submit" class="btn-primary">Cập nhật</button>
                        </form>
                    </div>
                </div>
            </div>
        </main>
        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
        <script>
            const user = JSON.parse(localStorage.getItem('user') || '{}');
            if (user.id) {
                fetch('/api/users/' + user.id, { headers: { 'Authorization': 'Bearer ' + localStorage.getItem('token') } })
                    .then(r => r.json()).then(u => {
                        document.getElementById('profileName').textContent = u.fullName || u.username;
                        document.getElementById('fullName').value = u.fullName || '';
                        document.getElementById('email').value = u.email || '';
                        document.getElementById('phone').value = u.phone || '';
                        document.getElementById('bio').value = u.bio || '';
                        if (u.avatarUrl) document.getElementById('avatarImg').src = u.avatarUrl;
                    });
            }
            function updateProfile(e) {
                e.preventDefault();
                fetch('/api/users/' + user.id, {
                    method: 'PUT', headers: { 'Content-Type': 'application/json', 'Authorization': 'Bearer ' + localStorage.getItem('token') },
                    body: JSON.stringify({ fullName: document.getElementById('fullName').value, phone: document.getElementById('phone').value, bio: document.getElementById('bio').value })
                }).then(r => r.json()).then(() => { document.getElementById('profileMsg').textContent = 'Cập nhật thành công!'; document.getElementById('profileMsg').style.display = 'block'; });
            }
        </script>
    </body>

    </html>