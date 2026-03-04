<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <title>Chi tiết bài viết - Diễn Đàn</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
        <link rel="stylesheet" href="/assets/css/style.css">
        <style>
            .forum-header {
                background-color: #f8f9fa;
                border-bottom: 1px solid #e9ecef;
                padding: 40px 0 20px 0;
                margin-bottom: 30px;
            }

            .author-box {
                display: flex;
                align-items: center;
                margin-bottom: 20px;
            }

            .author-box img {
                width: 50px;
                height: 50px;
                border-radius: 50%;
                margin-right: 15px;
                border: 2px solid #ddd;
            }

            .post-content-box {
                background: #fff;
                padding: 30px;
                border-radius: 8px;
                box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
                margin-bottom: 30px;
                font-size: 1.1rem;
                line-height: 1.6;
            }

            .comment-box {
                background: #fff;
                padding: 20px;
                border-radius: 8px;
                border-left: 4px solid #0d6efd;
                box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
                margin-bottom: 15px;
            }

            .action-btns button {
                background: none;
                border: none;
                color: #6c757d;
                margin-right: 15px;
                transition: color 0.2s;
            }

            .action-btns button:hover {
                color: #0d6efd;
            }
        </style>
    </head>

    <body>
        <jsp:include page="/WEB-INF/views/shared/header.jsp" />

        <div class="forum-header">
            <div class="container">
                <nav aria-label="breadcrumb">
                    <ol class="breadcrumb">
                        <li class="breadcrumb-item"><a href="/">Trang chủ</a></li>
                        <li class="breadcrumb-item"><a href="/forum">Diễn đàn</a></li>
                        <li class="breadcrumb-item active" aria-current="page">Chi tiết bài viết</li>
                    </ol>
                </nav>
                <h1 class="display-5" id="post-title">Đang tải...</h1>
                <div class="author-box mt-3" id="post-author-info">
                    <img src="/assets/images/placeholder.jpg" alt="Avatar" id="post-author-avatar">
                    <div>
                        <h5 class="mb-0" id="post-author-name">Người dùng</h5>
                        <small class="text-muted" id="post-date">Ngày đăng</small>
                    </div>
                </div>

                <div class="action-btns mt-3" id="post-actions">
                    <button onclick="likePost()" class="text-success"><i class="fas fa-thumbs-up"></i> <span
                            id="post-likes">0</span></button>
                    <button onclick="dislikePost()" class="text-danger"><i class="fas fa-thumbs-down"></i> <span
                            id="post-dislikes">0</span></button>
                    <span class="text-muted"><i class="fas fa-eye"></i> <span id="post-views">0</span> lượt xem</span>
                </div>
            </div>
        </div>

        <div class="container mb-5">
            <div class="row">
                <div class="col-lg-8">
                    <!-- NỘI DUNG CHÍNH -->
                    <div class="post-content-box" id="post-content">
                        <div class="spinner-border text-primary" role="status">
                            <span class="visually-hidden">Loading...</span>
                        </div>
                    </div>

                    <!-- BÌNH LUẬN -->
                    <h4 class="mb-4 border-bottom pb-2">Bình luận (<span id="comment-count">0</span>)</h4>

                    <div class="card mb-4 shadow-sm border-0 bg-light">
                        <div class="card-body">
                            <h5 class="card-title mb-3">Thêm bình luận</h5>
                            <textarea class="form-control mb-3" id="commentContent" rows="3"
                                placeholder="Viết bình luận của bạn tại đây..."></textarea>
                            <button class="btn btn-primary px-4" onclick="submitComment()"><i
                                    class="fas fa-paper-plane"></i> Gửi bình luận</button>
                        </div>
                    </div>

                    <div id="comments-container">
                        <div class="text-center py-4">Chưa có bình luận nào.</div>
                    </div>
                </div>

                <!-- SIDEBAR -->
                <div class="col-lg-4">
                    <div class="card border-0 shadow-sm mb-4">
                        <div class="card-header bg-primary text-white">
                            <h5 class="mb-0"><i class="fas fa-info-circle"></i> Về diễn đàn</h5>
                        </div>
                        <div class="card-body">
                            <p>Nơi trao đổi, thảo luận dành cho cộng đồng yêu thích Hóa học.</p>
                            <ul class="list-unstyled mb-0">
                                <li><i class="fas fa-check text-success me-2"></i> Tôn trọng lẫn nhau</li>
                                <li><i class="fas fa-check text-success me-2"></i> Không ngôn từ đả kích</li>
                                <li><i class="fas fa-check text-success me-2"></i> Chia sẻ kiến thức đúng</li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <jsp:include page="/WEB-INF/views/shared/footer.jsp" />

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            const urlParams = new URLSearchParams(window.location.search);
            const postId = urlParams.get('id');
            let currentPost = null;

            document.addEventListener('DOMContentLoaded', () => {
                if (!postId) {
                    alert('Không tìm thấy bài viết!');
                    window.location.href = '/forum';
                    return;
                }
                loadPostDetails();
                loadComments();
            });

            async function loadPostDetails() {
                try {
                    const response = await fetch(`/api/forum/posts/` + postId);
                    if (!response.ok) throw new Error('Post not found');

                    const post = await response.json();
                    currentPost = post;

                    document.getElementById('post-title').textContent = post.title;
                    document.getElementById('post-content').innerHTML = post.content.replace(/\n/g, '<br>');
                    document.getElementById('post-author-name').textContent = post.authorName;
                    document.getElementById('post-author-avatar').src = post.authorAvatar || `https://ui-avatars.com/api/?name=\${encodeURIComponent(post.authorName)}&background=random`;
                    document.getElementById('post-date').textContent = new Date(post.createdAt).toLocaleString('vi-VN');

                    updatePostStats(post);
                } catch (error) {
                    document.getElementById('post-content').innerHTML = '<div class="alert alert-danger">Bài viết không tồn tại hoặc đã bị xóa.</div>';
                }
            }

            async function loadComments() {
                try {
                    const response = await fetch(`/api/forum/posts/\${postId}/comments`);
                    const comments = await response.json();

                    document.getElementById('comment-count').textContent = comments.length;
                    const container = document.getElementById('comments-container');

                    if (comments.length === 0) {
                        container.innerHTML = '<div class="text-center py-4 text-muted border rounded bg-light">Chưa có bình luận nào. Hãy là người đầu tiên!</div>';
                        return;
                    }

                    container.innerHTML = comments.map(comment => `
                    <div class="comment-box">
                        <div class="d-flex justify-content-between align-items-center mb-2">
                            <div class="d-flex align-items-center">
                                <img src="\${comment.authorAvatar || 'https://ui-avatars.com/api/?name=' + encodeURIComponent(comment.authorName) + '&background=random'}" 
                                     alt="Avatar" class="rounded-circle me-2" width="35" height="35">
                                <strong>\${comment.authorName}</strong>
                                <small class="text-muted ms-3">\${new Date(comment.createdAt).toLocaleString('vi-VN')}</small>
                            </div>
                        </div>
                        <p class="mb-2 mt-2">\${comment.content.replace(/\\n/g, '<br>')}</p>
                        <div class="action-btns pt-2 border-top">
                            <button onclick="likeComment(\${comment.id})" class="text-success small"><i class="fas fa-thumbs-up"></i> \${comment.likes || 0}</button>
                            <button onclick="dislikeComment(\${comment.id})" class="text-danger small"><i class="fas fa-thumbs-down"></i> \${comment.dislikes || 0}</button>
                        </div>
                    </div>
                `).join('');
                } catch (error) {
                    console.error(error);
                }
            }

            function updatePostStats(post) {
                document.getElementById('post-likes').textContent = post.likes || 0;
                document.getElementById('post-dislikes').textContent = post.dislikes || 0;
                document.getElementById('post-views').textContent = post.views || 0;
            }

            async function submitComment() {
                const userInfo = JSON.parse(localStorage.getItem('userInfo'));
                if (!userInfo) {
                    alert('Vui lòng đăng nhập để bình luận!');
                    window.location.href = '/login';
                    return;
                }

                const content = document.getElementById('commentContent').value.trim();
                if (!content) {
                    alert('Vui lòng nhập nội dung bình luận!');
                    return;
                }

                try {
                    const response = await fetch(`/api/forum/posts/\${postId}/comments`, {
                        method: 'POST',
                        headers: {
                            'Content-Type': 'application/json',
                            'Authorization': 'Bearer ' + localStorage.getItem('token')
                        },
                        body: JSON.stringify({
                            userId: userInfo.id,
                            content: content
                        })
                    });

                    if (response.ok) {
                        document.getElementById('commentContent').value = '';
                        loadComments(); // Reload danh sách comment
                    } else {
                        alert('Lỗi khi gửi bình luận. Phiên đăng nhập có thể đã hết hạn.');
                    }
                } catch (error) {
                    console.error(error);
                    alert('Đã xảy ra lỗi.');
                }
            }

            async function likePost() {
                try {
                    const res = await fetch(`/api/forum/posts/\${postId}/like`, { method: 'POST' });
                    if (res.ok) {
                        const updated = await res.json();
                        updatePostStats(updated);
                    }
                } catch (e) {
                    console.error(e);
                }
            }

            async function dislikePost() {
                try {
                    const res = await fetch(`/api/forum/posts/\${postId}/dislike`, { method: 'POST' });
                    if (res.ok) {
                        const updated = await res.json();
                        updatePostStats(updated);
                    }
                } catch (e) {
                    console.error(e);
                }
            }

            async function likeComment(commentId) {
                try {
                    const res = await fetch(`/api/forum/comments/\${commentId}/like`, { method: 'POST' });
                    if (res.ok) loadComments();
                } catch (e) { console.error(e); }
            }

            async function dislikeComment(commentId) {
                try {
                    const res = await fetch(`/api/forum/comments/\${commentId}/dislike`, { method: 'POST' });
                    if (res.ok) loadComments();
                } catch (e) { console.error(e); }
            }
        </script>
    </body>

    </html>