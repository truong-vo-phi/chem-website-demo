package com.hoahoc.education.service;

import com.hoahoc.education.dto.CourseDTO;
import com.hoahoc.education.entity.Course;
import com.hoahoc.education.exception.ResourceNotFoundException;
import com.hoahoc.education.repository.CourseRepository;
import com.hoahoc.education.repository.EnrollmentRepository;
import com.hoahoc.education.repository.FeedbackRepository;
import com.hoahoc.education.repository.LessonRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

import org.springframework.transaction.annotation.Transactional;

@Service
@Transactional
public class CourseService {

    @Autowired
    private CourseRepository courseRepository;

    @Autowired
    private LessonRepository lessonRepository;

    @Autowired
    private EnrollmentRepository enrollmentRepository;

    @Autowired
    private FeedbackRepository feedbackRepository;

    public List<CourseDTO> getAllCourses() {
        return courseRepository.findByActiveTrue().stream()
                .map(this::toDTO)
                .collect(Collectors.toList());
    }

    public CourseDTO getCourseById(Long id) {
        Course course = courseRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Khóa học", "id", id));
        return toDTO(course);
    }

    public List<CourseDTO> getCoursesByCategory(Long categoryId) {
        return courseRepository.findByCategoryId(categoryId).stream()
                .map(this::toDTO)
                .collect(Collectors.toList());
    }

    public List<CourseDTO> getCoursesByTeacher(Long teacherId) {
        return courseRepository.findByTeacherId(teacherId).stream()
                .map(this::toDTO)
                .collect(Collectors.toList());
    }

    public List<CourseDTO> searchCourses(String keyword) {
        return courseRepository.findByTitleContainingIgnoreCase(keyword).stream()
                .map(this::toDTO)
                .collect(Collectors.toList());
    }

    public List<CourseDTO> getPopularCourses() {
        return courseRepository.findPopularCourses().stream()
                .map(this::toDTO)
                .collect(Collectors.toList());
    }

    public Course createCourse(Course course) {
        if (course.getTitle() == null || course.getTitle().isBlank()) {
            throw new IllegalArgumentException("Tiêu đề khóa học không được để trống!");
        }
        if (course.getViews() == null)
            course.setViews(0);
        if (course.getPrice() == null)
            course.setPrice(0.0);
        return courseRepository.save(course);
    }

    public Course updateCourse(Long id, Course courseDetails) {
        Course course = courseRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Khóa học", "id", id));

        course.setTitle(courseDetails.getTitle());
        course.setDescription(courseDetails.getDescription());
        course.setThumbnailUrl(courseDetails.getThumbnailUrl());
        course.setPrice(courseDetails.getPrice());
        course.setDuration(courseDetails.getDuration());
        course.setActive(courseDetails.getActive());
        course.setCategory(courseDetails.getCategory());

        return courseRepository.save(course);
    }

    public void deleteCourse(Long id) {
        Course course = courseRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Khóa học", "id", id));
        courseRepository.delete(course);
    }

    private CourseDTO toDTO(Course course) {
        return CourseDTO.builder()
                .id(course.getId())
                .title(course.getTitle())
                .description(course.getDescription())
                .thumbnailUrl(course.getThumbnailUrl())
                .views(course.getViews())
                .price(course.getPrice())
                .duration(course.getDuration())
                .active(course.getActive())
                .teacherName(course.getTeacher() != null ? course.getTeacher().getFullName() : null)
                .teacherId(course.getTeacher() != null ? course.getTeacher().getId() : null)
                .categoryName(course.getCategory() != null ? course.getCategory().getName() : null)
                .categoryId(course.getCategory() != null ? course.getCategory().getId() : null)
                .lessonCount(lessonRepository.countByCourseId(course.getId()))
                .enrollmentCount((int) enrollmentRepository.countByCourseId(course.getId()))
                .averageRating(feedbackRepository.getAverageRatingByCourseId(course.getId()))
                .createdAt(course.getCreatedAt())
                .build();
    }
}
