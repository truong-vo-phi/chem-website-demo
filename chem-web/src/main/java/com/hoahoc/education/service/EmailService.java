package com.hoahoc.education.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;

@Service
public class EmailService {

    @Autowired(required = false)
    private JavaMailSender mailSender;

    @Value("${spring.mail.username:noreply@hoahoc.edu.vn}")
    private String fromEmail;

    public void sendVerificationEmail(String toEmail, String username, String verificationLink) {
        if (mailSender == null) {
            System.out.println("⚠️ Mail sender chưa được cấu hình. Bỏ qua gửi email xác thực tới: " + toEmail);
            return;
        }

        SimpleMailMessage message = new SimpleMailMessage();
        message.setFrom(fromEmail);
        message.setTo(toEmail);
        message.setSubject("Xác thực tài khoản - Hóa Học Education");
        message.setText(String.format(
                "Xin chào %s,\n\n" +
                        "Cảm ơn bạn đã đăng ký tài khoản tại Hóa Học Education.\n\n" +
                        "Vui lòng nhấn vào liên kết sau để xác thực email:\n%s\n\n" +
                        "Liên kết có hiệu lực trong 24 giờ.\n\n" +
                        "Trân trọng,\nĐội ngũ Hóa Học Education",
                username, verificationLink));

        mailSender.send(message);
    }

    public void sendPasswordResetEmail(String toEmail, String resetLink) {
        if (mailSender == null) {
            System.out.println("⚠️ Mail sender chưa được cấu hình. Bỏ qua gửi email reset password tới: " + toEmail);
            return;
        }

        SimpleMailMessage message = new SimpleMailMessage();
        message.setFrom(fromEmail);
        message.setTo(toEmail);
        message.setSubject("Đặt lại mật khẩu - Hóa Học Education");
        message.setText(String.format(
                "Bạn đã yêu cầu đặt lại mật khẩu.\n\n" +
                        "Nhấn vào liên kết sau để đặt lại mật khẩu:\n%s\n\n" +
                        "Liên kết có hiệu lực trong 1 giờ.\n\n" +
                        "Nếu bạn không yêu cầu, vui lòng bỏ qua email này.\n\n" +
                        "Trân trọng,\nĐội ngũ Hóa Học Education",
                resetLink));

        mailSender.send(message);
    }
}
