package com.hoahoc.education.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

/**
 * PageController - Điều hướng các JSP view pages.
 * Tất cả routing cho giao diện web (non-API) được quản lý ở đây.
 */
@Controller
public class PageController {

    // ═══════════════════════════════════════════════
    // PUBLIC PAGES
    // ═══════════════════════════════════════════════

    @GetMapping("/")
    public String index() {
        return "public/index";
    }

    @GetMapping("/courses")
    public String courses() {
        return "public/courses";
    }

    @GetMapping("/course-detail")
    public String courseDetail() {
        return "public/course-detail";
    }

    @GetMapping("/login")
    public String login() {
        return "public/login";
    }

    @GetMapping("/register")
    public String register() {
        return "public/register";
    }

    @GetMapping("/about")
    public String about() {
        return "public/about";
    }

    @GetMapping("/contact")
    public String contact() {
        return "public/contact";
    }

    @GetMapping("/search")
    public String search() {
        return "public/search";
    }

    @GetMapping("/test")
    public String test() {
        return "public/test";
    }

    @GetMapping("/forum")
    public String forum() {
        return "public/forum";
    }

    @GetMapping("/forum-detail")
    public String forumDetail() {
        return "public/forum-detail";
    }

    // ═══════════════════════════════════════════════
    // STUDENT PAGES
    // ═══════════════════════════════════════════════

    @GetMapping("/student/dashboard")
    public String studentDashboard() {
        return "student/dashboard";
    }

    @GetMapping("/student/my-courses")
    public String studentMyCourses() {
        return "student/my-courses";
    }

    @GetMapping("/student/learn")
    public String studentLearn() {
        return "student/learn";
    }

    @GetMapping("/student/enrollment")
    public String studentEnrollment() {
        return "student/enrollment";
    }

    @GetMapping("/student/profile")
    public String studentProfile() {
        return "student/profile";
    }

    @GetMapping("/student/certificate")
    public String studentCertificate() {
        return "student/certificate";
    }

    @GetMapping("/student/feedback")
    public String studentFeedback() {
        return "student/feedback";
    }

    // ═══════════════════════════════════════════════
    // TEACHER PAGES
    // ═══════════════════════════════════════════════

    @GetMapping("/teacher/dashboard")
    public String teacherDashboard() {
        return "teacher/dashboard";
    }

    @GetMapping("/teacher/my-courses")
    public String teacherMyCourses() {
        return "teacher/my-courses";
    }

    @GetMapping("/teacher/upload-content")
    public String teacherUploadContent() {
        return "teacher/upload-content";
    }

    @GetMapping("/teacher/lesson-upload")
    public String teacherLessonUpload() {
        return "teacher/lesson-upload";
    }

    @GetMapping("/teacher/student-list")
    public String teacherStudentList() {
        return "teacher/student-list";
    }

    @GetMapping("/teacher/statistics")
    public String teacherStatistics() {
        return "teacher/statistics";
    }

    // ═══════════════════════════════════════════════
    // ADMIN PAGES
    // ═══════════════════════════════════════════════

    @GetMapping("/admin/dashboard")
    public String adminDashboard() {
        return "admin/dashboard";
    }

    @GetMapping("/admin/course-management")
    public String adminCourseManagement() {
        return "admin/course-management";
    }

    @GetMapping("/admin/user-management")
    public String adminUserManagement() {
        return "admin/user-management";
    }

    @GetMapping("/admin/lesson-management")
    public String adminLessonManagement() {
        return "admin/lesson-management";
    }

    @GetMapping("/admin/feedback-management")
    public String adminFeedbackManagement() {
        return "admin/feedback-management";
    }

    @GetMapping("/admin/category-management")
    public String adminCategoryManagement() {
        return "admin/category-management";
    }

    @GetMapping("/admin/enrollment-management")
    public String adminEnrollmentManagement() {
        return "admin/enrollment-management";
    }

    @GetMapping("/admin/system-settings")
    public String adminSystemSettings() {
        return "admin/system-settings";
    }
}
