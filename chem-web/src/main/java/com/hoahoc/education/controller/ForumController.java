package com.hoahoc.education.controller;

import com.hoahoc.education.dto.ForumCommentDTO;
import com.hoahoc.education.dto.ForumPostDTO;
import com.hoahoc.education.service.ForumService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/forum")
public class ForumController {

    @Autowired
    private ForumService forumService;

    @GetMapping("/posts")
    public ResponseEntity<List<ForumPostDTO>> getAllPosts() {
        return ResponseEntity.ok(forumService.getAllPosts());
    }

    @GetMapping("/posts/{id}")
    public ResponseEntity<ForumPostDTO> getPostById(@PathVariable Long id) {
        return ResponseEntity.ok(forumService.getPostById(id));
    }

    @PostMapping("/posts")
    public ResponseEntity<ForumPostDTO> createPost(@RequestBody Map<String, Object> body) {
        Long userId = Long.valueOf(body.get("userId").toString());
        String title = body.get("title").toString();
        String content = body.get("content").toString();
        return ResponseEntity.ok(forumService.createPost(userId, title, content));
    }

    @PostMapping("/posts/{id}/like")
    public ResponseEntity<ForumPostDTO> likePost(@PathVariable Long id) {
        return ResponseEntity.ok(forumService.likePost(id));
    }

    @PostMapping("/posts/{id}/dislike")
    public ResponseEntity<ForumPostDTO> dislikePost(@PathVariable Long id) {
        return ResponseEntity.ok(forumService.dislikePost(id));
    }

    @GetMapping("/posts/{postId}/comments")
    public ResponseEntity<List<ForumCommentDTO>> getCommentsByPost(@PathVariable Long postId) {
        return ResponseEntity.ok(forumService.getCommentsByPost(postId));
    }

    @PostMapping("/posts/{postId}/comments")
    public ResponseEntity<ForumCommentDTO> addComment(@PathVariable Long postId,
            @RequestBody Map<String, Object> body) {
        Long userId = Long.valueOf(body.get("userId").toString());
        String content = body.get("content").toString();
        return ResponseEntity.ok(forumService.addComment(postId, userId, content));
    }

    @PostMapping("/comments/{id}/like")
    public ResponseEntity<ForumCommentDTO> likeComment(@PathVariable Long id) {
        return ResponseEntity.ok(forumService.likeComment(id));
    }

    @PostMapping("/comments/{id}/dislike")
    public ResponseEntity<ForumCommentDTO> dislikeComment(@PathVariable Long id) {
        return ResponseEntity.ok(forumService.dislikeComment(id));
    }
}
