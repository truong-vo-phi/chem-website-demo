-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: hoahoc_db
-- ------------------------------------------------------
-- Server version	8.0.45

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `avatar_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bio` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified` tinyint(1) NOT NULL DEFAULT '0',
  `enabled` tinyint(1) NOT NULL DEFAULT '1',
  `full_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `username` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK6dotkott2kjsp8vw4d0m25fb7` (`email`),
  UNIQUE KEY `UKr43af9ap4edm43mmtq01oddj6` (`username`),
  KEY `FKp56c1712k691lhsyewcssf40f` (`role_id`),
  CONSTRAINT `FKp56c1712k691lhsyewcssf40f` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,NULL,NULL,'2026-03-02 12:07:27.374433','admin@hoahoc.edu.vn',1,1,'Quan Tri Vien','$2a$10$uRA.rvqPuVJ08EOCEQAun.fepxVL5rxyBATst24g54Bw/92gkRqZO',NULL,'2026-03-02 12:07:27.374433','admin',3),(2,NULL,'ThS. Hoa hoc - DH KHTN, 12 nam kinh nghiem','2026-03-02 12:07:27.454351','teacher1@hoahoc.edu.vn',1,1,'Thay Quang Tung','$2a$10$Ka.1mSn/FfwmyHf3ONW3mOhvoxhTBMw3U3yO1cSPxJo/yHoHKFrn6',NULL,'2026-03-02 12:07:27.454351','teacher1',2),(3,NULL,'TS. Hoa Hoc Huu co - DH Bach Khoa, 8 nam kinh nghiem','2026-03-02 12:07:27.531264','teacher2@hoahoc.edu.vn',1,1,'Co Thanh Huong','$2a$10$/BTdrr3F0ZRtohijU0EguuIpMRKD9OHPVIHREoKxWQ03p//BkWNPi',NULL,'2026-03-02 12:07:27.531264','teacher2',2),(4,NULL,NULL,'2026-03-02 12:07:27.606722','student1@hoahoc.edu.vn',1,1,'Nguyen Van An','$2a$10$rvt.WrOSwMsUx8PUDcpUnulevgA1tyPd.MUAseb8DyUn1XIPsSoeu',NULL,'2026-03-02 12:07:27.606722','student1',1),(5,NULL,NULL,'2026-03-02 12:07:27.681192','student2@hoahoc.edu.vn',1,1,'Tran Thi Bich','$2a$10$x/EzDUx0CjYB7QXD/HuXQuiiW4b7GHqDfGsqLITdy7MSZazlBK65G',NULL,'2026-03-02 12:07:27.681192','student2',1),(6,NULL,NULL,'2026-03-02 12:07:27.765428','student3@hoahoc.edu.vn',1,1,'Le Minh Duc','$2a$10$hpXeWUgoiqUuwd6i4lo2He5ZbUOdKv2MXU94Su2U1LJZym44Q87ka',NULL,'2026-03-02 12:07:27.765428','student3',1),(7,NULL,NULL,'2026-03-02 12:07:27.842429','student4@hoahoc.edu.vn',1,1,'Pham Hoang Mai','$2a$10$kt72rFVYIf9bwuDu7reVs.W8vtGeFKHPm5/YqRQ8WmM.7y7iDgUd2',NULL,'2026-03-02 12:07:27.842429','student4',1),(8,NULL,NULL,'2026-03-02 12:07:27.917590','student5@hoahoc.edu.vn',1,1,'Vo Quoc Bao','$2a$10$nttaYGtGj04/8IE57Fc7yO6rJJ/rbVDiEr7VLhgw0yxUZtISprpDy',NULL,'2026-03-02 12:07:27.917590','student5',1),(9,NULL,NULL,'2026-03-02 12:10:27.308622','phitruong0606@gmail.com',0,1,'Võ Phi Trường','$2a$10$NPKbQFu6Wl3b.CVfKxzXDuj/4n5LlVt0EitSPm8HGmWD7CoivPXH.',NULL,'2026-03-02 12:10:27.308622','phitruong0606',1);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-04 19:24:23
