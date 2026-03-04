<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Chi tiết khóa học - Hóa Học Education</title>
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
                <div class="course-detail-layout">
                    <!-- Course Info -->
                    <div class="course-detail-main" id="courseDetailMain">
                        <div class="loading-placeholder">Đang tải thông tin khóa học...</div>
                    </div>
                    <!-- Sidebar -->
                    <div class="course-detail-sidebar" id="courseDetailSidebar">
                        <div class="loading-placeholder">Đang tải...</div>
                    </div>
                </div>

                <!-- Lessons List -->
                <div class="lessons-section">
                    <h3><i class="material-symbols-outlined">play_lesson</i> Danh sách bài học</h3>
                    <div id="lessonsList" class="lessons-list">
                        <div class="loading-placeholder">Đang tải bài học...</div>
                    </div>
                </div>

                <!-- Feedbacks -->
                <div class="feedbacks-section">
                    <h3><i class="material-symbols-outlined">reviews</i> Đánh giá từ học sinh</h3>
                    <div id="feedbacksList" class="feedbacks-list">
                        <div class="loading-placeholder">Đang tải đánh giá...</div>
                    </div>
                </div>
            </div>
        </main>

        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
        <script src="${pageContext.request.contextPath}/assets/js/main.js"></script>
        <script>
            const urlParams = new URLSearchParams(window.location.search);
            const courseId = urlParams.get('id');

            if (courseId) {
                // Load course detail
                fetch('/api/courses/' + courseId)
                    .then(r => r.json())
                    .then(course => {
                        document.getElementById('courseDetailMain').innerHTML = `
                        <div class="course-hero-img">
                            <img src="https://picsum.photos/seed/${course.id + 10}/800/400" alt="${course.title}">
                        </div>
                        <h1>${course.title}</h1>
                        <p class="course-desc">${course.description || ''}</p>
                        <div class="course-meta">
                            <span><i class="material-symbols-outlined">visibility</i> ${(course.views || 0).toLocaleString()} lượt xem</span>
                            <span><i class="material-symbols-outlined">schedule</i> ${course.duration || 'N/A'}</span>
                            <span><i class="material-symbols-outlined">star</i> ${course.averageRating ? course.averageRating.toFixed(1) : 'Chưa có'} đánh giá</span>
                        </div>
                    `;
                        document.getElementById('courseDetailSidebar').innerHTML = `
                        <div class="price-card">
                            <div class="price">${course.price > 0 ? course.price.toLocaleString() + 'đ' : 'Miễn phí'}</div>
                            <button class="btn-primary full-width" onclick="enrollCourse(${course.id})">
                                <i class="material-symbols-outlined">school</i> Đăng ký ngay
                            </button>
                            <ul class="course-features">
                                <li><i class="material-symbols-outlined">play_lesson</i> ${course.lessonCount || 0} bài học</li>
                                <li><i class="material-symbols-outlined">group</i> ${course.enrollmentCount || 0} học viên</li>
                                <li><i class="material-symbols-outlined">devices</i> Học mọi thiết bị</li>
                                <li><i class="material-symbols-outlined">workspace_premium</i> Chứng chỉ hoàn thành</li>
                            </ul>
                        </div>
                    `;
                        document.title = course.title + ' - Hóa Học Education';
                    }).catch(() => {
                        document.getElementById('courseDetailMain').innerHTML = '<p class="error">Không tìm thấy khóa học.</p>';
                    });

                // Load lessons
                fetch('/api/lessons/course/' + courseId)
                    .then(r => r.json())
                    .then(lessons => {
                        const container = document.getElementById('lessonsList');
                        if (lessons.length === 0) {
                            container.innerHTML = '<p class="empty">Chưa có bài học nào.</p>';
                            return;
                        }
                        container.innerHTML = lessons.map((l, i) => `
                        <div class="lesson-item">
                            <div class="lesson-num">${i + 1}</div>
                            <div class="lesson-info">
                                <h4>${l.title}</h4>
                                <span class="lesson-duration"><i class="material-symbols-outlined">schedule</i> ${l.duration || 'N/A'}</span>
                            </div>
                            ${l.isFreePreview ? '<span class="badge-free">Xem trước</span>' : '<i class="material-symbols-outlined">lock</i>'}
                        </div>
                    `).join('');
                    });

                // Load feedbacks
                fetch('/api/feedbacks/course/' + courseId)
                    .then(r => r.json())
                    .then(feedbacks => {
                        const container = document.getElementById('feedbacksList');
                        if (feedbacks.length === 0) {
                            container.innerHTML = '<p class="empty">Chưa có đánh giá nào.</p>';
                            return;
                        }
                        container.innerHTML = feedbacks.map(f => `
                        <div class="feedback-item">
                            <div class="feedback-user">
                                <img src="https://picsum.photos/seed/user${f.userId}/40/40" alt="${f.fullName}" class="avatar">
                                <div>
                                    <strong>${f.fullName || f.username}</strong>
                                    <div class="stars">${'★'.repeat(f.rating)}${'☆'.repeat(5 - f.rating)}</div>
                                </div>
                            </div>
                            <p>${f.comment || ''}</p>
                        </div>
                    `).join('');
                    });
            }

            function enrollCourse(id) {
                const token = localStorage.getItem('token');
                if (!token) {
                    window.location.href = '/login?redirect=/course-detail?id=' + id;
                    return;
                }
                alert('Chức năng đăng ký đang được phát triển!');
            }
        </script>
    </body>

    </html>