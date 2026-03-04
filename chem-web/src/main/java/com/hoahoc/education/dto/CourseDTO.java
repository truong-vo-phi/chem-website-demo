package com.hoahoc.education.dto;

import lombok.*;
import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class CourseDTO {
    private Long id;
    private String title;
    private String description;
    private String thumbnailUrl;
    private Integer views;
    private Double price;
    private String duration;
    private Boolean active;
    private String teacherName;
    private Long teacherId;
    private String categoryName;
    private Long categoryId;
    private Integer lessonCount;
    private Integer enrollmentCount;
    private Double averageRating;
    private LocalDateTime createdAt;
}
