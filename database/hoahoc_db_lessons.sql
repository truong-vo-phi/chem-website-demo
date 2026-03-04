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
-- Table structure for table `lessons`
--

DROP TABLE IF EXISTS `lessons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lessons` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `content` text COLLATE utf8mb4_unicode_ci,
  `created_at` datetime(6) DEFAULT NULL,
  `document_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `duration` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_free_preview` tinyint(1) NOT NULL DEFAULT '0',
  `sort_order` int NOT NULL DEFAULT '0',
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `video_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `course_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK17ucc7gjfjddsyi0gvstkqeat` (`course_id`),
  CONSTRAINT `FK17ucc7gjfjddsyi0gvstkqeat` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lessons`
--

LOCK TABLES `lessons` WRITE;
/*!40000 ALTER TABLE `lessons` DISABLE KEYS */;
INSERT INTO `lessons` VALUES (1,'Mo hinh nguyen tu trong lich su hoa hoc','2026-03-02 12:09:49.562173',NULL,'15 phut',1,1,'Gioi thieu ve nguyen tu','2026-03-02 12:09:49.562173','https://youtube.com/watch?v=example1',1),(2,'Proton, notron va cac tinh chat','2026-03-02 12:09:49.607083',NULL,'20 phut',0,2,'Cau truc hat nhan nguyen tu','2026-03-02 12:09:49.607083','https://youtube.com/watch?v=example2',1),(3,'Phan bo electron tren cac lop va phan lop','2026-03-02 12:09:49.616610',NULL,'25 phut',0,3,'Lop vo electron','2026-03-02 12:09:49.616610','https://youtube.com/watch?v=example3',1),(4,'Bai tap tu co ban den nang cao','2026-03-02 12:09:49.625588','https://hoahoc.edu.vn/docs/baitap-ctntu.pdf','20 phut',0,4,'Bai tap tong hop','2026-03-02 12:09:49.625588',NULL,1),(5,'Lich su va cau truc bang tuan hoan','2026-03-02 12:09:49.633590',NULL,'20 phut',1,1,'Tong quan bang tuan hoan','2026-03-02 12:09:49.634599','https://youtube.com/watch?v=example5',2),(6,'Nhom IA, IIA, VIIA, VIIIA va tinh chat','2026-03-02 12:09:49.642641',NULL,'25 phut',0,2,'Cac nhom nguyen to','2026-03-02 12:09:49.642641','https://youtube.com/watch?v=example6',2),(7,'Quy luat bien doi tinh chat trong chu ki va nhom','2026-03-02 12:09:49.651525',NULL,'20 phut',0,3,'Quy luat bien doi','2026-03-02 12:09:49.651525','https://youtube.com/watch?v=example7',2),(8,'Chat dien li manh va chat dien li yeu','2026-03-02 12:09:49.659947',NULL,'18 phut',1,1,'Khai niem su dien li','2026-03-02 12:09:49.659947','https://youtube.com/watch?v=example8',5),(9,'Dinh nghia theo Areniut va Bronsted','2026-03-02 12:09:49.668947',NULL,'22 phut',0,2,'Axit - Bazo - Muoi','2026-03-02 12:09:49.668947','https://youtube.com/watch?v=example9',5),(10,'Cach tinh pH, pOH va bai tap ap dung','2026-03-02 12:09:49.678038',NULL,'25 phut',0,3,'Tinh pH cua dung dich','2026-03-02 12:09:49.678038','https://youtube.com/watch?v=example10',5),(11,'Huong dan cach phan tich de thi THPT','2026-03-02 12:09:49.687039',NULL,'30 phut',1,1,'Phan tich cau truc de thi','2026-03-02 12:09:49.687039','https://youtube.com/watch?v=example11',10),(12,'Cau 1-20: Ly thuyet co ban','2026-03-02 12:09:49.697701',NULL,'30 phut',0,2,'Giai chi tiet de so 01 - Phan 1','2026-03-02 12:09:49.697701','https://youtube.com/watch?v=example12',10),(13,'Cau 21-40: Bai tap nang cao','2026-03-02 12:09:49.707663',NULL,'30 phut',0,3,'Giai chi tiet de so 01 - Phan 2','2026-03-02 12:09:49.707663','https://youtube.com/watch?v=example13',10);
/*!40000 ALTER TABLE `lessons` ENABLE KEYS */;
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
