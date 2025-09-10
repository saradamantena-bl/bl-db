CREATE DATABASE  IF NOT EXISTS `ti` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `ti`;
-- MySQL dump 10.13  Distrib 8.0.43, for macos15 (arm64)
--
-- Host: localhost    Database: ti
-- ------------------------------------------------------
-- Server version	8.4.6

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
-- Table structure for table `account_session`
--

DROP TABLE IF EXISTS `account_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `account_session` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `session_key` varchar(64) NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text,
  `expires_at` datetime DEFAULT NULL,
  `created_by` bigint unsigned DEFAULT NULL,
  `modified_by` bigint unsigned DEFAULT NULL,
  `record_status_id` bigint unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_account_session_key` (`session_key`),
  KEY `ix_account_session_user` (`user_id`),
  KEY `fk_account_session_created_by_id` (`created_by`),
  KEY `fk_account_session_modified_by_id` (`modified_by`),
  KEY `fk_account_session_state` (`record_status_id`),
  CONSTRAINT `fk_account_session_created_by_id` FOREIGN KEY (`created_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_account_session_modified_by_id` FOREIGN KEY (`modified_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_account_session_state` FOREIGN KEY (`record_status_id`) REFERENCES `status_code` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_account_session_user_id` FOREIGN KEY (`user_id`) REFERENCES `app_user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `account_session`
--

LOCK TABLES `account_session` WRITE;
/*!40000 ALTER TABLE `account_session` DISABLE KEYS */;
/*!40000 ALTER TABLE `account_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `app_role`
--

DROP TABLE IF EXISTS `app_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_role` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` text,
  `created_by` bigint unsigned DEFAULT NULL,
  `modified_by` bigint unsigned DEFAULT NULL,
  `record_status_id` bigint unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_app_role_name` (`name`),
  KEY `fk_app_role_created_by_id` (`created_by`),
  KEY `fk_app_role_modified_by_id` (`modified_by`),
  KEY `fk_app_role_state` (`record_status_id`),
  CONSTRAINT `fk_app_role_created_by_id` FOREIGN KEY (`created_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_app_role_modified_by_id` FOREIGN KEY (`modified_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_app_role_state` FOREIGN KEY (`record_status_id`) REFERENCES `status_code` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_role`
--

LOCK TABLES `app_role` WRITE;
/*!40000 ALTER TABLE `app_role` DISABLE KEYS */;
INSERT INTO `app_role` VALUES (1,'Developer','Responsible for coding, unit testing, and implementing application features',1,2,1,'2025-08-18 11:53:02','2025-08-18 11:53:02'),(2,'Tester','Handles quality assurance, test case execution, and defect reporting',1,2,1,'2025-08-18 11:53:02','2025-08-18 11:53:02'),(3,'Administrator','Manages system administration, servers, and user access controls',1,2,1,'2025-08-18 11:53:02','2025-08-18 11:53:02'),(4,'Project Manager','Leads project execution, planning, resource allocation, and delivery',1,2,1,'2025-08-18 11:53:02','2025-08-18 11:53:02'),(5,'Business Analyst','Analyzes requirements, prepares documentation, and supports stakeholders',1,2,1,'2025-08-18 11:53:02','2025-08-18 11:53:02'),(6,'Product Owner','Owns product vision, backlog management, and stakeholder communication',1,2,1,'2025-08-18 11:53:02','2025-08-18 11:53:02'),(7,'Scrum Master','Facilitates agile ceremonies and ensures adherence to agile principles',1,2,1,'2025-08-18 11:53:02','2025-08-18 11:53:02'),(8,'Architect','Designs system architecture, technical standards, and scalability strategy',1,2,1,'2025-08-18 11:53:02','2025-08-18 11:53:02'),(9,'Database Administrator','Manages database systems, backups, performance tuning, and recovery',1,2,1,'2025-08-18 11:53:02','2025-08-18 11:53:02'),(10,'Support Engineer','Provides technical support, resolves incidents, and handles escalations',1,2,1,'2025-08-18 11:53:02','2025-08-18 11:53:02'),(11,'Security Analyst','Responsible for monitoring, auditing, and ensuring system security',1,2,1,'2025-08-18 11:53:02','2025-08-18 11:53:02'),(12,'IT Manager','Oversees IT infrastructure, resources, and overall technology strategy',1,2,1,'2025-08-18 11:53:02','2025-08-18 11:53:02');
/*!40000 ALTER TABLE `app_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `app_user`
--

DROP TABLE IF EXISTS `app_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_user` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `username` varchar(100) NOT NULL,
  `email` varchar(200) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `mobile_number` varchar(32) DEFAULT NULL,
  `national_id` varchar(64) DEFAULT NULL,
  `last_login` datetime DEFAULT NULL,
  `last_pwd_changed` datetime DEFAULT NULL,
  `password_expiry_date` date DEFAULT NULL,
  `last_updated` datetime DEFAULT NULL,
  `supervisor_id` bigint unsigned DEFAULT NULL,
  `app_role_id` bigint unsigned DEFAULT NULL,
  `department_id` bigint unsigned DEFAULT NULL,
  `location_id` bigint unsigned DEFAULT NULL,
  `created_by` bigint unsigned DEFAULT NULL,
  `modified_by` bigint unsigned DEFAULT NULL,
  `record_status_id` bigint unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_app_user_username` (`username`),
  UNIQUE KEY `ux_app_user_email` (`email`),
  UNIQUE KEY `ux_app_user_mobile` (`mobile_number`),
  UNIQUE KEY `ux_app_user_national` (`national_id`)
) ENGINE=InnoDB AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_user`
--

LOCK TABLES `app_user` WRITE;
/*!40000 ALTER TABLE `app_user` DISABLE KEYS */;
INSERT INTO `app_user` VALUES (1,'liam.anderson1','liam.anderson@companyindia.com','hash_pass_11','+1-206-555-1011','USID1011','2025-01-20 09:10:00','2025-01-15 08:00:00','2025-07-15','2025-01-20 09:20:00',1,11,1,1,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(2,'mia.thomas','mia.thomas@companyusa.com','hash_pass_12','+1-214-555-1012','USID1012','2025-01-21 10:05:00','2025-01-16 08:30:00','2025-07-16','2025-01-21 10:15:00',2,12,2,2,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(3,'benjamin.jackson','benjamin.jackson@companyusa.com','hash_pass_13','+1-305-555-1013','USID1013','2025-01-22 11:00:00','2025-01-17 09:00:00','2025-07-17','2025-01-22 11:10:00',3,1,3,3,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(4,'isabella.white','isabella.white@companyusa.com','hash_pass_14','+1-404-555-1014','USID1014','2025-01-23 09:45:00','2025-01-18 09:30:00','2025-07-18','2025-01-23 09:55:00',4,2,4,4,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(6,'charlotte.clark','charlotte.clark@companyusa.com','hash_pass_16','+1-602-555-1016','USID1016','2025-01-25 14:05:00','2025-01-20 10:30:00','2025-07-20','2025-01-25 14:15:00',6,4,6,6,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(7,'noah.lewis','noah.lewis@companyusa.com','hash_pass_17','+1-702-555-1017','USID1017','2025-01-26 15:40:00','2025-01-21 11:00:00','2025-07-21','2025-01-26 15:50:00',7,5,7,7,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(8,'amelia.robinson','amelia.robinson@companyusa.com','hash_pass_18','+1-713-555-1018','USID1018','2025-01-27 09:25:00','2025-01-22 11:30:00','2025-07-22','2025-01-27 09:35:00',8,6,8,8,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(9,'logan.walker','logan.walker@companyusa.com','hash_pass_19','+1-801-555-1019','USID1019','2025-01-28 10:50:00','2025-01-23 12:00:00','2025-07-23','2025-01-28 11:00:00',9,7,9,9,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(10,'harper.young','harper.young@companyusa.com','hash_pass_20','+1-808-555-1020','USID1020','2025-01-29 12:10:00','2025-01-24 12:30:00','2025-07-24','2025-01-29 12:20:00',10,8,10,10,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(11,'mason.allen','mason.allen@companyusa.com','hash_pass_21','+1-847-555-1021','USID1021','2025-01-30 09:05:00','2025-01-25 08:00:00','2025-07-25','2025-01-30 09:15:00',1,9,1,1,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(12,'evelyn.king','evelyn.king@companyusa.com','hash_pass_22','+1-858-555-1022','USID1022','2025-01-31 10:15:00','2025-01-26 08:30:00','2025-07-26','2025-01-31 10:25:00',2,10,2,2,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(13,'elijah.wright','elijah.wright@companyusa.com','hash_pass_23','+1-909-555-1023','USID1023','2025-02-01 11:20:00','2025-01-27 09:00:00','2025-07-27','2025-02-01 11:30:00',3,11,3,3,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(14,'abigail.scott','abigail.scott@companyusa.com','hash_pass_24','+1-216-555-1024','USID1024','2025-02-02 13:10:00','2025-01-28 09:30:00','2025-07-28','2025-02-02 13:20:00',4,12,4,4,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(15,'lucas.torres','lucas.torres@companyusa.com','hash_pass_25','+1-303-555-1025','USID1025','2025-02-03 14:35:00','2025-01-29 10:00:00','2025-07-29','2025-02-03 14:45:00',5,1,5,5,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(16,'elizabeth.nguyen','elizabeth.nguyen@companyusa.com','hash_pass_26','+1-469-555-1026','USID1026','2025-02-04 09:50:00','2025-01-30 10:30:00','2025-07-30','2025-02-04 10:00:00',6,2,6,6,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(17,'henry.hall','henry.hall@companyusa.com','hash_pass_27','+1-571-555-1027','USID1027','2025-02-05 10:40:00','2025-01-31 11:00:00','2025-07-31','2025-02-05 10:50:00',7,3,7,7,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(18,'sofia.green','sofia.green@companyusa.com','hash_pass_28','+1-646-555-1028','USID1028','2025-02-06 11:15:00','2025-02-01 11:30:00','2025-08-01','2025-02-06 11:25:00',8,4,8,8,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(19,'alexander.adams','alexander.adams@companyusa.com','hash_pass_29','+1-718-555-1029','USID1029','2025-02-07 12:05:00','2025-02-02 12:00:00','2025-08-02','2025-02-07 12:15:00',9,5,9,9,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(20,'victoria.baker','victoria.baker@companyusa.com','hash_pass_30','+1-747-555-1030','USID1030','2025-02-08 13:25:00','2025-02-03 12:30:00','2025-08-03','2025-02-08 13:35:00',10,6,10,10,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(21,'daniel.gonzalez','daniel.gonzalez@companyusa.com','hash_pass_31','+1-805-555-1031','USID1031','2025-02-09 09:00:00','2025-02-04 08:00:00','2025-08-04','2025-02-09 09:10:00',1,7,1,1,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(22,'grace.nelson','grace.nelson@companyusa.com','hash_pass_32','+1-310-555-1032','USID1032','2025-02-10 10:30:00','2025-02-05 08:30:00','2025-08-05','2025-02-10 10:40:00',2,8,2,2,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(23,'jackson.carter','jackson.carter@companyusa.com','hash_pass_33','+1-213-555-1033','USID1033','2025-02-11 11:55:00','2025-02-06 09:00:00','2025-08-06','2025-02-11 12:05:00',3,9,3,3,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(24,'chloe.mitchell','chloe.mitchell@companyusa.com','hash_pass_34','+1-332-555-1034','USID1034','2025-02-12 13:05:00','2025-02-07 09:30:00','2025-08-07','2025-02-12 13:15:00',4,10,4,4,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(25,'sebastian.perez','sebastian.perez@companyusa.com','hash_pass_35','+1-279-555-1035','USID1035','2025-02-13 14:45:00','2025-02-08 10:00:00','2025-08-08','2025-02-13 14:55:00',5,11,5,5,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(26,'lily.roberts','lily.roberts@companyusa.com','hash_pass_36','+1-628-555-1036','USID1036','2025-02-14 09:25:00','2025-02-09 10:30:00','2025-08-09','2025-02-14 09:35:00',6,12,6,6,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(27,'matthew.turner','matthew.turner@companyusa.com','hash_pass_37','+1-971-555-1037','USID1037','2025-02-15 10:50:00','2025-02-10 11:00:00','2025-08-10','2025-02-15 11:00:00',7,1,7,7,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(28,'zoe.phillips','zoe.phillips@companyusa.com','hash_pass_38','+1-984-555-1038','USID1038','2025-02-16 12:15:00','2025-02-11 11:30:00','2025-08-11','2025-02-16 12:25:00',8,2,8,8,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(29,'joseph.campbell','joseph.campbell@companyusa.com','hash_pass_39','+1-972-555-1039','USID1039','2025-02-17 13:35:00','2025-02-12 12:00:00','2025-08-12','2025-02-17 13:45:00',9,3,9,9,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(30,'aurora.parker','aurora.parker@companyusa.com','hash_pass_40','+1-980-555-1040','USID1040','2025-02-18 14:20:00','2025-02-13 12:30:00','2025-08-13','2025-02-18 14:30:00',10,4,10,10,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(31,'samuel.evans','samuel.evans@companyusa.com','hash_pass_41','+1-206-555-1041','USID1041','2025-02-19 09:40:00','2025-02-14 08:00:00','2025-08-14','2025-02-19 09:50:00',1,5,1,1,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(32,'nora.edwards','nora.edwards@companyusa.com','hash_pass_42','+1-214-555-1042','USID1042','2025-02-20 10:55:00','2025-02-15 08:30:00','2025-08-15','2025-02-20 11:05:00',2,6,2,2,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(33,'carter.collins','carter.collins@companyusa.com','hash_pass_43','+1-305-555-1043','USID1043','2025-02-21 11:35:00','2025-02-16 09:00:00','2025-08-16','2025-02-21 11:45:00',3,7,3,3,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(34,'hannah.stewart','hannah.stewart@companyusa.com','hash_pass_44','+1-404-555-1044','USID1044','2025-02-22 12:50:00','2025-02-17 09:30:00','2025-08-17','2025-02-22 13:00:00',4,8,4,4,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(35,'owen.sanchez','owen.sanchez@companyusa.com','hash_pass_45','+1-512-555-1045','USID1045','2025-02-23 14:05:00','2025-02-18 10:00:00','2025-08-18','2025-02-23 14:15:00',5,9,5,5,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(36,'aria.morris','aria.morris@companyusa.com','hash_pass_46','+1-602-555-1046','USID1046','2025-02-24 09:10:00','2025-02-19 10:30:00','2025-08-19','2025-02-24 09:20:00',6,10,6,6,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(37,'wyatt.rogers','wyatt.rogers@companyusa.com','hash_pass_47','+1-702-555-1047','USID1047','2025-02-25 10:25:00','2025-02-20 11:00:00','2025-08-20','2025-02-25 10:35:00',7,11,7,7,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(38,'penelope.reed','penelope.reed@companyusa.com','hash_pass_48','+1-713-555-1048','USID1048','2025-02-26 11:15:00','2025-02-21 11:30:00','2025-08-21','2025-02-26 11:25:00',8,12,8,8,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(39,'jack.cook','jack.cook@companyusa.com','hash_pass_49','+1-801-555-1049','USID1049','2025-02-27 12:30:00','2025-02-22 12:00:00','2025-08-22','2025-02-27 12:40:00',9,1,9,9,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(40,'scarlett.morgan','scarlett.morgan@companyusa.com','hash_pass_50','+1-808-555-1050','USID1050','2025-02-28 13:45:00','2025-02-23 12:30:00','2025-08-23','2025-02-28 13:55:00',10,2,10,10,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(41,'luke.bell','luke.bell@companyusa.com','hash_pass_51','+1-847-555-1051','USID1051','2025-03-01 09:35:00','2025-02-24 08:00:00','2025-08-24','2025-03-01 09:45:00',1,3,1,1,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(42,'layla.murphy','layla.murphy@companyusa.com','hash_pass_52','+1-858-555-1052','USID1052','2025-03-02 10:50:00','2025-02-25 08:30:00','2025-08-25','2025-03-02 11:00:00',2,4,2,2,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(43,'julian.bailey','julian.bailey@companyusa.com','hash_pass_53','+1-909-555-1053','USID1053','2025-03-03 12:05:00','2025-02-26 09:00:00','2025-08-26','2025-03-03 12:15:00',3,5,3,3,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(44,'ella.rivera','ella.rivera@companyusa.com','hash_pass_54','+1-216-555-1054','USID1054','2025-03-04 13:20:00','2025-02-27 09:30:00','2025-08-27','2025-03-04 13:30:00',4,6,4,4,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(45,'david.cooper','david.cooper@companyusa.com','hash_pass_55','+1-303-555-1055','USID1055','2025-03-05 14:10:00','2025-02-28 10:00:00','2025-08-28','2025-03-05 14:20:00',5,7,5,5,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(46,'riley.richardson','riley.richardson@companyusa.com','hash_pass_56','+1-469-555-1056','USID1056','2025-03-06 15:25:00','2025-03-01 10:30:00','2025-08-29','2025-03-06 15:35:00',6,8,6,6,1,2,1,'2025-08-18 12:38:59','2025-08-18 12:38:59'),(50,'Sarada','saradam2022@gmail.com','password','+1-5098207544','USID7544','2025-01-20 09:10:00','2025-01-15 08:00:00','2025-07-15','2025-01-20 09:20:00',1,11,1,1,1,2,1,'2025-08-18 16:41:34','2025-08-18 12:38:59');
/*!40000 ALTER TABLE `app_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `attachment`
--

DROP TABLE IF EXISTS `attachment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attachment` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `task_id` bigint unsigned NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_path` text NOT NULL,
  `mime_type` varchar(127) DEFAULT NULL,
  `size_bytes` bigint unsigned DEFAULT NULL,
  `created_by` bigint unsigned DEFAULT NULL,
  `modified_by` bigint unsigned DEFAULT NULL,
  `record_status_id` bigint unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `ix_attachment_task` (`task_id`),
  KEY `fk_attachment_created_by_id` (`created_by`),
  KEY `fk_attachment_modified_by_id` (`modified_by`),
  KEY `fk_attachment_state` (`record_status_id`),
  CONSTRAINT `fk_attachment_created_by_id` FOREIGN KEY (`created_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_attachment_modified_by_id` FOREIGN KEY (`modified_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_attachment_state` FOREIGN KEY (`record_status_id`) REFERENCES `status_code` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_attachment_task_id` FOREIGN KEY (`task_id`) REFERENCES `task` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attachment`
--

LOCK TABLES `attachment` WRITE;
/*!40000 ALTER TABLE `attachment` DISABLE KEYS */;
/*!40000 ALTER TABLE `attachment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audit_log`
--

DROP TABLE IF EXISTS `audit_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_log` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `entity_type` varchar(100) NOT NULL,
  `entity_id` bigint unsigned NOT NULL,
  `event_action` varchar(50) NOT NULL,
  `old_value` json DEFAULT NULL,
  `new_value` json DEFAULT NULL,
  `metadata` json DEFAULT NULL,
  `created_by` bigint unsigned DEFAULT NULL,
  `modified_by` bigint unsigned DEFAULT NULL,
  `record_status_id` bigint unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `ix_audit_log_entity` (`entity_type`,`entity_id`),
  KEY `ix_audit_log_action` (`event_action`),
  KEY `fk_audit_log_created_by_id` (`created_by`),
  KEY `fk_audit_log_modified_by_id` (`modified_by`),
  KEY `fk_audit_log_state` (`record_status_id`),
  CONSTRAINT `fk_audit_log_created_by_id` FOREIGN KEY (`created_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_audit_log_modified_by_id` FOREIGN KEY (`modified_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_audit_log_state` FOREIGN KEY (`record_status_id`) REFERENCES `status_code` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_log`
--

LOCK TABLES `audit_log` WRITE;
/*!40000 ALTER TABLE `audit_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `audit_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `department`
--

DROP TABLE IF EXISTS `department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `department` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `description` text,
  `created_by` bigint unsigned DEFAULT NULL,
  `modified_by` bigint unsigned DEFAULT NULL,
  `record_status_id` bigint unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_department_name` (`name`),
  KEY `fk_department_created_by_id` (`created_by`),
  KEY `fk_department_modified_by_id` (`modified_by`),
  KEY `fk_department_state` (`record_status_id`),
  CONSTRAINT `fk_department_created_by_id` FOREIGN KEY (`created_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_department_modified_by_id` FOREIGN KEY (`modified_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_department_state` FOREIGN KEY (`record_status_id`) REFERENCES `status_code` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `department`
--

LOCK TABLES `department` WRITE;
/*!40000 ALTER TABLE `department` DISABLE KEYS */;
INSERT INTO `department` VALUES (2,'IT','Information Technology department handling infrastructure, systems, and support',1,2,1,'2025-08-18 11:36:51','2025-08-18 11:36:51'),(3,'Sales','Responsible for driving revenue through customer acquisition and relationship management',1,2,1,'2025-08-18 11:36:51','2025-08-18 11:36:51'),(4,'HR','Human Resources department managing recruitment, training, and employee relations',1,2,1,'2025-08-18 11:36:51','2025-08-18 11:36:51'),(5,'Business','Business Development team focused on strategy, growth, and partnerships',1,2,1,'2025-08-18 11:36:51','2025-08-18 11:36:51'),(6,'Finance','Handles financial planning, accounting, auditing, and compliance',1,2,1,'2025-08-18 11:36:51','2025-08-18 11:36:51'),(7,'Marketing','Responsible for branding, campaigns, market research, and promotions',1,2,1,'2025-08-18 11:36:51','2025-08-18 11:36:51'),(8,'Operations','Oversees day-to-day business operations and ensures efficiency',1,2,1,'2025-08-18 11:36:51','2025-08-18 11:36:51'),(9,'Customer Support','Provides assistance and solutions to clients and customers',1,2,1,'2025-08-18 11:36:51','2025-08-18 11:36:51'),(10,'Research & Development','Innovates and develops new products, services, and technologies',1,2,1,'2025-08-18 11:36:51','2025-08-18 11:36:51'),(11,'Legal','Handles contracts, compliance, and legal advisory for the organization',1,2,1,'2025-08-18 11:36:51','2025-08-18 11:36:51');
/*!40000 ALTER TABLE `department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `location`
--

DROP TABLE IF EXISTS `location`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `location` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `code` varchar(50) DEFAULT NULL,
  `description` text,
  `created_by` bigint unsigned DEFAULT NULL,
  `modified_by` bigint unsigned DEFAULT NULL,
  `record_status_id` bigint unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_location_name` (`name`),
  UNIQUE KEY `ux_location_code` (`code`),
  KEY `fk_location_created_by_id` (`created_by`),
  KEY `fk_location_modified_by_id` (`modified_by`),
  KEY `fk_location_state` (`record_status_id`),
  CONSTRAINT `fk_location_created_by_id` FOREIGN KEY (`created_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_location_modified_by_id` FOREIGN KEY (`modified_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_location_state` FOREIGN KEY (`record_status_id`) REFERENCES `status_code` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `location`
--

LOCK TABLES `location` WRITE;
/*!40000 ALTER TABLE `location` DISABLE KEYS */;
INSERT INTO `location` VALUES (1,'Austin','AUS','Austin office in Texas, USA',1,2,1,'2025-08-18 11:39:14','2025-08-18 11:39:14'),(2,'Hyderabad','HYD','Hyderabad development and operations center, India',1,2,1,'2025-08-18 11:39:14','2025-08-18 11:39:14'),(3,'Toronto','TOR','Toronto regional headquarters, Canada',1,2,1,'2025-08-18 11:39:14','2025-08-18 11:39:14'),(4,'London','LON','London branch office, United Kingdom',1,2,1,'2025-08-18 11:39:14','2025-08-18 11:39:14'),(5,'Singapore','SIN','Singapore Asia-Pacific hub',1,2,1,'2025-08-18 11:39:14','2025-08-18 11:39:14'),(6,'Sydney','SYD','Sydney office handling Australia operations',1,2,1,'2025-08-18 11:39:14','2025-08-18 11:39:14'),(7,'Dubai','DXB','Dubai branch covering Middle East operations',1,2,1,'2025-08-18 11:39:14','2025-08-18 11:39:14'),(8,'Frankfurt','FRA','Frankfurt office managing European finance operations',1,2,1,'2025-08-18 11:39:14','2025-08-18 11:39:14'),(9,'Tokyo','TYO','Tokyo office focusing on Japan and East Asia markets',1,2,1,'2025-08-18 11:39:14','2025-08-18 11:39:14'),(10,'San Francisco','SFO','San Francisco headquarters for innovation and strategy',1,2,1,'2025-08-18 11:39:14','2025-08-18 11:39:14');
/*!40000 ALTER TABLE `location` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mail_mesg`
--

DROP TABLE IF EXISTS `mail_mesg`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mail_mesg` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `task_id` bigint unsigned DEFAULT NULL,
  `sender` varchar(200) DEFAULT NULL,
  `recipient` varchar(200) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `body` longtext,
  `created_by` bigint unsigned DEFAULT NULL,
  `modified_by` bigint unsigned DEFAULT NULL,
  `record_status_id` bigint unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `ix_mail_mesg_task` (`task_id`),
  KEY `fk_mail_mesg_created_by_id` (`created_by`),
  KEY `fk_mail_mesg_modified_by_id` (`modified_by`),
  KEY `fk_mail_mesg_state` (`record_status_id`),
  CONSTRAINT `fk_mail_mesg_created_by_id` FOREIGN KEY (`created_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_mail_mesg_modified_by_id` FOREIGN KEY (`modified_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_mail_mesg_state` FOREIGN KEY (`record_status_id`) REFERENCES `status_code` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_mail_mesg_task_id` FOREIGN KEY (`task_id`) REFERENCES `task` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mail_mesg`
--

LOCK TABLES `mail_mesg` WRITE;
/*!40000 ALTER TABLE `mail_mesg` DISABLE KEYS */;
/*!40000 ALTER TABLE `mail_mesg` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `priority`
--

DROP TABLE IF EXISTS `priority`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `priority` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `priority_order` int NOT NULL,
  `created_by` bigint unsigned DEFAULT NULL,
  `modified_by` bigint unsigned DEFAULT NULL,
  `record_status_id` bigint unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_priority_name` (`name`),
  UNIQUE KEY `ux_priority_order` (`priority_order`),
  KEY `fk_priority_created_by_id` (`created_by`),
  KEY `fk_priority_modified_by_id` (`modified_by`),
  KEY `fk_priority_state` (`record_status_id`),
  CONSTRAINT `fk_priority_created_by_id` FOREIGN KEY (`created_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_priority_modified_by_id` FOREIGN KEY (`modified_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_priority_state` FOREIGN KEY (`record_status_id`) REFERENCES `status_code` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `priority`
--

LOCK TABLES `priority` WRITE;
/*!40000 ALTER TABLE `priority` DISABLE KEYS */;
INSERT INTO `priority` VALUES (1,'Very High',1,1,2,1,'2025-08-18 11:41:59','2025-08-18 11:41:59'),(2,'High',2,1,2,1,'2025-08-18 11:41:59','2025-08-18 11:41:59'),(3,'Medium High',3,1,2,1,'2025-08-18 11:41:59','2025-08-18 11:41:59'),(4,'Medium',4,1,2,1,'2025-08-18 11:41:59','2025-08-18 11:41:59'),(5,'Low',5,1,2,1,'2025-08-18 11:41:59','2025-08-18 11:41:59'),(6,'Very Low',6,1,2,1,'2025-08-18 11:41:59','2025-08-18 11:41:59');
/*!40000 ALTER TABLE `priority` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `project`
--

DROP TABLE IF EXISTS `project`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `project` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL,
  `description` text,
  `manager_id` bigint unsigned DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `project_type` varchar(100) DEFAULT NULL,
  `created_by` bigint unsigned DEFAULT NULL,
  `modified_by` bigint unsigned DEFAULT NULL,
  `record_status_id` bigint unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `ix_project_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `project`
--

LOCK TABLES `project` WRITE;
/*!40000 ALTER TABLE `project` DISABLE KEYS */;
INSERT INTO `project` VALUES (1,'Cloud Data Migration for ABC Bank1','Migrating legacy banking systems to cloud infrastructure with zero downtime',NULL,'2025-01-10','Cloud Migration',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(2,'Online Banking App Development','Design and development of secure mobile banking application for retail customers',NULL,'2025-02-01','Application Development',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(3,'Internet Banking Portal Upgrade','Enhancing UI/UX and adding new security layers to internet banking portal',NULL,'2025-03-15','Application Enhancement',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(4,'Payment Gateway Integration','Implementing third-party payment gateway for seamless transactions',NULL,'2025-01-20','Integration',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(5,'Core Banking System Modernization','Upgrade and migration of CBS modules to microservices-based architecture',NULL,'2025-04-01','Core Banking',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(6,'Credit Risk Analytics Platform','Developing AI-based risk scoring system for loan approvals',NULL,'2025-02-15','Analytics/AI',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(7,'Fraud Detection Using AI','Real-time fraud detection platform leveraging machine learning models',NULL,'2025-03-05','AI/ML',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(8,'Regulatory Compliance Reporting','Automated system for generating compliance reports for regulators',NULL,'2025-01-25','RegTech',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(9,'Blockchain for Trade Finance','Implementing blockchain-based trade finance solution for cross-border transactions',NULL,'2025-02-10','Blockchain',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(10,'Customer 360 Data Warehouse','Enterprise data warehouse for holistic customer insights',NULL,'2025-04-20','Data Warehousing',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(11,'Digital Onboarding Solution','KYC and digital customer onboarding system with biometrics integration',NULL,'2025-02-18','Digital Banking',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(12,'Chatbot for Customer Support','AI-powered chatbot to handle customer queries and reduce call center load',NULL,'2025-03-12','AI/Chatbot',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(13,'Cybersecurity Framework Upgrade','Strengthening cybersecurity policies, firewalls, and SIEM tools',NULL,'2025-01-14','Cybersecurity',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(14,'Data Privacy & GDPR Compliance','System updates to comply with GDPR and data privacy regulations',NULL,'2025-04-05','Compliance',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(15,'Wealth Management App','Mobile application for investment portfolio and wealth tracking',NULL,'2025-02-08','FinTech',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(16,'AI-Powered Loan Processing','Loan origination and processing automation using AI scoring',NULL,'2025-03-22','AI/FinTech',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(17,'API Banking Platform','Open Banking APIs for integration with third-party fintech apps',NULL,'2025-02-25','Open Banking',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(18,'Document Management System','Enterprise DMS for handling scanned docs and workflow approvals',NULL,'2025-01-30','Enterprise Software',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(19,'ATM Monitoring System','Real-time monitoring and predictive maintenance for ATMs',NULL,'2025-03-18','Operations',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(20,'Treasury Management System','Automation of treasury operations with risk monitoring',NULL,'2025-04-12','Banking Systems',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(21,'Insurance Claim Automation','Workflow automation for claim processing in insurance business',NULL,'2025-03-02','Insurance Tech',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(22,'RPA for Back Office','Robotic Process Automation for repetitive banking operations',NULL,'2025-02-28','Automation',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(23,'Data Lake Implementation','Centralized data lake for unstructured and structured banking data',NULL,'2025-01-22','Big Data',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(24,'AML Monitoring System','Anti-money laundering transaction monitoring platform',NULL,'2025-03-07','Compliance/AML',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(25,'Cross-Border Remittance Platform','Developing blockchain-based remittance solution with real-time FX conversion',NULL,'2025-04-18','Payments',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(26,'Cloud-Native CRM','Next-generation CRM built with cloud-native microservices',NULL,'2025-02-05','CRM',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(27,'Enterprise HRMS System','Human resource management system for global workforce',NULL,'2025-03-09','Enterprise Software',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(28,'AI-Powered Collections System','Collections management using predictive analytics and AI models',NULL,'2025-01-28','Collections',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(29,'Financial Dashboard for Executives','Real-time BI dashboards for financial KPIs',NULL,'2025-04-03','BI/Analytics',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(30,'Retail Banking Mobile Upgrade','Enhancing features for retail mobile banking including QR payments',NULL,'2025-02-12','Mobile Banking',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(31,'Corporate Banking Portal','Portal for corporate clients with enhanced workflows and security',NULL,'2025-03-25','Corporate Banking',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(32,'Green IT Infrastructure Project','Migrating to sustainable energy-efficient data centers',NULL,'2025-01-17','Infrastructure',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(33,'AI Chat-based Wealth Advisory','Personalized financial advisory using NLP-powered chatbot',NULL,'2025-03-15','AI/WealthTech',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(34,'Omnichannel Customer Experience','Unified customer engagement across web, mobile, and branch touchpoints',NULL,'2025-04-08','Customer Experience',1,2,1,'2025-08-18 11:49:42','2025-08-18 11:49:42'),(36,'Data Migration for XYZ Bank1','Migrating legacy banking systems to cloud infrastructure with zero downtime',NULL,'2025-01-10','Cloud Migration',1,2,1,'2025-08-27 18:07:16','2025-08-18 11:49:42');
/*!40000 ALTER TABLE `project` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `project_assignment`
--

DROP TABLE IF EXISTS `project_assignment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `project_assignment` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `project_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `app_role_id` bigint unsigned DEFAULT NULL,
  `created_by` bigint unsigned DEFAULT NULL,
  `modified_by` bigint unsigned DEFAULT NULL,
  `record_status_id` bigint unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_project_assignment` (`project_id`,`user_id`),
  KEY `ix_project_assignment_role` (`app_role_id`),
  KEY `fk_project_assignment_user_id` (`user_id`),
  KEY `fk_project_assignment_created_by_id` (`created_by`),
  KEY `fk_project_assignment_modified_by_id` (`modified_by`),
  KEY `fk_project_assignment_state` (`record_status_id`),
  CONSTRAINT `fk_project_assignment_app_role_id` FOREIGN KEY (`app_role_id`) REFERENCES `app_role` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_project_assignment_created_by_id` FOREIGN KEY (`created_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_project_assignment_modified_by_id` FOREIGN KEY (`modified_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_project_assignment_project_id` FOREIGN KEY (`project_id`) REFERENCES `project` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_project_assignment_state` FOREIGN KEY (`record_status_id`) REFERENCES `status_code` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_project_assignment_user_id` FOREIGN KEY (`user_id`) REFERENCES `app_user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `project_assignment`
--

LOCK TABLES `project_assignment` WRITE;
/*!40000 ALTER TABLE `project_assignment` DISABLE KEYS */;
/*!40000 ALTER TABLE `project_assignment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sms_mesg`
--

DROP TABLE IF EXISTS `sms_mesg`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sms_mesg` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `task_id` bigint unsigned DEFAULT NULL,
  `sender_number` varchar(32) DEFAULT NULL,
  `recipient_number` varchar(32) DEFAULT NULL,
  `message_text` text,
  `sent_at` datetime DEFAULT NULL,
  `provider_id` varchar(100) DEFAULT NULL,
  `created_by` bigint unsigned DEFAULT NULL,
  `modified_by` bigint unsigned DEFAULT NULL,
  `record_status_id` bigint unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `ix_sms_mesg_task` (`task_id`),
  KEY `ix_sms_mesg_recipient` (`recipient_number`),
  KEY `fk_sms_mesg_created_by_id` (`created_by`),
  KEY `fk_sms_mesg_modified_by_id` (`modified_by`),
  KEY `fk_sms_mesg_state` (`record_status_id`),
  CONSTRAINT `fk_sms_mesg_created_by_id` FOREIGN KEY (`created_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_sms_mesg_modified_by_id` FOREIGN KEY (`modified_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_sms_mesg_state` FOREIGN KEY (`record_status_id`) REFERENCES `status_code` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_sms_mesg_task_id` FOREIGN KEY (`task_id`) REFERENCES `task` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sms_mesg`
--

LOCK TABLES `sms_mesg` WRITE;
/*!40000 ALTER TABLE `sms_mesg` DISABLE KEYS */;
/*!40000 ALTER TABLE `sms_mesg` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `status_code`
--

DROP TABLE IF EXISTS `status_code`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `status_code` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(50) NOT NULL,
  `description` text,
  `created_by` bigint unsigned DEFAULT NULL,
  `modified_by` bigint unsigned DEFAULT NULL,
  `record_status_id` bigint unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_status_code` (`code`),
  KEY `fk_status_code_created_by_id` (`created_by`),
  KEY `fk_status_code_modified_by_id` (`modified_by`),
  KEY `fk_status_code_state` (`record_status_id`),
  CONSTRAINT `fk_status_code_created_by_id` FOREIGN KEY (`created_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_status_code_modified_by_id` FOREIGN KEY (`modified_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_status_code_state` FOREIGN KEY (`record_status_id`) REFERENCES `status_code` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `status_code`
--

LOCK TABLES `status_code` WRITE;
/*!40000 ALTER TABLE `status_code` DISABLE KEYS */;
INSERT INTO `status_code` VALUES (1,'NEW','Newly created record, not yet processed',1,2,1,'2025-08-18 11:44:57','2025-08-18 11:44:57'),(2,'ACTIVE','Record is currently active and valid',1,2,1,'2025-08-18 11:44:57','2025-08-18 11:44:57'),(3,'PENDING_APPROVAL','Record pending approval from authorized personnel',1,2,1,'2025-08-18 11:44:57','2025-08-18 11:44:57'),(4,'DISABLED','Record is disabled and no longer in use',1,2,1,'2025-08-18 11:44:57','2025-08-18 11:44:57'),(5,'APPROVED','Record has been reviewed and approved',1,2,1,'2025-08-18 11:44:57','2025-08-18 11:44:57'),(6,'REJECTED','Record was reviewed and rejected',1,2,1,'2025-08-18 11:44:57','2025-08-18 11:44:57'),(7,'IN_PROGRESS','Record is in progress and not yet completed',1,2,1,'2025-08-18 11:44:57','2025-08-18 11:44:57'),(8,'ON_HOLD','Record is temporarily on hold',1,2,1,'2025-08-18 11:44:57','2025-08-18 11:44:57'),(9,'COMPLETED','Record has been successfully completed',1,2,1,'2025-08-18 11:44:57','2025-08-18 11:44:57'),(10,'CANCELLED','Record has been cancelled and is no longer valid',1,2,1,'2025-08-18 11:44:57','2025-08-18 11:44:57'),(11,'ARCHIVED','Record is archived for historical reference',1,2,1,'2025-08-18 11:44:57','2025-08-18 11:44:57'),(12,'DELETED','Record has been deleted from the system',1,2,1,'2025-08-18 11:44:57','2025-08-18 11:44:57');
/*!40000 ALTER TABLE `status_code` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `task`
--

DROP TABLE IF EXISTS `task`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `task` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `project_id` bigint unsigned DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `description` text,
  `assignee_id` bigint unsigned DEFAULT NULL,
  `priority_id` bigint unsigned DEFAULT NULL,
  `record_status_id` bigint unsigned DEFAULT NULL,
  `category_id` bigint unsigned DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `created_by` bigint unsigned DEFAULT NULL,
  `modified_by` bigint unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `ix_task_project` (`project_id`),
  KEY `ix_task_assignee` (`assignee_id`),
  KEY `ix_task_status` (`record_status_id`),
  KEY `ix_task_priority` (`priority_id`),
  KEY `ix_task_category` (`category_id`),
  KEY `fk_task_created_by_id` (`created_by`),
  KEY `fk_task_modified_by_id` (`modified_by`),
  CONSTRAINT `fk_task_assignee_id` FOREIGN KEY (`assignee_id`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_task_category_id` FOREIGN KEY (`category_id`) REFERENCES `task_category` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_task_created_by_id` FOREIGN KEY (`created_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_task_modified_by_id` FOREIGN KEY (`modified_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_task_priority_id` FOREIGN KEY (`priority_id`) REFERENCES `priority` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_task_project_id` FOREIGN KEY (`project_id`) REFERENCES `project` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_task_state` FOREIGN KEY (`record_status_id`) REFERENCES `status_code` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=245 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `task`
--

LOCK TABLES `task` WRITE;
/*!40000 ALTER TABLE `task` DISABLE KEYS */;
INSERT INTO `task` VALUES (1,1,'T1 - P1 Task1','Auto-generated task #1 for project 1; assignee 1; priority 1; category 1.',1,1,1,1,'2025-03-05',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(2,2,'T2 - P2 Task','Auto-generated task #2 for project 2; assignee 2; priority 2; category 2.',2,2,1,2,'2025-03-12',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(3,3,'T3 - P3 Task','Auto-generated task #3 for project 3; assignee 3; priority 3; category 3.',3,3,1,3,'2025-03-19',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(4,4,'T4 - P4 Task','Auto-generated task #4 for project 4; assignee 4; priority 4; category 4.',4,4,1,4,'2025-03-26',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(5,5,'T5 - P5 Task','Auto-generated task #5 for project 5; assignee 5; priority 5; category 5.',NULL,5,1,5,'2025-04-02',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(6,6,'T6 - P6 Task','Auto-generated task #6 for project 6; assignee 6; priority 6; category 6.',6,6,1,6,'2025-04-09',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(7,7,'T7 - P7 Task','Auto-generated task #7 for project 7; assignee 7; priority 1; category 7.',7,1,1,7,'2025-04-16',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(8,8,'T8 - P8 Task','Auto-generated task #8 for project 8; assignee 8; priority 2; category 8.',8,2,1,8,'2025-04-23',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(10,10,'T10 - P10 Task','Auto-generated task #10 for project 10; assignee 10; priority 4; category 10.',10,4,1,10,'2025-05-07',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(11,11,'T11 - P11 Task','Auto-generated task #11 for project 11; assignee 11; priority 5; category 1.',11,5,1,1,'2025-05-14',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(12,12,'T12 - P12 Task','Auto-generated task #12 for project 12; assignee 12; priority 6; category 2.',12,6,1,2,'2025-05-21',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(13,13,'T13 - P13 Task','Auto-generated task #13 for project 13; assignee 13; priority 1; category 3.',13,1,1,3,'2025-05-28',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(14,14,'T14 - P14 Task','Auto-generated task #14 for project 14; assignee 14; priority 2; category 4.',14,2,1,4,'2025-06-04',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(15,15,'T15 - P15 Task','Auto-generated task #15 for project 15; assignee 15; priority 3; category 5.',15,3,1,5,'2025-06-11',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(16,16,'T16 - P16 Task','Auto-generated task #16 for project 16; assignee 16; priority 4; category 6.',16,4,1,6,'2025-06-18',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(17,17,'T17 - P17 Task','Auto-generated task #17 for project 17; assignee 17; priority 5; category 7.',17,5,1,7,'2025-06-25',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(18,18,'T18 - P18 Task','Auto-generated task #18 for project 18; assignee 18; priority 6; category 8.',18,6,1,8,'2025-07-02',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(19,19,'T19 - P19 Task','Auto-generated task #19 for project 19; assignee 19; priority 1; category 9.',19,1,1,9,'2025-07-09',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(20,20,'T20 - P20 Task','Auto-generated task #20 for project 20; assignee 20; priority 2; category 10.',20,2,1,10,'2025-07-16',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(21,21,'T21 - P21 Task','Auto-generated task #21 for project 21; assignee 21; priority 3; category 1.',21,3,1,1,'2025-07-23',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(22,22,'T22 - P22 Task','Auto-generated task #22 for project 22; assignee 22; priority 4; category 2.',22,4,1,2,'2025-07-30',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(23,23,'T23 - P23 Task','Auto-generated task #23 for project 23; assignee 23; priority 5; category 3.',23,5,1,3,'2025-08-06',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(24,24,'T24 - P24 Task','Auto-generated task #24 for project 24; assignee 24; priority 6; category 4.',24,6,1,4,'2025-08-13',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(25,25,'T25 - P25 Task','Auto-generated task #25 for project 25; assignee 25; priority 1; category 5.',25,1,1,5,'2025-08-20',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(26,26,'T26 - P26 Task','Auto-generated task #26 for project 26; assignee 26; priority 2; category 6.',26,2,1,6,'2025-03-05',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(27,27,'T27 - P27 Task','Auto-generated task #27 for project 27; assignee 27; priority 3; category 7.',27,3,1,7,'2025-03-12',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(28,28,'T28 - P28 Task','Auto-generated task #28 for project 28; assignee 28; priority 4; category 8.',28,4,1,8,'2025-03-19',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(29,29,'T29 - P29 Task','Auto-generated task #29 for project 29; assignee 29; priority 5; category 9.',29,5,1,9,'2025-03-26',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(30,30,'T30 - P30 Task','Auto-generated task #30 for project 30; assignee 30; priority 6; category 10.',30,6,1,10,'2025-04-02',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(31,31,'T31 - P31 Task','Auto-generated task #31 for project 31; assignee 31; priority 1; category 1.',31,1,1,1,'2025-04-09',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(32,32,'T32 - P32 Task','Auto-generated task #32 for project 32; assignee 32; priority 2; category 2.',32,2,1,2,'2025-04-16',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(33,33,'T33 - P33 Task','Auto-generated task #33 for project 33; assignee 33; priority 3; category 3.',33,3,1,3,'2025-04-23',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(34,34,'T34 - P34 Task','Auto-generated task #34 for project 34; assignee 34; priority 4; category 4.',34,4,1,4,'2025-04-30',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(35,1,'T35 - P1 Task','Auto-generated task #35 for project 1; assignee 35; priority 5; category 5.',35,5,1,5,'2025-05-07',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(36,2,'T36 - P2 Task','Auto-generated task #36 for project 2; assignee 36; priority 6; category 6.',36,6,1,6,'2025-05-14',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(37,3,'T37 - P3 Task','Auto-generated task #37 for project 3; assignee 37; priority 1; category 7.',37,1,1,7,'2025-05-21',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(38,4,'T38 - P4 Task','Auto-generated task #38 for project 4; assignee 38; priority 2; category 8.',38,2,1,8,'2025-05-28',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(39,5,'T39 - P5 Task','Auto-generated task #39 for project 5; assignee 39; priority 3; category 9.',39,3,1,9,'2025-06-04',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(40,6,'T40 - P6 Task','Auto-generated task #40 for project 6; assignee 40; priority 4; category 10.',40,4,1,10,'2025-06-11',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(41,7,'T41 - P7 Task','Auto-generated task #41 for project 7; assignee 41; priority 5; category 1.',41,5,1,1,'2025-06-18',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(42,8,'T42 - P8 Task','Auto-generated task #42 for project 8; assignee 42; priority 6; category 2.',42,6,1,2,'2025-06-25',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(43,9,'T43 - P9 Task','Auto-generated task #43 for project 9; assignee 43; priority 1; category 3.',43,1,1,3,'2025-07-02',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(44,10,'T44 - P10 Task','Auto-generated task #44 for project 10; assignee 44; priority 2; category 4.',44,2,1,4,'2025-07-09',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(45,11,'T45 - P11 Task','Auto-generated task #45 for project 11; assignee 45; priority 3; category 5.',45,3,1,5,'2025-07-16',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(46,12,'T46 - P12 Task','Auto-generated task #46 for project 12; assignee 46; priority 4; category 6.',46,4,1,6,'2025-07-23',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(47,13,'T47 - P13 Task','Auto-generated task #47 for project 13; assignee 47; priority 5; category 7.',47,5,1,7,'2025-07-30',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(48,14,'T48 - P14 Task','Auto-generated task #48 for project 14; assignee 48; priority 6; category 8.',48,6,1,8,'2025-08-06',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(49,15,'T49 - P15 Task','Auto-generated task #49 for project 15; assignee 49; priority 1; category 9.',49,1,1,9,'2025-08-13',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(50,16,'T50 - P16 Task','Auto-generated task #50 for project 16; assignee 50; priority 2; category 10.',50,2,1,10,'2025-08-20',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(51,17,'T51 - P17 Task','Auto-generated task #51 for project 17; assignee 51; priority 3; category 1.',51,3,1,1,'2025-03-05',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(52,18,'T52 - P18 Task','Auto-generated task #52 for project 18; assignee 52; priority 4; category 2.',52,4,1,2,'2025-03-12',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(53,19,'T53 - P19 Task','Auto-generated task #53 for project 19; assignee 53; priority 5; category 3.',53,5,1,3,'2025-03-19',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(54,20,'T54 - P20 Task','Auto-generated task #54 for project 20; assignee 54; priority 6; category 4.',54,6,1,4,'2025-03-26',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(55,21,'T55 - P21 Task','Auto-generated task #55 for project 21; assignee 55; priority 1; category 5.',55,1,1,5,'2025-04-02',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(56,22,'T56 - P22 Task','Auto-generated task #56 for project 22; assignee 56; priority 2; category 6.',56,2,1,6,'2025-04-09',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(57,23,'T57 - P23 Task','Auto-generated task #57 for project 23; assignee 1; priority 3; category 7.',1,3,1,7,'2025-04-16',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(58,24,'T58 - P24 Task','Auto-generated task #58 for project 24; assignee 2; priority 4; category 8.',2,4,1,8,'2025-04-23',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(59,25,'T59 - P25 Task','Auto-generated task #59 for project 25; assignee 3; priority 5; category 9.',3,5,1,9,'2025-04-30',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(60,26,'T60 - P26 Task','Auto-generated task #60 for project 26; assignee 4; priority 6; category 10.',4,6,1,10,'2025-05-07',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(61,27,'T61 - P27 Task','Auto-generated task #61 for project 27; assignee 5; priority 1; category 1.',NULL,1,1,1,'2025-05-14',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(62,28,'T62 - P28 Task','Auto-generated task #62 for project 28; assignee 6; priority 2; category 2.',6,2,1,2,'2025-05-21',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(63,29,'T63 - P29 Task','Auto-generated task #63 for project 29; assignee 7; priority 3; category 3.',7,3,1,3,'2025-05-28',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(64,30,'T64 - P30 Task','Auto-generated task #64 for project 30; assignee 8; priority 4; category 4.',8,4,1,4,'2025-06-04',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(65,31,'T65 - P31 Task','Auto-generated task #65 for project 31; assignee 9; priority 5; category 5.',9,5,1,5,'2025-06-11',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(66,32,'T66 - P32 Task','Auto-generated task #66 for project 32; assignee 10; priority 6; category 6.',10,6,1,6,'2025-06-18',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(67,33,'T67 - P33 Task','Auto-generated task #67 for project 33; assignee 11; priority 1; category 7.',11,1,1,7,'2025-06-25',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(68,34,'T68 - P34 Task','Auto-generated task #68 for project 34; assignee 12; priority 2; category 8.',12,2,1,8,'2025-07-02',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(69,1,'T69 - P1 Task','Auto-generated task #69 for project 1; assignee 13; priority 3; category 9.',13,3,1,9,'2025-07-09',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(70,2,'T70 - P2 Task','Auto-generated task #70 for project 2; assignee 14; priority 4; category 10.',14,4,1,10,'2025-07-16',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(71,3,'T71 - P3 Task','Auto-generated task #71 for project 3; assignee 15; priority 5; category 1.',15,5,1,1,'2025-07-23',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(72,4,'T72 - P4 Task','Auto-generated task #72 for project 4; assignee 16; priority 6; category 2.',16,6,1,2,'2025-07-30',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(73,5,'T73 - P5 Task','Auto-generated task #73 for project 5; assignee 17; priority 1; category 3.',17,1,1,3,'2025-08-06',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(74,6,'T74 - P6 Task','Auto-generated task #74 for project 6; assignee 18; priority 2; category 4.',18,2,1,4,'2025-08-13',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(75,7,'T75 - P7 Task','Auto-generated task #75 for project 7; assignee 19; priority 3; category 5.',19,3,1,5,'2025-08-20',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(76,8,'T76 - P8 Task','Auto-generated task #76 for project 8; assignee 20; priority 4; category 6.',20,4,1,6,'2025-03-05',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(77,9,'T77 - P9 Task','Auto-generated task #77 for project 9; assignee 21; priority 5; category 7.',21,5,1,7,'2025-03-12',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(78,10,'T78 - P10 Task','Auto-generated task #78 for project 10; assignee 22; priority 6; category 8.',22,6,1,8,'2025-03-19',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(79,11,'T79 - P11 Task','Auto-generated task #79 for project 11; assignee 23; priority 1; category 9.',23,1,1,9,'2025-03-26',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(80,12,'T80 - P12 Task','Auto-generated task #80 for project 12; assignee 24; priority 2; category 10.',24,2,1,10,'2025-04-02',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(81,13,'T81 - P13 Task','Auto-generated task #81 for project 13; assignee 25; priority 3; category 1.',25,3,1,1,'2025-04-09',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(82,14,'T82 - P14 Task','Auto-generated task #82 for project 14; assignee 26; priority 4; category 2.',26,4,1,2,'2025-04-16',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(83,15,'T83 - P15 Task','Auto-generated task #83 for project 15; assignee 27; priority 5; category 3.',27,5,1,3,'2025-04-23',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(84,16,'T84 - P16 Task','Auto-generated task #84 for project 16; assignee 28; priority 6; category 4.',28,6,1,4,'2025-04-30',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(85,17,'T85 - P17 Task','Auto-generated task #85 for project 17; assignee 29; priority 1; category 5.',29,1,1,5,'2025-05-07',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(86,18,'T86 - P18 Task','Auto-generated task #86 for project 18; assignee 30; priority 2; category 6.',30,2,1,6,'2025-05-14',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(87,19,'T87 - P19 Task','Auto-generated task #87 for project 19; assignee 31; priority 3; category 7.',31,3,1,7,'2025-05-21',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(88,20,'T88 - P20 Task','Auto-generated task #88 for project 20; assignee 32; priority 4; category 8.',32,4,1,8,'2025-05-28',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(89,21,'T89 - P21 Task','Auto-generated task #89 for project 21; assignee 33; priority 5; category 9.',33,5,1,9,'2025-06-04',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(90,22,'T90 - P22 Task','Auto-generated task #90 for project 22; assignee 34; priority 6; category 10.',34,6,1,10,'2025-06-11',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(91,23,'T91 - P23 Task','Auto-generated task #91 for project 23; assignee 35; priority 1; category 1.',35,1,1,1,'2025-06-18',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(92,24,'T92 - P24 Task','Auto-generated task #92 for project 24; assignee 36; priority 2; category 2.',36,2,1,2,'2025-06-25',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(93,25,'T93 - P25 Task','Auto-generated task #93 for project 25; assignee 37; priority 3; category 3.',37,3,1,3,'2025-07-02',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(94,26,'T94 - P26 Task','Auto-generated task #94 for project 26; assignee 38; priority 4; category 4.',38,4,1,4,'2025-07-09',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(95,27,'T95 - P27 Task','Auto-generated task #95 for project 27; assignee 39; priority 5; category 5.',39,5,1,5,'2025-07-16',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(96,28,'T96 - P28 Task','Auto-generated task #96 for project 28; assignee 40; priority 6; category 6.',40,6,1,6,'2025-07-23',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(97,29,'T97 - P29 Task','Auto-generated task #97 for project 29; assignee 41; priority 1; category 7.',41,1,1,7,'2025-07-30',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(98,30,'T98 - P30 Task','Auto-generated task #98 for project 30; assignee 42; priority 2; category 8.',42,2,1,8,'2025-08-06',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(99,31,'T99 - P31 Task','Auto-generated task #99 for project 31; assignee 43; priority 3; category 9.',43,3,1,9,'2025-08-13',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(100,32,'T100 - P32 Task','Auto-generated task #100 for project 32; assignee 44; priority 4; category 10.',44,4,1,10,'2025-08-20',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(101,33,'T101 - P33 Task','Auto-generated task #101 for project 33; assignee 45; priority 5; category 1.',45,5,1,1,'2025-03-05',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(102,34,'T102 - P34 Task','Auto-generated task #102 for project 34; assignee 46; priority 6; category 2.',46,6,1,2,'2025-03-12',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(103,1,'T103 - P1 Task','Auto-generated task #103 for project 1; assignee 47; priority 1; category 3.',47,1,1,3,'2025-03-19',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(104,2,'T104 - P2 Task','Auto-generated task #104 for project 2; assignee 48; priority 2; category 4.',48,2,1,4,'2025-03-26',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(105,3,'T105 - P3 Task','Auto-generated task #105 for project 3; assignee 49; priority 3; category 5.',49,3,1,5,'2025-04-02',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(106,4,'T106 - P4 Task','Auto-generated task #106 for project 4; assignee 50; priority 4; category 6.',50,4,1,6,'2025-04-09',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(107,5,'T107 - P5 Task','Auto-generated task #107 for project 5; assignee 51; priority 5; category 7.',51,5,1,7,'2025-04-16',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(108,6,'T108 - P6 Task','Auto-generated task #108 for project 6; assignee 52; priority 6; category 8.',52,6,1,8,'2025-04-23',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(109,7,'T109 - P7 Task','Auto-generated task #109 for project 7; assignee 53; priority 1; category 9.',53,1,1,9,'2025-04-30',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(110,8,'T110 - P8 Task','Auto-generated task #110 for project 8; assignee 54; priority 2; category 10.',54,2,1,10,'2025-05-07',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(111,9,'T111 - P9 Task','Auto-generated task #111 for project 9; assignee 55; priority 3; category 1.',55,3,1,1,'2025-05-14',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(112,10,'T112 - P10 Task','Auto-generated task #112 for project 10; assignee 56; priority 4; category 2.',56,4,1,2,'2025-05-21',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(113,11,'T113 - P11 Task','Auto-generated task #113 for project 11; assignee 1; priority 5; category 3.',1,5,1,3,'2025-05-28',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(114,12,'T114 - P12 Task','Auto-generated task #114 for project 12; assignee 2; priority 6; category 4.',2,6,1,4,'2025-06-04',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(115,13,'T115 - P13 Task','Auto-generated task #115 for project 13; assignee 3; priority 1; category 5.',3,1,1,5,'2025-06-11',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(116,14,'T116 - P14 Task','Auto-generated task #116 for project 14; assignee 4; priority 2; category 6.',4,2,1,6,'2025-06-18',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(117,15,'T117 - P15 Task','Auto-generated task #117 for project 15; assignee 5; priority 3; category 7.',NULL,3,1,7,'2025-06-25',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(118,16,'T118 - P16 Task','Auto-generated task #118 for project 16; assignee 6; priority 4; category 8.',6,4,1,8,'2025-07-02',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(119,17,'T119 - P17 Task','Auto-generated task #119 for project 17; assignee 7; priority 5; category 9.',7,5,1,9,'2025-07-09',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(120,18,'T120 - P18 Task','Auto-generated task #120 for project 18; assignee 8; priority 6; category 10.',8,6,1,10,'2025-07-16',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(121,19,'T121 - P19 Task','Auto-generated task #121 for project 19; assignee 9; priority 1; category 1.',9,1,1,1,'2025-07-23',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(122,20,'T122 - P20 Task','Auto-generated task #122 for project 20; assignee 10; priority 2; category 2.',10,2,1,2,'2025-07-30',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(123,21,'T123 - P21 Task','Auto-generated task #123 for project 21; assignee 11; priority 3; category 3.',11,3,1,3,'2025-08-06',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(124,22,'T124 - P22 Task','Auto-generated task #124 for project 22; assignee 12; priority 4; category 4.',12,4,1,4,'2025-08-13',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(125,23,'T125 - P23 Task','Auto-generated task #125 for project 23; assignee 13; priority 5; category 5.',13,5,1,5,'2025-08-20',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(126,24,'T126 - P24 Task','Auto-generated task #126 for project 24; assignee 14; priority 6; category 6.',14,6,1,6,'2025-03-05',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(127,25,'T127 - P25 Task','Auto-generated task #127 for project 25; assignee 15; priority 1; category 7.',15,1,1,7,'2025-03-12',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(128,26,'T128 - P26 Task','Auto-generated task #128 for project 26; assignee 16; priority 2; category 8.',16,2,1,8,'2025-03-19',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(129,27,'T129 - P27 Task','Auto-generated task #129 for project 27; assignee 17; priority 3; category 9.',17,3,1,9,'2025-03-26',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(130,28,'T130 - P28 Task','Auto-generated task #130 for project 28; assignee 18; priority 4; category 10.',18,4,1,10,'2025-04-02',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(131,29,'T131 - P29 Task','Auto-generated task #131 for project 29; assignee 19; priority 5; category 1.',19,5,1,1,'2025-04-09',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(132,30,'T132 - P30 Task','Auto-generated task #132 for project 30; assignee 20; priority 6; category 2.',20,6,1,2,'2025-04-16',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(133,31,'T133 - P31 Task','Auto-generated task #133 for project 31; assignee 21; priority 1; category 3.',21,1,1,3,'2025-04-23',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(134,32,'T134 - P32 Task','Auto-generated task #134 for project 32; assignee 22; priority 2; category 4.',22,2,1,4,'2025-04-30',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(135,33,'T135 - P33 Task','Auto-generated task #135 for project 33; assignee 23; priority 3; category 5.',23,3,1,5,'2025-05-07',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(136,34,'T136 - P34 Task','Auto-generated task #136 for project 34; assignee 24; priority 4; category 6.',24,4,1,6,'2025-05-14',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(137,1,'T137 - P1 Task','Auto-generated task #137 for project 1; assignee 25; priority 5; category 7.',25,5,1,7,'2025-05-21',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(138,2,'T138 - P2 Task','Auto-generated task #138 for project 2; assignee 26; priority 6; category 8.',26,6,1,8,'2025-05-28',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(139,3,'T139 - P3 Task','Auto-generated task #139 for project 3; assignee 27; priority 1; category 9.',27,1,1,9,'2025-06-04',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(140,4,'T140 - P4 Task','Auto-generated task #140 for project 4; assignee 28; priority 2; category 10.',28,2,1,10,'2025-06-11',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(141,5,'T141 - P5 Task','Auto-generated task #141 for project 5; assignee 29; priority 3; category 1.',29,3,1,1,'2025-06-18',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(142,6,'T142 - P6 Task','Auto-generated task #142 for project 6; assignee 30; priority 4; category 2.',30,4,1,2,'2025-06-25',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(143,7,'T143 - P7 Task','Auto-generated task #143 for project 7; assignee 31; priority 5; category 3.',31,5,1,3,'2025-07-02',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(144,8,'T144 - P8 Task','Auto-generated task #144 for project 8; assignee 32; priority 6; category 4.',32,6,1,4,'2025-07-09',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(145,9,'T145 - P9 Task','Auto-generated task #145 for project 9; assignee 33; priority 1; category 5.',33,1,1,5,'2025-07-16',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(146,10,'T146 - P10 Task','Auto-generated task #146 for project 10; assignee 34; priority 2; category 6.',34,2,1,6,'2025-07-23',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(147,11,'T147 - P11 Task','Auto-generated task #147 for project 11; assignee 35; priority 3; category 7.',35,3,1,7,'2025-07-30',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(148,12,'T148 - P12 Task','Auto-generated task #148 for project 12; assignee 36; priority 4; category 8.',36,4,1,8,'2025-08-06',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(149,13,'T149 - P13 Task','Auto-generated task #149 for project 13; assignee 37; priority 5; category 9.',37,5,1,9,'2025-08-13',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(150,14,'T150 - P14 Task','Auto-generated task #150 for project 14; assignee 38; priority 6; category 10.',38,6,1,10,'2025-08-20',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(151,15,'T151 - P15 Task','Auto-generated task #151 for project 15; assignee 39; priority 1; category 1.',39,1,1,1,'2025-03-05',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(152,16,'T152 - P16 Task','Auto-generated task #152 for project 16; assignee 40; priority 2; category 2.',40,2,1,2,'2025-03-12',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(153,17,'T153 - P17 Task','Auto-generated task #153 for project 17; assignee 41; priority 3; category 3.',41,3,1,3,'2025-03-19',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(154,18,'T154 - P18 Task','Auto-generated task #154 for project 18; assignee 42; priority 4; category 4.',42,4,1,4,'2025-03-26',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(155,19,'T155 - P19 Task','Auto-generated task #155 for project 19; assignee 43; priority 5; category 5.',43,5,1,5,'2025-04-02',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(156,20,'T156 - P20 Task','Auto-generated task #156 for project 20; assignee 44; priority 6; category 6.',44,6,1,6,'2025-04-09',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(157,21,'T157 - P21 Task','Auto-generated task #157 for project 21; assignee 45; priority 1; category 7.',45,1,1,7,'2025-04-16',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(158,22,'T158 - P22 Task','Auto-generated task #158 for project 22; assignee 46; priority 2; category 8.',46,2,1,8,'2025-04-23',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(159,23,'T159 - P23 Task','Auto-generated task #159 for project 23; assignee 47; priority 3; category 9.',47,3,1,9,'2025-04-30',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(160,24,'T160 - P24 Task','Auto-generated task #160 for project 24; assignee 48; priority 4; category 10.',48,4,1,10,'2025-05-07',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(161,25,'T161 - P25 Task','Auto-generated task #161 for project 25; assignee 49; priority 5; category 1.',49,5,1,1,'2025-05-14',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(162,26,'T162 - P26 Task','Auto-generated task #162 for project 26; assignee 50; priority 6; category 2.',50,6,1,2,'2025-05-21',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(163,27,'T163 - P27 Task','Auto-generated task #163 for project 27; assignee 51; priority 1; category 3.',51,1,1,3,'2025-05-28',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(164,28,'T164 - P28 Task','Auto-generated task #164 for project 28; assignee 52; priority 2; category 4.',52,2,1,4,'2025-06-04',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(165,29,'T165 - P29 Task','Auto-generated task #165 for project 29; assignee 53; priority 3; category 5.',53,3,1,5,'2025-06-11',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(166,30,'T166 - P30 Task','Auto-generated task #166 for project 30; assignee 54; priority 4; category 6.',54,4,1,6,'2025-06-18',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(167,31,'T167 - P31 Task','Auto-generated task #167 for project 31; assignee 55; priority 5; category 7.',55,5,1,7,'2025-06-25',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(168,32,'T168 - P32 Task','Auto-generated task #168 for project 32; assignee 56; priority 6; category 8.',56,6,1,8,'2025-07-02',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(169,33,'T169 - P33 Task','Auto-generated task #169 for project 33; assignee 1; priority 1; category 9.',1,1,1,9,'2025-07-09',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(170,34,'T170 - P34 Task','Auto-generated task #170 for project 34; assignee 2; priority 2; category 10.',2,2,1,10,'2025-07-16',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(171,1,'T171 - P1 Task','Auto-generated task #171 for project 1; assignee 3; priority 3; category 1.',3,3,1,1,'2025-07-23',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(172,2,'T172 - P2 Task','Auto-generated task #172 for project 2; assignee 4; priority 4; category 2.',4,4,1,2,'2025-07-30',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(173,3,'T173 - P3 Task','Auto-generated task #173 for project 3; assignee 5; priority 5; category 3.',NULL,5,1,3,'2025-08-06',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(174,4,'T174 - P4 Task','Auto-generated task #174 for project 4; assignee 6; priority 6; category 4.',6,6,1,4,'2025-08-13',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(175,5,'T175 - P5 Task','Auto-generated task #175 for project 5; assignee 7; priority 1; category 5.',7,1,1,5,'2025-08-20',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(176,6,'T176 - P6 Task','Auto-generated task #176 for project 6; assignee 8; priority 2; category 6.',8,2,1,6,'2025-03-05',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(177,7,'T177 - P7 Task','Auto-generated task #177 for project 7; assignee 9; priority 3; category 7.',9,3,1,7,'2025-03-12',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(178,8,'T178 - P8 Task','Auto-generated task #178 for project 8; assignee 10; priority 4; category 8.',10,4,1,8,'2025-03-19',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(179,9,'T179 - P9 Task','Auto-generated task #179 for project 9; assignee 11; priority 5; category 9.',11,5,1,9,'2025-03-26',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(180,10,'T180 - P10 Task','Auto-generated task #180 for project 10; assignee 12; priority 6; category 10.',12,6,1,10,'2025-04-02',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(181,11,'T181 - P11 Task','Auto-generated task #181 for project 11; assignee 13; priority 1; category 1.',13,1,1,1,'2025-04-09',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(182,12,'T182 - P12 Task','Auto-generated task #182 for project 12; assignee 14; priority 2; category 2.',14,2,1,2,'2025-04-16',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(183,13,'T183 - P13 Task','Auto-generated task #183 for project 13; assignee 15; priority 3; category 3.',15,3,1,3,'2025-04-23',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(184,14,'T184 - P14 Task','Auto-generated task #184 for project 14; assignee 16; priority 4; category 4.',16,4,1,4,'2025-04-30',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(185,15,'T185 - P15 Task','Auto-generated task #185 for project 15; assignee 17; priority 5; category 5.',17,5,1,5,'2025-05-07',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(186,16,'T186 - P16 Task','Auto-generated task #186 for project 16; assignee 18; priority 6; category 6.',18,6,1,6,'2025-05-14',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(187,17,'T187 - P17 Task','Auto-generated task #187 for project 17; assignee 19; priority 1; category 7.',19,1,1,7,'2025-05-21',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(188,18,'T188 - P18 Task','Auto-generated task #188 for project 18; assignee 20; priority 2; category 8.',20,2,1,8,'2025-05-28',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(189,19,'T189 - P19 Task','Auto-generated task #189 for project 19; assignee 21; priority 3; category 9.',21,3,1,9,'2025-06-04',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(190,20,'T190 - P20 Task','Auto-generated task #190 for project 20; assignee 22; priority 4; category 10.',22,4,1,10,'2025-06-11',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(191,21,'T191 - P21 Task','Auto-generated task #191 for project 21; assignee 23; priority 5; category 1.',23,5,1,1,'2025-06-18',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(192,22,'T192 - P22 Task','Auto-generated task #192 for project 22; assignee 24; priority 6; category 2.',24,6,1,2,'2025-06-25',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(193,23,'T193 - P23 Task','Auto-generated task #193 for project 23; assignee 25; priority 1; category 3.',25,1,1,3,'2025-07-02',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(194,24,'T194 - P24 Task','Auto-generated task #194 for project 24; assignee 26; priority 2; category 4.',26,2,1,4,'2025-07-09',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(195,25,'T195 - P25 Task','Auto-generated task #195 for project 25; assignee 27; priority 3; category 5.',27,3,1,5,'2025-07-16',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(196,26,'T196 - P26 Task','Auto-generated task #196 for project 26; assignee 28; priority 4; category 6.',28,4,1,6,'2025-07-23',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(197,27,'T197 - P27 Task','Auto-generated task #197 for project 27; assignee 29; priority 5; category 7.',29,5,1,7,'2025-07-30',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(198,28,'T198 - P28 Task','Auto-generated task #198 for project 28; assignee 30; priority 6; category 8.',30,6,1,8,'2025-08-06',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(199,29,'T199 - P29 Task','Auto-generated task #199 for project 29; assignee 31; priority 1; category 9.',31,1,1,9,'2025-08-13',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(200,30,'T200 - P30 Task','Auto-generated task #200 for project 30; assignee 32; priority 2; category 10.',32,2,1,10,'2025-08-20',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(201,31,'T201 - P31 Task','Auto-generated task #201 for project 31; assignee 33; priority 3; category 1.',33,3,1,1,'2025-03-05',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(202,32,'T202 - P32 Task','Auto-generated task #202 for project 32; assignee 34; priority 4; category 2.',34,4,1,2,'2025-03-12',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(203,33,'T203 - P33 Task','Auto-generated task #203 for project 33; assignee 35; priority 5; category 3.',35,5,1,3,'2025-03-19',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(204,34,'T204 - P34 Task','Auto-generated task #204 for project 34; assignee 36; priority 6; category 4.',36,6,1,4,'2025-03-26',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(205,1,'T205 - P1 Task','Auto-generated task #205 for project 1; assignee 37; priority 1; category 5.',37,1,1,5,'2025-04-02',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(206,2,'T206 - P2 Task','Auto-generated task #206 for project 2; assignee 38; priority 2; category 6.',38,2,1,6,'2025-04-09',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(207,3,'T207 - P3 Task','Auto-generated task #207 for project 3; assignee 39; priority 3; category 7.',39,3,1,7,'2025-04-16',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(208,4,'T208 - P4 Task','Auto-generated task #208 for project 4; assignee 40; priority 4; category 8.',40,4,1,8,'2025-04-23',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(209,5,'T209 - P5 Task','Auto-generated task #209 for project 5; assignee 41; priority 5; category 9.',41,5,1,9,'2025-04-30',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(210,6,'T210 - P6 Task','Auto-generated task #210 for project 6; assignee 42; priority 6; category 10.',42,6,1,10,'2025-05-07',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(211,7,'T211 - P7 Task','Auto-generated task #211 for project 7; assignee 43; priority 1; category 1.',43,1,1,1,'2025-05-14',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(212,8,'T212 - P8 Task','Auto-generated task #212 for project 8; assignee 44; priority 2; category 2.',44,2,1,2,'2025-05-21',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(213,9,'T213 - P9 Task','Auto-generated task #213 for project 9; assignee 45; priority 3; category 3.',45,3,1,3,'2025-05-28',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(214,10,'T214 - P10 Task','Auto-generated task #214 for project 10; assignee 46; priority 4; category 4.',46,4,1,4,'2025-06-04',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(215,11,'T215 - P11 Task','Auto-generated task #215 for project 11; assignee 47; priority 5; category 5.',47,5,1,5,'2025-06-11',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(216,12,'T216 - P12 Task','Auto-generated task #216 for project 12; assignee 48; priority 6; category 6.',48,6,1,6,'2025-06-18',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(217,13,'T217 - P13 Task','Auto-generated task #217 for project 13; assignee 49; priority 1; category 7.',49,1,1,7,'2025-06-25',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(218,14,'T218 - P14 Task','Auto-generated task #218 for project 14; assignee 50; priority 2; category 8.',50,2,1,8,'2025-07-02',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(219,15,'T219 - P15 Task','Auto-generated task #219 for project 15; assignee 51; priority 3; category 9.',51,3,1,9,'2025-07-09',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(220,16,'T220 - P16 Task','Auto-generated task #220 for project 16; assignee 52; priority 4; category 10.',52,4,1,10,'2025-07-16',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(221,17,'T221 - P17 Task','Auto-generated task #221 for project 17; assignee 53; priority 5; category 1.',53,5,1,1,'2025-07-23',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(222,18,'T222 - P18 Task','Auto-generated task #222 for project 18; assignee 54; priority 6; category 2.',54,6,1,2,'2025-07-30',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(223,19,'T223 - P19 Task','Auto-generated task #223 for project 19; assignee 55; priority 1; category 3.',55,1,1,3,'2025-08-06',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(224,20,'T224 - P20 Task','Auto-generated task #224 for project 20; assignee 56; priority 2; category 4.',56,2,1,4,'2025-08-13',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(225,21,'T225 - P21 Task','Auto-generated task #225 for project 21; assignee 1; priority 3; category 5.',1,3,1,5,'2025-08-20',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(226,22,'T226 - P22 Task','Auto-generated task #226 for project 22; assignee 2; priority 4; category 6.',2,4,1,6,'2025-03-05',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(227,23,'T227 - P23 Task','Auto-generated task #227 for project 23; assignee 3; priority 5; category 7.',3,5,1,7,'2025-03-12',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(228,24,'T228 - P24 Task','Auto-generated task #228 for project 24; assignee 4; priority 6; category 8.',4,6,1,8,'2025-03-19',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(229,25,'T229 - P25 Task','Auto-generated task #229 for project 25; assignee 5; priority 1; category 9.',NULL,1,1,9,'2025-03-26',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(230,26,'T230 - P26 Task','Auto-generated task #230 for project 26; assignee 6; priority 2; category 10.',6,2,1,10,'2025-04-02',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(231,27,'T231 - P27 Task','Auto-generated task #231 for project 27; assignee 7; priority 3; category 1.',7,3,1,1,'2025-04-09',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(232,28,'T232 - P28 Task','Auto-generated task #232 for project 28; assignee 8; priority 4; category 2.',8,4,1,2,'2025-04-16',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(233,29,'T233 - P29 Task','Auto-generated task #233 for project 29; assignee 9; priority 5; category 3.',9,5,1,3,'2025-04-23',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(234,30,'T234 - P30 Task','Auto-generated task #234 for project 30; assignee 10; priority 6; category 4.',10,6,1,4,'2025-04-30',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(235,31,'T235 - P31 Task','Auto-generated task #235 for project 31; assignee 11; priority 1; category 5.',11,1,1,5,'2025-05-07',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(236,32,'T236 - P32 Task','Auto-generated task #236 for project 32; assignee 12; priority 2; category 6.',12,2,1,6,'2025-05-14',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(237,33,'T237 - P33 Task','Auto-generated task #237 for project 33; assignee 13; priority 3; category 7.',13,3,1,7,'2025-05-21',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(238,34,'T238 - P34 Task','Auto-generated task #238 for project 34; assignee 14; priority 4; category 8.',14,4,1,8,'2025-05-28',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(239,1,'T239 - P1 Task','Auto-generated task #239 for project 1; assignee 15; priority 5; category 9.',15,5,1,9,'2025-06-04',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(240,2,'T240 - P2 Task','Auto-generated task #240 for project 2; assignee 16; priority 6; category 10.',16,6,1,10,'2025-06-11',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(241,3,'T241 - P3 Task','Auto-generated task #241 for project 3; assignee 17; priority 1; category 1.',17,1,1,1,'2025-06-18',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(242,4,'T242 - P4 Task','Auto-generated task #242 for project 4; assignee 18; priority 2; category 2.',18,2,1,2,'2025-06-25',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(243,5,'T243 - P5 Task','Auto-generated task #243 for project 5; assignee 19; priority 3; category 3.',19,3,1,3,'2025-07-02',1,2,'2025-08-18 13:22:31','2025-08-18 13:22:31'),(244,NULL,'T1 - P8 Task','Auto-generated task.',1,1,1,1,'2025-03-05',1,2,'2025-08-27 18:16:21','2025-08-18 13:22:31');
/*!40000 ALTER TABLE `task` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `task_category`
--

DROP TABLE IF EXISTS `task_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `task_category` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` text,
  `created_by` bigint unsigned DEFAULT NULL,
  `modified_by` bigint unsigned DEFAULT NULL,
  `record_status_id` bigint unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_task_category_name` (`name`),
  KEY `fk_task_category_created_by_id` (`created_by`),
  KEY `fk_task_category_modified_by_id` (`modified_by`),
  KEY `fk_task_category_state` (`record_status_id`),
  CONSTRAINT `fk_task_category_created_by_id` FOREIGN KEY (`created_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_task_category_modified_by_id` FOREIGN KEY (`modified_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_task_category_state` FOREIGN KEY (`record_status_id`) REFERENCES `status_code` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `task_category`
--

LOCK TABLES `task_category` WRITE;
/*!40000 ALTER TABLE `task_category` DISABLE KEYS */;
INSERT INTO `task_category` VALUES (1,'Enhancement','Improvements or feature enhancements to existing functionality',1,2,1,'2025-08-18 11:46:55','2025-08-18 11:46:55'),(2,'Analysis','Tasks related to requirement gathering, research, and analysis',1,2,1,'2025-08-18 11:46:55','2025-08-18 11:46:55'),(3,'Defect Fix','Bug fixing and issue resolution tasks',1,2,1,'2025-08-18 11:46:55','2025-08-18 11:46:55'),(4,'Development','Coding and implementation tasks for new features',1,2,1,'2025-08-18 11:46:55','2025-08-18 11:46:55'),(5,'Testing','Functional, integration, regression, and performance testing activities',1,2,1,'2025-08-18 11:46:55','2025-08-18 11:46:55'),(6,'Documentation','Preparation of technical, user, and process documentation',1,2,1,'2025-08-18 11:46:55','2025-08-18 11:46:55'),(7,'Deployment','Deployment, release, and environment setup tasks',1,2,1,'2025-08-18 11:46:55','2025-08-18 11:46:55'),(8,'Code Review','Review of code quality, best practices, and standards compliance',1,2,1,'2025-08-18 11:46:55','2025-08-18 11:46:55'),(9,'Research & POC','Proof of concept and research activities for new technologies',1,2,1,'2025-08-18 11:46:55','2025-08-18 11:46:55'),(10,'Support','Post-production support and customer issue handling',1,2,1,'2025-08-18 11:46:55','2025-08-18 11:46:55');
/*!40000 ALTER TABLE `task_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `task_note`
--

DROP TABLE IF EXISTS `task_note`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `task_note` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `task_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `body` text NOT NULL,
  `created_by` bigint unsigned DEFAULT NULL,
  `modified_by` bigint unsigned DEFAULT NULL,
  `record_status_id` bigint unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `ix_task_note_task` (`task_id`),
  KEY `ix_task_note_user` (`user_id`),
  KEY `fk_task_note_created_by_id` (`created_by`),
  KEY `fk_task_note_modified_by_id` (`modified_by`),
  KEY `fk_task_note_state` (`record_status_id`),
  CONSTRAINT `fk_task_note_created_by_id` FOREIGN KEY (`created_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_task_note_modified_by_id` FOREIGN KEY (`modified_by`) REFERENCES `app_user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_task_note_state` FOREIGN KEY (`record_status_id`) REFERENCES `status_code` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_task_note_task_id` FOREIGN KEY (`task_id`) REFERENCES `task` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_task_note_user_id` FOREIGN KEY (`user_id`) REFERENCES `app_user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `task_note`
--

LOCK TABLES `task_note` WRITE;
/*!40000 ALTER TABLE `task_note` DISABLE KEYS */;
/*!40000 ALTER TABLE `task_note` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-10  9:49:59
