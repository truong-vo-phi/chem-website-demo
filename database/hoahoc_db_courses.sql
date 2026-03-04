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
-- Table structure for table `courses`
--

DROP TABLE IF EXISTS `courses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `courses` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime(6) DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `duration` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` double NOT NULL DEFAULT '0',
  `thumbnail_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `views` int NOT NULL DEFAULT '0',
  `category_id` bigint DEFAULT NULL,
  `teacher_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK72l5dj585nq7i6xxv1vj51lyn` (`category_id`),
  KEY `FKt4ba5fab1x56tmt4nsypv5lm5` (`teacher_id`),
  CONSTRAINT `FK72l5dj585nq7i6xxv1vj51lyn` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  CONSTRAINT `FKt4ba5fab1x56tmt4nsypv5lm5` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `courses`
--

LOCK TABLES `courses` WRITE;
/*!40000 ALTER TABLE `courses` DISABLE KEYS */;
INSERT INTO `courses` VALUES (1,1,'2026-03-02 12:07:28.012742','Bai giang chi tiet ve mo hinh nguyen tu, hat nhan, electron lop vo','45 phut',0,NULL,'Cau tao nguyen tu - Chinh phuc diem 10','2026-03-02 12:07:28.012742',12400,1,2),(2,1,'2026-03-02 12:07:28.023365','Hoc thuoc bang tuan hoan de dang qua so do tu duy va meo ghi nho','60 phut',0,NULL,'Bang tuan hoan cac nguyen to hoa hoc','2026-03-02 12:07:28.023365',9800,1,2),(3,1,'2026-03-02 12:07:28.033013','Phan biet cac loai lien ket, ung dung vao phan tu thuc te','50 phut',49000,NULL,'Lien ket hoa hoc - Ionic va Cong hoa tri','2026-03-02 12:07:28.033013',7600,1,2),(4,1,'2026-03-02 12:07:28.042646','Can bang phuong trinh oxi hoa khu bang phuong phap thang bang electron','55 phut',49000,NULL,'Phan ung oxi hoa - khu lop 10','2026-03-02 12:07:28.042646',8900,1,3),(5,1,'2026-03-02 12:07:28.054863','Ly thuyet va bai tap ve pH, can bang ion trong dung dich','70 phut',79000,NULL,'Su dien li - Axit, Bazo, Muoi','2026-03-02 12:07:28.054863',6500,2,2),(6,1,'2026-03-02 12:07:28.065860','Ankan, cau truc phan tu, tinh chat hoa hoc va ung dung','65 phut',79000,NULL,'Hoa hoc huu co - Hidrocacbon no','2026-03-02 12:07:28.065860',5300,2,3),(7,1,'2026-03-02 12:07:28.078832','Tong hop kien thuc ancol, phenol tu co ban den nang cao','80 phut',99000,NULL,'Ancol - Phenol: Ly thuyet va Bai tap','2026-03-02 12:07:28.078832',4100,2,2),(8,1,'2026-03-02 12:07:28.091488','Phan loai, tinh chat, ung dung polime trong cong nghiep','60 phut',0,NULL,'Polime - Vat lieu Polime tong hop','2026-03-02 12:07:28.091488',4700,3,3),(9,1,'2026-03-02 12:07:28.101673','Natri, Kali, Canxi, Magie - tinh chat va phan ung dac trung','85 phut',129000,NULL,'Kim loai kiem, kiem tho va hop chat','2026-03-02 12:07:28.101673',6200,3,2),(10,1,'2026-03-02 12:07:28.112991','De thi thu theo cau truc moi, co dap an chi tiet','90 phut',0,NULL,'Luyen de thi THPT Quoc gia - De so 01','2026-03-02 12:07:28.112991',15200,4,2),(11,1,'2026-03-02 12:07:28.122627','De thi tap trung vao phan Hoa huu co va kim loai','90 phut',0,NULL,'Luyen de thi THPT Quoc gia - De so 02','2026-03-02 12:07:28.122627',11300,4,3);
/*!40000 ALTER TABLE `courses` ENABLE KEYS */;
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
