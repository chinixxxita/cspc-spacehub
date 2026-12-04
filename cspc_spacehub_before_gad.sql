-- MariaDB dump 10.19  Distrib 10.4.28-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: cspc_spacehub
-- ------------------------------------------------------
-- Server version	10.4.28-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `audit_logs`
--

DROP TABLE IF EXISTS `audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `audit_logs` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `entity_type` varchar(100) NOT NULL,
  `entity_id` int(10) unsigned DEFAULT NULL,
  `details` text DEFAULT NULL,
  `ip_address` varchar(64) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `college_id` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_audit_user` (`user_id`),
  KEY `idx_audit_entity` (`entity_type`,`entity_id`),
  KEY `idx_audit_created` (`created_at`),
  KEY `idx_audit_college_created` (`college_id`,`created_at`),
  CONSTRAINT `fk_audit_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=143 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_logs`
--

LOCK TABLES `audit_logs` WRITE;
/*!40000 ALTER TABLE `audit_logs` DISABLE KEYS */;
INSERT INTO `audit_logs` VALUES (1,3,'LOGIN','user',3,'Successful student login','::1','2026-10-02 10:43:14',1),(2,3,'SUBMIT_RESERVATION','reservation',3,'Submitted SPH-20261002-805 for room 2 on 2026-10-10 08:00-10:00','::1','2026-10-02 10:44:21',1),(3,4,'LOGIN','user',4,'Successful admin login','::1','2026-10-02 10:45:10',1),(4,4,'APPROVE_RESERVATION','reservation',3,'Approved SPH-20261002-805','::1','2026-10-02 10:45:55',1),(5,3,'LOGIN','user',3,'Successful student login','::1','2026-10-02 10:46:48',1),(6,3,'LOGIN','user',3,'Successful student login','::1','2026-10-03 03:43:29',1),(7,3,'LOGIN','user',3,'Successful student login','::1','2026-10-05 14:46:07',1),(8,3,'LOGIN','user',3,'Successful login','::1','2026-10-08 03:02:44',1),(9,3,'LOGIN','user',3,'Successful login','::1','2026-10-08 03:19:06',1),(10,3,'LOGIN','user',3,'Successful login','::1','2026-10-08 03:35:01',1),(11,3,'LOGIN','user',3,'Successful login','::1','2026-10-09 02:48:15',1),(12,3,'LOGIN','user',3,'Successful login','::1','2026-10-12 11:07:19',1),(13,3,'LOGIN','user',3,'Successful login','::1','2026-10-14 11:03:14',1),(14,4,'LOGIN','user',4,'Successful login','::1','2026-10-14 11:31:06',1),(15,4,'LOGIN','user',4,'Successful login','::1','2026-10-14 11:33:54',1),(16,4,'LOGIN','user',4,'Successful login','::1','2026-10-14 11:36:59',1),(17,3,'LOGIN','user',3,'Successful login','::1','2026-10-14 11:38:35',1),(18,3,'LOGIN','user',3,'Successful login','::1','2026-10-20 10:52:53',1),(19,3,'LOGIN','user',3,'Successful login','::1','2026-10-20 12:33:13',1),(20,3,'LOGIN','user',3,'Successful login','::1','2026-10-20 14:01:04',1),(21,4,'LOGIN','user',4,'Successful login','::1','2026-10-20 14:22:16',1),(22,3,'LOGIN','user',3,'Successful login','::1','2026-10-20 14:38:23',1),(23,3,'LOGIN','user',3,'Successful login','::1','2026-10-20 15:40:08',1),(24,4,'LOGIN','user',4,'Successful login','::1','2026-10-20 16:10:26',1),(25,4,'CHANGE_FACILITY_STATUS','room',1,'Changed facility status to Maintenance','::1','2026-10-20 16:18:30',1),(26,4,'CHANGE_FACILITY_STATUS','room',1,'Changed facility status to Available','::1','2026-10-20 16:18:57',1),(27,4,'SCHEDULE_MAINTENANCE','facility_maintenance',1,'Scheduled Computer Laboratory 2 from 2026-10-30 to 2026-10-30: computer repair','::1','2026-10-20 16:19:26',1),(28,4,'CHANGE_FACILITY_STATUS','room',10,'Changed facility status to Maintenance','::1','2026-10-20 16:19:57',1),(29,4,'CHANGE_FACILITY_STATUS','room',10,'Changed facility status to Available','::1','2026-10-20 16:20:06',1),(30,3,'LOGIN','user',3,'Successful login','::1','2026-10-20 16:20:42',1),(31,6,'LOGIN','user',6,'Successful login','::1','2026-10-20 16:24:28',1),(32,4,'LOGIN','user',4,'Successful login','::1','2026-10-20 16:26:08',1),(33,6,'LOGIN','user',6,'Successful login','::1','2026-10-20 16:34:03',1),(34,6,'SUBMIT_RESERVATION','reservation',4,'Submitted SPH-20261020-425 for room 7 on 2026-10-23 07:00-10:00','::1','2026-10-20 16:35:17',1),(35,3,'LOGIN','user',3,'Successful login','::1','2026-10-20 16:37:01',1),(36,4,'LOGIN','user',4,'Successful login','::1','2026-10-20 16:40:25',1),(37,4,'APPROVE_RESERVATION','reservation',4,'Approved SPH-20261020-425','::1','2026-10-20 16:41:11',1),(38,3,'LOGIN','user',3,'Successful login','::1','2026-10-20 16:43:10',1),(39,3,'LOGIN','user',3,'Successful login','::1','2026-10-20 16:49:39',1),(40,4,'LOGIN','user',4,'Successful login','::1','2026-10-20 16:50:06',1),(41,4,'COMPLETE_RESERVATION','reservation',3,'Marked SPH-20261002-805 as completed','::1','2026-10-20 16:50:43',1),(42,3,'LOGIN','user',3,'Successful login','::1','2026-10-20 16:51:42',1),(43,6,'LOGIN','user',6,'Successful login','::1','2026-10-20 16:52:21',1),(44,4,'LOGIN','user',4,'Successful login','::1','2026-10-20 16:53:37',1),(45,4,'LOGIN','user',4,'Successful login','::1','2026-10-20 17:00:32',1),(46,4,'LOGIN','user',4,'Successful login','::1','2026-10-20 17:03:43',1),(47,6,'LOGIN','user',6,'Successful login','::1','2026-10-20 17:04:47',1),(48,6,'CANCEL_RESERVATION','reservation',4,'Cancelled SPH-20261020-425','::1','2026-10-20 17:04:58',1),(49,4,'LOGIN','user',4,'Successful login','::1','2026-10-20 17:05:25',1),(50,3,'LOGIN','user',3,'Successful login','::1','2026-10-20 17:09:44',1),(51,3,'LOGIN','user',3,'Successful login','::1','2026-10-20 23:00:59',1),(52,3,'SUBMIT_RESERVATION','reservation',5,'Submitted SPH-20261020-890 for room 9 on 2026-10-22 07:30-10:00','::1','2026-10-20 23:07:56',1),(53,6,'LOGIN','user',6,'Successful login','::1','2026-10-20 23:11:23',1),(54,4,'LOGIN','user',4,'Successful login','::1','2026-10-20 23:12:06',1),(55,4,'LOGIN','user',4,'Successful login','::1','2026-10-20 23:17:33',1),(56,4,'LOGIN','user',4,'Successful login','::1','2026-10-20 23:19:25',1),(57,4,'UPDATE_FACILITY','room',1,'Updated facility CCS Room 201','::1','2026-10-20 23:24:00',1),(58,6,'LOGIN','user',6,'Successful login','::1','2026-10-20 23:27:27',1),(59,6,'LOGIN','user',6,'Successful login','::1','2026-10-20 23:40:30',1),(60,3,'LOGIN','user',3,'Successful login','::1','2026-10-21 00:55:58',1),(61,3,'SUBMIT_RESERVATION','reservation',6,'Submitted SPH-20261021-964 for room 1 on 2026-10-23 07:00-10:00','::1','2026-10-21 00:59:04',1),(62,6,'LOGIN','user',6,'Successful login','::1','2026-10-21 01:01:25',1),(63,4,'LOGIN','user',4,'Successful login','::1','2026-10-21 01:02:56',1),(64,3,'LOGIN','user',3,'Successful login','::1','2026-11-23 12:17:13',1),(65,3,'LOGIN','user',3,'Successful login','::1','2026-11-23 12:29:19',1),(66,3,'LOGIN','user',3,'Successful login','::1','2026-11-23 13:08:35',1),(67,4,'LOGIN','user',4,'Successful login','::1','2026-11-23 13:11:10',1),(68,4,'RESET_USER_PASSWORD','user',3,'Reset password for STU-2026-2410','::1','2026-11-23 13:11:29',1),(69,3,'LOGIN','user',3,'Successful login','::1','2026-11-23 13:12:42',1),(70,3,'LOGIN','user',3,'Successful login','::1','2026-11-24 06:35:07',1),(71,4,'LOGIN','user',4,'Successful login','::1','2026-11-24 06:37:23',1),(72,3,'LOGIN','user',3,'Successful login','::1','2026-11-24 06:42:25',1),(73,3,'SUBMIT_RESERVATION','reservation',7,'Submitted SPH-20261124-895 for room 9 on 2026-11-24 15:00-16:00','::1','2026-11-24 06:43:35',1),(74,4,'APPROVE_RESERVATION','reservation',7,'Approved SPH-20261124-895','::1','2026-11-24 06:46:13',1),(75,4,'CHECK_IN','reservation',7,'Checked in SPH-20261124-895','::1','2026-11-24 06:47:34',1),(76,3,'LOGIN','user',3,'Successful login','::1','2026-11-24 13:26:51',1),(77,4,'APPROVE_RESERVATION','reservation',6,'Approved SPH-20261021-964','::1','2026-11-24 13:34:33',1),(78,4,'COMPLETE_RESERVATION','reservation',6,'Marked SPH-20261021-964 as completed','::1','2026-11-24 13:34:40',1),(79,4,'APPROVE_RESERVATION','reservation',5,'Approved SPH-20261020-890','::1','2026-11-24 13:34:48',1),(80,4,'COMPLETE_RESERVATION','reservation',5,'Marked SPH-20261020-890 as completed','::1','2026-11-24 13:34:54',1),(81,3,'LOGIN','user',3,'Successful login','::1','2026-11-24 14:05:07',1),(82,NULL,'CREATE_ADMIN_ACCOUNT','user',NULL,'Created CEA administrator CEA-ADMIN01 from the command line',NULL,'2026-11-24 14:08:47',4),(83,NULL,'CREATE_ADMIN_ACCOUNT','user',NULL,'Created CTHBM administrator CTHBM-ADMIN01 from the command line',NULL,'2026-11-24 14:11:27',2),(84,NULL,'CREATE_ADMIN_ACCOUNT','user',NULL,'Created CAS administrator CAS-ADMIN01 from the command line',NULL,'2026-11-24 14:13:04',3),(85,NULL,'CREATE_ADMIN_ACCOUNT','user',NULL,'Created CHS administrator CHS-ADMIN01 from the command line',NULL,'2026-11-24 14:15:05',5),(86,7,'LOGIN','user',7,'Successful login','::1','2026-11-24 14:18:24',4),(87,3,'LOGIN','user',3,'Successful login','::1','2026-11-24 15:22:51',1),(88,3,'LOGIN','user',3,'Successful login','::1','2026-11-24 15:24:34',1),(89,3,'LOGIN','user',3,'Successful login','::1','2026-11-24 15:48:18',1),(90,3,'SUBMIT_RESERVATION','reservation',8,'Submitted SPH-20261125-500 for room 6 on 2026-11-26 10:00-16:00','::1','2026-11-24 16:01:26',1),(91,4,'APPROVE_RESERVATION','reservation',8,'Approved SPH-20261125-500','::1','2026-11-24 16:01:40',1),(92,3,'SUBMIT_RESERVATION','reservation',9,'Submitted SPH-20261125-700 for room 10 on 2026-11-25 13:00-15:00','::1','2026-11-24 17:26:02',1),(93,4,'APPROVE_RESERVATION','reservation',9,'Approved SPH-20261125-700','::1','2026-11-24 17:26:16',1),(94,11,'LOGIN','user',11,'Successful login','::1','2026-11-24 17:38:24',1),(95,11,'SUBMIT_RESERVATION','reservation',10,'Submitted SPH-20261125-426 for room 9 on 2026-11-26 09:00-13:00','::1','2026-11-24 17:39:00',1),(96,4,'APPROVE_RESERVATION','reservation',10,'Approved SPH-20261125-426','::1','2026-11-24 17:39:15',1),(97,11,'LOGIN','user',11,'Successful login','::ffff:192.168.254.122','2026-11-24 17:57:47',1),(98,NULL,'BOOTSTRAP_SYSTEM_ADMIN','user',12,'Initial System Administrator account created for School ID 112026',NULL,'2026-11-24 22:54:55',NULL),(99,11,'LOGIN','user',11,'Successful login','::1','2026-11-24 23:13:02',1),(100,12,'LOGIN','user',12,'Successful login','::1','2026-11-25 00:01:04',NULL),(101,12,'LOGIN','user',12,'Successful login','::1','2026-11-25 02:24:37',NULL),(102,4,'LOGIN','user',4,'Successful login','::1','2026-11-25 02:32:28',1),(103,12,'LOGIN','user',12,'Successful login','::1','2026-11-25 02:50:53',NULL),(104,4,'LOGIN','user',4,'Successful login','::1','2026-11-25 04:05:33',1),(105,4,'LOGIN','user',4,'Successful login','::1','2026-11-25 05:18:16',1),(106,4,'REGENERATE_QR','room',1,'Regenerated facility check-in QR code','::1','2026-11-25 05:24:51',1),(107,4,'REGENERATE_QR','room',1,'Regenerated facility check-in QR code','::1','2026-11-25 05:24:58',1),(108,4,'LOGIN','user',4,'Successful login','::1','2026-11-25 06:15:25',1),(109,4,'LOGIN','user',4,'Successful login','::1','2026-11-25 06:33:50',1),(110,3,'LOGIN','user',3,'Successful login','::1','2026-11-25 06:34:13',1),(111,3,'LOGIN','user',3,'Successful login','::1','2026-11-25 06:49:40',1),(112,3,'LOGIN','user',3,'Successful login','::1','2026-11-25 06:59:43',1),(113,3,'LOGIN','user',3,'Successful login','::1','2026-11-25 07:23:46',1),(114,3,'LOGIN','user',3,'Successful login','::ffff:192.168.254.106','2026-11-25 07:25:26',1),(115,3,'LOGIN','user',3,'Successful login','::1','2026-11-25 07:40:37',1),(116,12,'LOGIN','user',12,'Successful login','::1','2026-11-25 15:36:42',NULL),(117,3,'LOGIN','user',3,'Successful login','::1','2026-11-25 15:36:56',1),(118,3,'LOGIN','user',3,'Successful login','::1','2026-11-27 08:00:07',1),(119,3,'LOGIN','user',3,'Successful login','::1','2026-11-27 09:16:37',1),(120,4,'LOGIN','user',4,'Successful login','::1','2026-11-27 09:17:31',1),(121,4,'EXPORT_REPORT','report',NULL,'CCS CSV export of 8 reservation(s); from=any to=any room=all status=all','::1','2026-11-27 09:19:54',1),(122,12,'LOGIN','user',12,'Successful login','::1','2026-11-27 09:21:14',NULL),(123,4,'LOGIN','user',4,'Successful login','::1','2026-11-27 09:28:29',1),(124,3,'LOGIN','user',3,'Successful login','::1','2026-11-27 09:34:33',1),(125,3,'LOGIN','user',3,'Successful login','::1','2026-11-27 09:49:53',1),(126,4,'LOGIN','user',4,'Successful login','::1','2026-11-27 09:56:02',1),(127,3,'LOGIN','user',3,'Successful login','::1','2026-11-27 10:01:51',1),(128,4,'LOGIN','user',4,'Successful login','::1','2026-11-27 11:01:44',1),(129,12,'LOGIN','user',12,'Successful login','::1','2026-11-27 13:03:55',NULL),(130,12,'LOGIN','user',12,'Successful login','::1','2026-12-01 18:57:36',NULL),(131,12,'RENAME_BUILDING','building',2,'Renamed building Academic Building 1 to Academic Building 1','::1','2026-12-01 19:50:15',NULL),(132,12,'RENAME_BUILDING','building',5,'Renamed building Green Building to Green Building','::1','2026-12-01 19:51:04',NULL),(133,12,'LOGIN','user',12,'Successful login','::1','2026-12-01 19:51:33',NULL),(134,12,'CREATE_BUILDING','building',6,'Added building Duran Hall','::1','2026-12-01 20:08:46',NULL),(135,4,'LOGIN','user',4,'Successful login','::1','2026-12-01 20:30:47',1),(136,12,'LOGIN','user',12,'Successful login','::1','2026-12-01 20:31:20',NULL),(137,12,'CREATE_BUILDING_ADMIN','user',13,'Created Building Administrator for Academic Building 1','::1','2026-12-01 20:33:24',NULL),(138,13,'LOGIN','user',13,'Successful login','::1','2026-12-01 20:33:47',NULL),(139,13,'UPDATE_FACILITY','room',20,'Updated facility Computer Laboratory 1','::1','2026-12-01 20:35:28',NULL),(140,13,'CREATE_FACILITY','room',29,'Created facility ROOM AB-1','::1','2026-12-01 20:43:36',NULL),(141,12,'LOGIN','user',12,'Successful login','::1','2026-12-01 20:49:43',NULL),(142,3,'LOGIN','user',3,'Successful login','::1','2026-12-01 20:50:12',1);
/*!40000 ALTER TABLE `audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `buildings`
--

DROP TABLE IF EXISTS `buildings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `buildings` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `status` enum('Active','Inactive') NOT NULL DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_buildings_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `buildings`
--

LOCK TABLES `buildings` WRITE;
/*!40000 ALTER TABLE `buildings` DISABLE KEYS */;
INSERT INTO `buildings` VALUES (1,'CCS Building','Active','2026-12-01 19:19:50','2026-12-01 19:19:50'),(2,'Academic Building 1','Active','2026-12-01 19:19:50','2026-12-01 19:19:50'),(3,'Academic Building 2','Active','2026-12-01 19:19:50','2026-12-01 19:19:50'),(4,'Academic Building 3','Active','2026-12-01 19:19:50','2026-12-01 19:19:50'),(5,'Green Building','Active','2026-12-01 19:19:50','2026-12-01 19:19:50'),(6,'Duran Hall','Active','2026-12-01 20:08:46','2026-12-01 20:08:46');
/*!40000 ALTER TABLE `buildings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `colleges`
--

DROP TABLE IF EXISTS `colleges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `colleges` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(20) NOT NULL,
  `name` varchar(150) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colleges`
--

LOCK TABLES `colleges` WRITE;
/*!40000 ALTER TABLE `colleges` DISABLE KEYS */;
INSERT INTO `colleges` VALUES (1,'CCS','College of Computer Studies','2026-11-24 13:26:28'),(2,'CTHBM','College of Tourism, Hospitality and Business Management','2026-11-24 13:26:28'),(3,'CAS','College of Arts and Sciences','2026-11-24 13:26:28'),(4,'CEA','College of Engineering and Architecture','2026-11-24 13:26:28'),(5,'CHS','College of Health Sciences','2026-11-24 13:26:28');
/*!40000 ALTER TABLE `colleges` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `facility_maintenance`
--

DROP TABLE IF EXISTS `facility_maintenance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `facility_maintenance` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `room_id` int(10) unsigned NOT NULL,
  `start_date` datetime NOT NULL,
  `end_date` datetime NOT NULL,
  `reason` varchar(255) NOT NULL,
  `status` enum('Scheduled','Completed','Cancelled') NOT NULL DEFAULT 'Scheduled',
  `created_by` int(10) unsigned NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_maintenance_created_by` (`created_by`),
  KEY `idx_maintenance_room_dates` (`room_id`,`start_date`,`end_date`),
  KEY `idx_maintenance_status` (`status`),
  CONSTRAINT `fk_maintenance_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `fk_maintenance_room` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `facility_maintenance`
--

LOCK TABLES `facility_maintenance` WRITE;
/*!40000 ALTER TABLE `facility_maintenance` DISABLE KEYS */;
INSERT INTO `facility_maintenance` VALUES (1,4,'2026-10-30 00:00:00','2026-10-30 00:00:00','computer repair','Scheduled',4,'2026-10-20 16:19:26','2026-10-20 16:19:26');
/*!40000 ALTER TABLE `facility_maintenance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gad_access_logs`
--

DROP TABLE IF EXISTS `gad_access_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `gad_access_logs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `actor_user_id` int(10) unsigned DEFAULT NULL,
  `report_id` bigint(20) unsigned NOT NULL,
  `action` enum('VIEW','UPDATE_STATUS') NOT NULL,
  `ip_address` varchar(64) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_gad_access_report_created` (`report_id`,`created_at`),
  KEY `idx_gad_access_actor_created` (`actor_user_id`,`created_at`),
  CONSTRAINT `fk_gad_access_actor` FOREIGN KEY (`actor_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_gad_access_report` FOREIGN KEY (`report_id`) REFERENCES `gad_reports` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gad_access_logs`
--

LOCK TABLES `gad_access_logs` WRITE;
/*!40000 ALTER TABLE `gad_access_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `gad_access_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gad_reports`
--

DROP TABLE IF EXISTS `gad_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `gad_reports` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `reference_no` char(32) NOT NULL,
  `reporter_user_id` int(10) unsigned DEFAULT NULL,
  `report_type` enum('Safety concern','Accommodation request','Confidential feedback') NOT NULL,
  `category` varchar(80) NOT NULL,
  `incident_or_needed_date` date DEFAULT NULL,
  `location` varchar(180) DEFAULT NULL,
  `description` text NOT NULL,
  `is_anonymous` tinyint(1) NOT NULL DEFAULT 0,
  `preferred_contact` varchar(180) DEFAULT NULL,
  `status` enum('Received','Under Review','Action Required','Resolved','Closed') NOT NULL DEFAULT 'Received',
  `admin_response` text DEFAULT NULL,
  `reviewed_by` int(10) unsigned DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `reference_no` (`reference_no`),
  KEY `fk_gad_reviewer` (`reviewed_by`),
  KEY `idx_gad_status_created` (`status`,`created_at`),
  KEY `idx_gad_reporter_created` (`reporter_user_id`,`created_at`),
  CONSTRAINT `fk_gad_reporter` FOREIGN KEY (`reporter_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_gad_reviewer` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gad_reports`
--

LOCK TABLES `gad_reports` WRITE;
/*!40000 ALTER TABLE `gad_reports` DISABLE KEYS */;
/*!40000 ALTER TABLE `gad_reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `notifications` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `title` varchar(150) NOT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_notification_user_read` (`user_id`,`is_read`),
  CONSTRAINT `fk_notification_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (1,4,'New Reservation Request','Chelsea Elyce M. Cabal submitted reservation SPH-20261002-805 for CCS Room 202 on 2026-10-10 from 08:00 to 10:00.',1,'2026-10-02 10:44:21'),(2,3,'Reservation Approved','Your reservation SPH-20261002-805 for CCS Room 202 has been approved.',1,'2026-10-02 10:45:55'),(3,4,'New Reservation Request','Princess Mae submitted reservation SPH-20261020-425 for Room 3 on 2026-10-23 from 07:00 to 10:00.',1,'2026-10-20 16:35:17'),(4,6,'Reservation Approved','Your reservation SPH-20261020-425 for Room 3 has been approved.',0,'2026-10-20 16:41:11'),(5,3,'Reservation Completed','Your reservation SPH-20261002-805 for CCS Room 202 has been marked completed.',1,'2026-10-20 16:50:43'),(6,4,'Reservation Cancelled','Reservation SPH-20261020-425 for Room 3 was cancelled by the requester.',1,'2026-10-20 17:04:58'),(7,4,'New Reservation Request','Chelsea Elyce M. Cabal submitted reservation SPH-20261020-890 for Room 5 on 2026-10-22 from 07:30 to 10:00.',1,'2026-10-20 23:07:56'),(8,4,'New Reservation Request','Chelsea Elyce M. Cabal submitted reservation SPH-20261021-964 for CCS Room 201 on 2026-10-23 from 07:00 to 10:00.',1,'2026-10-21 00:59:04'),(9,4,'New Reservation Request','Chelsea Elyce M. Cabal submitted reservation SPH-20261124-895 for Room 5 on 2026-11-24 from 15:00 to 16:00.',1,'2026-11-24 06:43:35'),(10,3,'Reservation Approved','Your reservation SPH-20261124-895 for Room 5 has been approved.',1,'2026-11-24 06:46:13'),(11,3,'Reservation Approved','Your reservation SPH-20261021-964 for CCS Room 201 has been approved.',1,'2026-11-24 13:34:33'),(12,3,'Reservation Completed','Your reservation SPH-20261021-964 for CCS Room 201 has been marked completed.',1,'2026-11-24 13:34:40'),(13,3,'Reservation Approved','Your reservation SPH-20261020-890 for Room 5 has been approved.',1,'2026-11-24 13:34:48'),(14,3,'Reservation Completed','Your reservation SPH-20261020-890 for Room 5 has been marked completed.',1,'2026-11-24 13:34:55'),(15,4,'New Reservation Request','Chelsea Elyce M. Cabal submitted reservation SPH-20261125-500 for Room 2 on 2026-11-26 from 10:00 to 16:00.',1,'2026-11-24 16:01:26'),(16,3,'Reservation Approved','Your reservation SPH-20261125-500 for Room 2 has been approved.',1,'2026-11-24 16:01:40'),(17,4,'New Reservation Request','Chelsea Elyce M. Cabal submitted reservation SPH-20261125-700 for Room 6 on 2026-11-25 from 13:00 to 15:00.',1,'2026-11-24 17:26:02'),(18,3,'Reservation Approved','Your reservation SPH-20261125-700 for Room 6 has been approved.',1,'2026-11-24 17:26:17'),(19,4,'New Reservation Request','Princess Catherine Cuevas submitted reservation SPH-20261125-426 for Room 5 on 2026-11-26 from 09:00 to 13:00.',1,'2026-11-24 17:39:00'),(20,11,'Reservation Approved','Your reservation SPH-20261125-426 for Room 5 has been approved.',0,'2026-11-24 17:39:15');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reservations`
--

DROP TABLE IF EXISTS `reservations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `reservations` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `reference_no` varchar(50) NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `room_id` int(10) unsigned NOT NULL,
  `reservation_date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `purpose` varchar(100) NOT NULL,
  `purpose_details` text NOT NULL,
  `number_of_users` int(10) unsigned NOT NULL,
  `status` enum('Pending','Approved','Rejected','Cancelled','Completed') NOT NULL DEFAULT 'Pending',
  `rejection_reason` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `checked_in_at` datetime DEFAULT NULL,
  `checked_out_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `reference_no` (`reference_no`),
  KEY `idx_reservation_room_date` (`room_id`,`reservation_date`),
  KEY `idx_reservation_user_status` (`user_id`,`status`),
  KEY `idx_reservation_date_status` (`reservation_date`,`status`),
  CONSTRAINT `fk_reservation_room` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`),
  CONSTRAINT `fk_reservation_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reservations`
--

LOCK TABLES `reservations` WRITE;
/*!40000 ALTER TABLE `reservations` DISABLE KEYS */;
INSERT INTO `reservations` VALUES (3,'SPH-20261002-805',3,2,'2026-10-10','08:00:00','10:00:00','Research Activity','meeting',34,'Completed',NULL,'2026-10-02 10:44:21','2026-10-20 16:50:43',NULL,NULL),(4,'SPH-20261020-425',6,7,'2026-10-23','07:00:00','10:00:00','Student Consultation','consultation',30,'Cancelled',NULL,'2026-10-20 16:35:17','2026-10-20 17:04:58',NULL,NULL),(5,'SPH-20261020-890',3,9,'2026-10-22','07:30:00','10:00:00','Research Activity','Research review',45,'Completed',NULL,'2026-10-20 23:07:56','2026-11-24 13:34:54',NULL,NULL),(6,'SPH-20261021-964',3,1,'2026-10-23','07:00:00','10:00:00','Presentation / Preparation','PRESENTATIOM\n\n[Additional chairs] Requested for 1 extra person (facility capacity: 45).',46,'Completed',NULL,'2026-10-21 00:59:04','2026-11-24 13:34:40',NULL,NULL),(7,'SPH-20261124-895',3,9,'2026-11-24','15:00:00','16:00:00','Research Activity','research act',25,'Approved',NULL,'2026-11-24 06:43:35','2026-11-24 06:47:34','2026-11-24 14:47:34',NULL),(8,'SPH-20261125-500',3,6,'2026-11-26','10:00:00','16:00:00','Meeting / Discussion','meeting\n\n[Additional chairs] Requested for 5 extra people (facility capacity: 45).',50,'Approved',NULL,'2026-11-24 16:01:26','2026-11-24 16:01:40',NULL,NULL),(9,'SPH-20261125-700',3,10,'2026-11-25','13:00:00','15:00:00','Other','presentation',35,'Approved',NULL,'2026-11-24 17:26:02','2026-11-24 17:26:16',NULL,NULL),(10,'SPH-20261125-426',11,9,'2026-11-26','09:00:00','13:00:00','Student Organization Activity','meeting',45,'Approved',NULL,'2026-11-24 17:39:00','2026-11-24 17:39:15',NULL,NULL);
/*!40000 ALTER TABLE `reservations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rooms`
--

DROP TABLE IF EXISTS `rooms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rooms` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `type` enum('Room','Laboratory') NOT NULL,
  `building` varchar(100) DEFAULT NULL,
  `floor` varchar(30) DEFAULT NULL,
  `capacity` int(10) unsigned NOT NULL,
  `air_conditioned` tinyint(1) NOT NULL DEFAULT 0,
  `has_computers` tinyint(1) NOT NULL DEFAULT 0,
  `computer_count` int(10) unsigned NOT NULL DEFAULT 0,
  `description` text DEFAULT NULL,
  `status` enum('Available','Unavailable','Maintenance') NOT NULL DEFAULT 'Available',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `checkin_token` varchar(64) DEFAULT NULL,
  `college_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_room_checkin_token` (`checkin_token`),
  UNIQUE KEY `uq_room_college_building_name` (`college_id`,`building`,`name`),
  KEY `idx_room_type_status` (`type`,`status`),
  CONSTRAINT `fk_room_college` FOREIGN KEY (`college_id`) REFERENCES `colleges` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rooms`
--

LOCK TABLES `rooms` WRITE;
/*!40000 ALTER TABLE `rooms` DISABLE KEYS */;
INSERT INTO `rooms` VALUES (1,'CCS Room 201','Room','CCS Building','2nd Floor',45,0,0,0,'Regular classroom for lectures, meetings, and student activities.','Available','2026-09-28 06:02:10','ff0116feb6593857ede3a3ee9817fae7',1),(2,'CCS Room 202','Room','CCS Building','2nd Floor',45,0,0,0,'Regular classroom for academic and student activities.','Available','2026-09-28 06:02:10','c59e61d0e426262287a20aa0e022ebad',1),(3,'Computer Laboratory 1','Laboratory','CCS Building','2nd Floor',40,1,1,40,'Computer laboratory for instructor-led classes and technical activities.','Available','2026-09-28 06:02:10','498c93e5880223e36d25ec098a7115f8',1),(4,'Computer Laboratory 2','Laboratory','CCS Building','2nd Floor',40,1,1,40,'Computer laboratory for instructor-led classes and technical activities.','Available','2026-09-28 06:02:10','13ec42dfd1bab3ce95f1ee0f9d8303bb',1),(5,'Room 1','Room','CCS Building',NULL,45,0,0,0,'Regular classroom for lectures, meetings, and student activities.','Available','2026-10-20 15:39:25','61c3b5e7273c4a1ae155e32da1742206',1),(6,'Room 2','Room','CCS Building',NULL,45,0,0,0,'Regular classroom for lectures, meetings, and student activities.','Available','2026-10-20 15:39:25','6dbb1065465f0f399a16b4c3d63b117f',1),(7,'Room 3','Room','CCS Building',NULL,45,0,0,0,'Regular classroom for lectures, meetings, and student activities.','Available','2026-10-20 15:39:25','34c1825fc8944650271725f7816b6d91',1),(8,'Room 4','Room','CCS Building',NULL,45,0,0,0,'Regular classroom for lectures, meetings, and student activities.','Available','2026-10-20 15:39:25','2056003e0571f7e9d36205dee38f3b46',1),(9,'Room 5','Room','CCS Building',NULL,45,0,0,0,'Regular classroom for lectures, meetings, and student activities.','Available','2026-10-20 15:39:25','10ba1eaabb55e74eb7d6f2508d585af3',1),(10,'Room 6','Room','CCS Building',NULL,45,0,0,0,'Regular classroom for lectures, meetings, and student activities.','Available','2026-10-20 15:39:25','9d5f10f2f5556cc7eded52b76abe8043',1),(11,'Mac Lab','Laboratory','CCS Building',NULL,30,1,1,30,'Mac computer laboratory for instructor-led classes and technical activities.','Available','2026-10-20 15:39:25','3b055ceddf0092eee84bf7a027aadbcd',1),(12,'IT Lab 1','Laboratory','CCS Building',NULL,40,1,1,40,'Computer laboratory for instructor-led classes and technical activities.','Available','2026-10-20 15:39:25','75e3d307d52be048abe622d01c736165',1),(13,'IT Lab 2','Laboratory','CCS Building',NULL,40,1,1,40,'Computer laboratory for instructor-led classes and technical activities.','Available','2026-10-20 15:39:25','a4048e81f0dc7e6553a5bcd4dacb4165',1),(14,'NAS Lab','Laboratory','CCS Building',NULL,30,1,1,30,'Laboratory for networking, storage, and systems activities.','Available','2026-10-20 15:39:25','96ba47d2a680f55d96709660289cd145',1),(15,'RISE Lab','Laboratory','CCS Building',NULL,30,1,1,30,'Research and innovation laboratory for technical and project activities.','Available','2026-10-20 15:39:25','b9dcb65d48351716d06ae4f41a834801',1),(16,'CCS Lab','Laboratory','CCS Building',NULL,40,1,1,40,'Computer laboratory for instructor-led classes and technical activities.','Available','2026-10-20 15:39:25','64b7a93394fd1b82fa8beb59d8fd3105',1),(17,'Computer Laboratory 1','Laboratory','Academic Building 3',NULL,30,1,1,30,'SAMPLE FACILITY — verify the official name, location, capacity, and equipment with CAS administration before opening reservations.','Available','2026-11-24 15:23:41','b7c27b6df5a7454dfcc16540595b6ef5',3),(18,'Teaching Laboratory 1','Laboratory','Academic Building 3',NULL,30,1,0,0,'SAMPLE FACILITY — verify the official name, location, capacity, and equipment with CAS administration before opening reservations.','Available','2026-11-24 15:23:41','f054fa7e6f18d1f938271c4063192fcf',3),(19,'Specialized Laboratory 1','Laboratory','Academic Building 3',NULL,25,1,0,0,'SAMPLE FACILITY — verify the official name, location, capacity, and equipment with CAS administration before opening reservations.','Available','2026-11-24 15:23:41','7c5824d1641ec9f3996da5b8f256b4d5',3),(20,'Computer Laboratory 1','Laboratory','Academic Building 1',NULL,30,1,1,30,'SAMPLE FACILITY — verify the official name, location, capacity, and equipment with CEA administration before opening reservations.','Available','2026-11-24 15:23:41','133931da40625339d80eacd2bdb6082c',4),(21,'Teaching Laboratory 1','Laboratory','Academic Building 1',NULL,30,1,0,0,'SAMPLE FACILITY — verify the official name, location, capacity, and equipment with CEA administration before opening reservations.','Available','2026-11-24 15:23:41','114433292357282fe894ef38a958b45d',4),(22,'Specialized Laboratory 1','Laboratory','Academic Building 1',NULL,25,1,0,0,'SAMPLE FACILITY — verify the official name, location, capacity, and equipment with CEA administration before opening reservations.','Available','2026-11-24 15:23:41','e120636a643897a05d5dd2e39bf19d45',4),(23,'Computer Laboratory 1','Laboratory','Academic Building 2',NULL,30,1,1,30,'SAMPLE FACILITY — verify the official name, location, capacity, and equipment with CHS administration before opening reservations.','Available','2026-11-24 15:23:41','be880fb73b974d71fd7371be01c9834f',5),(24,'Teaching Laboratory 1','Laboratory','Academic Building 2',NULL,30,1,0,0,'SAMPLE FACILITY — verify the official name, location, capacity, and equipment with CHS administration before opening reservations.','Available','2026-11-24 15:23:41','edc70a6e2f77bf972c2223f907dec2ac',5),(25,'Specialized Laboratory 1','Laboratory','Academic Building 2',NULL,25,1,0,0,'SAMPLE FACILITY — verify the official name, location, capacity, and equipment with CHS administration before opening reservations.','Available','2026-11-24 15:23:41','42a15b3b5e7e8b6e8b5c53a9f05db738',5),(26,'Computer Laboratory 1','Laboratory','Academic Building 2',NULL,30,1,1,30,'SAMPLE FACILITY — verify the official name, location, capacity, and equipment with CTHBM administration before opening reservations.','Available','2026-11-24 15:23:41','22290d4b9fea9f885fd1d696ba6b7914',2),(27,'Teaching Laboratory 1','Laboratory','Academic Building 2',NULL,30,1,0,0,'SAMPLE FACILITY — verify the official name, location, capacity, and equipment with CTHBM administration before opening reservations.','Available','2026-11-24 15:23:41','9350c43a4fa7921affc0188bd8056881',2),(28,'Specialized Laboratory 1','Laboratory','Academic Building 2',NULL,25,1,0,0,'SAMPLE FACILITY — verify the official name, location, capacity, and equipment with CTHBM administration before opening reservations.','Available','2026-11-24 15:23:41','1e67c938b4c445820355b574e20cc67b',2),(29,'ROOM AB-1','Room','Academic Building 1','1st Floor',50,0,0,0,'Fan Only ','Available','2026-12-01 20:43:36','d30e9483a666f75388371a1c1b7e1c17',4);
/*!40000 ALTER TABLE `rooms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sessions` (
  `session_id` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `expires` int(10) unsigned NOT NULL,
  `data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  PRIMARY KEY (`session_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('C3bzWPwhv5WDhkewMOg9g_93DyOE4ZOO',1796180250,'{\"cookie\":{\"originalMaxAge\":28800000,\"expires\":\"2026-12-02T02:57:29.664Z\",\"secure\":false,\"httpOnly\":true,\"path\":\"/\",\"sameSite\":\"lax\"},\"flash\":{}}'),('bYijCv5roEBTQn3GmUgTYi4r81dG1gPk',1796187045,'{\"cookie\":{\"originalMaxAge\":28800000,\"expires\":\"2026-12-02T04:50:12.893Z\",\"secure\":false,\"httpOnly\":true,\"path\":\"/\",\"sameSite\":\"lax\"},\"user\":{\"id\":3,\"school_id\":\"STU-2026-2410\",\"full_name\":\"Chelsea Elyce M. Cabal\",\"email\":\"checabal@my.cspc.edu.ph\",\"role\":\"student\",\"status\":\"Active\",\"must_change_password\":0,\"college_id\":1,\"college_code\":\"CCS\",\"college_name\":\"College of Computer Studies\"},\"flash\":{},\"csrfToken\":\"a5679551e030029e3cf8353f977bba14b9976c9df3df93f1203fbf6535855b14\"}');
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_settings`
--

DROP TABLE IF EXISTS `user_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_settings` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `email_notifications` tinyint(1) NOT NULL DEFAULT 1,
  `reservation_updates` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `fk_settings_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_settings`
--

LOCK TABLES `user_settings` WRITE;
/*!40000 ALTER TABLE `user_settings` DISABLE KEYS */;
INSERT INTO `user_settings` VALUES (1,3,1,1,'2026-11-23 13:08:58','2026-11-24 17:25:12');
/*!40000 ALTER TABLE `user_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `school_id` varchar(30) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('student','faculty','admin','college_admin','system_admin') NOT NULL DEFAULT 'student',
  `status` enum('Active','Inactive','Pending') NOT NULL DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `program` varchar(100) DEFAULT NULL,
  `year_level` varchar(30) DEFAULT NULL,
  `section` varchar(50) DEFAULT NULL,
  `department` varchar(150) DEFAULT NULL,
  `position` varchar(100) DEFAULT NULL,
  `terms_accepted_at` datetime DEFAULT NULL,
  `must_change_password` tinyint(1) NOT NULL DEFAULT 0,
  `college_id` int(10) unsigned DEFAULT NULL,
  `assigned_building` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `school_id` (`school_id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `uq_users_assigned_building` (`assigned_building`),
  KEY `idx_user_college` (`college_id`,`role`,`status`),
  CONSTRAINT `fk_user_college` FOREIGN KEY (`college_id`) REFERENCES `colleges` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (3,'STU-2026-2410','Chelsea Elyce M. Cabal','checabal@my.cspc.edu.ph','$2b$12$6p3zo02ZXL1wucoOkoKvAeoQeqFiP6aX7agkIxyxVkhHlDGSKwdVm','student','Active','2026-10-02 10:21:57','BS Information Technology','3','3D',NULL,NULL,'2026-10-02 18:21:57',0,1,NULL),(4,'ADMIN001','SpaceHub Administrator','admin@cspc.edu.ph','$2b$12$axxYqLR5jTWnj7tCHkysXe7z0b1mvAuCqRKlWxMGbPcMFUDi35nES','college_admin','Active','2026-10-02 10:36:59',NULL,NULL,NULL,NULL,NULL,NULL,0,1,NULL),(6,'INS-2024-2025','Princess Mae','primae@my.cspc.edu.ph','$2b$12$.3/59jLKJIAcmMv42vm3R.6Hni.O2Z.gy5WDd0tWmPGvaDUrmTRnW','faculty','Active','2026-10-20 16:24:21',NULL,NULL,NULL,NULL,NULL,'2026-10-21 00:24:21',0,1,NULL),(7,'CEA-ADMIN01','Juan Dela Cruz','juan@cspc.edu.ph','$2b$12$89MQB8BxvaFWoHba2kgsC.xscELtRKfULJQc7Pd3yapMKRoxkvqGW','college_admin','Active','2026-11-24 14:08:47',NULL,NULL,NULL,NULL,NULL,'2026-11-24 14:08:47',0,4,NULL),(8,'CTHBM-ADMIN01','Kathryn B. Langgo','kath@cspc.edu.ph','$2b$12$c4gxfEALqJzf5yDu8lKvH.zp50gg8KeYs2k8aX2TqFmkW2qq2/cF.','college_admin','Active','2026-11-24 14:11:27',NULL,NULL,NULL,NULL,NULL,'2026-11-24 14:11:27',1,2,NULL),(9,'CAS-ADMIN01','Bea B. Nana','bea@cspc.edu.ph','$2b$12$acwqjjMVQVFTePd9H/SVo.hoflZchwwUewxII/fI.2SrK0PXRDt7a','college_admin','Active','2026-11-24 14:13:04',NULL,NULL,NULL,NULL,NULL,'2026-11-24 14:13:04',1,3,NULL),(10,'CHS-ADMIN01','Mae I. Vana','mae@cspc.edu.ph','$2b$12$wGCuttJJIjVaJPdClRlc6.nW6bF/mGIx9UiQ20rN5LFq2hYj7dt6.','college_admin','Active','2026-11-24 14:15:05',NULL,NULL,NULL,NULL,NULL,'2026-11-24 14:15:05',1,5,NULL),(11,'STU-2026-2412','Princess Catherine Cuevas','prcuevas@my.cspc.edu.ph','$2b$12$Do4ZTDYKYhZ1zJ3W.8Iea.IktBuAOV3Nq.GRaQpN1aBLRPNSxTVaa','student','Active','2026-11-24 17:38:17',NULL,NULL,NULL,NULL,NULL,'2026-11-24 17:38:17',0,1,NULL),(12,'112026','SYSTEM ADMIN','josebajado74@gmail.com','$2b$12$sNo3/7ugxz2e7f9.nRMxMuVNkAxJ7Hj12CpD51B46cvXjF2m01yU2','system_admin','Active','2026-11-24 22:54:55',NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL),(13,'2410841','Nelessa Rivera','nelessapili@gmail.com','$2b$12$qGKdYe6FY5EFxfb8K7YFeeJnB/WV21J0.9biH41YTDtyxHRU4L0FW','college_admin','Active','2026-12-01 20:33:23',NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,'Academic Building 1');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 14:31:14
