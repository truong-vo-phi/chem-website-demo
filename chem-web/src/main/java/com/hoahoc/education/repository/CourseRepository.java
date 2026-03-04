package com.hoahoc.education.repository;

import com.hoahoc.education.entity.Course;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface CourseRepository extends JpaRepository<Course, Long> {
    List<Course> findByCategoryId(Long categoryId);

    List<Course> findByTeacherId(Long teacherId);

    List<Course> findByActiveTrue();

    List<Course> findByTitleContainingIgnoreCase(String keyword);

    @Query("SELECT c FROM Course c WHERE c.active = true ORDER BY c.views DESC")
    List<Course> findPopularCourses();

    @Query("SELECT c FROM Course c WHERE c.active = true AND c.price = 0.0")
    List<Course> findFreeCourses();
}
