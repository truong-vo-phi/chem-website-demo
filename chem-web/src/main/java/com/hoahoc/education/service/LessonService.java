package com.hoahoc.education.service;

import com.hoahoc.education.dto.LessonDTO;
import com.hoahoc.education.entity.Lesson;
import com.hoahoc.education.exception.ResourceNotFoundException;
import com.hoahoc.education.repository.LessonRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class LessonService {

    @Autowired
    private LessonRepository lessonRepository;

    public List<LessonDTO> getLessonsByCourse(Long courseId) {
        return lessonRepository.findByCourseIdOrderBySortOrderAsc(courseId).stream()
                .map(this::toDTO)
                .collect(Collectors.toList());
    }

    public LessonDTO getLessonById(Long id) {
        Lesson lesson = lessonRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Bài học", "id", id));
        return toDTO(lesson);
    }

    public Lesson createLesson(Lesson lesson) {
        if (lesson.getTitle() == null || lesson.getTitle().isBlank()) {
            throw new IllegalArgumentException("Tiêu đề bài học không được để trống!");
        }
        return lessonRepository.save(lesson);
    }

    public Lesson updateLesson(Long id, Lesson lessonDetails) {
        Lesson lesson = lessonRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Bài học", "id", id));

        lesson.setTitle(lessonDetails.getTitle());
        lesson.setContent(lessonDetails.getContent());
        lesson.setVideoUrl(lessonDetails.getVideoUrl());
        lesson.setDocumentUrl(lessonDetails.getDocumentUrl());
        lesson.setSortOrder(lessonDetails.getSortOrder());
        lesson.setDuration(lessonDetails.getDuration());
        lesson.setIsFreePreview(lessonDetails.getIsFreePreview());

        return lessonRepository.save(lesson);
    }

    public void deleteLesson(Long id) {
        Lesson lesson = lessonRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Bài học", "id", id));
        lessonRepository.delete(lesson);
    }

    private LessonDTO toDTO(Lesson lesson) {
        return LessonDTO.builder()
                .id(lesson.getId())
                .title(lesson.getTitle())
                .content(lesson.getContent())
                .videoUrl(lesson.getVideoUrl())
                .documentUrl(lesson.getDocumentUrl())
                .sortOrder(lesson.getSortOrder())
                .duration(lesson.getDuration())
                .isFreePreview(lesson.getIsFreePreview())
                .courseId(lesson.getCourse().getId())
                .courseTitle(lesson.getCourse().getTitle())
                .createdAt(lesson.getCreatedAt())
                .build();
    }
}
