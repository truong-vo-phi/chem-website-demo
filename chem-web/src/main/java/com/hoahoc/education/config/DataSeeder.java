package com.hoahoc.education.config;

import com.hoahoc.education.entity.*;
import com.hoahoc.education.repository.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.crypto.password.PasswordEncoder;

import java.util.List;

@Configuration
public class DataSeeder implements CommandLineRunner {

        @Autowired
        private RoleRepository roleRepository;

        @Autowired
        private UserRepository userRepository;

        @Autowired
        private CategoryRepository categoryRepository;

        @Autowired
        private CourseRepository courseRepository;

        @Autowired
        private LessonRepository lessonRepository;

        @Autowired
        private EnrollmentRepository enrollmentRepository;

        @Autowired
        private FeedbackRepository feedbackRepository;

        @Autowired
        private PasswordEncoder passwordEncoder;

        @Override
        public void run(String... args) {
                // ─── 1. Seed Roles ─────────────────────────────
                Role studentRole = seedRole("ROLE_STUDENT", "Hoc sinh");
                Role teacherRole = seedRole("ROLE_TEACHER", "Giao vien");
                Role adminRole = seedRole("ROLE_ADMIN", "Quan tri vien");
                System.out.println("Roles da duoc tao.");

                // ─── 2. Seed Users ─────────────────────────────
                // Admin
                User admin = seedUser("admin", "admin@hoahoc.edu.vn", "admin123",
                                "Quan Tri Vien", null, adminRole);

                // Teachers
                User teacher1 = seedUser("teacher1", "teacher1@hoahoc.edu.vn", "teacher123",
                                "Thay Quang Tung", "ThS. Hoa hoc - DH KHTN, 12 nam kinh nghiem", teacherRole);
                User teacher2 = seedUser("teacher2", "teacher2@hoahoc.edu.vn", "teacher123",
                                "Co Thanh Huong", "TS. Hoa Hoc Huu co - DH Bach Khoa, 8 nam kinh nghiem", teacherRole);

                // Students
                User student1 = seedUser("student1", "student1@hoahoc.edu.vn", "student123",
                                "Nguyen Van An", null, studentRole);
                User student2 = seedUser("student2", "student2@hoahoc.edu.vn", "student123",
                                "Tran Thi Bich", null, studentRole);
                User student3 = seedUser("student3", "student3@hoahoc.edu.vn", "student123",
                                "Le Minh Duc", null, studentRole);
                User student4 = seedUser("student4", "student4@hoahoc.edu.vn", "student123",
                                "Pham Hoang Mai", null, studentRole);
                User student5 = seedUser("student5", "student5@hoahoc.edu.vn", "student123",
                                "Vo Quoc Bao", null, studentRole);

                System.out.println("Users da duoc tao.");

                // ─── 3. Seed Categories ────────────────────────
                seedCategory("Lop 10 - Hoa hoc", "Nen tang Hoa hoc lop 10", "science", 1);
                seedCategory("Lop 11 - Hoa hoc", "He thong bai giang lop 11", "biotech", 2);
                seedCategory("Lop 12 - Hoa hoc", "Toan bo chuong trinh lop 12", "grade", 3);
                seedCategory("On thi Dai hoc", "De thi thu va chien luoc on thi", "auto_stories", 4);
                seedCategory("Dai hoc - Cao dang", "Tai lieu danh cho sinh vien DH-CD", "school", 5);
                seedCategory("Boi duong HSG Hoa", "Chuong trinh boi duong HSG Hoa hoc", "military_tech", 6);
                seedCategory("Ky nang va Phuong phap", "Ky nang hoc tap hieu qua", "psychology", 7);
                System.out.println("Categories da duoc seed.");

                // ─── 4. Seed Courses ───────────────────────────
                Category cat10 = categoryRepository.findByName("Lop 10 - Hoa hoc").orElse(null);
                Category cat11 = categoryRepository.findByName("Lop 11 - Hoa hoc").orElse(null);
                Category cat12 = categoryRepository.findByName("Lop 12 - Hoa hoc").orElse(null);
                Category catOnthi = categoryRepository.findByName("On thi Dai hoc").orElse(null);

                Course c1 = seedCourse("Cau tao nguyen tu - Chinh phuc diem 10",
                                "Bai giang chi tiet ve mo hinh nguyen tu, hat nhan, electron lop vo",
                                12400, 0.0, "45 phut", teacher1, cat10);
                Course c2 = seedCourse("Bang tuan hoan cac nguyen to hoa hoc",
                                "Hoc thuoc bang tuan hoan de dang qua so do tu duy va meo ghi nho",
                                9800, 0.0, "60 phut", teacher1, cat10);
                Course c3 = seedCourse("Lien ket hoa hoc - Ionic va Cong hoa tri",
                                "Phan biet cac loai lien ket, ung dung vao phan tu thuc te",
                                7600, 49000.0, "50 phut", teacher1, cat10);
                Course c4 = seedCourse("Phan ung oxi hoa - khu lop 10",
                                "Can bang phuong trinh oxi hoa khu bang phuong phap thang bang electron",
                                8900, 49000.0, "55 phut", teacher2, cat10);
                Course c5 = seedCourse("Su dien li - Axit, Bazo, Muoi",
                                "Ly thuyet va bai tap ve pH, can bang ion trong dung dich",
                                6500, 79000.0, "70 phut", teacher1, cat11);
                Course c6 = seedCourse("Hoa hoc huu co - Hidrocacbon no",
                                "Ankan, cau truc phan tu, tinh chat hoa hoc va ung dung",
                                5300, 79000.0, "65 phut", teacher2, cat11);
                Course c7 = seedCourse("Ancol - Phenol: Ly thuyet va Bai tap",
                                "Tong hop kien thuc ancol, phenol tu co ban den nang cao",
                                4100, 99000.0, "80 phut", teacher1, cat11);
                Course c8 = seedCourse("Polime - Vat lieu Polime tong hop",
                                "Phan loai, tinh chat, ung dung polime trong cong nghiep",
                                4700, 0.0, "60 phut", teacher2, cat12);
                Course c9 = seedCourse("Kim loai kiem, kiem tho va hop chat",
                                "Natri, Kali, Canxi, Magie - tinh chat va phan ung dac trung",
                                6200, 129000.0, "85 phut", teacher1, cat12);
                Course c10 = seedCourse("Luyen de thi THPT Quoc gia - De so 01",
                                "De thi thu theo cau truc moi, co dap an chi tiet",
                                15200, 0.0, "90 phut", teacher1, catOnthi);
                Course c11 = seedCourse("Luyen de thi THPT Quoc gia - De so 02",
                                "De thi tap trung vao phan Hoa huu co va kim loai",
                                11300, 0.0, "90 phut", teacher2, catOnthi);

                System.out.println("Courses da duoc seed. Tong: " + courseRepository.count());

                // ─── 5. Seed Lessons ──────────────────────────
                if (c1 != null && lessonRepository.count() == 0) {
                        seedLesson("Gioi thieu ve nguyen tu", "Mo hinh nguyen tu trong lich su hoa hoc",
                                        "https://youtube.com/watch?v=example1", null, 1, "15 phut", true, c1);
                        seedLesson("Cau truc hat nhan nguyen tu", "Proton, notron va cac tinh chat",
                                        "https://youtube.com/watch?v=example2", null, 2, "20 phut", false, c1);
                        seedLesson("Lop vo electron", "Phan bo electron tren cac lop va phan lop",
                                        "https://youtube.com/watch?v=example3", null, 3, "25 phut", false, c1);
                        seedLesson("Bai tap tong hop", "Bai tap tu co ban den nang cao",
                                        null, "https://hoahoc.edu.vn/docs/baitap-ctntu.pdf", 4, "20 phut", false, c1);
                }
                if (c2 != null && c2.getId() != null) {
                        seedLesson("Tong quan bang tuan hoan", "Lich su va cau truc bang tuan hoan",
                                        "https://youtube.com/watch?v=example5", null, 1, "20 phut", true, c2);
                        seedLesson("Cac nhom nguyen to", "Nhom IA, IIA, VIIA, VIIIA va tinh chat",
                                        "https://youtube.com/watch?v=example6", null, 2, "25 phut", false, c2);
                        seedLesson("Quy luat bien doi", "Quy luat bien doi tinh chat trong chu ki va nhom",
                                        "https://youtube.com/watch?v=example7", null, 3, "20 phut", false, c2);
                }
                if (c5 != null && c5.getId() != null) {
                        seedLesson("Khai niem su dien li", "Chat dien li manh va chat dien li yeu",
                                        "https://youtube.com/watch?v=example8", null, 1, "18 phut", true, c5);
                        seedLesson("Axit - Bazo - Muoi", "Dinh nghia theo Areniut va Bronsted",
                                        "https://youtube.com/watch?v=example9", null, 2, "22 phut", false, c5);
                        seedLesson("Tinh pH cua dung dich", "Cach tinh pH, pOH va bai tap ap dung",
                                        "https://youtube.com/watch?v=example10", null, 3, "25 phut", false, c5);
                }
                if (c10 != null && c10.getId() != null) {
                        seedLesson("Phan tich cau truc de thi", "Huong dan cach phan tich de thi THPT",
                                        "https://youtube.com/watch?v=example11", null, 1, "30 phut", true, c10);
                        seedLesson("Giai chi tiet de so 01 - Phan 1", "Cau 1-20: Ly thuyet co ban",
                                        "https://youtube.com/watch?v=example12", null, 2, "30 phut", false, c10);
                        seedLesson("Giai chi tiet de so 01 - Phan 2", "Cau 21-40: Bai tap nang cao",
                                        "https://youtube.com/watch?v=example13", null, 3, "30 phut", false, c10);
                }
                System.out.println("Lessons da duoc seed. Tong: " + lessonRepository.count());

                // ─── 6. Seed Enrollments ──────────────────────
                if (enrollmentRepository.count() == 0) {
                        if (c1 != null) {
                                seedEnrollment(student1, c1, 75, Enrollment.EnrollmentStatus.ACTIVE);
                                seedEnrollment(student2, c1, 100, Enrollment.EnrollmentStatus.COMPLETED);
                                seedEnrollment(student3, c1, 30, Enrollment.EnrollmentStatus.ACTIVE);
                        }
                        if (c2 != null) {
                                seedEnrollment(student1, c2, 50, Enrollment.EnrollmentStatus.ACTIVE);
                                seedEnrollment(student4, c2, 100, Enrollment.EnrollmentStatus.COMPLETED);
                        }
                        if (c5 != null) {
                                seedEnrollment(student1, c5, 20, Enrollment.EnrollmentStatus.ACTIVE);
                                seedEnrollment(student2, c5, 60, Enrollment.EnrollmentStatus.ACTIVE);
                                seedEnrollment(student5, c5, 10, Enrollment.EnrollmentStatus.ACTIVE);
                        }
                        if (c10 != null) {
                                seedEnrollment(student1, c10, 40, Enrollment.EnrollmentStatus.ACTIVE);
                                seedEnrollment(student2, c10, 90, Enrollment.EnrollmentStatus.ACTIVE);
                                seedEnrollment(student3, c10, 100, Enrollment.EnrollmentStatus.COMPLETED);
                                seedEnrollment(student4, c10, 55, Enrollment.EnrollmentStatus.ACTIVE);
                                seedEnrollment(student5, c10, 15, Enrollment.EnrollmentStatus.ACTIVE);
                        }
                        System.out.println("Enrollments da duoc seed. Tong: " + enrollmentRepository.count());
                }

                // ─── 7. Seed Feedbacks ────────────────────────
                if (feedbackRepository.count() == 0) {
                        if (c1 != null) {
                                seedFeedback(student2, c1, 5, "Bai giang rat hay va de hieu. Thay giang rat tren dan!");
                                seedFeedback(student3, c1, 4, "Noi dung tot, nhung can bo sung them bai tap.");
                        }
                        if (c2 != null) {
                                seedFeedback(student4, c2, 5, "Meo ghi nho bang tuan hoan cuc ky huu ich!");
                                seedFeedback(student1, c2, 4, "Bai giang sinh dong, de tiep thu.");
                        }
                        if (c5 != null) {
                                seedFeedback(student2, c5, 5, "Kien thuc duoc trinh bay co he thong, rat de hieu.");
                        }
                        if (c10 != null) {
                                seedFeedback(student3, c10, 5, "De thi sat cau truc that, dap an chi tiet. Tuyet voi!");
                                seedFeedback(student4, c10, 4, "Rat bo ich cho viec on thi THPT.");
                                seedFeedback(student2, c10, 5, "Cam on thay, con da lam tot bai thi nho khoa hoc nay.");
                        }
                        System.out.println("Feedbacks da duoc seed. Tong: " + feedbackRepository.count());
                }

                System.out.println("=== DataSeeder hoan tat! ===");
        }

        // ─── Helper Methods ─────────────────────────────────
        private Role seedRole(String name, String description) {
                return roleRepository.findByName(name).orElseGet(() -> {
                        Role role = new Role();
                        role.setName(name);
                        role.setDescription(description);
                        return roleRepository.save(role);
                });
        }

        private User seedUser(String username, String email, String pwd, String fullName, String bio, Role role) {
                if (!userRepository.existsByUsername(username)) {
                        User user = User.builder()
                                        .username(username)
                                        .email(email)
                                        .password(passwordEncoder.encode(pwd))
                                        .fullName(fullName)
                                        .bio(bio)
                                        .role(role)
                                        .enabled(true)
                                        .emailVerified(true)
                                        .build();
                        user = userRepository.save(user);
                        System.out.println("  + User: " + username + " / " + pwd);
                        return user;
                }
                return userRepository.findByUsername(username).orElse(null);
        }

        private void seedCategory(String name, String description, String icon, int order) {
                if (!categoryRepository.existsByName(name)) {
                        Category cat = Category.builder()
                                        .name(name)
                                        .description(description)
                                        .iconUrl(icon)
                                        .sortOrder(order)
                                        .build();
                        categoryRepository.save(cat);
                }
        }

        private Course seedCourse(String title, String description, int views, double price,
                        String duration, User teacher, Category category) {
                if (courseRepository.findByTitleContainingIgnoreCase(title).isEmpty()) {
                        Course course = Course.builder()
                                        .title(title)
                                        .description(description)
                                        .views(views)
                                        .price(price)
                                        .duration(duration)
                                        .active(true)
                                        .teacher(teacher)
                                        .category(category)
                                        .build();
                        return courseRepository.save(course);
                }
                List<Course> existing = courseRepository.findByTitleContainingIgnoreCase(title);
                return existing.isEmpty() ? null : existing.get(0);
        }

        private void seedLesson(String title, String content, String videoUrl, String docUrl,
                        int order, String duration, boolean freePreview, Course course) {
                if (lessonRepository.findByCourseId(course.getId()).size() < order) {
                        Lesson lesson = Lesson.builder()
                                        .title(title)
                                        .content(content)
                                        .videoUrl(videoUrl)
                                        .documentUrl(docUrl)
                                        .sortOrder(order)
                                        .duration(duration)
                                        .isFreePreview(freePreview)
                                        .course(course)
                                        .build();
                        lessonRepository.save(lesson);
                }
        }

        private void seedEnrollment(User user, Course course, int progress, Enrollment.EnrollmentStatus status) {
                if (user != null && course != null) {
                        Enrollment enrollment = Enrollment.builder()
                                        .user(user)
                                        .course(course)
                                        .progress(progress)
                                        .status(status)
                                        .build();
                        if (status == Enrollment.EnrollmentStatus.COMPLETED) {
                                enrollment.setCompletedAt(java.time.LocalDateTime.now());
                        }
                        enrollmentRepository.save(enrollment);
                }
        }

        private void seedFeedback(User user, Course course, int rating, String comment) {
                if (user != null && course != null) {
                        Feedback feedback = Feedback.builder()
                                        .user(user)
                                        .course(course)
                                        .rating(rating)
                                        .comment(comment)
                                        .build();
                        feedbackRepository.save(feedback);
                }
        }
}
