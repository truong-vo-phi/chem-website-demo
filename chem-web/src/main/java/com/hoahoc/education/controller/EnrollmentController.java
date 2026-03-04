package com.hoahoc.education.controller;

import com.hoahoc.education.dto.EnrollmentDTO;
import com.hoahoc.education.service.EnrollmentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/enrollments")
public class EnrollmentController {

    @Autowired
    private EnrollmentService enrollmentService;

    /**
     * POST /api/enrollments — Đăng ký khóa học
     * Body: { "userId": 1, "courseId": 2 }
     */
    @PostMapping
    @PreAuthorize("hasAnyRole('STUDENT', 'TEACHER', 'ADMIN')")
    public ResponseEntity<EnrollmentDTO> enroll(@RequestBody Map<String, Long> request) {
        Long userId = request.get("userId");
        Long courseId = request.get("courseId");
        return ResponseEntity.ok(enrollmentService.enroll(userId, courseId));
    }

    /**
     * GET /api/enrollments/user/{userId} — Danh sách đăng ký của học sinh
     */
    @GetMapping("/user/{userId}")
    public ResponseEntity<List<EnrollmentDTO>> getEnrollmentsByUser(@PathVariable Long userId) {
        return ResponseEntity.ok(enrollmentService.getEnrollmentsByUser(userId));
    }

    /**
     * GET /api/enrollments/course/{courseId} — Danh sách học sinh của khóa học
     */
    @GetMapping("/course/{courseId}")
    @PreAuthorize("hasAnyRole('TEACHER', 'ADMIN')")
    public ResponseEntity<List<EnrollmentDTO>> getEnrollmentsByCourse(@PathVariable Long courseId) {
        return ResponseEntity.ok(enrollmentService.getEnrollmentsByCourse(courseId));
    }

    /**
     * PUT /api/enrollments/progress — Cập nhật tiến độ
     * Body: { "userId": 1, "courseId": 2, "progress": 50 }
     */
    @PutMapping("/progress")
    @PreAuthorize("hasAnyRole('STUDENT', 'TEACHER', 'ADMIN')")
    public ResponseEntity<EnrollmentDTO> updateProgress(@RequestBody Map<String, Object> request) {
        Long userId = Long.valueOf(request.get("userId").toString());
        Long courseId = Long.valueOf(request.get("courseId").toString());
        Integer progress = Integer.valueOf(request.get("progress").toString());
        return ResponseEntity.ok(enrollmentService.updateProgress(userId, courseId, progress));
    }
}
