<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Đánh giá khóa học</title>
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
                <h1><i class="material-symbols-outlined">rate_review</i> Đánh Giá Khóa Học</h1>
                <form id="feedbackForm" class="feedback-form-page" onsubmit="submitFeedback(event)">
                    <div class="form-group"><label>Chọn khóa học</label><select id="courseSelect" required>
                            <option value="">-- Chọn khóa học --</option>
                        </select></div>
                    <div class="form-group"><label>Đánh giá (1-5 sao)</label>
                        <div class="star-rating" id="starRating"></div><input type="hidden" id="ratingValue" value="5">
                    </div>
                    <div class="form-group"><label>Nhận xét</label><textarea id="commentText" rows="4"
                            placeholder="Chia sẻ trải nghiệm của bạn..."></textarea></div>
                    <div id="feedbackMsg" style="display:none;"></div><button type="submit" class="btn-primary">Gửi đánh
                        giá</button>
                </form>
            </div>
        </main>
        <jsp:include page="../shared/footer.jsp" />
        <jsp:include page="../shared/dark-mode-script.jsp" />
        <script>
            const user = JSON.parse(localStorage.getItem('user') || '{}');
            // Load enrolled courses
            fetch('/api/enrollments/user/' + (user.id || 0), { headers: { 'Authorization': 'Bearer ' + localStorage.getItem('token') } })
                .then(r => r.json()).then(enrollments => {
                    const sel = document.getElementById('courseSelect');
                    enrollments.forEach(e => { const opt = document.createElement('option'); opt.value = e.courseId; opt.textContent = e.courseTitle; sel.appendChild(opt); });
                });
            // Star rating
            const starContainer = document.getElementById('starRating');
            for (let i = 1; i <= 5; i++) {
                const star = document.createElement('span');
                star.className = 'star active'; star.textContent = '★'; star.onclick = () => { document.getElementById('ratingValue').value = i; document.querySelectorAll('.star').forEach((s, idx) => s.classList.toggle('active', idx < i)); };
                starContainer.appendChild(star);
            }
            function submitFeedback(e) {
                e.preventDefault();
                fetch('/api/feedbacks', {
                    method: 'POST', headers: { 'Content-Type': 'application/json', 'Authorization': 'Bearer ' + localStorage.getItem('token') },
                    body: JSON.stringify({ userId: user.id, courseId: parseInt(document.getElementById('courseSelect').value), rating: parseInt(document.getElementById('ratingValue').value), comment: document.getElementById('commentText').value })
                }).then(r => r.json()).then(() => { const msg = document.getElementById('feedbackMsg'); msg.className = 'success-message'; msg.textContent = 'Gửi đánh giá thành công!'; msg.style.display = 'block'; })
                    .catch(() => { const msg = document.getElementById('feedbackMsg'); msg.className = 'error-message'; msg.textContent = 'Có lỗi xảy ra!'; msg.style.display = 'block'; });
            }
        </script>
    </body>

    </html>