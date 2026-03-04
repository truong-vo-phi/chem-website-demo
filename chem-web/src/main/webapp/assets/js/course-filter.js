/**
 * course-filter.js - Course Filtering & Sorting for Courses Page
 */

document.addEventListener('DOMContentLoaded', function() {
    loadCourses();
    loadCategoryCards();
});

let allCourses = [];

function loadCourses() {
    const sort = document.getElementById('sortSelect')?.value || 'newest';
    const categoryParam = new URLSearchParams(window.location.search).get('category');

    let url = categoryParam ? '/api/courses/category/' + categoryParam : '/api/courses';

    fetch(url)
        .then(r => r.json())
        .then(courses => {
            allCourses = courses;

            // Sort
            if (sort === 'popular') courses.sort((a, b) => (b.views || 0) - (a.views || 0));
            else if (sort === 'free') courses = courses.filter(c => !c.price || c.price === 0);
            else if (sort === 'paid') courses = courses.filter(c => c.price > 0);

            // Render
            const grid = document.getElementById('courseGrid');
            if (!grid) return;

            document.getElementById('courseCount').textContent =
                `Tìm thấy ${courses.length} khóa học`;

            if (courses.length === 0) {
                grid.innerHTML = '<div class="empty-state"><i class="material-symbols-outlined">search_off</i><p>Không có khóa học nào.</p></div>';
                return;
            }

            grid.innerHTML = courses.map(c => createCourseCard(c)).join('');

            // Pagination
            if (typeof initPagination === 'function') {
                initPagination(courses.length, 12);
            }
        });
}

function loadCategoryCards() {
    fetch('/api/categories')
        .then(r => r.json())
        .then(categories => {
            const container = document.getElementById('categoryCards');
            if (!container) return;
            container.innerHTML = categories.map(cat => `
                <a href="/courses?category=${cat.id}" class="category-card-mini" style="background:var(--bg-card);padding:12px;border-radius:var(--radius-sm);box-shadow:var(--shadow);text-align:center;color:var(--text);font-size:13px;font-weight:500;transition:var(--transition);">
                    <i class="material-symbols-outlined" style="font-size:28px;color:var(--primary);display:block;margin-bottom:4px;">${cat.iconUrl || 'science'}</i>
                    ${cat.name}
                </a>
            `).join('');
        });
}

function onPageChange(page) {
    // Simple client-side pagination
    const perPage = 12;
    const start = (page - 1) * perPage;
    const paged = allCourses.slice(start, start + perPage);

    const grid = document.getElementById('courseGrid');
    grid.innerHTML = paged.map(c => createCourseCard(c)).join('');
    window.scrollTo({ top: 0, behavior: 'smooth' });
}
