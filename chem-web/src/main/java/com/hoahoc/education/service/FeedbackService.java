package com.hoahoc.education.service;

import com.hoahoc.education.dto.FeedbackDTO;
import com.hoahoc.education.entity.Course;
import com.hoahoc.education.entity.Feedback;
import com.hoahoc.education.entity.User;
import com.hoahoc.education.exception.ResourceNotFoundException;
import com.hoahoc.education.repository.CourseRepository;
import com.hoahoc.education.repository.FeedbackRepository;
import com.hoahoc.education.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class FeedbackService {

    @Autowired
    private FeedbackRepository feedbackRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private CourseRepository courseRepository;

    public FeedbackDTO createFeedback(Long userId, Long courseId, Integer rating, String comment) {
        if (rating < 1 || rating > 5) {
            throw new IllegalArgumentException("Đánh giá phải từ 1 đến 5 sao!");
        }

        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("Người dùng", "id", userId));
        Course course = courseRepository.findById(courseId)
                .orElseThrow(() -> new ResourceNotFoundException("Khóa học", "id", courseId));

        Feedback feedback = Feedback.builder()
                .user(user)
                .course(course)
                .rating(rating)
                .comment(comment)
                .build();

        return toDTO(feedbackRepository.save(feedback));
    }

    public List<FeedbackDTO> getFeedbacksByCourse(Long courseId) {
        return feedbackRepository.findByCourseId(courseId).stream()
                .map(this::toDTO)
                .collect(Collectors.toList());
    }

    public List<FeedbackDTO> getAllFeedbacks() {
        return feedbackRepository.findAll().stream()
                .map(this::toDTO)
                .collect(Collectors.toList());
    }

    public void deleteFeedback(Long id) {
        Feedback feedback = feedbackRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Đánh giá", "id", id));
        feedbackRepository.delete(feedback);
    }

    private FeedbackDTO toDTO(Feedback feedback) {
        return FeedbackDTO.builder()
                .id(feedback.getId())
                .userId(feedback.getUser().getId())
                .username(feedback.getUser().getUsername())
                .fullName(feedback.getUser().getFullName())
                .avatarUrl(feedback.getUser().getAvatarUrl())
                .courseId(feedback.getCourse().getId())
                .courseTitle(feedback.getCourse().getTitle())
                .rating(feedback.getRating())
                .comment(feedback.getComment())
                .createdAt(feedback.getCreatedAt())
                .build();
    }
}
