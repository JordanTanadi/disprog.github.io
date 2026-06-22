-- MySQL dump 10.13  Distrib 5.7.17, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: disprog_uas
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `payments` (
  `id_payment` int(11) NOT NULL AUTO_INCREMENT,
  `payment_method` enum('e-wallet','cash','bank transfer') NOT NULL,
  `grand_total` double NOT NULL,
  `users_id_user` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_payment`),
  KEY `fk_user` (`users_id_user`),
  CONSTRAINT `fk_user` FOREIGN KEY (`users_id_user`) REFERENCES `users` (`id_user`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,'cash',250,1),(2,'bank transfer',300,1),(3,'e-wallet',180,1),(4,'cash',150,2),(5,'e-wallet',400,2),(6,'bank transfer',210,2),(7,'cash',120,2),(8,'e-wallet',240,2),(9,'bank transfer',275,2),(10,'cash',90,2),(11,'e-wallet',330,3),(12,'bank transfer',10000,12),(13,'bank transfer',8000,12),(15,'bank transfer',10000,7),(16,'bank transfer',8000,12);
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tickets`
--

DROP TABLE IF EXISTS `tickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tickets` (
  `id_ticket` int(11) NOT NULL AUTO_INCREMENT,
  `ride_name` varchar(255) NOT NULL,
  `ride_date` date NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` double NOT NULL,
  `total` double NOT NULL,
  `users_id_user` int(11) NOT NULL,
  `payments_id_payment` int(11) NOT NULL,
  PRIMARY KEY (`id_ticket`),
  KEY `fk_tickets_users_idx` (`users_id_user`),
  KEY `fk_tickets_payments1_idx` (`payments_id_payment`),
  CONSTRAINT `fk_tickets_payments1` FOREIGN KEY (`payments_id_payment`) REFERENCES `payments` (`id_payment`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_tickets_users` FOREIGN KEY (`users_id_user`) REFERENCES `users` (`id_user`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tickets`
--

LOCK TABLES `tickets` WRITE;
/*!40000 ALTER TABLE `tickets` DISABLE KEYS */;
INSERT INTO `tickets` VALUES (1,'Roller Coaster','2025-06-30',1,10000,10000,7,1),(2,'Roller Coaster','2025-06-30',1,10000,10000,7,1),(3,'Roller Coaster','2025-06-29',1,10000,10000,7,1),(4,'Roller Coaster','2025-06-30',1,10000,10000,7,1),(5,'Water Slide','2025-06-30',1,10000,10000,7,1),(6,'Roller Coaster','2025-06-30',1,10000,10000,7,1),(7,'Roller Coaster','2025-06-30',1,10000,10000,7,1),(8,'Roller Coaster','2025-06-30',1,10000,10000,7,1),(9,'Roller Coaster','2025-06-04',1,10000,10000,12,1),(10,'Roller Coaster','2025-06-30',1,10000,10000,12,1),(11,'Roller Coaster','2025-06-30',1,10000,10000,12,1),(12,'Roller Coaster','2025-06-30',1,10000,10000,12,1),(13,'Roller Coaster','2025-06-29',1,10000,10000,12,1),(14,'Roller Coaster','2025-06-30',1,10000,10000,12,1),(15,'Haunted House','2025-06-30',1,8000,8000,12,1),(16,'Roller Coaster','2025-06-17',1,10000,10000,7,1),(17,'Roller Coaster','2025-06-23',1,10000,10000,7,1),(18,'Haunted House','2025-06-05',1,8000,8000,12,1);
/*!40000 ALTER TABLE `tickets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id_user` int(11) NOT NULL AUTO_INCREMENT,
  `fullname` varchar(225) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `dob` date NOT NULL,
  `member_since` date NOT NULL,
  PRIMARY KEY (`id_user`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'','rasty','rasty1234','rasty@gmail.com','2005-05-05','2020-01-05'),(2,'','michlle','michelle1234','michlle@gmail.com','2004-05-10','2020-01-15'),(3,'','jordan','jordan123','jane@example.com','2005-08-21','2022-03-10'),(4,'','boby','boby1234','boby@gmail.com','2004-12-01','2021-12-01'),(5,'','susan','susan123','susan@gmail.com','2000-07-14','2023-04-22'),(6,'','albert','albert12345','albert@gmail.com','1998-03-30','2022-06-05'),(7,'','linda','linda123','linda@gmail.com','1999-01-18','2023-01-10'),(8,'','danny','dan12345','danny@gmail.com','2000-09-25','2023-08-11'),(9,'','nina','nina1234','nina@gmail.com','2019-04-11','2021-10-20'),(10,'','chris','chris123','chris@gmail.com','2004-06-17','2020-11-03'),(11,'','amyrose','amypass1','amy@gmail.com','2005-02-09','2023-02-14'),(12,'mice','mice','micemice','mice','2025-05-05','2025-05-05'),(13,'Lisa Marie','lisa25','lisa1234','lisa@gmail.com','2005-05-05','2025-06-06'),(14,'Alice Marie','alice25','alice123','alice@gmail.com','2005-05-05','2025-06-06');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'disprog_uas'
--

--
-- Dumping routines for database 'disprog_uas'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-06-30 22:38:00
