-- MySQL dump 10.13  Distrib 8.0.45, for Linux (x86_64)
--
-- Host: localhost    Database: datawarehouse
-- ------------------------------------------------------
-- Server version	8.0.45-0ubuntu0.24.04.1

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `sales`
--

DROP TABLE IF EXISTS `sales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales` (
  `id` int DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `amount` int DEFAULT NULL,
  `tax` float DEFAULT NULL,
  `total` float DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales`
--

LOCK TABLES `sales` WRITE;
/*!40000 ALTER TABLE `sales` DISABLE KEYS */;
INSERT INTO `sales` VALUES (1,'John',500,90,590),(2,'Alice',700,126,826),(3,'Bob',300,54,354),(4,'Eve',900,162,1062),(1,'John',500,90,590),(2,'Alice',700,126,826),(3,'Bob',300,54,354),(4,'Eve',900,162,1062),(1,'John',500,90,590),(2,'Alice',700,126,826),(3,'Bob',300,54,354),(4,'Eve',900,162,1062),(1,'John',500,90,590),(2,'Alice',700,126,826),(3,'Bob',300,54,354),(4,'Eve',900,162,1062),(1,'John',500,90,590),(2,'Alice',700,126,826),(3,'Bob',300,54,354),(4,'Eve',900,162,1062),(1,'John',500,90,590),(2,'Alice',700,126,826),(3,'Bob',300,54,354),(4,'Eve',900,162,1062),(1,'John',500,90,590),(2,'Alice',700,126,826),(3,'Bob',300,54,354),(4,'Eve',900,162,1062),(1,'John',500,90,590),(2,'Alice',700,126,826),(3,'Bob',300,54,354),(4,'Eve',900,162,1062),(1,'John',500,90,590),(2,'Alice',700,126,826),(3,'Bob',300,54,354),(4,'Eve',900,162,1062);
/*!40000 ALTER TABLE `sales` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-26 11:06:13
