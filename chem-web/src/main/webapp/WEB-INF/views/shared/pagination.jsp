<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <nav class="pagination" id="pagination">
        <!-- Populated by JS -->
    </nav>
    <script>
        function initPagination(totalItems, perPage) {
            const totalPages = Math.ceil(totalItems / perPage);
            const pagination = document.getElementById('pagination');
            if (!pagination || totalPages <= 1) return;

            let currentPage = 1;

            function render() {
                let html = '<button class="page-btn" onclick="changePage(-1)" ' + (currentPage <= 1 ? 'disabled' : '') + '><i class="material-symbols-outlined">chevron_left</i></button>';
                html += '<div class="page-numbers">';
                for (let i = 1; i <= Math.min(totalPages, 7); i++) {
                    html += '<button class="page-num ' + (i === currentPage ? 'active' : '') + '" onclick="goToPage(' + i + ')">' + i + '</button>';
                }
                html += '</div>';
                html += '<button class="page-btn" onclick="changePage(1)" ' + (currentPage >= totalPages ? 'disabled' : '') + '><i class="material-symbols-outlined">chevron_right</i></button>';
                pagination.innerHTML = html;
            }

            window.changePage = function (dir) {
                currentPage += dir;
                if (currentPage < 1) currentPage = 1;
                if (currentPage > totalPages) currentPage = totalPages;
                render();
                if (typeof onPageChange === 'function') onPageChange(currentPage);
            };

            window.goToPage = function (p) {
                currentPage = p;
                render();
                if (typeof onPageChange === 'function') onPageChange(currentPage);
            };

            render();
        }
    </script>