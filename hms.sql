-- MySQL dump 10.13  Distrib 8.0.33, for Win64 (x86_64)
--
-- Host: localhost    Database: hospital
-- ------------------------------------------------------
-- Server version	8.0.33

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
-- Table structure for table `appointment`
--

DROP TABLE IF EXISTS `appointment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointment` (
  `id` int NOT NULL AUTO_INCREMENT,
  `userId` int NOT NULL,
  `fullName` varchar(100) NOT NULL,
  `gender` varchar(45) NOT NULL,
  `age` varchar(45) NOT NULL,
  `appointmentDate` varchar(45) NOT NULL,
  `email` varchar(45) NOT NULL,
  `phone` varchar(45) NOT NULL,
  `diseases` varchar(45) NOT NULL,
  `doctorId` int NOT NULL,
  `address` varchar(500) NOT NULL,
  `status` varchar(1500) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `uId_idx` (`userId`),
  KEY `docId_idx` (`doctorId`),
  CONSTRAINT `docId` FOREIGN KEY (`doctorId`) REFERENCES `doctor` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `uId` FOREIGN KEY (`userId`) REFERENCES `user_details` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointment`
--

LOCK TABLES `appointment` WRITE;
/*!40000 ALTER TABLE `appointment` DISABLE KEYS */;
INSERT INTO `appointment` VALUES (7,1,'Wasim','male','22','2022-11-25','t@gmail.com','111','Cold',8,'Dhaka','1. Tab. Ace 1+ 0 + 1 ------ 5days \r\n\r\n2. Syp. Adril 2 (spoon) + 0 + 2 (spoon) ---7days\r\n\r\n3. Tofen 5mg \r\n    0 + 0 + 1\r\n \r\nMeet me again after 4weeks.'),(13,1,'Md. Talal Wasim','male','27','2022-12-03','wasim@gmail.com','01770000000','Fever',8,'Dhaka','Pending'),(16,13,'pupun','male','25','2023-12-15','kalpataru@gmail.com','8328994046','mouth problem',5,'Angul','PARACITAMAL'),(17,13,'KUNMUN','female','19','2023-11-05','kunmun@gmail.com','9870321456','heart problem',4,'qwertyuioplkjhgfdsazxcvbnm','Take DSR med. one per day till date');
/*!40000 ALTER TABLE `appointment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctor`
--

DROP TABLE IF EXISTS `doctor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctor` (
  `id` int NOT NULL AUTO_INCREMENT,
  `fullName` varchar(80) NOT NULL,
  `dateOfBirth` varchar(80) NOT NULL,
  `qualification` varchar(80) NOT NULL,
  `specialist` varchar(80) NOT NULL,
  `email` varchar(80) NOT NULL,
  `phone` varchar(45) NOT NULL,
  `password` varchar(80) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctor`
--

LOCK TABLES `doctor` WRITE;
/*!40000 ALTER TABLE `doctor` DISABLE KEYS */;
INSERT INTO `doctor` VALUES (3,'Dr. Taimur','2022-11-11','MBBS','Orthopedics','drtaimur@gmail.com','01221212111','1234'),(4,'Dr. SRK','1986-12-12','FCPS','Cardiology','srk@gmail.com','01770000000','1234'),(5,'Umme Swami Muttu Swami Venu Gopala Aiyara ','1958-12-12','MBBS','Dentist','ummeswamimuttuswamivenugopalaaiyara@gmail.com','01221111000','1234'),(6,'Dr. Screw wala','1955-10-11','FCPS','Orthopedics','drscrewwala@gmail.com','01221010101','1234'),(7,'Dr. W. John','2011-11-11','MBBS','Dentist','drw@gmail.com','01770000000','1234'),(8,'Dr. M','1985-10-10','MBBS','Medicine','drm@gmail.com','01770000000','1234'),(9,'Devi Shetti','1978-01-02','MBBS, FCPS','Cardiology','drdevishetti@gmail.com','01000041041','1234'),(10,'Dr. Rana Duggabati','1975-02-05','MBBS','Pediatrician','drranaduggabati@gmail.com','01221212121','1234'),(11,'Dr. pupun','1980-02-22','MBBS, FCPS','Neurologist','pupun@gmail.com','01000121001','1234');
/*!40000 ALTER TABLE `doctor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `specialist`
--

DROP TABLE IF EXISTS `specialist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `specialist` (
  `id` int NOT NULL AUTO_INCREMENT,
  `specialist_name` varchar(80) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `specialist`
--

LOCK TABLES `specialist` WRITE;
/*!40000 ALTER TABLE `specialist` DISABLE KEYS */;
INSERT INTO `specialist` VALUES (1,'Dentist'),(2,'Dermatologist'),(3,'Anesthesiology'),(4,'Orthopedics'),(5,'Cardiology'),(6,'Onkologist'),(7,'Medicine'),(8,'Medicine'),(9,'Neurologist'),(10,'Pediatrician'),(11,'ENT Specialist');
/*!40000 ALTER TABLE `specialist` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_details`
--

DROP TABLE IF EXISTS `user_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(80) NOT NULL,
  `password` varchar(45) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_details`
--

LOCK TABLES `user_details` WRITE;
/*!40000 ALTER TABLE `user_details` DISABLE KEYS */;
INSERT INTO `user_details` VALUES (1,'Md. Talal Wasim','wasim@gmail.com','1234'),(13,'pupun','kalpataru@gmail.com','123');
/*!40000 ALTER TABLE `user_details` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2023-11-21 18:14:19
