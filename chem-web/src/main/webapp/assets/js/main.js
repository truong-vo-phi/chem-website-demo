/**
 * main.js - Hóa Học Education
 * Core JavaScript utilities cho toàn bộ ứng dụng
 */

// ─── API Helper ────────────────────────────────────
const API_BASE = '/api';

function apiGet(url) {
    const headers = {};
    const token = localStorage.getItem('token');
    if (token) headers['Authorization'] = 'Bearer ' + token;
    return fetch(API_BASE + url, { headers }).then(r => r.json());
}

function apiPost(url, body) {
    const token = localStorage.getItem('token');
    return fetch(API_BASE + url, {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json',
            'Authorization': token ? 'Bearer ' + token : ''
        },
        body: JSON.stringify(body)
    }).then(r => r.json());
}

// ─── Course Card Template ──────────────────────────
function createCourseCard(course) {
    const imgSeed = course.id + 10;
    const price = course.price > 0
        ? `<span class="badge-price">${course.price.toLocaleString()}đ</span>`
        : '<span class="badge-free">Miễn phí</span>';

    return `
    <div class="course-card" onclick="window.location.href='/course-detail?id=${course.id}'">
        <div class="course-card-img">
            <img src="https://picsum.photos/seed/${imgSeed}/400/240" alt="${course.title}" loading="lazy">
            ${price}
        </div>
        <div class="course-card-body">
            <h4>${course.title}</h4>
            <div class="course-card-meta">
                <span><i class="material-symbols-outlined">visibility</i> ${(course.views||0).toLocaleString()}</span>
                <span><i class="material-symbols-outlined">schedule</i> ${course.duration||'N/A'}</span>
                <span><i class="material-symbols-outlined">star</i> ${course.averageRating ? course.averageRating.toFixed(1) : 'N/A'}</span>
            </div>
        </div>
        <div class="course-card-footer">
            <span class="course-card-price">${course.price > 0 ? course.price.toLocaleString() + 'đ' : 'Miễn phí'}</span>
            <span style="font-size:12px;color:var(--text-muted);">${course.categoryName || ''}</span>
        </div>
    </div>`;
}

// ─── Load Courses (Homepage) ───────────────────────
document.addEventListener('DOMContentLoaded', function() {
    const courseGrid = document.getElementById('courseGrid');
    if (courseGrid && !courseGrid.dataset.loaded) {
        courseGrid.dataset.loaded = 'true';
        fetch('/api/courses')
            .then(r => r.json())
            .then(courses => {
                if (courses.length === 0) {
                    courseGrid.innerHTML = '<div class="empty-state"><i class="material-symbols-outlined">school</i><p>Chưa có khóa học nào.</p></div>';
                    return;
                }
                courseGrid.innerHTML = courses.map(c => createCourseCard(c)).join('');
            })
            .catch(err => {
                console.log('Không thể tải khóa học:', err);
                courseGrid.innerHTML = '<div class="empty-state"><p>Không thể kết nối server.</p></div>';
            });
    }
});

// ─── Auth Check ────────────────────────────────────
function isLoggedIn() {
    return !!localStorage.getItem('token');
}

function getCurrentUser() {
    const user = localStorage.getItem('user');
    return user ? JSON.parse(user) : null;
}

function logout() {
    localStorage.removeItem('token');
    localStorage.removeItem('user');
    window.location.href = '/';
}

// ─── Format Helpers ────────────────────────────────
function formatDate(dateStr) {
    if (!dateStr) return '-';
    return new Date(dateStr).toLocaleDateString('vi-VN', { day: '2-digit', month: '2-digit', year: 'numeric' });
}

function formatNumber(num) {
    return (num || 0).toLocaleString('vi-VN');
}
