CREATE DATABASE  IF NOT EXISTS `graduates` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `graduates`;
-- MySQL dump 10.13  Distrib 8.0.42, for macos15 (arm64)
--
-- Host: 127.0.0.1    Database: graduates
-- ------------------------------------------------------
-- Server version	9.4.0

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
-- Table structure for table `cohort`
--

DROP TABLE IF EXISTS `cohort`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cohort` (
  `cohort_id` int NOT NULL AUTO_INCREMENT,
  `Cohort` varchar(50) NOT NULL,
  PRIMARY KEY (`cohort_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cohort`
--

LOCK TABLES `cohort` WRITE;
/*!40000 ALTER TABLE `cohort` DISABLE KEYS */;
INSERT INTO `cohort` VALUES (1,'Super Tech'),(2,'Hybrid 1'),(3,'Hybrid 2');
/*!40000 ALTER TABLE `cohort` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee`
--

DROP TABLE IF EXISTS `employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee` (
  `employee_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(150) NOT NULL,
  `location_id` int NOT NULL,
  `cohort_id` int NOT NULL,
  `ff_id` int NOT NULL,
  PRIMARY KEY (`employee_id`),
  KEY `location_id` (`location_id`),
  KEY `cohort_id` (`cohort_id`),
  KEY `ff_id` (`ff_id`),
  CONSTRAINT `employee_ibfk_1` FOREIGN KEY (`location_id`) REFERENCES `location` (`location_id`),
  CONSTRAINT `employee_ibfk_2` FOREIGN KEY (`cohort_id`) REFERENCES `cohort` (`cohort_id`),
  CONSTRAINT `employee_ibfk_3` FOREIGN KEY (`ff_id`) REFERENCES `fun_facts` (`ff_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee`
--

LOCK TABLES `employee` WRITE;
/*!40000 ALTER TABLE `employee` DISABLE KEYS */;
INSERT INTO `employee` VALUES (1,'Deenesh','Santheeswaran','deenesh.santheeswaran@sky.uk',1,1,1),(2,'Nikhil','Ahlawat','nikhil.ahlawat@sky.uk',2,1,2),(3,'Diren','Gunasekera','diren.gunasekera@sky.uk',1,1,3),(4,'Sage','Williams','sage.williams@sky.uk',1,1,4),(5,'Bryan','Barakat','bryan.barakat@sky.uk',1,2,5),(6,'Panya','Rattanarom','panya.rattanarom@sky.uk',3,3,6);
/*!40000 ALTER TABLE `employee` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee_ff`
--

DROP TABLE IF EXISTS `employee_ff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee_ff` (
  `employee_id` int DEFAULT NULL,
  `ff_id` int DEFAULT NULL,
  KEY `employee_id` (`employee_id`),
  KEY `ff_id` (`ff_id`),
  CONSTRAINT `employee_ff_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`),
  CONSTRAINT `employee_ff_ibfk_2` FOREIGN KEY (`ff_id`) REFERENCES `fun_facts` (`ff_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee_ff`
--

LOCK TABLES `employee_ff` WRITE;
/*!40000 ALTER TABLE `employee_ff` DISABLE KEYS */;
INSERT INTO `employee_ff` VALUES (1,1),(2,2),(3,3),(4,4),(5,5),(6,6);
/*!40000 ALTER TABLE `employee_ff` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee_hobby`
--

DROP TABLE IF EXISTS `employee_hobby`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee_hobby` (
  `employee_id` int DEFAULT NULL,
  `hobby_id` int DEFAULT NULL,
  KEY `employee_id` (`employee_id`),
  KEY `hobby_id` (`hobby_id`),
  CONSTRAINT `employee_hobby_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`),
  CONSTRAINT `employee_hobby_ibfk_2` FOREIGN KEY (`hobby_id`) REFERENCES `hobbies` (`hobby_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee_hobby`
--

LOCK TABLES `employee_hobby` WRITE;
/*!40000 ALTER TABLE `employee_hobby` DISABLE KEYS */;
INSERT INTO `employee_hobby` VALUES (1,1),(1,2),(1,3),(1,5),(2,4),(2,6),(2,15),(2,16),(3,8),(3,7),(3,1),(3,9),(4,1),(4,2),(4,10),(4,11),(5,1),(5,2),(5,12),(6,1),(6,13),(6,14);
/*!40000 ALTER TABLE `employee_hobby` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fun_facts`
--

DROP TABLE IF EXISTS `fun_facts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fun_facts` (
  `ff_id` int NOT NULL AUTO_INCREMENT,
  `fun_fact` varchar(200) NOT NULL,
  PRIMARY KEY (`ff_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fun_facts`
--

LOCK TABLES `fun_facts` WRITE;
/*!40000 ALTER TABLE `fun_facts` DISABLE KEYS */;
INSERT INTO `fun_facts` VALUES (1,'Got into cyber for the money and now we made it'),(2,'Lame Jokes'),(3,'Been to 24 countries'),(4,'13% Congolese'),(5,'Can do a handstand'),(6,'Related to the King of Thailand');
/*!40000 ALTER TABLE `fun_facts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hobbies`
--

DROP TABLE IF EXISTS `hobbies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hobbies` (
  `hobby_id` int NOT NULL AUTO_INCREMENT,
  `Hobby` varchar(100) NOT NULL,
  PRIMARY KEY (`hobby_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hobbies`
--

LOCK TABLES `hobbies` WRITE;
/*!40000 ALTER TABLE `hobbies` DISABLE KEYS */;
INSERT INTO `hobbies` VALUES (1,'Gym'),(2,'Football'),(3,'Badminton'),(4,'Swimming'),(5,'Padel'),(6,'Pool'),(7,'Salsa'),(8,'Day Trading'),(9,'Running'),(10,'League of Legends'),(11,'Tennis'),(12,'Leetcode'),(13,'Archery'),(14,'Cooking'),(15,'Music'),(16,'Travelling');
/*!40000 ALTER TABLE `hobbies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `location`
--

DROP TABLE IF EXISTS `location`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `location` (
  `location_id` int NOT NULL AUTO_INCREMENT,
  `Location` varchar(50) NOT NULL,
  PRIMARY KEY (`location_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `location`
--

LOCK TABLES `location` WRITE;
/*!40000 ALTER TABLE `location` DISABLE KEYS */;
INSERT INTO `location` VALUES (1,'Osterley'),(2,'Livingston'),(3,'Leeds');
/*!40000 ALTER TABLE `location` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-25 10:26:37
