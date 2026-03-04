package com.hoahoc.education.dto;

import lombok.*;
import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class EnrollmentDTO {
    private Long id;
    private Long userId;
    private String username;
    private String fullName;
    private Long courseId;
    private String courseTitle;
    private Integer progress;
    private String status;
    private LocalDateTime enrolledAt;
    private LocalDateTime completedAt;
}
