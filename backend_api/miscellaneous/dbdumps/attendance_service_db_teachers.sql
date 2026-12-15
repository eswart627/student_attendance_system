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
-- Table structure for table `teachers`
--

DROP TABLE IF EXISTS `teachers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teachers` (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `facultyId` varchar(255) NOT NULL,
  `firstName` varchar(255) NOT NULL,
  `lastName` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `department` varchar(255) NOT NULL,
  `passwordHash` varchar(255) NOT NULL,
  `profilePic` longblob,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `facultyId` (`facultyId`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teachers`
--

LOCK TABLES `teachers` WRITE;
/*!40000 ALTER TABLE `teachers` DISABLE KEYS */;
INSERT INTO `teachers` VALUES ('c2fdf97c-a395-11f1-9d7e-489ebd75cb36','FAC-001','Aarav','Sharma','aarav.sharma@college.edu','Computer Engineering','$2b$10$/QfuCsWOxgwrwj0UoLvbHuynSEeCmeOpdn2C8LsjzfIw6a7uUMyDm',NULL,'2026-08-29 16:08:24','2026-08-29 16:08:24'),('c2fe837d-a395-11f1-9d7e-489ebd75cb36','FAC-002','Priya','Patil','priya.patil@college.edu','Computer Engineering','$2b$10$/QfuCsWOxgwrwj0UoLvbHuynSEeCmeOpdn2C8LsjzfIw6a7uUMyDm',NULL,'2026-08-29 16:08:24','2026-08-29 16:08:24'),('c2fe8f47-a395-11f1-9d7e-489ebd75cb36','FAC-003','Rahul','Kulkarni','rahul.kulkarni@college.edu','Information Technology','$2b$10$/QfuCsWOxgwrwj0UoLvbHuynSEeCmeOpdn2C8LsjzfIw6a7uUMyDm',NULL,'2026-08-29 16:08:24','2026-08-29 16:08:24'),('c2fe98c8-a395-11f1-9d7e-489ebd75cb36','FAC-004','Sneha','Deshmukh','sneha.deshmukh@college.edu','Information Technology','$2b$10$/QfuCsWOxgwrwj0UoLvbHuynSEeCmeOpdn2C8LsjzfIw6a7uUMyDm',NULL,'2026-08-29 16:08:24','2026-08-29 16:08:24'),('c2fe9da8-a395-11f1-9d7e-489ebd75cb36','FAC-005','Aditya','Joshi','aditya.joshi@college.edu','Computer Engineering','$2b$10$/QfuCsWOxgwrwj0UoLvbHuynSEeCmeOpdn2C8LsjzfIw6a7uUMyDm',NULL,'2026-08-29 16:08:24','2026-08-29 16:08:24'),('c2fea242-a395-11f1-9d7e-489ebd75cb36','FAC-006','Neha','Iyer','neha.iyer@college.edu','Computer Engineering','$2b$10$/QfuCsWOxgwrwj0UoLvbHuynSEeCmeOpdn2C8LsjzfIw6a7uUMyDm',NULL,'2026-08-29 16:08:24','2026-08-29 16:08:24'),('c2fead0b-a395-11f1-9d7e-489ebd75cb36','FAC-007','Vikram','Mehta','vikram.mehta@college.edu','Electronics','$2b$10$/QfuCsWOxgwrwj0UoLvbHuynSEeCmeOpdn2C8LsjzfIw6a7uUMyDm',NULL,'2026-08-29 16:08:24','2026-08-29 16:08:24'),('c2feb27b-a395-11f1-9d7e-489ebd75cb36','FAC-008','Ananya','Rao','ananya.rao@college.edu','Computer Engineering','$2b$10$/QfuCsWOxgwrwj0UoLvbHuynSEeCmeOpdn2C8LsjzfIw6a7uUMyDm',NULL,'2026-08-29 16:08:24','2026-08-29 16:08:24'),('c2feb6f7-a395-11f1-9d7e-489ebd75cb36','FAC-009','Karan','Shinde','karan.shinde@college.edu','Information Technology','$2b$10$/QfuCsWOxgwrwj0UoLvbHuynSEeCmeOpdn2C8LsjzfIw6a7uUMyDm',NULL,'2026-08-29 16:08:24','2026-08-29 16:08:24'),('c2febb78-a395-11f1-9d7e-489ebd75cb36','FAC-010','Pooja','Nair','pooja.nair@college.edu','Computer Engineering','$2b$10$/QfuCsWOxgwrwj0UoLvbHuynSEeCmeOpdn2C8LsjzfIw6a7uUMyDm',NULL,'2026-08-29 16:08:24','2026-08-29 16:08:24'),('c2febf97-a395-11f1-9d7e-489ebd75cb36','FAC-011','Rohit','Verma','rohit.verma@college.edu','Computer Engineering','$2b$10$/QfuCsWOxgwrwj0UoLvbHuynSEeCmeOpdn2C8LsjzfIw6a7uUMyDm',NULL,'2026-08-29 16:08:24','2026-08-29 16:08:24'),('c2fec3ec-a395-11f1-9d7e-489ebd75cb36','FAC-012','Meera','Kadam','meera.kadam@college.edu','Information Technology','$2b$10$/QfuCsWOxgwrwj0UoLvbHuynSEeCmeOpdn2C8LsjzfIw6a7uUMyDm',NULL,'2026-08-29 16:08:24','2026-08-29 16:08:24');
/*!40000 ALTER TABLE `teachers` ENABLE KEYS */;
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
