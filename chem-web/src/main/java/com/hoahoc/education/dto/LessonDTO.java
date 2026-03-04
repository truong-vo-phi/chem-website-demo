package com.hoahoc.education.dto;

import lombok.*;
import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class LessonDTO {
    private Long id;
    private String title;
    private String content;
    private String videoUrl;
    private String documentUrl;
    private Integer sortOrder;
    private String duration;
    private Boolean isFreePreview;
    private Long courseId;
    private String courseTitle;
    private LocalDateTime createdAt;
}
