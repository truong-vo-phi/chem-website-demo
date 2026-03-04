package com.hoahoc.education.controller;

import com.hoahoc.education.dto.FeedbackDTO;
import com.hoahoc.education.service.FeedbackService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/feedbacks")
public class FeedbackController {

    @Autowired
    private FeedbackService feedbackService;

    /**
     * POST /api/feedbacks — Gửi đánh giá khóa học
     * Body: { "userId": 1, "courseId": 2, "rating": 5, "comment": "Rất hay!" }
     */
    @PostMapping
    @PreAuthorize("hasAnyRole('STUDENT', 'TEACHER', 'ADMIN')")
    public ResponseEntity<FeedbackDTO> createFeedback(@RequestBody Map<String, Object> request) {
        Long userId = Long.valueOf(request.get("userId").toString());
        Long courseId = Long.valueOf(request.get("courseId").toString());
        Integer rating = Integer.valueOf(request.get("rating").toString());
        String comment = request.get("comment") != null ? request.get("comment").toString() : "";
        return ResponseEntity.ok(feedbackService.createFeedback(userId, courseId, rating, comment));
    }

    /**
     * GET /api/feedbacks/course/{courseId} — Đánh giá theo khóa học
     */
    @GetMapping("/course/{courseId}")
    public ResponseEntity<List<FeedbackDTO>> getFeedbacksByCourse(@PathVariable Long courseId) {
        return ResponseEntity.ok(feedbackService.getFeedbacksByCourse(courseId));
    }

    /**
     * GET /api/feedbacks — Tất cả đánh giá (ADMIN)
     */
    @GetMapping
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<List<FeedbackDTO>> getAllFeedbacks() {
        return ResponseEntity.ok(feedbackService.getAllFeedbacks());
    }

    /**
     * DELETE /api/feedbacks/{id} — Xóa đánh giá (ADMIN)
     */
    @DeleteMapping("/{id}")
    @PreAuthorize("hasRole('ADMIN')")
    public ResponseEntity<Void> deleteFeedback(@PathVariable Long id) {
        feedbackService.deleteFeedback(id);
        return ResponseEntity.noContent().build();
    }
}
