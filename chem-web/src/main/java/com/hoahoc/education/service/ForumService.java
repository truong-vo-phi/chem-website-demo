package com.hoahoc.education.service;

import com.hoahoc.education.dto.ForumCommentDTO;
import com.hoahoc.education.dto.ForumPostDTO;
import com.hoahoc.education.entity.ForumComment;
import com.hoahoc.education.entity.ForumPost;
import com.hoahoc.education.entity.User;
import com.hoahoc.education.exception.ResourceNotFoundException;
import com.hoahoc.education.repository.ForumCommentRepository;
import com.hoahoc.education.repository.ForumPostRepository;
import com.hoahoc.education.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
@Transactional
public class ForumService {

    @Autowired
    private ForumPostRepository forumPostRepository;

    @Autowired
    private ForumCommentRepository forumCommentRepository;

    @Autowired
    private UserRepository userRepository;

    public List<ForumPostDTO> getAllPosts() {
        return forumPostRepository.findAllByOrderByCreatedAtDesc().stream()
                .map(this::toPostDTO)
                .collect(Collectors.toList());
    }

    public ForumPostDTO getPostById(Long id) {
        ForumPost post = forumPostRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Bài viết", "id", id));

        // Increase view count
        post.setViews(post.getViews() + 1);
        forumPostRepository.save(post);

        return toPostDTO(post);
    }

    public ForumPostDTO createPost(Long userId, String title, String content) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("Người dùng", "id", userId));

        ForumPost post = ForumPost.builder()
                .user(user)
                .title(title)
                .content(content)
                .build();

        return toPostDTO(forumPostRepository.save(post));
    }

    public ForumPostDTO likePost(Long id) {
        ForumPost post = forumPostRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Bài viết", "id", id));
        post.setLikes(post.getLikes() + 1);
        return toPostDTO(forumPostRepository.save(post));
    }

    public ForumPostDTO dislikePost(Long id) {
        ForumPost post = forumPostRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Bài viết", "id", id));
        post.setDislikes(post.getDislikes() + 1);
        return toPostDTO(forumPostRepository.save(post));
    }

    public List<ForumCommentDTO> getCommentsByPost(Long postId) {
        return forumCommentRepository.findByPostIdOrderByCreatedAtAsc(postId).stream()
                .map(this::toCommentDTO)
                .collect(Collectors.toList());
    }

    public ForumCommentDTO addComment(Long postId, Long userId, String content) {
        ForumPost post = forumPostRepository.findById(postId)
                .orElseThrow(() -> new ResourceNotFoundException("Bài viết", "id", postId));
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("Người dùng", "id", userId));

        ForumComment comment = ForumComment.builder()
                .post(post)
                .user(user)
                .content(content)
                .build();

        return toCommentDTO(forumCommentRepository.save(comment));
    }

    public ForumCommentDTO likeComment(Long id) {
        ForumComment comment = forumCommentRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Bình luận", "id", id));
        comment.setLikes(comment.getLikes() + 1);
        return toCommentDTO(forumCommentRepository.save(comment));
    }

    public ForumCommentDTO dislikeComment(Long id) {
        ForumComment comment = forumCommentRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Bình luận", "id", id));
        comment.setDislikes(comment.getDislikes() + 1);
        return toCommentDTO(forumCommentRepository.save(comment));
    }

    private ForumPostDTO toPostDTO(ForumPost post) {
        return ForumPostDTO.builder()
                .id(post.getId())
                .title(post.getTitle())
                .content(post.getContent())
                .authorId(post.getUser() != null ? post.getUser().getId() : null)
                .authorName(post.getUser() != null ? post.getUser().getFullName() : "Khách")
                .authorAvatar(post.getUser() != null ? post.getUser().getAvatarUrl() : null)
                .likes(post.getLikes())
                .dislikes(post.getDislikes())
                .views(post.getViews())
                .commentCount(forumCommentRepository.countByPostId(post.getId()))
                .createdAt(post.getCreatedAt())
                .updatedAt(post.getUpdatedAt())
                .build();
    }

    private ForumCommentDTO toCommentDTO(ForumComment comment) {
        return ForumCommentDTO.builder()
                .id(comment.getId())
                .postId(comment.getPost().getId())
                .authorId(comment.getUser() != null ? comment.getUser().getId() : null)
                .authorName(comment.getUser() != null ? comment.getUser().getFullName() : "Khách")
                .authorAvatar(comment.getUser() != null ? comment.getUser().getAvatarUrl() : null)
                .content(comment.getContent())
                .likes(comment.getLikes())
                .dislikes(comment.getDislikes())
                .createdAt(comment.getCreatedAt())
                .build();
    }
}
