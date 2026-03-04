<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Tìm kiếm - Hóa Học Education</title>
        <link rel="stylesheet"
            href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap">
        <link rel="stylesheet"
            href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@24,400,0,0" />
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/dark-mode.css">
    </head>

    <body>
        <jsp:include page="../shared/header.jsp">
            <jsp:param name="page" value="search" />
        </jsp:include>

        <main class="main-content">
            <div class="container">
                <div class="search-page">
                    <h1><i class="material-symbols-outlined">search</i> Kết quả tìm kiếm</h1>
                    <p id="searchInfo">Đang tìm kiếm...</p>
                    <div class="course-grid" id="searchResults">
                        <div class="loading-placeholder">Đang tải...</div>
                    </div>
                </div>
            </div>
        </main>

        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
        <script src="${pageContext.request.contextPath}/assets/js/main.js"></script>
        <script>
            const keyword = new URLSearchParams(window.location.search).get('keyword') || '';
            document.getElementById('searchInfo').textContent = keyword
                ? `Kết quả cho: "${keyword}"`
                : 'Vui lòng nhập từ khóa tìm kiếm';

            if (keyword) {
                fetch('/api/courses/search?keyword=' + encodeURIComponent(keyword))
                    .then(r => r.json())
                    .then(courses => {
                        const grid = document.getElementById('searchResults');
                        if (courses.length === 0) {
                            grid.innerHTML = '<div class="empty-state"><i class="material-symbols-outlined">search_off</i><p>Không tìm thấy khóa học phù hợp.</p></div>';
                            return;
                        }
                        document.getElementById('searchInfo').textContent = `Tìm thấy ${courses.length} khóa học cho "${keyword}"`;
                        grid.innerHTML = courses.map(c => createCourseCard(c)).join('');
                    });
            }
        </script>
    </body>

    </html>