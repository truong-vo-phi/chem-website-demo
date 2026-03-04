package com.hoahoc.education.controller;

import com.hoahoc.education.dto.LoginRequest;
import com.hoahoc.education.dto.UserDTO;
import com.hoahoc.education.entity.Role;
import com.hoahoc.education.exception.ResourceNotFoundException;
import com.hoahoc.education.repository.RoleRepository;
import com.hoahoc.education.service.AuthService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    @Autowired
    private AuthService authService;

    @Autowired
    private RoleRepository roleRepository;

    /**
     * POST /api/auth/login
     * Body: { "username": "...", "password": "..." }
     */
    @PostMapping("/login")
    public ResponseEntity<Map<String, Object>> login(@Valid @RequestBody LoginRequest request) {
        Map<String, Object> response = authService.login(request);
        return ResponseEntity.ok(response);
    }

    /**
     * POST /api/auth/register
     * Body: { "username", "email", "password", "fullName" }
     */
    @PostMapping("/register")
    public ResponseEntity<UserDTO> register(@RequestBody Map<String, String> request) {
        String username = request.get("username");
        String email = request.get("email");
        String password = request.get("password");
        String fullName = request.get("fullName");

        if (username == null || email == null || password == null) {
            throw new IllegalArgumentException("Vui lòng điền đầy đủ thông tin đăng ký!");
        }

        // Mặc định đăng ký là ROLE_STUDENT
        Role studentRole = roleRepository.findByName("ROLE_STUDENT")
                .orElseThrow(() -> new ResourceNotFoundException("Chưa có role ROLE_STUDENT trong hệ thống"));

        UserDTO user = authService.register(username, email, password, fullName, studentRole);
        return ResponseEntity.ok(user);
    }
}
