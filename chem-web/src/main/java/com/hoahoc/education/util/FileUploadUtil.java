package com.hoahoc.education.util;

import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.io.InputStream;
import java.nio.file.*;
import java.util.UUID;

public class FileUploadUtil {

    private static final String UPLOAD_DIR = "uploads";
    private static final long MAX_FILE_SIZE = 50 * 1024 * 1024; // 50MB
    private static final String[] ALLOWED_IMAGE_TYPES = { "image/jpeg", "image/png", "image/gif", "image/webp" };
    private static final String[] ALLOWED_VIDEO_TYPES = { "video/mp4", "video/mpeg", "video/webm" };
    private static final String[] ALLOWED_DOC_TYPES = { "application/pdf", "application/msword",
            "application/vnd.openxmlformats-officedocument.wordprocessingml.document" };

    public static String saveFile(MultipartFile file, String subDirectory) throws IOException {
        if (file.isEmpty()) {
            throw new IllegalArgumentException("File không được để trống!");
        }
        if (file.getSize() > MAX_FILE_SIZE) {
            throw new IllegalArgumentException("Kích thước file không được vượt quá 50MB!");
        }

        String originalFilename = file.getOriginalFilename();
        String extension = originalFilename != null ? originalFilename.substring(originalFilename.lastIndexOf("."))
                : "";
        String newFilename = UUID.randomUUID().toString() + extension;

        Path uploadPath = Paths.get(UPLOAD_DIR, subDirectory);
        if (!Files.exists(uploadPath)) {
            Files.createDirectories(uploadPath);
        }

        Path filePath = uploadPath.resolve(newFilename);
        try (InputStream inputStream = file.getInputStream()) {
            Files.copy(inputStream, filePath, StandardCopyOption.REPLACE_EXISTING);
        }

        return "/" + UPLOAD_DIR + "/" + subDirectory + "/" + newFilename;
    }

    public static boolean isValidImageType(String contentType) {
        for (String type : ALLOWED_IMAGE_TYPES) {
            if (type.equals(contentType))
                return true;
        }
        return false;
    }

    public static boolean isValidVideoType(String contentType) {
        for (String type : ALLOWED_VIDEO_TYPES) {
            if (type.equals(contentType))
                return true;
        }
        return false;
    }

    public static boolean isValidDocumentType(String contentType) {
        for (String type : ALLOWED_DOC_TYPES) {
            if (type.equals(contentType))
                return true;
        }
        return false;
    }

    public static void deleteFile(String filePath) throws IOException {
        Path path = Paths.get(filePath.startsWith("/") ? filePath.substring(1) : filePath);
        Files.deleteIfExists(path);
    }
}
