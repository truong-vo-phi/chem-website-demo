package com.hoahoc.education.repository;

import com.hoahoc.education.entity.Comment;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface CommentRepository extends JpaRepository<Comment, Long> {
    List<Comment> findByLessonIdAndParentIsNullOrderByCreatedAtDesc(Long lessonId);

    List<Comment> findByParentIdOrderByCreatedAtAsc(Long parentId);

    long countByLessonId(Long lessonId);
}
