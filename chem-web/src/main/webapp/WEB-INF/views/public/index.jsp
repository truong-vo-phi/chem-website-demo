<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <meta name="description"
                content="Hóa Học Education - Nền tảng học tập Hóa học trực tuyến hàng đầu Việt Nam">
            <title>Hóa Học Education - Trang chủ</title>
            <link rel="stylesheet"
                href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap">
            <link rel="stylesheet"
                href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@24,400,0,0" />
            <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/dark-mode.css">
        </head>

        <body>
            <jsp:include page="../shared/header.jsp">
                <jsp:param name="page" value="home" />
            </jsp:include>

            <main class="main-content">
                <div class="container">
                    <!-- Announcement Bar -->
                    <div class="announcement-bar">
                        <i class="material-symbols-outlined pulse">local_fire_department</i>
                        <span><strong>Tin mới:</strong> Khai Giảng Khóa Live Luyện Đề Mục Tiêu 9+ Tốt Nghiệp THPT 2024
                            &gt;&gt; <a href="#">Xem ngay</a></span>
                    </div>

                    <div class="grid-layout">
                        <jsp:include page="../shared/sidebar.jsp" />

                        <div class="main-area">
                            <!-- Hero Banner -->
                            <div class="hero-banner">
                                <img src="https://picsum.photos/seed/chemistry/1200/600" alt="Hóa học" class="hero-bg">
                                <div class="hero-overlay">
                                    <span class="badge-highlight">Nổi bật 2024</span>
                                    <h1>Luyện đề Hóa học <span class="text-accent">Mục tiêu 9+</span> THPT Quốc Gia</h1>
                                    <p>Chương trình giảng dạy chuyên sâu bởi các chuyên gia hàng đầu, bám sát cấu trúc
                                        đề minh họa mới nhất.</p>
                                    <div class="hero-actions">
                                        <a href="#" class="btn-primary"><i
                                                class="material-symbols-outlined">play_circle</i> Học thử ngay</a>
                                        <a href="${pageContext.request.contextPath}/courses" class="btn-glass">Xem chi
                                            tiết</a>
                                    </div>
                                </div>
                            </div>

                            <!-- Stats -->
                            <div class="stats-bar">
                                <div class="stat-item">
                                    <span class="stat-value">12 Năm</span>
                                    <span class="stat-label">Kinh nghiệm giáo dục</span>
                                </div>
                                <div class="stat-item">
                                    <span class="stat-value">1.500.000+</span>
                                    <span class="stat-label">Học sinh tin tưởng</span>
                                </div>
                                <div class="stat-item">
                                    <span class="stat-value">#1</span>
                                    <span class="stat-label">Nền tảng học Hóa Online</span>
                                </div>
                            </div>

                            <!-- Course Section -->
                            <div class="section-header">
                                <h2><span class="section-bar"></span> Hệ thống bài giảng &amp; Tài liệu</h2>
                                <a href="${pageContext.request.contextPath}/courses" class="link-more">Xem tất cả <i
                                        class="material-symbols-outlined">arrow_forward</i></a>
                            </div>
                            <div class="course-grid" id="courseGrid">
                                <div class="loading-placeholder">Đang tải khóa học...</div>
                            </div>

                            <!-- Feedback Section -->
                            <div class="feedback-section">
                                <div class="feedback-info">
                                    <h3>Góp ý cho chúng mình</h3>
                                    <p>Trải nghiệm của bạn là ưu tiên hàng đầu. Hãy để lại nhận xét để chúng mình hoàn
                                        thiện nền tảng hơn mỗi ngày.</p>
                                </div>
                                <form class="feedback-form" id="feedbackForm">
                                    <input type="text" placeholder="Họ tên của bạn" required>
                                    <textarea placeholder="Lời góp ý chân thành..." rows="3" required></textarea>
                                    <button type="submit" class="btn-primary full-width">Gửi góp ý ngay</button>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </main>

            <jsp:include page="../shared/footer.jsp" />
            <jsp:include page="../shared/dark-mode-script.jsp" />
            <script src="${pageContext.request.contextPath}/assets/js/main.js"></script>
        </body>

        </html>