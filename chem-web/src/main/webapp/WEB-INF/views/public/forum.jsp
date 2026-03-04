<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="vi">

    <head>
        <meta charset="UTF-8">
        <title>Diễn Đàn - Hóa Học Education</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
        <link rel="stylesheet" href="/assets/css/style.css">
        <style>
            .forum-header {
                background-color: #f8f9fa;
                border-bottom: 2px solid #e9ecef;
                padding: 20px 0;
                margin-bottom: 30px;
            }

            .post-card {
                transition: transform 0.2s, box-shadow 0.2s;
                cursor: pointer;
                border: 1px solid #e0e0e0;
                border-radius: 8px;
            }

            .post-card:hover {
                transform: translateY(-2px);
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            }

            .post-stats {
                color: #6c757d;
                font-size: 0.9rem;
            }

            .post-stats span {
                margin-right: 15px;
            }
        </style>
    </head>

    <body>
        <jsp:include page="/WEB-INF/views/shared/header.jsp" />

        <div class="forum-header text-center">
            <div class="container">
                <h1 class="display-4"><i class="fas fa-comments text-primary"></i> Diễn Đàn Thảo Luận</h1>
                <p class="lead text-muted">Nơi giao lưu, giải đáp thắc mắc và chia sẻ kiến thức Hóa học</p>
                <button class="btn btn-primary btn-lg mt-3" data-bs-toggle="modal" data-bs-target="#createPostModal">
                    <i class="fas fa-edit"></i> Tạo bài viết mới
                </button>
            </div>
        </div>

        <div class="container mb-5">
            <div class="row">
                <div class="col-md-9" id="forum-posts-container">
                    <div class="text-center py-5">
                        <div class="spinner-border text-primary" role="status">
                            <span class="visually-hidden">Loading...</span>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card mb-4">
                        <div class="card-header bg-primary text-white">
                            <h5 class="card-title mb-0">Thống kê</h5>
                        </div>
                        <div class="card-body">
                            <p class="mb-1"><strong>Tổng số bài viết:</strong> <span id="total-posts">0</span></p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Create Post Modal -->
        <div class="modal fade" id="createPostModal" tabindex="-1">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header border-bottom-0">
                        <h5 class="modal-title"><i class="fas fa-pen text-primary"></i> Đăng bài viết mới</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label class="form-label fw-bold">Tiêu đề bài viết</label>
                            <input type="text" class="form-control" id="postTitle"
                                placeholder="Nhập tiêu đề thật ngắn gọn và súc tích...">
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-bold">Nội dung</label>
                            <textarea class="form-control" id="postContent" rows="6"
                                placeholder="Chi tiết thắc mắc hoặc nội dung bạn muốn chia sẻ..."></textarea>
                        </div>
                    </div>
                    <div class="modal-footer border-top-0">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                        <button type="button" class="btn btn-primary" onclick="submitPost()">Đăng bài</button>
                    </div>
                </div>
            </div>
        </div>

        <jsp:include page="/WEB-INF/views/shared/footer.jsp" />

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            document.addEventListener('DOMContentLoaded', loadPosts);

            async function loadPosts() {
                try {
                    const response = await fetch('/api/forum/posts');
                    if (!response.ok) throw new Error('Failed to load posts');
                    const posts = await response.json();

                    document.getElementById('total-posts').textContent = posts.length;
                    const container = document.getElementById('forum-posts-container');

                    if (posts.length === 0) {
                        container.innerHTML = '<div class="alert alert-info border-0 shadow-sm">Chưa có bài viết nào. Hãy là người đầu tiên đăng bài!</div>';
                        return;
                    }

                    container.innerHTML = posts.map(post => `
                    <div class="card post-card shadow-sm mb-3" onclick="window.location.href='/forum-detail?id=\${post.id}'">
                        <div class="card-body">
                            <h4 class="card-title text-primary">\${post.title}</h4>
                            <p class="card-text text-muted mb-3" style="display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden;">\${post.content}</p>
                            
                            <div class="d-flex justify-content-between align-items-center mb-0 mt-3 pt-3 border-top">
                                <div class="d-flex align-items-center">
                                    <img src="\${post.authorAvatar || 'https://ui-avatars.com/api/?name=' + encodeURIComponent(post.authorName) + '&background=random'}" 
                                         class="rounded-circle me-2" alt="Avatar" width="30" height="30">
                                    <span class="fw-bold small">\${post.authorName}</span>
                                </div>
                                <div class="post-stats">
                                    <span><i class="far fa-clock"></i> \${new Date(post.createdAt).toLocaleDateString('vi-VN')}</span>
                                    <span><i class="far fa-eye"></i> \${post.views || 0}</span>
                                    <span><i class="far fa-comments"></i> \${post.commentCount || 0}</span>
                                    <span class="text-success"><i class="far fa-thumbs-up"></i> \${post.likes || 0}</span>
                                    <span class="text-danger"><i class="far fa-thumbs-down"></i> \${post.dislikes || 0}</span>
                                </div>
                            </div>
                        </div>
                    </div>
                `).join('');
                } catch (error) {
                    console.error(error);
                    document.getElementById('forum-posts-container').innerHTML = `
                    <div class="alert alert-danger shadow-sm border-0">
                        <i class="fas fa-exclamation-triangle"></i> Lỗi không tải được danh sách bài viết!
                    </div>`;
                }
            }

            async function submitPost() {
                const title = document.getElementById('postTitle').value.trim();
                const content = document.getElementById('postContent').value.trim();

                if (!title || !content) {
                    alert('Vui lòng nhập đầy đủ tiêu đề và nội dung!');
                    return;
                }

                const userInfo = JSON.parse(localStorage.getItem('userInfo'));
                if (!userInfo) {
                    alert('Bạn cần đăng nhập để đăng bài!');
                    window.location.href = '/login';
                    return;
                }

                try {
                    const response = await fetch('/api/forum/posts', {
                        method: 'POST',
                        headers: {
                            'Content-Type': 'application/json',
                            'Authorization': 'Bearer ' + localStorage.getItem('token')
                        },
                        body: JSON.stringify({
                            userId: userInfo.id,
                            title: title,
                            content: content
                        })
                    });

                    if (response.ok) {
                        const myModal = bootstrap.Modal.getInstance(document.getElementById('createPostModal'));
                        myModal.hide();
                        document.getElementById('postTitle').value = '';
                        document.getElementById('postContent').value = '';
                        loadPosts();
                    } else {
                        alert('Lỗi khi đăng bài. Có thể phiên đăng nhập đã hết hạn.');
                    }
                } catch (error) {
                    console.error(error);
                    alert('Đã xảy ra lỗi hệ thống.');
                }
            }
        </script>
    </body>

    </html>