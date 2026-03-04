package com.hoahoc.education.controller;

import com.hoahoc.education.dto.LessonDTO;
import com.hoahoc.education.entity.Lesson;
import com.hoahoc.education.service.LessonService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/lessons")
public class LessonController {

    @Autowired
    private LessonService lessonService;

    /**
     * GET /api/lessons/course/{courseId} — Danh sách bài học theo khóa học
     */
    @GetMapping("/course/{courseId}")
    public ResponseEntity<List<LessonDTO>> getLessonsByCourse(@PathVariable Long courseId) {
        return ResponseEntity.ok(lessonService.getLessonsByCourse(courseId));
    }

    /**
     * GET /api/lessons/{id} — Chi tiết bài học
     */
    @GetMapping("/{id}")
    public ResponseEntity<LessonDTO> getLessonById(@PathVariable Long id) {
        return ResponseEntity.ok(lessonService.getLessonById(id));
    }

    /**
     * GET /api/lessons/preview/{id} — Xem trước bài học miễn phí (public)
     */
    @GetMapping("/preview/{id}")
    public ResponseEntity<LessonDTO> previewLesson(@PathVariable Long id) {
        LessonDTO lesson = lessonService.getLessonById(id);
        if (!lesson.getIsFreePreview()) {
            throw new IllegalArgumentException("Bài học này không hỗ trợ xem trước!");
        }
        return ResponseEntity.ok(lesson);
    }

    /**
     * POST /api/lessons — Tạo bài học mới (TEACHER, ADMIN)
     */
    @PostMapping
    @PreAuthorize("hasAnyRole('TEACHER', 'ADMIN')")
    public ResponseEntity<Lesson> createLesson(@RequestBody Lesson lesson) {
        return ResponseEntity.ok(lessonService.createLesson(lesson));
    }

    /**
     * PUT /api/lessons/{id} — Cập nhật bài học (TEACHER, ADMIN)
     */
    @PutMapping("/{id}")
    @PreAuthorize("hasAnyRole('TEACHER', 'ADMIN')")
    public ResponseEntity<Lesson> updateLesson(@PathVariable Long id, @RequestBody Lesson lesson) {
        return ResponseEntity.ok(lessonService.updateLesson(id, lesson));
    }

    /**
     * DELETE /api/lessons/{id} — Xóa bài học (ADMIN)
     */
    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<Void> deleteLesson(@PathVariable Long id) {
        lessonService.deleteLesson(id);
        return ResponseEntity.noContent().build();
    }
}
