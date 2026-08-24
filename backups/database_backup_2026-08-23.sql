-- MySQL dump 10.13  Distrib 8.0.30, for Win64 (x86_64)
--
-- Host: localhost    Database: nsm_marketing
-- ------------------------------------------------------
-- Server version	8.0.30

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
-- Table structure for table `areas`
--

DROP TABLE IF EXISTS `areas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `areas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `thana_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `areas_thana_id_name_unique` (`thana_id`,`name`),
  CONSTRAINT `areas_thana_id_foreign` FOREIGN KEY (`thana_id`) REFERENCES `thanas` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=112 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `areas`
--

LOCK TABLES `areas` WRITE;
/*!40000 ALTER TABLE `areas` DISABLE KEYS */;
INSERT INTO `areas` VALUES (1,1,'Dhanmondi 32','2026-07-11 00:53:59','2026-07-11 00:53:59'),(2,1,'Dhanmondi 15','2026-07-11 00:53:59','2026-07-11 00:53:59'),(3,1,'Sobhanbag','2026-07-11 00:53:59','2026-07-11 00:53:59'),(4,1,'Rangs Plaza','2026-07-11 00:53:59','2026-07-11 00:53:59'),(5,2,'Gulshan 1 Circle','2026-07-11 00:53:59','2026-07-11 00:53:59'),(6,2,'Gulshan 2 Circle','2026-07-11 00:53:59','2026-07-11 00:53:59'),(7,2,'Niketan','2026-07-11 00:53:59','2026-07-11 00:53:59'),(8,2,'Baridhara','2026-07-11 00:53:59','2026-07-11 00:53:59'),(9,3,'Sector 3','2026-07-11 00:53:59','2026-07-11 00:53:59'),(10,3,'Sector 7','2026-07-11 00:53:59','2026-07-11 00:53:59'),(11,3,'Sector 11','2026-07-11 00:53:59','2026-07-11 00:53:59'),(12,3,'Sector 15','2026-07-11 00:53:59','2026-07-11 00:53:59'),(13,4,'Mirpur 1','2026-07-11 00:53:59','2026-07-11 00:53:59'),(14,4,'Mirpur 10','2026-07-11 00:53:59','2026-07-11 00:53:59'),(15,4,'Mirpur 12','2026-07-11 00:53:59','2026-07-11 00:53:59'),(16,4,'Kazipara','2026-07-11 00:53:59','2026-07-11 00:53:59'),(17,4,'Shewrapara','2026-07-11 00:53:59','2026-07-11 00:53:59'),(18,5,'Dilkusha','2026-07-11 00:53:59','2026-07-11 00:53:59'),(19,5,'Fakirapool','2026-07-11 00:53:59','2026-07-11 00:53:59'),(20,5,'Shapla Square','2026-07-11 00:53:59','2026-07-11 00:53:59'),(21,6,'Jubilee Road','2026-07-11 00:53:59','2026-07-11 00:53:59'),(22,6,'Reazuddin Bazar','2026-07-11 00:53:59','2026-07-11 00:53:59'),(23,6,'Station Road','2026-07-11 00:53:59','2026-07-11 00:53:59'),(24,6,'New Market','2026-07-11 00:53:59','2026-07-11 00:53:59'),(25,7,'2 No Gate','2026-07-11 00:53:59','2026-07-11 00:53:59'),(26,7,'GEC Circle','2026-07-11 00:53:59','2026-07-11 00:53:59'),(27,7,'Chawkbazar','2026-07-11 00:53:59','2026-07-11 00:53:59'),(28,8,'Block A','2026-07-11 00:53:59','2026-07-11 00:53:59'),(29,8,'Block B','2026-07-11 00:53:59','2026-07-11 00:53:59'),(30,8,'Noyabazar','2026-07-11 00:53:59','2026-07-11 00:53:59'),(31,9,'Zindabazar Point','2026-07-11 00:53:59','2026-07-11 00:53:59'),(32,9,'Amberkhana','2026-07-11 00:53:59','2026-07-11 00:53:59'),(33,9,'Bondorbazar','2026-07-11 00:53:59','2026-07-11 00:53:59'),(34,9,'Chouhatta','2026-07-11 00:53:59','2026-07-11 00:53:59'),(35,10,'Shahi Eidgah','2026-07-11 00:53:59','2026-07-11 00:53:59'),(36,10,'Kumarpara','2026-07-11 00:53:59','2026-07-11 00:53:59'),(37,10,'Tilagarh','2026-07-11 00:53:59','2026-07-11 00:53:59'),(38,11,'Saheb Bazar','2026-07-11 00:53:59','2026-07-11 00:53:59'),(39,11,'Alupatti','2026-07-11 00:53:59','2026-07-11 00:53:59'),(40,11,'Shirodail','2026-07-11 00:53:59','2026-07-11 00:53:59'),(41,12,'Rajshahi University Area','2026-07-11 00:53:59','2026-07-11 00:53:59'),(42,12,'Kajla','2026-07-11 00:53:59','2026-07-11 00:53:59'),(43,13,'Sonadanga Bus Terminal Area','2026-07-11 00:53:59','2026-07-11 00:53:59'),(44,13,'Majid Sarani','2026-07-11 00:53:59','2026-07-11 00:53:59'),(45,14,'People\'s Gate','2026-07-11 00:54:00','2026-07-11 00:54:00'),(46,14,'Khalishpur New Market','2026-07-11 00:54:00','2026-07-11 00:54:00'),(47,15,'Hajirhat','2026-07-11 00:54:00','2026-07-11 00:54:00'),(48,15,'Haragachh','2026-07-11 00:54:00','2026-07-11 00:54:00'),(49,15,'Kotwali','2026-07-11 00:54:00','2026-07-11 00:54:00'),(50,15,'Mahiganj','2026-07-11 00:54:00','2026-07-11 00:54:00'),(51,15,'Parshuram','2026-07-11 00:54:00','2026-07-11 00:54:00'),(52,15,'Tajhat','2026-07-11 00:54:00','2026-07-11 00:54:00'),(53,15,'Babupara','2026-07-11 03:37:32','2026-07-11 03:37:32'),(54,15,'East Guptapara','2026-07-11 03:50:23','2026-07-11 03:50:23'),(55,15,'Kotkipara','2026-07-11 04:40:35','2026-07-11 04:40:35'),(56,23,'Nilphamari Sadar','2026-07-11 05:46:24','2026-07-11 05:46:24'),(57,23,'Saidpur','2026-07-11 05:46:44','2026-07-11 05:46:44'),(58,23,'Domar','2026-07-11 05:47:04','2026-07-11 05:47:04'),(59,23,'Dimla','2026-07-11 05:47:19','2026-07-11 05:47:19'),(60,24,'Banglabandha','2026-07-11 06:01:50','2026-07-11 06:01:50'),(61,24,'Bhajanpur','2026-07-11 06:02:01','2026-07-11 06:02:01'),(62,24,'Buraburi','2026-07-11 06:02:15','2026-07-11 06:02:15'),(63,24,'Debnagar','2026-07-11 06:02:25','2026-07-11 06:02:25'),(64,24,'Shalbahan','2026-07-11 06:02:38','2026-07-11 06:02:38'),(65,24,'Tetulia','2026-07-11 06:02:49','2026-07-11 06:02:49'),(66,24,'Tirnaihat','2026-07-11 06:02:59','2026-07-11 06:02:59'),(67,16,'Lohani Kotoya Sordarpara','2026-07-13 02:47:40','2026-07-13 02:47:40'),(68,26,'Auliapur Union','2026-07-22 02:13:34','2026-07-22 02:13:34'),(69,26,'Askarpur Union','2026-07-22 02:13:44','2026-07-22 02:13:44'),(70,26,'Chehelgazi Union','2026-07-22 02:13:52','2026-07-22 02:13:52'),(71,26,'Fazilpur Union','2026-07-22 02:14:02','2026-07-22 02:14:02'),(72,26,'Kamalpur Union','2026-07-22 02:14:11','2026-07-22 02:14:11'),(73,26,'Shankarpur Union','2026-07-22 02:14:20','2026-07-22 02:14:20'),(74,26,'Shashra Union','2026-07-22 02:14:29','2026-07-22 02:14:29'),(75,26,'Sheikhpura Union','2026-07-22 02:14:39','2026-07-22 02:14:39'),(76,26,'Sundarban Union','2026-07-22 02:14:47','2026-07-22 02:14:47'),(77,26,'Uthrail Union','2026-07-22 02:14:55','2026-07-22 02:14:55'),(78,21,'Balarhat','2026-07-22 03:38:24','2026-07-22 03:38:24'),(79,21,'Balua Masimpur','2026-07-22 03:38:33','2026-07-22 03:38:33'),(80,21,'Bara Hazratpur','2026-07-22 03:38:44','2026-07-22 03:38:44'),(81,21,'Bhangni','2026-07-22 03:38:54','2026-07-22 03:38:54'),(82,21,'Chengmari','2026-07-22 03:39:04','2026-07-22 03:39:04'),(83,21,'Durgapur','2026-07-22 03:39:14','2026-07-22 03:39:14'),(84,21,'Emadpur','2026-07-22 03:39:25','2026-07-22 03:39:25'),(85,21,'Gopalpur','2026-07-22 03:39:34','2026-07-22 03:39:34'),(86,21,'Kafrikhal','2026-07-22 03:39:44','2026-07-22 03:39:44'),(87,21,'Khoragachh','2026-07-22 03:39:53','2026-07-22 03:39:53'),(88,21,'Latibpur','2026-07-22 03:40:02','2026-07-22 03:40:02'),(89,21,'Milanpur','2026-07-22 03:40:12','2026-07-22 03:40:12'),(90,21,'Mirzapur','2026-07-22 03:40:22','2026-07-22 03:40:22'),(91,21,'Moyenpur','2026-07-22 03:40:34','2026-07-22 03:40:34'),(92,21,'Pairaband','2026-07-22 03:40:45','2026-07-22 03:40:45'),(93,21,'Ranipukur','2026-07-22 03:40:54','2026-07-22 03:40:54'),(94,39,'Harivanga','2026-07-22 05:10:51','2026-07-22 05:10:51'),(95,40,'Paglapir  Bazar','2026-07-22 05:28:36','2026-07-22 05:28:36'),(96,40,'Gokulpur','2026-07-29 03:19:28','2026-07-29 03:19:28'),(97,40,'Haridevpur','2026-07-29 03:19:44','2026-07-29 03:19:44'),(98,18,'Ward 1','2026-08-04 04:49:16','2026-08-04 04:49:16'),(99,18,'Ward 2','2026-08-04 04:49:25','2026-08-04 04:49:25'),(100,18,'Ward 3','2026-08-04 04:49:30','2026-08-04 04:49:30'),(101,18,'Ward 4','2026-08-04 04:49:36','2026-08-04 04:49:36'),(102,18,'Ward 5','2026-08-04 04:49:41','2026-08-04 04:49:41'),(103,18,'Ward 6','2026-08-04 04:49:46','2026-08-04 04:49:46'),(104,18,'Ward 7','2026-08-04 04:49:53','2026-08-04 04:49:53'),(105,18,'Ward 8','2026-08-04 04:49:59','2026-08-04 04:49:59'),(106,18,'Ward 9','2026-08-04 04:50:05','2026-08-04 04:50:05'),(110,44,'tasfsafsafs','2026-08-22 04:30:28','2026-08-22 04:30:28'),(111,45,'fsf','2026-08-23 02:42:12','2026-08-23 02:42:12');
/*!40000 ALTER TABLE `areas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer_designations`
--

DROP TABLE IF EXISTS `customer_designations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_designations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `customer_designations_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer_designations`
--

LOCK TABLES `customer_designations` WRITE;
/*!40000 ALTER TABLE `customer_designations` DISABLE KEYS */;
INSERT INTO `customer_designations` VALUES (1,'Proprietor','2026-07-11 00:54:00','2026-07-11 00:54:00'),(2,'Purchase Manager','2026-07-11 00:54:00','2026-07-11 00:54:00'),(3,'Managing Director','2026-07-11 00:54:00','2026-07-11 00:54:00'),(4,'Store Keeper','2026-07-11 00:54:00','2026-07-11 00:54:00'),(5,'Executive Officer','2026-07-11 00:54:00','2026-07-11 00:54:00'),(6,'General Manager','2026-07-11 00:54:00','2026-07-11 00:54:00'),(7,'Owner','2026-07-11 00:54:00','2026-07-11 00:54:00'),(9,'test','2026-08-22 04:29:57','2026-08-22 04:29:57');
/*!40000 ALTER TABLE `customer_designations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `daily_reports`
--

DROP TABLE IF EXISTS `daily_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `daily_reports` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `customer_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone_number` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `area_id` bigint unsigned NOT NULL,
  `store_or_organization_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ward_no` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_designation_id` bigint unsigned NOT NULL,
  `project_category_id` bigint unsigned NOT NULL,
  `signal` enum('red','blue','green') COLLATE utf8mb4_unicode_ci NOT NULL,
  `report_date` date NOT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `daily_reports_user_id_foreign` (`user_id`),
  KEY `daily_reports_area_id_foreign` (`area_id`),
  KEY `daily_reports_customer_designation_id_foreign` (`customer_designation_id`),
  KEY `daily_reports_project_category_id_foreign` (`project_category_id`),
  CONSTRAINT `daily_reports_area_id_foreign` FOREIGN KEY (`area_id`) REFERENCES `areas` (`id`),
  CONSTRAINT `daily_reports_customer_designation_id_foreign` FOREIGN KEY (`customer_designation_id`) REFERENCES `customer_designations` (`id`),
  CONSTRAINT `daily_reports_project_category_id_foreign` FOREIGN KEY (`project_category_id`) REFERENCES `project_categories` (`id`),
  CONSTRAINT `daily_reports_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `daily_reports`
--

LOCK TABLES `daily_reports` WRITE;
/*!40000 ALTER TABLE `daily_reports` DISABLE KEYS */;
INSERT INTO `daily_reports` VALUES (1,3,'Md Abdur Rashid','01718432931',49,'Msers Sahadat traders','27','Station Road Alomnagar',7,1,'red','2026-07-11','Visiting','2026-07-11 03:24:13','2026-07-11 03:30:27'),(2,3,'Md Ikbal Hasan','01533431699',49,'Hamza- E -Bike','28','Alomnagar,Rangpur',7,1,'red','2026-07-11','visiting','2026-07-11 03:28:51','2026-07-11 03:33:32'),(3,3,'Noshin','01839933559',49,'Nowrin Thai Alumian Glass','27','Alomnagar,Rangpur',7,1,'blue','2026-07-11','v','2026-07-11 03:33:06','2026-07-11 03:33:06'),(4,3,'Md Rofik Hasan','01717017522',49,'নিউ নিরালা ড্র্যাগ হাউস','28','Alomnagar,Rangpur',7,1,'blue','2026-07-11','visiting','2026-07-11 03:40:28','2026-07-11 03:40:28'),(5,3,'Md Neiz Morshad','01949715528',49,'Mashallah Farma','28','Alomnagar,Rangpur',7,1,'red','2026-07-11','Visiting','2026-07-11 03:45:57','2026-07-11 03:45:57'),(6,3,'Md Abu Anwer Riyad','01718506035',54,'Gift Buy','24','East Guptapara',7,1,'blue','2026-07-11','Visiting','2026-07-11 03:53:03','2026-07-11 03:53:03'),(7,3,'Md Shagor','01766213886',49,'Mesars Shagor Traders','27','Alomnagar,Rangpur',2,1,'red','2026-07-11','Visiting','2026-07-11 04:11:11','2026-07-11 04:11:11'),(8,3,'Masud','01716362710',49,'Nitto Somahar','16','Dhap Jail Road,Rangpur',7,1,'green','2026-07-11','Old','2026-07-11 04:35:43','2026-07-11 04:35:43'),(9,3,'Humaion Kobir','017190271',49,'TAZKIRUL QURAN ACADEMY','28','RK Road',3,2,'green','2026-07-11','old','2026-07-11 04:41:29','2026-07-11 04:41:29'),(10,3,'Md Shahin','01712507803',49,'Shahin Stor','21','Paikary Bazar Company, Rangpur',7,1,'green','2025-08-18','Old','2026-07-11 04:45:14','2026-07-11 04:45:14'),(11,3,'Md Sujon Sir','01761302441',49,'Neuron Plus','27','Alomnagar,Rangpur',7,2,'green','2026-07-11','Old','2026-07-11 04:47:15','2026-07-11 04:47:15'),(12,3,'Hasan','01723169383',55,'J R Health Care','4','Dhap Jail Road Rangpur',2,1,'green','2026-07-11','Old','2026-07-11 04:54:14','2026-07-11 04:54:14'),(13,3,'Sajib','01933511522',55,'Khatun A Jannat','4','Fire Service More, Rangpur',1,2,'green','2026-07-11','Old','2026-07-11 04:58:53','2026-07-11 04:58:53'),(14,3,'Lumilus','01610733997',55,'Lumilus',NULL,'Shathmatha Road',2,1,'green','2026-07-11','Old','2026-07-11 05:03:06','2026-07-11 05:03:06'),(15,3,'Lab Point','01722254526',49,'Lab Point','14','Alomnagar,Rangpur',3,1,'green','2026-07-11','old','2026-07-11 05:18:32','2026-07-11 05:18:32'),(16,3,'Shorno Shilpi','01790977554',49,'Shorno Shilpi','14','Shorno Mor, Rangpur',7,1,'green','2026-07-11','old','2026-07-11 05:21:32','2026-07-11 05:21:32'),(17,3,'Md anjim','01755408003',49,'Helpfull Shop','14','Jahaj Company, Rangpur',7,1,'green','2026-07-11','old','2026-07-11 05:24:44','2026-07-11 05:24:44'),(18,3,'Nur  A Modina','01339312604',49,'Nur  A Modina','16','Alomnagar,Rangpur',2,2,'green','2026-07-11','Old','2026-07-11 05:26:31','2026-07-11 05:26:31'),(19,3,'Hasib Vi','01721765457',49,'Bulbul Mart','13','East medical Gat',7,1,'green','2026-07-11','old','2026-07-11 05:32:27','2026-07-11 05:32:27'),(20,3,'SF LifeStyle','01770865442',49,'SF LifeStyle','18','Govt. Teachers\' Training College, Rangpur',7,1,'green','2026-07-11','old','2026-07-11 05:36:28','2026-07-11 05:36:28'),(21,3,'Humaion Kobir/saddam','01854077193',55,'H&S Telecom And Transport Service',NULL,'Nilphamari EPZ',3,1,'green','2026-07-11','Old','2026-07-11 05:48:58','2026-07-11 05:48:58'),(22,3,'Md Parvez Reza Rimon(Tetulia)','017379464471',62,'Ms Nourin Traders','10','Tetulia',7,1,'green','2026-06-22','old','2026-07-11 06:05:59','2026-07-11 06:05:59'),(23,3,'Mohammad Abdus Salam','880 1796-600601',67,'Khubaib Bin Adi R. Orphanage','1','Lohani Kotikipara',1,2,'blue','2026-07-13','Meeting','2026-07-13 02:51:18','2026-07-13 02:51:18'),(24,3,'Sankar Kumar Das','01922124347',49,'Ashok Lilan','20','Modran',2,1,'red','2026-07-13','No Need Now','2026-07-13 02:55:19','2026-07-13 02:55:19'),(25,3,'Abdus Salam','01738024527',49,'Ideal College Rangpur','20','Porjoton Mor',3,2,'blue','2026-07-13',NULL,'2026-07-13 02:59:13','2026-07-13 02:59:13'),(26,3,'Md Atorar Rahaman','01703186139',49,'Darun Najat hijo Madrasha','17','Alomnagar,Rangpur',7,2,'blue','2026-07-13','Next Year 2027','2026-07-13 03:03:17','2026-07-13 03:03:17'),(27,3,'Md Shakhawat Saikot','01785318178',49,'Rangpur CCTV Camera Solar Ips Power','Cantonment','Karamipara',7,1,'blue','2026-07-13','needed but owner Call me','2026-07-13 03:09:45','2026-07-13 03:09:45'),(28,3,'shakil','01755220258',49,'shakil academy','Cantonment','Modern More Rangpur',7,2,'blue','2026-07-13',NULL,'2026-07-13 03:22:57','2026-07-13 03:22:57'),(29,3,'Ibrahim Rahaman Ivan','01749260975',52,'RunOut Sports','15','Parker more, Near Begum Rokeya University',7,1,'red','2026-07-14','Next Year 2027','2026-07-14 03:49:12','2026-07-14 03:49:12'),(30,3,'Shadhin Vai','+880 1731-872180',49,'Uttara Traders','27','Alomnagar,Rangpur',7,1,'green','2026-07-14','On Going','2026-07-14 03:53:07','2026-07-14 03:53:07'),(31,3,'Md Khalilur Rahaman Lebu','01886848012',49,'Haier','26','Pamp near Mor',2,1,'blue','2026-07-14','Have a Official Software','2026-07-14 04:00:29','2026-07-14 04:00:29'),(32,3,'Md Shohel Rana','01708111948',52,'Hotel Tawhid','15','Sufi Tower,4th Floor, Jahaj Company, Rangpur',3,4,'red','2026-07-14','Have Software','2026-07-14 04:06:24','2026-07-14 04:06:24'),(33,3,'Md Altaf Hossain','01721518212',52,'Big Rangpur Keramotika Madrasahবড় রংপুর কেরামতিকা মাদ্রাসা','29','Mahigonj Mohanogor',6,2,'blue','2026-07-14','Low Cost Need','2026-07-14 04:21:38','2026-07-14 04:21:38'),(34,3,'Khokon Sorker','01842674990',52,'Prabhati Mukta Scout Institute','28','Azizullah Mohanagar College',1,2,'blue','2026-07-14','Need told Principal','2026-07-14 04:36:06','2026-07-14 04:36:06'),(35,3,'Raju Sir','01718738201',52,'Alhaj Abdul Rahaman Tafajul Kuran ModelKoumi Madrasha','29','Mahigonj Mohanogor',3,2,'blue','2026-07-14','Need for told Principal','2026-07-14 04:46:16','2026-07-14 04:46:16'),(36,3,'Faruk','01716070422',49,'Gita Enterprice','13','Shanpara',2,1,'red','2026-07-15',NULL,'2026-07-15 03:21:07','2026-07-15 03:21:07'),(37,3,'Md shahidul Sarkar','01725343673',49,'Mesars Shatu Sanatarrei','Cantonment','Shanpara',1,1,'red','2026-07-15','no need in this year','2026-07-15 03:25:09','2026-07-15 03:25:09'),(38,3,'Alomgir sir','01792342766',49,'মাহাদুল উলামা লিত তালিম ওয়াত তারবিয়াহ','16','dhap Haji Para',1,2,'blue','2026-07-15','Low Student Next Year 2027','2026-07-15 03:30:32','2026-07-15 03:30:32'),(39,3,'Md Soficul Islam Sadik','01722304986',49,'Glory Three Language Hifz Academy','16','dhap Haji Para',3,2,'blue','2026-07-15','Low Student','2026-07-15 03:35:19','2026-07-15 03:35:19'),(40,3,'Naym Siddik','01722802806',49,'ILM VISION ACADEMY','Cantonment','dhap Haji Para',7,2,'blue','2026-07-15','She Need For App but She Told me Call','2026-07-15 03:40:16','2026-07-15 03:40:16'),(41,3,'Hotel Rangpur','01711255269',49,'Hotel Rangpur','Cantonment','Dhap More',7,4,'red','2026-07-15','no need in this time.','2026-07-15 03:42:45','2026-07-15 03:42:45'),(42,3,'Md Rajaul Alom','01712261933',49,'Mesars Raj Farma','Cantonment','Dhap Checkpost',1,1,'blue','2026-07-15',NULL,'2026-07-15 03:46:23','2026-07-15 03:46:23'),(43,3,'Md Foridul Jaman','01722721946',49,'The International Ideal School & College','Cantonment','dhap Haji Para',3,2,'blue','2026-07-15','Need for few days as soon as Possible','2026-07-15 03:51:08','2026-07-15 03:51:08'),(44,3,'Mis Hosnara Begum','01712967344',49,'Malana Karamot Ali College','Cantonment','Beside Prime Medicile College',3,2,'red','2026-07-16','Permission For Adc','2026-07-17 21:45:18','2026-07-17 21:45:18'),(45,3,'Johora Khatum Girls School','01749876160',49,'Johora Khatum Girls School','Cantonment','Badorgonj Road',2,2,'red','2026-07-16','Told Me Need And Call Me','2026-07-17 21:51:21','2026-07-17 21:51:21'),(46,3,'Darul Ikhlas Cadet Madrasha','01737275141',49,'Darul Ikhlas Cadet Madrasha','13','East Pirjabad',3,2,'blue','2026-07-18',NULL,'2026-07-17 22:28:20','2026-07-17 22:28:20'),(47,3,'Paragon','01329498006',49,'Paragon','Cantonment','Chartola More',3,2,'red','2026-07-18','Branch Manager Told Me Call','2026-07-18 03:20:11','2026-07-18 03:20:11'),(48,3,'Konika coaching center','01767237450',49,'Konika Coching Center','Cantonment','Chartola More',2,2,'blue','2026-07-18','Calling me','2026-07-18 03:23:36','2026-07-18 03:23:36'),(49,3,'Desh Net Brand','01730575963',49,'Desh Net Brand','27','Chartola More',2,3,'red','2026-07-18',NULL,'2026-07-18 03:26:16','2026-07-18 03:26:16'),(50,3,'Language Sarkar International Islame Madrash','01881898841',49,'Language Sarkar International Islame Madrash','28','Bikon More',1,2,'blue','2026-07-18',NULL,'2026-07-18 03:32:36','2026-07-18 03:32:36'),(51,3,'Chiel Haven International School','01725182666',49,'Chiel Haven International School','Cantonment','Asrotpur R K Road',1,2,'blue','2026-07-18',NULL,'2026-07-18 03:39:45','2026-07-18 03:39:45'),(52,3,'Darun Nur Madaniya Model Hifjo Madrasha','+880 1708-946498',49,'Darun Nur Madaniya Model Hifjo Madrasha','Cantonment','Asrotpur R K Road',1,2,'red','2026-07-18','Next Year 2027','2026-07-18 03:45:33','2026-07-18 03:45:33'),(53,3,'Hafaz Salah Uddin Tafajul Kuran Madrasha','01743949619',49,'HAF Md Rabul Islam','Cantonment','Co Bazar',1,2,'blue','2026-07-18',NULL,'2026-07-18 03:50:26','2026-07-18 03:50:26'),(54,3,'Delta Science College','01712081815',49,'Delta Science College','Cantonment','RK Road',2,2,'red','2026-07-19','Next year 2027','2026-07-19 03:12:57','2026-07-19 03:12:57'),(55,3,'Madrasha Tul Hufja','01703929912',49,'Madrasha Tul Hufja','15','RK Road',1,2,'red','2026-07-19',NULL,'2026-07-19 03:14:24','2026-07-19 03:14:24'),(56,3,'Babukha dakhil Madrasha','01741696044',49,'Babukha dakhil Madrasha','Cantonment','Babukha',2,2,'red','2026-07-19','Next Year 2027','2026-07-19 03:17:20','2026-07-19 03:17:20'),(57,3,'Soldier Training Academy','01738343290',49,'Soldier Training Academy','27','Alomnagar,Rangpur',1,2,'blue','2026-07-19','think As Soon As Possible.','2026-07-19 03:22:25','2026-07-19 03:22:25'),(58,3,'Shimu  Motors','01914956916',49,'Shimu  Motors','14','Ulipur Market',7,1,'green','2026-07-21','On going','2026-07-21 05:57:21','2026-07-21 05:57:21'),(59,3,'Md Juwel Rana','01717974576',49,'Mojid & Sons','Cantonment','xxxx',7,1,'green','2026-07-21','On Going','2026-07-21 06:03:05','2026-07-21 06:03:05'),(60,3,'Md Rafat Ali','01609022586',49,'Base Out Fit','Cantonment','Shathmatha Road',7,1,'green','2026-07-21','On Going','2026-07-21 06:08:49','2026-07-21 06:08:49'),(61,3,'Md Khybor Rahaman','01773749055',69,'Lopa Stile','1','Dinajpur',7,1,'green','2026-07-22','On Going','2026-07-22 02:18:12','2026-07-22 02:18:12'),(62,3,'Md Sumon','01915458055',49,'United pharma and surgicals','16','Dhap Medical',3,1,'green','2026-07-22','On going.','2026-07-22 02:22:09','2026-07-22 02:22:09'),(63,3,'Milon Bazar','01770017271',49,'Milon Bazar','23','jahaj Company, Rangpur',7,1,'green','2026-07-22',NULL,'2026-07-22 02:37:20','2026-07-22 02:37:20'),(64,3,'Md Borhan','01301186051',49,'RPMC-ROSE Pharmacy','16','Dhap Medical',7,1,'green','2026-07-22',NULL,'2026-07-22 02:45:19','2026-07-22 02:45:19'),(65,3,'Md Rubel','+880 1723-577467',52,'Wood World','15','VINNO JOGOT',7,1,'green','2026-07-22',NULL,'2026-07-22 02:51:54','2026-07-22 02:51:54'),(66,3,'Md Rifat Hossain','01750716887',49,'Moto Point','23','Fire Service More, Rangpur',7,1,'green','2026-07-22',NULL,'2026-07-22 03:02:48','2026-07-22 03:02:48'),(67,3,'Sadman Kabir','01303727100',49,'Library Management System','Cantonment','Vumi Office',2,1,'red','2026-07-22',NULL,'2026-07-22 03:29:53','2026-07-22 03:29:53'),(68,3,'IShrat Jahan','01797926131',49,'Nobanno','Cantonment','Dhap Medical',7,1,'red','2026-07-22',NULL,'2026-07-22 03:31:38','2026-07-22 03:31:38'),(69,3,'Kamrul Jaman','017377631827',90,'Mithapukur Girls School',NULL,'Mithapukur',3,3,'blue','2026-07-22',NULL,'2026-07-22 03:43:25','2026-07-22 03:43:25'),(70,3,'Dr Torjo','01717268610',49,'Academic System Student','13','Dhap Medical',7,2,'blue','2026-07-22',NULL,'2026-07-22 03:46:07','2026-07-22 03:46:07'),(71,3,'Dr Saiham','01925879963',49,'Academic System Student','Cantonment','Dhap Medical',3,2,'blue','2026-07-22',NULL,'2026-07-22 03:47:54','2026-07-22 03:47:54'),(72,3,'Mrs Hosnara Begum','01712967355',49,'MAWLANA KERAMAT ALI COLLEGE','Cantonment','Beside Prime Medicile College',7,2,'blue','2026-07-22',NULL,'2026-07-22 03:53:43','2026-07-22 03:53:43'),(73,3,'Md Mafizul Islam Shohag','01670811232',49,'Windom International Islamic School','Cantonment','RK Road',3,1,'blue','2026-07-22',NULL,'2026-07-22 04:18:09','2026-07-22 04:18:09'),(74,3,'Md Shahariar','01303664455',49,'EMLY','27','Alomnagar,Rangpur',3,1,'blue','2026-07-22',NULL,'2026-07-22 04:20:35','2026-07-22 04:20:35'),(75,3,'Md Shakil','01580868799',49,'Shakil Academy','14','DC Office',3,2,'blue','2026-07-22',NULL,'2026-07-22 04:22:57','2026-07-22 04:22:57'),(76,3,'Md Mokadosor','01737492671',49,'Bright Future Model School','Cantonment','Alomnagar,Rangpur',2,2,'red','2026-07-22','Already Have','2026-07-22 04:28:33','2026-07-22 04:28:33'),(77,3,'Northern Nursing College','01854035809',49,'Northern Nursing College','14','Medical Pakarmatha',1,2,'blue','2026-07-22',NULL,'2026-07-22 04:35:28','2026-07-22 04:35:28'),(78,3,'Mohammad Salim Engineer','01780605532',49,'introyer designer','Cantonment','Shapla Chottor',7,1,'red','2026-07-22',NULL,'2026-07-22 04:53:05','2026-07-22 04:53:05'),(79,3,'Md Sams','01612491048',49,'Panjabiwola','Cantonment','Jahaj Company, Rangpur.',7,1,'red','2026-07-22','Need In this time. Old company Used Software','2026-07-22 04:59:48','2026-07-22 04:59:48'),(80,3,'LALMONIRHAT RESIDENTIAL MODEL MADRASAH','01712363549',94,'LALMONIRHAT RESIDENTIAL MODEL MADRASAH','1','LALMONIRHAT',7,2,'blue','2026-07-22','May 21-05-2026 Flow up','2026-07-22 05:16:10','2026-07-22 05:16:10'),(81,3,'Master Foundation','01750478478',49,'Master Foundation School','Cantonment','caranipara',7,1,'red','2026-07-22',NULL,'2026-07-22 05:24:52','2026-07-22 05:24:52'),(82,3,'Md Shahajan','01728159991',95,'Paglapir Darusunna Ideal School & College',NULL,'Paglapir Mor',7,2,'blue','2026-07-22',NULL,'2026-07-22 05:29:51','2026-07-22 05:29:51'),(83,3,'Metropolitan School & College','01728159991',95,'Metropolitan School & College',NULL,'Paglapir road',2,2,'blue','2026-07-22','flow up - 22-02-2026','2026-07-22 05:34:37','2026-07-22 05:34:37'),(84,3,'Mis  Masuda Parvin','01721691494',49,'Mesars Masud Enterprice','17','Khorkhotia School bazar',7,1,'blue','2026-07-22',NULL,'2026-07-22 05:40:23','2026-07-22 05:40:23'),(85,3,'Md Mostafizur Rahaman','01318017499',49,'Munna English Corner','14','Radhaballob',7,2,'blue','2026-07-22',NULL,'2026-07-22 05:44:33','2026-07-22 05:44:33'),(86,3,'Kazi Md Mshur Rahaman','01700676777',49,'Metro Nursing College','Cantonment','East Medical',1,2,'blue','2026-07-22',NULL,'2026-07-22 05:47:31','2026-07-22 05:47:31'),(87,3,'Hotel Sadnam','01971551119',49,'Hotel Sadnam','Cantonment','Jahaj Company, Rangpur',7,4,'blue','2026-07-22',NULL,'2026-07-22 05:49:55','2026-07-22 05:49:55'),(88,3,'Hotel Shah Amanat','01979996426',49,'Hotel Shah Amanat','Cantonment','Jahaj Company, Rangpur',1,4,'blue','2026-07-22',NULL,'2026-07-22 05:52:47','2026-07-22 05:52:47'),(89,3,'Hotel KTS','01317168000',49,'Hotel KTS','13','KTS Tower (3rd floor) 16 G L Roy Road',7,4,'blue','2026-07-22',NULL,'2026-07-22 05:59:35','2026-07-22 05:59:35'),(90,3,'Md Mostafa Hossain','01787195266',49,'Zero To One','Cantonment','Fire Service More, Rangpur',6,1,'blue','2026-07-22',NULL,'2026-07-22 06:02:53','2026-07-22 06:02:53'),(91,3,'Hotel City View','01709348193',49,'Hotel City View','Cantonment','Jahaj Company, Rangpur',2,2,'blue','2026-07-22',NULL,'2026-07-22 06:06:12','2026-07-22 06:06:12'),(92,3,'Md Aktarujjaman','01717100467',49,'Rangpur Ideal Institute of Technology','Cantonment','Jahaj Company, Rangpur',2,2,'blue','2026-07-22',NULL,'2026-07-22 06:08:53','2026-07-22 06:08:53'),(93,3,'Hotel SkF','01745808031',49,'Hotel SkF','Cantonment','Jahaj Company, Rangpur',2,4,'blue','2026-07-22',NULL,'2026-07-22 06:13:52','2026-07-22 06:13:52'),(94,3,'Darus Sholihin Hifdzul Quran Madrasah','01611500392',49,'Darus Sholihin Hifdzul Quran Madrasah','14','Dangir Para',1,2,'blue','2026-07-25',NULL,'2026-07-25 02:25:39','2026-07-25 02:25:39'),(95,3,'Rangpur Ideal Pre Cadate School','01743469130',49,'Rangpur Ideal Pre Cadate School','14','Dangirpara',2,2,'blue','2026-07-25',NULL,'2026-07-25 02:27:45','2026-07-25 02:27:45'),(96,3,'Md Rubel Sir','01722931684',49,'Rubel Sir','14','Beside Bangladesh Bank',2,2,'blue','2026-07-25',NULL,'2026-07-25 02:33:31','2026-07-25 02:33:31'),(97,3,'Md Asrafujjaman','01740494748',49,'Measrs Janam Traders','14','East Medical',1,2,'red','2026-07-25',NULL,'2026-07-25 02:43:53','2026-07-25 02:44:05'),(98,3,'Furniture Mela','01881110181',49,'Furniture Mela','14','Station Road Grandhotel more',7,2,'red','2026-07-25','Next Year 2027','2026-07-25 02:47:42','2026-07-25 02:47:42'),(99,3,'Sharmin Nahar','01795925264',49,'Sharmin Nahar','28','Shapla Chattar',1,1,'red','2026-07-25','Already have','2026-07-25 02:50:22','2026-07-25 02:50:22'),(100,3,'Sagor\'s Child Learning Center','01797962414',49,'Sagor\'s Child Learning Center','14','Shamul Bag',2,2,'blue','2026-07-25','need but Call me','2026-07-25 02:55:08','2026-07-25 02:55:08'),(101,3,'Toha Shop','01763403940',49,'Toha Shop','15','East Medical',2,1,'red','2026-07-25',NULL,'2026-07-25 03:07:14','2026-07-25 03:07:14'),(102,3,'Nilkantha Nu Model School','01774242425',49,'Nilkantha Nu Model School','14','Satapirmore',7,2,'red','2026-07-25','Owner need but Headteacher Not Now.','2026-07-25 03:11:36','2026-07-25 03:11:47'),(103,3,'Shivaram Creative Model Public School','01717170755',49,'Shivaram Creative Model Public School','15','Nilchonto Satali Mahanagor',2,2,'red','2026-07-25','no need in this time. Try next year 2027','2026-07-25 03:17:48','2026-07-25 03:17:48'),(104,3,'The New Haven school','01735974450',49,'The New Haven school','Cantonment','Khotkhotia',7,2,'blue','2026-07-25',NULL,'2026-07-25 03:20:36','2026-07-25 03:20:36'),(105,3,'Gaf I eye  Hospital','01781667136',69,'Gaf I eye  Hospital','1','Dinajpur',2,5,'red','2026-07-25','Flowing Next year 2026','2026-07-25 05:19:21','2026-07-25 05:19:21'),(106,3,'Rangpur I Hospital','01784979166',49,'Rangpur I Hospital','17','RK Road Truck Tarminal',3,5,'red','2026-07-25','Flowing Next Month 2026','2026-07-25 05:22:51','2026-07-25 05:22:51'),(107,3,'Rokib Eye  Care','01714112525',49,'Rokib Eye  Care','17','East Medical',3,5,'red','2026-07-25','Next Year 2027','2026-07-25 05:26:41','2026-07-25 05:26:41'),(108,3,'Rangpur Digital Eye Hospital','01710869394',49,'Rangpur Digital Eye Hospital','14','Army Camp Beside',2,5,'red','2026-07-25','Next Year 2027','2026-07-25 05:34:44','2026-07-25 05:34:44'),(109,3,'Aminur School and College Rangpur','01738154608',49,'Aminur School and College Rangpur','21','Shathmatha Road',1,2,'red','2026-07-25','Need But Price high','2026-07-25 05:37:40','2026-07-25 05:37:40'),(110,3,'Md Jahid Hasan','01776830273',83,'Jahid Motor','2','Shotibari',7,1,'red','2026-07-25','Need Next Year 2027','2026-07-25 05:42:12','2026-07-25 05:42:12'),(111,3,'Md Lemon Ahamed','01741696259',49,'Dhaka Fast Food Dhap','23','Dhap Medical more',7,1,'red','2026-07-25','Next Year 2027','2026-07-25 05:46:07','2026-07-25 05:46:07'),(112,3,'Upoma Nursing College','+880 1718-783904',49,'Upoma Nursing College','Cantonment','Dhap Medical',2,2,'red','2026-07-25','Next Year 2027','2026-07-25 05:48:41','2026-07-25 05:48:41'),(113,3,'Md tusar Vi','01714256581',49,'Computer Getway','Cantonment','Alomnagar,Rangpur',7,1,'red','2026-07-25',NULL,'2026-07-25 05:51:38','2026-07-25 05:51:38'),(114,3,'Mst Israt Jahan','01797926161',49,'Nabanna','Cantonment','Dhap Medical Beside Mount Pacific',7,1,'green','2026-07-25','On Going','2026-07-25 05:59:55','2026-07-25 05:59:55'),(115,3,'Moulovy Bazar Arajiniyamt Alim Madrasha','01309127280',67,'Moulovy Bazar Arajiniyamt Alim Madrasha','1','Gangachara',1,2,'red','2026-07-26','teacher Told Comity then  call me','2026-07-26 03:06:21','2026-07-26 03:06:21'),(116,3,'Tanzimul hifz Hafiz Madrasha','01734699934',49,'Tanzimul hifz Hafiz Madrasha','Cantonment','Niamot Pannadegi',3,2,'red','2026-07-26','Next Year 2027-- Building Making --- then call me.','2026-07-26 03:13:30','2026-07-26 03:13:30'),(117,3,'Md Soriful Alom Forkan','01795341398',49,'Markazul Ummul international quran & kadat Madrasha','Cantonment','Burirhat Road',7,2,'red','2026-07-26','Need But Not Now -- Then Call Me.','2026-07-26 03:21:38','2026-07-26 03:21:38'),(118,3,'British Bangladesh Curriculum International School','01746071552',49,'British Bangladesh Curriculum International School','13','Gangachara Road',3,2,'red','2026-07-26','Need But Not Start - trying -- Next Year 2027','2026-07-26 03:32:38','2026-07-26 03:32:38'),(119,3,'A K Pet Keyer & Shop','01773046480',49,'A K Pet Keyer & Shop','Cantonment','Desir Mor',2,1,'red','2026-07-26','Need But Change Shop Then Call me -- Next Month','2026-07-26 03:38:23','2026-07-26 03:38:23'),(120,3,'Anandalok Bidyapith high school','01727815173',49,'Anandalok Bidyapith high school','Cantonment','Alomnagar,Rangpur',7,2,'blue','2026-07-26','Need Software Comity told Then Call me','2026-07-26 03:44:56','2026-07-26 03:44:56'),(121,3,'Md Abdul Kalam Ajad','01737366317',49,'Life Care International School','Cantonment','Gangachara Road',2,2,'blue','2026-07-26','Told me Call','2026-07-26 03:50:34','2026-07-26 03:50:34'),(122,3,'Md Abad Ali','01750646031',49,'East Barobari khairul Rahima Dakhil Madrasha','14','Barobari',3,2,'blue','2026-07-27','need But Student Low','2026-07-27 03:48:22','2026-07-27 03:48:22'),(123,3,'Foyjul Sarkar','01717-017505',47,'Bara Bari Boyez Uddin High School','1','Bara bari Bazar',3,2,'red','2026-07-27','Next Year Try 2027','2026-07-27 04:30:44','2026-07-27 04:30:44'),(124,3,'Md Mizanur Rahaman','01716756968',49,'Shampur High School,Badorgonj','13','Shampur Bazar',7,2,'red','2026-07-27','No Need .Already used','2026-07-27 04:34:26','2026-07-27 04:34:26'),(125,3,'Shyampur Degree College','01309127490',49,'Shyampur Degree College','Cantonment','Shyampur',2,2,'blue','2026-07-27',NULL,'2026-07-27 04:37:04','2026-07-27 04:37:04'),(126,3,'Dr Momena Faruk','01716137204',49,'Sun Lab Diagnostic & konfactanari Center','Cantonment','Salbon Mistripara',7,2,'red','2026-07-28','told call me','2026-07-28 04:01:27','2026-07-28 04:01:27'),(127,3,'Tranza Clouth Stor','01740849887',49,'Tranza Clouth Stor','Cantonment','Jahaj Company, Rangpur',7,1,'red','2026-07-28','Need Call Boss the He told me.','2026-07-28 04:07:03','2026-07-28 04:07:03'),(128,3,'Md Badol Mia','01721254318',48,'Ma Mim Electronic','7','cigarette Company haragus',1,1,'red','2026-07-28','Need But Call  me','2026-07-28 04:22:57','2026-07-28 04:22:57'),(129,3,'Sheikh Muaz Bin Jabal Madrasa','01710289097',49,'Sheikh Muaz Bin Jabal Madrasa','16','Haragas',7,2,'red','2026-07-28','Next Year 2027','2026-07-28 04:27:20','2026-07-28 04:27:20'),(130,3,'Md Maklukat Islam Medel','01738789462',48,'M M I Frize Galari','7','Banupara Small Pul Bazar',3,1,'red','2026-07-28','need but call me.','2026-07-28 04:30:30','2026-07-28 04:30:30'),(131,3,'Sofura Cadet Balika Madrasha','01718838161',48,'Sofura Cadet Balika Madrasha','7','Shalbon Mistry Para',3,2,'red','2026-07-28',NULL,'2026-07-28 04:34:17','2026-07-28 04:34:17'),(132,3,'Matrichaya Adarsh ​​Shishu Niketan','01919399364',48,'Matrichaya Adarsh ​​Shishu Niketan','7','bahar kasna',2,2,'red','2026-07-28','Call me','2026-07-28 04:37:12','2026-07-28 04:37:12'),(133,3,'rngdhunu dgunu Balika Madrasha','01314466176',48,'rngdhunu dgunu Balika Madrasha','8','Charman Mor',2,2,'red','2026-07-28','low Student','2026-07-28 04:41:45','2026-07-28 04:41:45'),(134,3,'Holy Child pre Cadet School','+880 1716-226810',48,'Holy Child pre Cadet School','9','Dorodi Haragas',3,2,'blue','2026-07-28','Call me','2026-07-28 04:55:14','2026-07-28 04:55:14'),(135,3,'Md Abdul Baten','01718057336',48,'Alhaz Abdur Rahman Dakhil Madrasha','8','Haragas Bazar',3,2,'blue','2026-07-28','Need Next Year 2027','2026-07-28 04:58:41','2026-07-28 04:58:41'),(136,3,'Mahanudul islma raju','01719464036',48,'nbijnecha Dimukhi High School','7','Haragas Bazar',3,2,'blue','2026-07-28','Need Call me','2026-07-28 05:02:38','2026-07-28 05:02:38'),(137,3,'Masers Shapno Farmicy','01790511775',48,'Masers Shapno Farmicy','9','Haragas Bazar',2,1,'blue','2026-07-28','need Call let','2026-07-28 05:04:23','2026-07-28 05:04:23'),(138,3,'Dr Md Tasikul Islam','01716945331',49,'Rangpur Fuchiotharapi & Health Science College','16','Callaban dhap',7,2,'blue','2026-07-29','Need Next Year 2027','2026-07-29 03:08:24','2026-07-29 03:08:24'),(139,3,'Metropolitan School & College','01878646498',49,'Metropolitan School & College','15','Paglapir road',2,2,'blue','2026-07-29','Need Call me','2026-07-29 03:15:03','2026-07-29 03:15:03'),(140,3,'An Nur City Model School','01718933288',96,'An Nur City Model School','1','Uttora Hajir Hat',1,2,'blue','2026-07-29','low Student But Need','2026-07-29 03:20:57','2026-07-29 03:20:57'),(141,3,'Addin Acadany','01740841868',95,'Addin Acadany','1','Paglapir road',2,2,'blue','2026-07-29','Need  Next Year 2027','2026-07-29 03:22:53','2026-07-29 03:22:53'),(142,3,'North Bangol Jenaral  Hospital','01972439838',55,'North Bangol Jenaral  Hospital','10','Dhap Medical',1,6,'blue','2026-07-29','Need Sir Not Reasons.','2026-07-29 03:25:30','2026-07-29 03:25:30'),(143,3,'Md Mamun Ar Rashid','01714626816',95,'Kazi Tradrs','16','Paglapir road',1,1,'blue','2026-07-29','Need but Call me','2026-07-29 03:27:46','2026-07-29 03:27:46'),(144,3,'Alhaz Kaji Md Mominur Islam','01712838429',95,'Momena Traders','4','Paglapir road',7,1,'blue','2026-07-29','Need call me','2026-07-29 03:29:55','2026-07-29 03:29:55'),(145,3,'Md abdul Rahaman','01714942913',95,'Md Uttora Traders','14','Paglapir road',2,1,'blue','2026-07-29','Have','2026-07-29 03:31:45','2026-07-29 03:31:45'),(146,3,'Md Abdul Rahim','01712663344',97,'Paglapir Concrite Prodraction','1','Paglapir road',2,2,'blue','2026-07-29',NULL,'2026-07-29 03:35:06','2026-07-29 03:35:06'),(147,3,'Shane Farmer','01750177809',49,'Shane Farmer','13','Jahaj Company, Rangpur',1,1,'red','2026-07-29',NULL,'2026-07-29 05:48:12','2026-07-29 05:48:12'),(148,3,'Md Nazmul Islam','01737348797',49,'Mesars Bismilla Enterprice','19','Jahaj Company, Rangpur',1,1,'red','2026-07-29','Need not Now','2026-07-29 05:50:13','2026-07-29 05:50:13'),(149,3,'Arabi Sargi Home','01710919644',49,'Arabi Sargi Home','Cantonment','Jahaj Company, Rangpur',1,1,'red','2026-07-29',NULL,'2026-07-29 05:51:34','2026-07-29 05:51:34'),(150,3,'Rangpur Jatio BissoBiddaloy Academy','01518716923',49,'Rangpur Jatio BissoBiddaloy Academy','26','Lalbag',2,2,'red','2026-08-01','Need But told me thinking','2026-08-01 02:57:34','2026-08-01 02:57:34'),(151,3,'Md Sazzad Hossain','01744790472',49,'Professor Nursing Admission Care Rang','Cantonment','Lalbag',3,2,'blue','2026-08-01','Need Thinking ..','2026-08-01 03:03:09','2026-08-01 03:03:09'),(152,3,'Md Sayem Ul Amin','01713708761',49,'Arifin Motors','27','Chartola More',1,1,'blue','2026-08-01','Need Late maybe next year 2027','2026-08-01 03:06:44','2026-08-01 03:06:44'),(153,3,'Md Asraful Islam','01740494748',49,'Mesars Jaman Traders','Cantonment','Islam Bag masque near 100 gps',6,1,'blue','2026-08-01','need Bu late','2026-08-01 04:33:55','2026-08-01 04:33:55'),(154,3,'Nur Mohammad Rony','01764800627',49,'Rahana Traders',NULL,'Rampura Bottola More',7,1,'red','2026-08-01','need next year 2027','2026-08-01 04:36:49','2026-08-01 04:36:49'),(155,3,'Md Fardous Alom Shamol','01737476602',49,'Momota Enterprise',NULL,'Medical East Gate',7,1,'red','2026-08-01','can not used Software','2026-08-01 04:40:38','2026-08-01 04:40:38'),(156,3,'Md Monjar Ujja Jaman','01718736613',53,'New Life Hospital','1','MP Checkpost, Rangpur Cantonment.',3,1,'red','2026-08-01',NULL,'2026-08-01 04:44:24','2026-08-01 04:44:24'),(157,3,'Md Shahinur Alom','01774473500',49,'Mesars Shahinur Alom','Cantonment','Mulatol Pakar Matha',1,1,'blue','2026-08-01',NULL,'2026-08-01 04:48:42','2026-08-01 04:48:42'),(158,3,'Md Mamun','01759180589',49,'Robiul Islam Shohag','Cantonment','Dhap Lalkuthi More',7,2,'blue','2026-08-01','need but late','2026-08-01 04:52:53','2026-08-01 04:52:53'),(159,3,'Moslamin Anik','01761268985',49,'Peace Islamic School Rangpur','Cantonment','Indra Road Haragas',3,1,'red','2026-08-01','Already Used','2026-08-01 04:57:03','2026-08-01 04:57:03'),(160,3,'Meta Mobile','01921832773',49,'Meta Mobile','Cantonment','Fire Service More, Rangpur',7,1,'red','2026-08-01',NULL,'2026-08-01 04:59:05','2026-08-01 04:59:05'),(161,3,'N P K International','01315261249',49,'N P K International','Cantonment','Shop no32 Block b',3,1,'red','2026-08-01',NULL,'2026-08-01 05:08:17','2026-08-01 05:08:17'),(162,3,'Md Waliul Alom','01755649263',49,'Dbl Ceramics','Cantonment','rangpur Satmatha',7,1,'red','2026-08-01','No Need == Company Software Used','2026-08-01 05:11:46','2026-08-01 05:11:46'),(163,3,'Classice Diogonastic Senter','01741662295',49,'Dr Most Najmul Nahar','Cantonment','lalkuthi more',7,1,'blue','2026-08-01',NULL,'2026-08-01 05:16:17','2026-08-01 05:16:17'),(164,3,'Md Zahedul Hoque','01718563687',49,'Apu Munshi Memorial Trust','Cantonment','Mahigonj Mohanogor',7,1,'red','2026-08-01',NULL,'2026-08-01 05:20:15','2026-08-01 05:20:15'),(165,3,'Md Arshad Islam','01754270133',49,'New Earshad Farmicy & Sarjari','Cantonment','Dhap Medical',7,2,'red','2026-08-01',NULL,'2026-08-01 05:24:02','2026-08-01 05:24:02'),(166,3,'At Tahsin Noor Academy','01759635715',49,'At Tahsin Noor Academy','Cantonment','Mulatol Pakar Matha',1,2,'red','2026-08-02','Low Students','2026-08-02 03:02:36','2026-08-02 03:02:36'),(167,3,'Al Aqsa Nurani Academy','01798217718',49,'Al Aqsa Nurani Academy','Cantonment','Satapirmazar',7,2,'blue','2026-08-02','Low Students','2026-08-02 03:10:51','2026-08-02 03:10:51'),(168,3,'Quran Sunnah Shakha Allow Mohila Madrasha','01715204676',49,'Quran Sunnah Shakha Allow Mohila Madrasha','Cantonment','Kazi Nozrul Islam Jolkor',1,2,'blue','2026-08-02','Low Students only 15','2026-08-02 03:13:29','2026-08-02 03:13:29'),(169,3,'Aftar School Madrasha','0179789176',49,'Aftar School Madrasha','13','jolkor',1,1,'red','2026-08-02','Next Year 2027','2026-08-02 03:15:58','2026-08-02 03:15:58'),(170,3,'Md Nasrul Islam','01886188212',49,'Northern Sanitary','Cantonment','Traffic Office',7,1,'blue','2026-08-02','Need','2026-08-02 05:51:03','2026-08-02 05:51:03'),(171,3,'Md Shahajan Ali','01333442170',49,'Vai Vai Enterprice','Cantonment','Alomnagar,Rangpur',7,1,'blue','2026-08-02','Need','2026-08-02 05:53:22','2026-08-02 05:53:22'),(172,3,'Md Rokonujjaman','01305997000',49,'M/s Rony Sanitary','Cantonment','Shanpara',1,1,'red','2026-08-02',NULL,'2026-08-02 05:57:03','2026-08-02 05:57:03'),(173,3,'Md Labolu Mia','01728656965',49,'Dhaka Trading','Cantonment','Jahaj Company, Rangpur',7,1,'blue','2026-08-02',NULL,'2026-08-02 06:00:08','2026-08-02 06:00:08'),(174,3,'S P Sanitry Ware','01736962307',49,'S P Sanitry Ware','Cantonment','Shanpara',2,1,'blue','2026-08-02',NULL,'2026-08-02 06:02:23','2026-08-02 06:02:23'),(175,3,'Md Khalak Rahoman','01701281792',49,'M/s Hodita Enterprice','Cantonment','Jahaj Company, Rangpur',1,1,'blue','2026-08-02',NULL,'2026-08-02 06:04:11','2026-08-02 06:04:11'),(176,3,'Md Ehosan Jihan','01852984639',49,'Premium Door & Sanitry','Cantonment','Jahaj Company, Rangpur',7,1,'blue','2026-08-02',NULL,'2026-08-02 06:06:44','2026-08-02 06:06:44'),(177,3,'Md Habur Rahaman','01711152812',49,'Rakomari Bath Fashion','13','Shanpara',1,1,'blue','2026-08-02',NULL,'2026-08-02 06:08:28','2026-08-02 06:08:28'),(178,3,'Sanjon Ray','01745237851',49,'Classic thai alumeniem & Glass house','Cantonment','Shanpara',7,1,'blue','2026-08-02',NULL,'2026-08-02 06:10:23','2026-08-02 06:10:23'),(179,3,'Md Shahinur Rahaman','01714333473',49,'FDP ISDCM','Cantonment','Alam Nagar',7,2,'blue','2026-08-03','Need But Late','2026-08-03 03:45:55','2026-08-03 03:45:55'),(180,3,'Shojib Chondro Roy','01861427550',49,'Samoly Ideal Enginaring College','Cantonment','Alomnagar,Rangpur',2,2,'blue','2026-08-03','Need but not Now next year maybe 2027','2026-08-03 03:49:59','2026-08-03 03:49:59'),(181,3,'Headsir','01719245842',49,'Tajhat High School','28','Tajhat Road',7,2,'blue','2026-08-03','Have A Software','2026-08-03 03:57:11','2026-08-03 03:57:11'),(182,3,'Hafaj Salam Uddin  Tafijur Kuran Madrasha','01743949619',49,'Hafaj Salam Uddin  Tafijur Kuran Madrasha','Cantonment','Dorshona',2,3,'blue','2026-08-03',NULL,'2026-08-03 04:00:15','2026-08-03 04:00:15'),(183,3,'Md Safiul Islam','01719104774',49,'Walton Showroom','Cantonment','Modern More Rangpur',7,2,'blue','2026-08-03',NULL,'2026-08-03 04:02:35','2026-08-03 04:02:35'),(184,3,'Md Helal Uddin Feroji','01714992353',49,'Bakultala Jannatbaki hifju kuran','13','East Gonaspur',7,2,'red','2026-08-04','Need But Next Year','2026-08-04 04:53:17','2026-08-04 04:53:17'),(185,3,'Md Altaf Hossain','01312879277',49,'Marid Kayer School Rangpur','Cantonment','R K Road',2,2,'blue','2026-08-04','need Told me','2026-08-04 04:57:23','2026-08-04 04:57:23'),(186,3,'Marin Keyer School & Rangpur','01613778445',49,'Marin Keyer School & Rangpur','Cantonment','R K Road',1,2,'blue','2026-08-04','Need','2026-08-04 05:27:01','2026-08-04 05:27:01'),(187,3,'RadhaKrishnapur High School','01312879277',49,'RadhaKrishnapur High School','Cantonment','Bodorgonj Road',1,2,'blue','2026-08-04','call me','2026-08-04 05:29:45','2026-08-04 05:29:45'),(188,3,'chok Isrotpur diggri college','01713649757',49,'chok Isrotpur diggri college','13','Bodorgonj Road',1,2,'blue','2026-08-04','need // no response','2026-08-04 05:34:32','2026-08-04 05:34:32'),(189,3,'Modhupur Alamin High School','0173901544',99,'Modhupur Alamin High School','2','Bodorgonj Road',7,2,'blue','2026-08-04','need','2026-08-04 05:38:53','2026-08-04 05:38:53'),(190,3,'Changmari High School','01725787779',99,'Changmari High School',NULL,'Bodorgonj Road',1,2,'blue','2026-08-04','Need','2026-08-04 05:41:06','2026-08-04 05:41:06'),(191,3,'Changmari High School','01309127390',49,'Mominpur School And College','Cantonment','Bodorgonj Road',1,2,'red','2026-08-04',NULL,'2026-08-04 05:46:19','2026-08-04 05:46:27'),(192,3,'Md Rahim Mia','01704209988',49,'Ev Point','Cantonment','Chartola More College Road',1,1,'blue','2026-08-08','Need Told me','2026-08-08 04:34:16','2026-08-08 04:34:16'),(193,3,'N Wow E- Bike','01717271002',49,'N Wow E- Bike','Cantonment','Alomnagar,Rangpur',7,1,'blue','2026-08-08','Need  Software','2026-08-08 04:40:30','2026-08-08 04:40:30'),(194,3,'Janki Dhap Hat High school','01738755991',49,'Janki Dhap Hat High school','Cantonment','Alomnagar,Rangpur',7,2,'blue','2026-08-09','Need Call me','2026-08-09 02:12:00','2026-08-09 02:12:00'),(195,3,'AlMI School & College,Rangpur','01732181002',49,'AlMI School & College,Rangpur','15','Nilkontho',7,2,'red','2026-08-18','Next Year 2027','2026-08-18 14:17:23','2026-08-18 14:17:23'),(196,3,'Rofikul Islam Siam','01797898902',49,'S R Sanitary','13','Jahaj Company, Rangpur',1,2,'red','2026-08-19','price quotation Submit.','2026-08-19 09:50:41','2026-08-22 04:16:37'),(197,3,'Md Sarwar Jahan','01886-544369',49,'SNEHA NURSING COLLEGE RANGPUR','Cantonment','R.K. Road (Opposite of Parjatan Motel)',7,1,'blue','2026-08-19','e-commerce  need','2026-08-19 12:06:15','2026-08-19 12:06:15'),(198,3,'md Khairul Alom','01717321718',49,'City Public School','Cantonment','lalkuthi more',3,2,'red','2026-08-19',NULL,'2026-08-19 15:43:22','2026-08-22 05:57:07'),(199,3,'salam mia','01745963854',28,'salam stor','15','rangpur',4,1,'blue','2026-08-23',NULL,'2026-08-23 04:36:05','2026-08-23 04:36:05');
/*!40000 ALTER TABLE `daily_reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `districts`
--

DROP TABLE IF EXISTS `districts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `districts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `districts_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `districts`
--

LOCK TABLES `districts` WRITE;
/*!40000 ALTER TABLE `districts` DISABLE KEYS */;
INSERT INTO `districts` VALUES (1,'Dhaka','2026-07-11 00:53:59','2026-07-11 00:53:59'),(2,'Chittagong','2026-07-11 00:53:59','2026-07-11 00:53:59'),(3,'Sylhet','2026-07-11 00:53:59','2026-07-11 00:53:59'),(4,'Rajshahi','2026-07-11 00:53:59','2026-07-11 00:53:59'),(5,'Khulna','2026-07-11 00:53:59','2026-07-11 00:53:59'),(6,'Rangpur','2026-07-11 00:54:00','2026-07-11 00:54:00'),(7,'Dinajpur','2026-07-21 06:12:49','2026-07-21 06:12:49'),(11,'test','2026-08-22 04:30:11','2026-08-22 04:30:11'),(12,'aa','2026-08-23 02:38:13','2026-08-23 02:38:13'),(13,'sfs','2026-08-23 02:42:04','2026-08-23 02:42:04');
/*!40000 ALTER TABLE `districts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `follow_ups`
--

DROP TABLE IF EXISTS `follow_ups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `follow_ups` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `daily_report_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `follow_up_date` date NOT NULL,
  `next_follow_up_date` date DEFAULT NULL,
  `remarks` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `signal` enum('red','blue','green') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `follow_ups_daily_report_id_foreign` (`daily_report_id`),
  KEY `follow_ups_user_id_foreign` (`user_id`),
  CONSTRAINT `follow_ups_daily_report_id_foreign` FOREIGN KEY (`daily_report_id`) REFERENCES `daily_reports` (`id`) ON DELETE CASCADE,
  CONSTRAINT `follow_ups_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `follow_ups`
--

LOCK TABLES `follow_ups` WRITE;
/*!40000 ALTER TABLE `follow_ups` DISABLE KEYS */;
INSERT INTO `follow_ups` VALUES (14,198,3,'2026-08-22',NULL,'test','red','2026-08-22 05:53:47','2026-08-22 05:57:07'),(15,198,3,'2026-08-23',NULL,'testing two','red','2026-08-22 21:59:21','2026-08-22 21:59:21');
/*!40000 ALTER TABLE `follow_ups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'2026_07_11_000001_create_roles_permissions_tables',1),(3,'2026_07_11_000002_create_locations_tables',1),(4,'2026_07_11_000002_create_project_categories_table',1),(5,'2026_07_11_000003_create_customer_designations_table',1),(6,'2026_07_11_000003_create_daily_reports_table',1),(7,'2026_07_11_000003_create_project_categories_table',1),(8,'2026_07_11_000004_create_daily_reports_table',1),(9,'2026_07_11_000004_create_locations_tables',1),(10,'2026_07_11_000005_create_report_status_histories_table',1),(11,'2026_08_22_000001_create_follow_ups_table',2),(12,'2026_08_23_044543_create_monthly_payments_table',3);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `monthly_payments`
--

DROP TABLE IF EXISTS `monthly_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `monthly_payments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `daily_report_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `month_year` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_date` date NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `payment_status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'paid',
  `payment_method` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'cash',
  `reference_no` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `monthly_payments_daily_report_id_foreign` (`daily_report_id`),
  KEY `monthly_payments_user_id_foreign` (`user_id`),
  CONSTRAINT `monthly_payments_daily_report_id_foreign` FOREIGN KEY (`daily_report_id`) REFERENCES `daily_reports` (`id`) ON DELETE CASCADE,
  CONSTRAINT `monthly_payments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `monthly_payments`
--

LOCK TABLES `monthly_payments` WRITE;
/*!40000 ALTER TABLE `monthly_payments` DISABLE KEYS */;
INSERT INTO `monthly_payments` VALUES (1,114,3,'2026-08','2026-08-23',1500.00,'paid','cash',NULL,NULL,'2026-08-22 22:50:49','2026-08-23 01:27:22'),(2,65,3,'2026-08','2026-08-23',2000.00,'paid','cash',NULL,NULL,'2026-08-22 22:53:23','2026-08-22 22:53:23');
/*!40000 ALTER TABLE `monthly_payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permission_role`
--

DROP TABLE IF EXISTS `permission_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permission_role` (
  `permission_id` bigint unsigned NOT NULL,
  `role_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `permission_role_role_id_foreign` (`role_id`),
  CONSTRAINT `permission_role_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `permission_role_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permission_role`
--

LOCK TABLES `permission_role` WRITE;
/*!40000 ALTER TABLE `permission_role` DISABLE KEYS */;
INSERT INTO `permission_role` VALUES (1,1),(2,1),(3,1),(4,1),(5,1),(2,2),(3,2),(4,2),(5,2),(3,3),(5,3);
/*!40000 ALTER TABLE `permission_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_name_unique` (`name`),
  UNIQUE KEY `permissions_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` VALUES (1,'Manage Users','manage_users','2026-07-11 00:53:58','2026-07-11 00:53:58'),(2,'Manage Project Categories','manage_categories','2026-07-11 00:53:58','2026-07-11 00:53:58'),(3,'Submit Daily Report','submit_report','2026-07-11 00:53:58','2026-07-11 00:53:58'),(4,'View All Daily Reports','view_all_reports','2026-07-11 00:53:58','2026-07-11 00:53:58'),(5,'View Own Daily Reports','view_own_reports','2026-07-11 00:53:58','2026-07-11 00:53:58');
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `project_categories`
--

DROP TABLE IF EXISTS `project_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `project_categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `project_categories_name_unique` (`name`),
  UNIQUE KEY `project_categories_slug_unique` (`slug`),
  KEY `project_categories_created_by_foreign` (`created_by`),
  CONSTRAINT `project_categories_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `project_categories`
--

LOCK TABLES `project_categories` WRITE;
/*!40000 ALTER TABLE `project_categories` DISABLE KEYS */;
INSERT INTO `project_categories` VALUES (1,'Inventory','inventory',1,'2026-07-11 00:53:59','2026-07-11 00:53:59'),(2,'Academic Management','academic-management',1,'2026-07-11 00:53:59','2026-07-11 00:53:59'),(3,'Attendance System','attendance-system',1,'2026-07-11 00:53:59','2026-07-11 00:53:59'),(4,'Hotel Management','hotel-management',1,'2026-07-11 00:53:59','2026-07-11 00:53:59'),(5,'Medical','medical',1,'2026-07-11 00:53:59','2026-07-11 00:53:59'),(6,'Hostel Management','hostel-management',1,'2026-07-11 00:53:59','2026-07-11 00:53:59'),(7,'Teacher','teacher',3,'2026-07-13 02:42:12','2026-07-13 02:42:12'),(8,'Principal','principal',3,'2026-07-13 02:42:33','2026-07-13 02:42:33'),(9,'Headmaster','headmaster',3,'2026-07-13 02:42:57','2026-07-13 02:42:57'),(11,'sfastwr','sfastwr',3,'2026-08-22 04:30:37','2026-08-22 04:30:37');
/*!40000 ALTER TABLE `project_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `report_status_histories`
--

DROP TABLE IF EXISTS `report_status_histories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `report_status_histories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `daily_report_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `from_signal` enum('red','blue','green') COLLATE utf8mb4_unicode_ci NOT NULL,
  `to_signal` enum('red','blue','green') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `report_status_histories_daily_report_id_foreign` (`daily_report_id`),
  KEY `report_status_histories_user_id_foreign` (`user_id`),
  CONSTRAINT `report_status_histories_daily_report_id_foreign` FOREIGN KEY (`daily_report_id`) REFERENCES `daily_reports` (`id`) ON DELETE CASCADE,
  CONSTRAINT `report_status_histories_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `report_status_histories`
--

LOCK TABLES `report_status_histories` WRITE;
/*!40000 ALTER TABLE `report_status_histories` DISABLE KEYS */;
INSERT INTO `report_status_histories` VALUES (1,2,3,'green','blue','2026-07-11 03:30:10','2026-07-11 03:30:10'),(2,1,3,'green','red','2026-07-11 03:30:27','2026-07-11 03:30:27'),(3,2,3,'blue','red','2026-07-11 03:33:32','2026-07-11 03:33:32'),(4,97,3,'blue','red','2026-07-25 02:44:05','2026-07-25 02:44:05'),(5,102,3,'blue','red','2026-07-25 03:11:47','2026-07-25 03:11:47'),(6,191,3,'blue','red','2026-08-04 05:46:27','2026-08-04 05:46:27'),(7,196,3,'blue','green','2026-08-22 04:16:25','2026-08-22 04:16:25'),(8,196,3,'green','red','2026-08-22 04:16:37','2026-08-22 04:16:37'),(9,198,3,'blue','green','2026-08-22 05:55:46','2026-08-22 05:55:46'),(10,198,3,'green','red','2026-08-22 05:57:07','2026-08-22 05:57:07');
/*!40000 ALTER TABLE `report_status_histories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_user`
--

DROP TABLE IF EXISTS `role_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_user` (
  `role_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`role_id`,`user_id`),
  KEY `role_user_user_id_foreign` (`user_id`),
  CONSTRAINT `role_user_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  CONSTRAINT `role_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_user`
--

LOCK TABLES `role_user` WRITE;
/*!40000 ALTER TABLE `role_user` DISABLE KEYS */;
INSERT INTO `role_user` VALUES (1,1),(1,2),(2,3),(1,4);
/*!40000 ALTER TABLE `role_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_unique` (`name`),
  UNIQUE KEY `roles_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'Administrator','admin','2026-07-11 00:53:58','2026-07-11 00:53:58'),(2,'Marketing Manager','manager','2026-07-11 00:53:58','2026-07-11 00:53:58'),(3,'Marketing Officer','marketing','2026-07-11 00:53:58','2026-07-11 00:53:58');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `thanas`
--

DROP TABLE IF EXISTS `thanas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `thanas` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `district_id` bigint unsigned NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `thanas_district_id_name_unique` (`district_id`,`name`),
  CONSTRAINT `thanas_district_id_foreign` FOREIGN KEY (`district_id`) REFERENCES `districts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `thanas`
--

LOCK TABLES `thanas` WRITE;
/*!40000 ALTER TABLE `thanas` DISABLE KEYS */;
INSERT INTO `thanas` VALUES (1,1,'Dhanmondi','2026-07-11 00:53:59','2026-07-11 00:53:59'),(2,1,'Gulshan','2026-07-11 00:53:59','2026-07-11 00:53:59'),(3,1,'Uttara','2026-07-11 00:53:59','2026-07-11 00:53:59'),(4,1,'Mirpur','2026-07-11 00:53:59','2026-07-11 00:53:59'),(5,1,'Motijheel','2026-07-11 00:53:59','2026-07-11 00:53:59'),(6,2,'Kotwali','2026-07-11 00:53:59','2026-07-11 00:53:59'),(7,2,'Panchlaish','2026-07-11 00:53:59','2026-07-11 00:53:59'),(8,2,'Halishahar','2026-07-11 00:53:59','2026-07-11 00:53:59'),(9,3,'Kotwali','2026-07-11 00:53:59','2026-07-11 00:53:59'),(10,3,'Shahporan','2026-07-11 00:53:59','2026-07-11 00:53:59'),(11,4,'Boalia','2026-07-11 00:53:59','2026-07-11 00:53:59'),(12,4,'Motihar','2026-07-11 00:53:59','2026-07-11 00:53:59'),(13,5,'Sonadanga','2026-07-11 00:53:59','2026-07-11 00:53:59'),(14,5,'Khalishpur','2026-07-11 00:53:59','2026-07-11 00:53:59'),(15,6,'Rangpur Sadar','2026-07-11 00:54:00','2026-07-11 00:54:00'),(16,6,'Gangachara','2026-07-11 05:08:30','2026-07-11 05:08:30'),(17,6,'Taraganj','2026-07-11 05:08:46','2026-07-11 05:08:46'),(18,6,'Badarganj','2026-07-11 05:08:56','2026-07-11 05:08:56'),(19,6,'Kaunia','2026-07-11 05:09:06','2026-07-11 05:09:06'),(20,6,'Pirgacha','2026-07-11 05:09:17','2026-07-11 05:09:17'),(21,6,'Mithapukur','2026-07-11 05:09:28','2026-07-11 05:09:28'),(22,6,'Pirganj','2026-07-11 05:09:39','2026-07-11 05:09:39'),(23,6,'Nilphamari','2026-07-11 05:45:52','2026-07-11 05:45:52'),(24,6,'Panchagarh','2026-07-11 06:01:26','2026-07-11 06:01:26'),(26,7,'Dinajpur Sadar Upazila (Kotwali)','2026-07-22 02:07:28','2026-07-22 02:07:28'),(27,7,'Biral Upazila','2026-07-22 02:07:44','2026-07-22 02:07:44'),(28,7,'Bochaganj Upazila','2026-07-22 02:08:01','2026-07-22 02:08:01'),(29,7,'Kaharol Upazila','2026-07-22 02:08:16','2026-07-22 02:08:16'),(30,7,'Birganj Upazila','2026-07-22 02:08:31','2026-07-22 02:08:31'),(31,7,'Ghoraghat Upazila','2026-07-22 02:08:44','2026-07-22 02:08:44'),(32,7,'Hakimpur Upazila','2026-07-22 02:08:59','2026-07-22 02:08:59'),(33,7,'Parbatipur Upazila','2026-07-22 02:09:13','2026-07-22 02:09:13'),(34,7,'Birampur Upazila','2026-07-22 02:09:28','2026-07-22 02:09:28'),(35,7,'Khansama Upazila','2026-07-22 02:09:41','2026-07-22 02:09:41'),(36,7,'Chirirbandar Upazila','2026-07-22 02:09:58','2026-07-22 02:09:58'),(37,7,'Phulbari Upazila','2026-07-22 02:10:15','2026-07-22 02:10:15'),(38,7,'Nawabganj Upazila','2026-07-22 02:10:38','2026-07-22 02:10:38'),(39,6,'Lalmonirhat','2026-07-22 05:10:05','2026-07-22 05:10:05'),(40,6,'Paglapir','2026-07-22 05:28:08','2026-07-22 05:28:08'),(44,11,'testsss','2026-08-22 04:30:23','2026-08-22 04:30:23'),(45,12,'sfsaf','2026-08-23 02:42:07','2026-08-23 02:42:07');
/*!40000 ALTER TABLE `thanas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Syed Naim','sdnaim92@gmail.com',NULL,'$2y$12$pA8J6eviRCw4cygVT87Mj.L7mddHohjX9RYn6tDxSRWOwvdLkv3Py',NULL,'2026-07-11 00:53:59','2026-07-11 00:53:59'),(2,'Mahade Hasan','mahadeh125@gmail.com',NULL,'$2y$12$vCRtLqpk43ah4trAIRlOxen5XWApuxNaHSueEqqn8X1nuMPvrvXUy',NULL,'2026-07-11 00:53:59','2026-07-11 02:15:19'),(3,'Md Nahid Hasan','n.nahidhasan90@gmail.com',NULL,'$2y$12$xyvf2sHo148HMu8IF/jZaOdrM3FLDkoeiDekPBxaYyMVy8si4.JHa','Vc7IS71KnpNAiqXMEnnKi0wnvkdRjVoVW87MlVUvhfH8us8NowFtbYggJkit','2026-07-11 00:53:59','2026-07-11 03:29:23'),(4,'Showmik Zaman Chowdhury','showitstudiollc@gmail.com',NULL,'$2y$12$feDqJ0vKbAEXw9o6FdfPGe2.WU/R6hT.I.I8ax.KeEmkjmJ2tgKkq','Ux9a1Q1mwbgwgQVjcBF9ey4cyOCxP9dlgcMqak6b5UWWLoUTUZiSdrX0xuQ5','2026-07-11 00:53:59','2026-07-11 01:50:51');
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

-- Dump completed on 2026-08-23 16:39:11
