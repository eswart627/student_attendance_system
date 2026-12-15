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
-- Table structure for table `classes`
--

DROP TABLE IF EXISTS `classes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `classes` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(255) NOT NULL,
  `description` text,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `classes`
--

LOCK TABLES `classes` WRITE;
/*!40000 ALTER TABLE `classes` DISABLE KEYS */;
INSERT INTO `classes` VALUES ('c307ed44-a395-11f1-9d7e-489ebd75cb36','FY BTech Computer Engineering A','FY-COMP-A','First Year Computer Engineering - Division A','2026-08-29 16:08:24','2026-08-29 16:08:24'),('c3081eb0-a395-11f1-9d7e-489ebd75cb36','FY BTech Computer Engineering B','FY-COMP-B','First Year Computer Engineering - Division B','2026-08-29 16:08:24','2026-08-29 16:08:24'),('c3082394-a395-11f1-9d7e-489ebd75cb36','SY BTech Computer Engineering A','SY-COMP-A','Second Year Computer Engineering - Division A','2026-08-29 16:08:24','2026-08-29 16:08:24'),('c30826bf-a395-11f1-9d7e-489ebd75cb36','SY BTech Computer Engineering B','SY-COMP-B','Second Year Computer Engineering - Division B','2026-08-29 16:08:24','2026-08-29 16:08:24'),('c30829a8-a395-11f1-9d7e-489ebd75cb36','TY BTech Computer Engineering A','TY-COMP-A','Third Year Computer Engineering - Division A','2026-08-29 16:08:24','2026-08-29 16:08:24'),('c3082d30-a395-11f1-9d7e-489ebd75cb36','TY BTech Computer Engineering B','TY-COMP-B','Third Year Computer Engineering - Division B','2026-08-29 16:08:24','2026-08-29 16:08:24'),('c3082ffe-a395-11f1-9d7e-489ebd75cb36','Final Year BTech Computer Engineering A','FYB-COMP-A','Final Year Computer Engineering - Division A','2026-08-29 16:08:24','2026-08-29 16:08:24'),('c30832ae-a395-11f1-9d7e-489ebd75cb36','Final Year BTech Computer Engineering B','FYB-COMP-B','Final Year Computer Engineering - Division B','2026-08-29 16:08:24','2026-08-29 16:08:24');
/*!40000 ALTER TABLE `classes` ENABLE KEYS */;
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
