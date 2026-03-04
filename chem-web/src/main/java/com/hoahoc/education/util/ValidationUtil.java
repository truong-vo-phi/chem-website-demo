package com.hoahoc.education.util;

import java.util.regex.Pattern;

public class ValidationUtil {

    private static final Pattern EMAIL_PATTERN = Pattern.compile(
            "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$");

    private static final Pattern PHONE_PATTERN = Pattern.compile(
            "^(0|\\+84)[0-9]{9,10}$");

    private static final int MIN_PASSWORD_LENGTH = 6;
    private static final int MAX_USERNAME_LENGTH = 50;

    public static boolean isValidEmail(String email) {
        return email != null && EMAIL_PATTERN.matcher(email).matches();
    }

    public static boolean isValidPhone(String phone) {
        return phone != null && PHONE_PATTERN.matcher(phone).matches();
    }

    public static boolean isValidPassword(String password) {
        return password != null && password.length() >= MIN_PASSWORD_LENGTH;
    }

    public static boolean isValidUsername(String username) {
        return username != null && !username.isBlank()
                && username.length() <= MAX_USERNAME_LENGTH
                && username.matches("^[a-zA-Z0-9._-]+$");
    }

    public static void validateRegistration(String username, String email, String password) {
        if (!isValidUsername(username)) {
            throw new IllegalArgumentException(
                    "Tên đăng nhập không hợp lệ! Chỉ chấp nhận chữ cái, số, dấu chấm, gạch dưới, gạch ngang.");
        }
        if (!isValidEmail(email)) {
            throw new IllegalArgumentException("Email không hợp lệ!");
        }
        if (!isValidPassword(password)) {
            throw new IllegalArgumentException("Mật khẩu phải có ít nhất " + MIN_PASSWORD_LENGTH + " ký tự!");
        }
    }
}
