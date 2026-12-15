-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: attendance_service_db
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
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(255) NOT NULL,
  `teacherId` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`),
  KEY `teacherId` (`teacherId`),
  CONSTRAINT `courses_ibfk_1` FOREIGN KEY (`teacherId`) REFERENCES `teachers` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `courses`
--

LOCK TABLES `courses` WRITE;
/*!40000 ALTER TABLE `courses` DISABLE KEYS */;
INSERT INTO `courses` VALUES ('bdb9cbc9-a397-11f1-9d7e-489ebd75cb36','Programming Fundamentals','CS101','c2fdf97c-a395-11f1-9d7e-489ebd75cb36','2026-08-29 16:22:34','2026-08-29 16:22:34'),('bdb9defb-a397-11f1-9d7e-489ebd75cb36','Computer Organization','CS102','c2fe837d-a395-11f1-9d7e-489ebd75cb36','2026-08-29 16:22:34','2026-08-29 16:22:34'),('bdb9e50c-a397-11f1-9d7e-489ebd75cb36','Discrete Mathematics','MA101','c2fe8f47-a395-11f1-9d7e-489ebd75cb36','2026-08-29 16:22:34','2026-08-29 16:22:34'),('bdb9e9d6-a397-11f1-9d7e-489ebd75cb36','Data Structures','CS201','c2fe98c8-a395-11f1-9d7e-489ebd75cb36','2026-08-29 16:22:34','2026-08-29 16:22:34'),('bdb9ee40-a397-11f1-9d7e-489ebd75cb36','Database Management Systems','CS202','c2fe9da8-a395-11f1-9d7e-489ebd75cb36','2026-08-29 16:22:34','2026-08-29 16:22:34'),('bdb9f28f-a397-11f1-9d7e-489ebd75cb36','Object Oriented Programming','CS203','c2fea242-a395-11f1-9d7e-489ebd75cb36','2026-08-29 16:22:34','2026-08-29 16:22:34'),('bdb9f70b-a397-11f1-9d7e-489ebd75cb36','Operating Systems','CS301','c2fead0b-a395-11f1-9d7e-489ebd75cb36','2026-08-29 16:22:34','2026-08-29 16:22:34'),('bdb9fb58-a397-11f1-9d7e-489ebd75cb36','Computer Networks','CS302','c2feb27b-a395-11f1-9d7e-489ebd75cb36','2026-08-29 16:22:34','2026-08-29 16:22:34'),('bdba0109-a397-11f1-9d7e-489ebd75cb36','Software Engineering','CS303','c2feb6f7-a395-11f1-9d7e-489ebd75cb36','2026-08-29 16:22:34','2026-08-29 16:22:34'),('bdba08bd-a397-11f1-9d7e-489ebd75cb36','Distributed Systems','CS401','c2febb78-a395-11f1-9d7e-489ebd75cb36','2026-08-29 16:22:34','2026-08-29 16:22:34'),('bdba0e61-a397-11f1-9d7e-489ebd75cb36','Cloud Computing','CS402','c2febf97-a395-11f1-9d7e-489ebd75cb36','2026-08-29 16:22:34','2026-08-29 16:22:34'),('bdba136c-a397-11f1-9d7e-489ebd75cb36','Machine Learning','CS403','c2fec3ec-a395-11f1-9d7e-489ebd75cb36','2026-08-29 16:22:34','2026-08-29 16:22:34');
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

-- Dump completed on 2026-08-29 18:14:16
