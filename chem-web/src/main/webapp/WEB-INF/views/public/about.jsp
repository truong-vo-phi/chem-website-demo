<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Giới thiệu - Hóa Học Education</title>
        <link rel="stylesheet"
            href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap">
        <link rel="stylesheet"
            href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@24,400,0,0" />
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/dark-mode.css">
    </head>

    <body>
        <jsp:include page="../shared/header.jsp">
            <jsp:param name="page" value="about" />
        </jsp:include>

        <main class="main-content">
            <div class="container">
                <!-- Hero -->
                <div class="about-hero">
                    <h1>Về <span class="text-primary">Hóa Học</span> Education</h1>
                    <p>Nền tảng giáo dục Hóa học trực tuyến hàng đầu Việt Nam, đồng hành cùng hơn 1.5 triệu học sinh
                        trên hành trình chinh phục kiến thức.</p>
                </div>

                <!-- Mission -->
                <div class="about-grid">
                    <div class="about-card">
                        <i class="material-symbols-outlined text-primary">target</i>
                        <h3>Sứ mệnh</h3>
                        <p>Mang đến cơ hội học tập Hóa học chất lượng cao, dễ tiếp cận cho mọi học sinh Việt Nam, bất kể
                            hoàn cảnh.</p>
                    </div>
                    <div class="about-card">
                        <i class="material-symbols-outlined text-primary">visibility</i>
                        <h3>Tầm nhìn</h3>
                        <p>Trở thành nền tảng giáo dục Hóa học số 1 Đông Nam Á, đào tạo thế hệ khoa học gia tương lai.
                        </p>
                    </div>
                    <div class="about-card">
                        <i class="material-symbols-outlined text-primary">favorite</i>
                        <h3>Giá trị cốt lõi</h3>
                        <p>Chất lượng - Sáng tạo - Tận tâm. Mỗi bài giảng đều được biên soạn tỉ mỉ bởi các chuyên gia
                            hàng đầu.</p>
                    </div>
                </div>

                <!-- Team -->
                <div class="about-section">
                    <h2>Đội Ngũ Giảng Viên</h2>
                    <div class="team-grid">
                        <div class="team-card">
                            <img src="https://picsum.photos/seed/teacher1/200/200" alt="Thầy Quang Tùng">
                            <h4>Thầy Quang Tùng</h4>
                            <p>ThS. Hóa học - ĐH KHTN</p>
                            <span>12 năm kinh nghiệm</span>
                        </div>
                        <div class="team-card">
                            <img src="https://picsum.photos/seed/teacher2/200/200" alt="Cô Minh Anh">
                            <h4>Cô Minh Anh</h4>
                            <p>TS. Hóa Hữu cơ - ĐH Bách Khoa</p>
                            <span>10 năm kinh nghiệm</span>
                        </div>
                        <div class="team-card">
                            <img src="https://picsum.photos/seed/teacher3/200/200" alt="Cô Hương Giang">
                            <h4>Cô Hương Giang</h4>
                            <p>ThS. Hóa Phân tích - ĐH Y Hà Nội</p>
                            <span>8 năm kinh nghiệm</span>
                        </div>
                        <div class="team-card">
                            <img src="https://picsum.photos/seed/teacher4/200/200" alt="Thầy Văn Đức">
                            <h4>Thầy Văn Đức</h4>
                            <p>PGS.TS Hóa Vô cơ - ĐH Sư Phạm</p>
                            <span>15 năm kinh nghiệm</span>
                        </div>
                    </div>
                </div>
            </div>
        </main>

        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
    </body>

    </html>