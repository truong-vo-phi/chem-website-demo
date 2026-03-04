<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Liên hệ - Hóa Học Education</title>
        <link rel="stylesheet"
            href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap">
        <link rel="stylesheet"
            href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@24,400,0,0" />
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/dark-mode.css">
    </head>

    <body>
        <jsp:include page="../shared/header.jsp">
            <jsp:param name="page" value="contact" />
        </jsp:include>

        <main class="main-content">
            <div class="container">
                <div class="contact-layout">
                    <div class="contact-info">
                        <h1>Liên Hệ Với Chúng Tôi</h1>
                        <p>Bạn cần hỗ trợ? Hãy liên hệ qua các kênh bên dưới hoặc gửi tin nhắn trực tiếp.</p>
                        <div class="contact-cards">
                            <div class="contact-card">
                                <i class="material-symbols-outlined">call</i>
                                <h4>Hotline</h4>
                                <p>1900 6933</p>
                                <span>8:00 - 22:00 hàng ngày</span>
                            </div>
                            <div class="contact-card">
                                <i class="material-symbols-outlined">mail</i>
                                <h4>Email</h4>
                                <p>hotro@hoahoc.edu.vn</p>
                                <span>Phản hồi trong 24h</span>
                            </div>
                            <div class="contact-card">
                                <i class="material-symbols-outlined">location_on</i>
                                <h4>Địa chỉ</h4>
                                <p>Tòa nhà TechCenter</p>
                                <span>Cầu Giấy, Hà Nội</span>
                            </div>
                        </div>
                    </div>
                    <div class="contact-form-area">
                        <form class="contact-form" id="contactForm">
                            <h3>Gửi Tin Nhắn</h3>
                            <div class="form-group">
                                <input type="text" placeholder="Họ và tên" required>
                            </div>
                            <div class="form-group">
                                <input type="email" placeholder="Email" required>
                            </div>
                            <div class="form-group">
                                <input type="text" placeholder="Chủ đề">
                            </div>
                            <div class="form-group">
                                <textarea placeholder="Nội dung tin nhắn..." rows="5" required></textarea>
                            </div>
                            <button type="submit" class="btn-primary full-width">
                                <i class="material-symbols-outlined">send</i> Gửi Tin Nhắn
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </main>

        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
    </body>

    </html>