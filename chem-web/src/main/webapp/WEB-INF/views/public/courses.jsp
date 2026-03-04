<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta name="description" content="Khám phá tất cả khóa học Hóa học từ lớp 10 đến đại học">
        <title>Khóa học - Hóa Học Education</title>
        <link rel="stylesheet"
            href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap">
        <link rel="stylesheet"
            href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@24,400,0,0" />
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/dark-mode.css">
    </head>

    <body>
        <jsp:include page="../shared/header.jsp">
            <jsp:param name="page" value="courses" />
        </jsp:include>

        <main class="main-content">
            <div class="container">
                <div class="grid-layout">
                    <jsp:include page="../shared/sidebar.jsp" />
                    <div class="main-area">
                        <div class="page-title-area">
                            <div>
                                <h1>Tất cả khóa học</h1>
                                <p id="courseCount">Khám phá các khóa học từ lớp 10 đến đại học</p>
                            </div>
                            <select id="sortSelect" class="form-select" onchange="loadCourses()">
                                <option value="newest">Mới nhất</option>
                                <option value="popular">Phổ biến nhất</option>
                                <option value="free">Miễn phí</option>
                                <option value="paid">Có phí</option>
                            </select>
                        </div>

                        <!-- Category Cards -->
                        <div class="category-cards" id="categoryCards"></div>

                        <!-- Course Grid -->
                        <h3 class="sub-heading"><span class="section-bar-sm"></span> Tất cả bài giảng &amp; Tài liệu
                        </h3>
                        <div class="course-grid" id="courseGrid">
                            <div class="loading-placeholder">Đang tải...</div>
                        </div>
                        <jsp:include page="../shared/pagination.jsp" />
                    </div>
                </div>
            </div>
        </main>

        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
        <script src="${pageContext.request.contextPath}/assets/js/main.js"></script>
        <script src="${pageContext.request.contextPath}/assets/js/course-filter.js"></script>
    </body>

    </html>