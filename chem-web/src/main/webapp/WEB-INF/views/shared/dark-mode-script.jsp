<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <script>
        // Dark Mode Toggle Script
        (function initDarkMode() {
            const saved = localStorage.getItem('darkMode');
            if (saved === 'true') {
                document.documentElement.classList.add('dark');
            }
        })();

        function toggleDarkMode() {
            const isDark = document.documentElement.classList.toggle('dark');
            localStorage.setItem('darkMode', isDark);
        }
    </script>