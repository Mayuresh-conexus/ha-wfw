-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: 127.0.0.1    Database: happ_demo
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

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
-- Table structure for table `activity_log`
--

DROP TABLE IF EXISTS `activity_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `activity_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `log_name` varchar(255) DEFAULT NULL,
  `description` text NOT NULL,
  `subject_type` varchar(255) DEFAULT NULL,
  `event` varchar(255) DEFAULT NULL,
  `subject_id` bigint(20) unsigned DEFAULT NULL,
  `causer_type` varchar(255) DEFAULT NULL,
  `causer_id` bigint(20) unsigned DEFAULT NULL,
  `properties` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`properties`)),
  `batch_uuid` char(36) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `subject` (`subject_type`,`subject_id`),
  KEY `causer` (`causer_type`,`causer_id`),
  KEY `activity_log_log_name_index` (`log_name`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activity_log`
--

LOCK TABLES `activity_log` WRITE;
/*!40000 ALTER TABLE `activity_log` DISABLE KEYS */;
INSERT INTO `activity_log` VALUES (9,'default','updated','App\\Models\\Record','updated',1,'App\\Models\\User',1,'{\"attributes\":{\"patient_status\":\"Video call Scheduled\",\"updated_at\":\"2026-07-09T07:48:08.000000Z\"},\"old\":{\"patient_status\":null,\"updated_at\":\"2026-02-02T13:55:26.000000Z\"}}',NULL,'2026-07-09 02:18:08','2026-07-09 02:18:08'),(10,'default','created','App\\Models\\Patient','created',2,'App\\Models\\User',1,'{\"attributes\":{\"id\":2,\"name\":\"Asha Patil\",\"filenumber\":\"TH-2026-0142\",\"email\":null,\"mobile\":\"9876543210\",\"dob\":\"1984-06-12\",\"height\":158,\"heightunit\":\"CM\",\"weight\":54,\"weightunit\":\"KG\",\"smoke\":false,\"drinkalcohol\":false,\"generalhealth\":null,\"generalhealthupload\":[],\"reasonvisit\":\"Cough for four weeks, mild fever in the evenings.\",\"bp\":\"128\\/84\",\"heartrate\":\"88\",\"occupation\":\"Farm worker\",\"gender\":\"Female\",\"is_active\":true,\"profile\":null,\"reasontovisit\":null,\"medication\":null,\"medicationupload\":[],\"familyhealthreason\":\"Mother treated for tuberculosis in 2019.\",\"malariatest\":\"Rapid test negative, 14 October.\",\"malariatestupload\":[\"patients\\/TH-2026-0142\\/malaria-rdt-result.png\"],\"hivtest\":null,\"hivtestupload\":[],\"preferredphysician\":\"Female\",\"oxygensaturation\":95,\"temperature\":37.8,\"additionalcomment\":null,\"programid\":null,\"created_at\":\"2026-10-19T05:39:58.000000Z\",\"updated_at\":\"2026-10-19T05:39:58.000000Z\",\"deleted_at\":null}}',NULL,'2026-10-19 00:09:58','2026-10-19 00:09:58'),(11,'default','created','App\\Models\\Record','created',2,'App\\Models\\User',1,'{\"attributes\":{\"id\":2,\"patientid\":2,\"doctorid\":[\"2\"],\"gpid\":[\"7\"],\"volunteerid\":8,\"projectid\":2,\"programid\":2,\"medicineid\":[\"9\"],\"record_type\":\"Follow-up consultation\",\"symptom_ids\":null,\"question_summary\":null,\"notes\":\"Productive cough for four weeks, evening fever. Chest clear. Rule out TB: sputum test requested.\",\"attachments\":[],\"status\":\"draft\",\"patient_status\":\"Medicine Prescribed\",\"submitted_at\":null,\"created_at\":\"2026-10-19T05:42:47.000000Z\",\"updated_at\":\"2026-10-19T05:42:47.000000Z\",\"deleted_at\":null}}',NULL,'2026-10-19 00:12:47','2026-10-19 00:12:47');
/*!40000 ALTER TABLE `activity_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `answers`
--

DROP TABLE IF EXISTS `answers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `answers` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `answer_text` text NOT NULL,
  `question_id` bigint(20) unsigned NOT NULL,
  `next_question_id` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `answers_question_id_foreign` (`question_id`),
  KEY `answers_next_question_id_foreign` (`next_question_id`),
  CONSTRAINT `answers_next_question_id_foreign` FOREIGN KEY (`next_question_id`) REFERENCES `questions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `answers_question_id_foreign` FOREIGN KEY (`question_id`) REFERENCES `questions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `answers`
--

LOCK TABLES `answers` WRITE;
/*!40000 ALTER TABLE `answers` DISABLE KEYS */;
/*!40000 ALTER TABLE `answers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `body_sections`
--

DROP TABLE IF EXISTS `body_sections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `body_sections` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `tag` varchar(255) DEFAULT NULL,
  `iscritical` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `body_sections`
--

LOCK TABLES `body_sections` WRITE;
/*!40000 ALTER TABLE `body_sections` DISABLE KEYS */;
INSERT INTO `body_sections` VALUES (1,'Head and Face',1,'Upper Body',1,'2026-01-15 03:49:53','2026-01-15 03:49:53'),(2,'Neck and Throat',1,NULL,0,'2026-01-15 03:50:02','2026-01-15 03:50:02'),(3,'Chest and Respiratory',1,NULL,0,'2026-01-15 03:50:10','2026-01-15 03:50:10'),(4,'Cardiovascular',1,NULL,0,'2026-01-15 03:50:17','2026-01-15 03:50:17'),(5,'Abdomen and Digestive',1,NULL,0,'2026-01-15 03:50:25','2026-01-15 03:50:25'),(6,'Muscles and Joints',1,NULL,0,'2026-01-15 03:50:35','2026-01-15 03:50:35'),(7,'Back and Spine',1,NULL,0,'2026-01-15 03:50:47','2026-01-15 03:50:47'),(8,'Skin and Hair',1,NULL,0,'2026-01-15 03:50:56','2026-01-15 03:50:56'),(9,'Nervous System',1,NULL,0,'2026-01-15 03:51:02','2026-01-15 03:51:02'),(10,'General Body Symptoms',1,NULL,0,'2026-01-15 03:51:10','2026-01-15 03:51:10'),(11,'Head and Neck',1,NULL,0,'2026-01-15 03:51:23','2026-01-15 03:51:23');
/*!40000 ALTER TABLE `body_sections` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cities`
--

DROP TABLE IF EXISTS `cities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cities` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `stateid` bigint(20) unsigned NOT NULL,
  `countryid` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cities_stateid_foreign` (`stateid`),
  KEY `cities_countryid_foreign` (`countryid`),
  CONSTRAINT `cities_countryid_foreign` FOREIGN KEY (`countryid`) REFERENCES `countries` (`id`),
  CONSTRAINT `cities_stateid_foreign` FOREIGN KEY (`stateid`) REFERENCES `states` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=82 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cities`
--

LOCK TABLES `cities` WRITE;
/*!40000 ALTER TABLE `cities` DISABLE KEYS */;
INSERT INTO `cities` VALUES (1,'Thiruvananthapuram',12,74,NULL,NULL),(2,'Kochi',12,74,NULL,NULL),(3,'Kozhikode',12,74,NULL,NULL),(4,'Kollam',12,74,NULL,NULL),(5,'Thrissur',12,74,NULL,NULL),(6,'Alappuzha',12,74,NULL,NULL),(7,'Palakkad',12,74,NULL,NULL),(8,'Kannur',12,74,NULL,NULL),(9,'Malappuram',12,74,NULL,NULL),(10,'Kottayam',12,74,NULL,NULL),(11,'Pathanamthitta',12,74,NULL,NULL),(12,'Idukki',12,74,NULL,NULL),(13,'Ernakulam',12,74,NULL,NULL),(14,'Wayanad',12,74,NULL,NULL),(15,'Kasaragod',12,74,NULL,NULL),(16,'Thalassery',12,74,NULL,NULL),(17,'Manjeri',12,74,NULL,NULL),(18,'Tirur',12,74,NULL,NULL),(19,'Kanhangad',12,74,NULL,NULL),(20,'Payyanur',12,74,NULL,NULL),(21,'Koyilandy',12,74,NULL,NULL),(22,'Parappanangadi',12,74,NULL,NULL),(23,'Kalamassery',12,74,NULL,NULL),(24,'Neyyattinkara',12,74,NULL,NULL),(25,'Tanur',12,74,NULL,NULL),(26,'Kayamkulam',12,74,NULL,NULL),(27,'Thrippunithura',12,74,NULL,NULL),(28,'Aluva',12,74,NULL,NULL),(29,'Attingal',12,74,NULL,NULL),(30,'Adoor',12,74,NULL,NULL),(31,'Ponnani',12,74,NULL,NULL),(32,'Vatakara',12,74,NULL,NULL),(33,'Cherthala',12,74,NULL,NULL),(34,'Paravur',12,74,NULL,NULL),(35,'Pathanapuram',12,74,NULL,NULL),(36,'Changanassery',12,74,NULL,NULL),(37,'Perinthalmanna',12,74,NULL,NULL),(38,'Mattanur',12,74,NULL,NULL),(39,'Punalur',12,74,NULL,NULL),(40,'Nilambur',12,74,NULL,NULL),(41,'Cherpulassery',12,74,NULL,NULL),(42,'Pandalam',12,74,NULL,NULL),(43,'Manjeshwar',12,74,NULL,NULL),(44,'Ottappalam',12,74,NULL,NULL),(45,'Thodupuzha',12,74,NULL,NULL),(46,'Perumbavoor',12,74,NULL,NULL),(47,'Chalakudy',12,74,NULL,NULL),(48,'Payyoli',12,74,NULL,NULL),(49,'Kodungallur',12,74,NULL,NULL),(50,'Chittur-Thathamangalam',12,74,NULL,NULL),(51,'Muvattupuzha',12,74,NULL,NULL),(52,'Adimali',12,74,NULL,NULL),(53,'Ramanattukara',12,74,NULL,NULL),(54,'Koothattukulam',12,74,NULL,NULL),(55,'Pandikkad',12,74,NULL,NULL),(56,'Wadakkancherry',12,74,NULL,NULL),(57,'Mumbai',14,74,NULL,NULL),(58,'Pune',14,74,NULL,NULL),(59,'Nagpur',14,74,NULL,NULL),(60,'Thane',14,74,NULL,NULL),(61,'Nashik',14,74,NULL,NULL),(62,'Aurangabad',14,74,NULL,NULL),(63,'Solapur',14,74,NULL,NULL),(64,'Navi Mumbai',14,74,NULL,NULL),(65,'Kolhapur',14,74,NULL,NULL),(66,'Bangalore',11,74,NULL,NULL),(67,'Mysore',11,74,NULL,NULL),(68,'Hubli',11,74,NULL,NULL),(69,'Mangalore',11,74,NULL,NULL),(70,'Belgaum',11,74,NULL,NULL),(71,'Gulbarga',11,74,NULL,NULL),(72,'New Delhi',32,74,NULL,NULL),(73,'Delhi',32,74,NULL,NULL),(74,'Dwarka',32,74,NULL,NULL),(75,'Rohini',32,74,NULL,NULL),(76,'Chennai',23,74,NULL,NULL),(77,'Coimbatore',23,74,NULL,NULL),(78,'Madurai',23,74,NULL,NULL),(79,'Tiruchirappalli',23,74,NULL,NULL),(80,'Salem',23,74,NULL,NULL),(81,'Tirunelveli',23,74,NULL,NULL);
/*!40000 ALTER TABLE `cities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `countries`
--

DROP TABLE IF EXISTS `countries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `countries` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=196 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `countries`
--

LOCK TABLES `countries` WRITE;
/*!40000 ALTER TABLE `countries` DISABLE KEYS */;
INSERT INTO `countries` VALUES (1,'Afghanistan',NULL,NULL),(2,'Albania',NULL,NULL),(3,'Algeria',NULL,NULL),(4,'Andorra',NULL,NULL),(5,'Angola',NULL,NULL),(6,'Antigua and Barbuda',NULL,NULL),(7,'Argentina',NULL,NULL),(8,'Armenia',NULL,NULL),(9,'Australia',NULL,NULL),(10,'Austria',NULL,NULL),(11,'Azerbaijan',NULL,NULL),(12,'Bahamas',NULL,NULL),(13,'Bahrain',NULL,NULL),(14,'Bangladesh',NULL,NULL),(15,'Barbados',NULL,NULL),(16,'Belarus',NULL,NULL),(17,'Belgium',NULL,NULL),(18,'Belize',NULL,NULL),(19,'Benin',NULL,NULL),(20,'Bhutan',NULL,NULL),(21,'Bolivia',NULL,NULL),(22,'Bosnia and Herzegovina',NULL,NULL),(23,'Botswana',NULL,NULL),(24,'Brazil',NULL,NULL),(25,'Brunei',NULL,NULL),(26,'Bulgaria',NULL,NULL),(27,'Burkina Faso',NULL,NULL),(28,'Burundi',NULL,NULL),(29,'Cambodia',NULL,NULL),(30,'Cameroon',NULL,NULL),(31,'Canada',NULL,NULL),(32,'Cape Verde',NULL,NULL),(33,'Central African Republic',NULL,NULL),(34,'Chad',NULL,NULL),(35,'Chile',NULL,NULL),(36,'China',NULL,NULL),(37,'Colombia',NULL,NULL),(38,'Comoros',NULL,NULL),(39,'Congo',NULL,NULL),(40,'Costa Rica',NULL,NULL),(41,'Croatia',NULL,NULL),(42,'Cuba',NULL,NULL),(43,'Cyprus',NULL,NULL),(44,'Czech Republic',NULL,NULL),(45,'Denmark',NULL,NULL),(46,'Djibouti',NULL,NULL),(47,'Dominica',NULL,NULL),(48,'Dominican Republic',NULL,NULL),(49,'Ecuador',NULL,NULL),(50,'Egypt',NULL,NULL),(51,'El Salvador',NULL,NULL),(52,'Equatorial Guinea',NULL,NULL),(53,'Eritrea',NULL,NULL),(54,'Estonia',NULL,NULL),(55,'Ethiopia',NULL,NULL),(56,'Fiji',NULL,NULL),(57,'Finland',NULL,NULL),(58,'France',NULL,NULL),(59,'Gabon',NULL,NULL),(60,'Gambia',NULL,NULL),(61,'Georgia',NULL,NULL),(62,'Germany',NULL,NULL),(63,'Ghana',NULL,NULL),(64,'Greece',NULL,NULL),(65,'Grenada',NULL,NULL),(66,'Guatemala',NULL,NULL),(67,'Guinea',NULL,NULL),(68,'Guinea-Bissau',NULL,NULL),(69,'Guyana',NULL,NULL),(70,'Haiti',NULL,NULL),(71,'Honduras',NULL,NULL),(72,'Hungary',NULL,NULL),(73,'Iceland',NULL,NULL),(74,'India',NULL,NULL),(75,'Indonesia',NULL,NULL),(76,'Iran',NULL,NULL),(77,'Iraq',NULL,NULL),(78,'Ireland',NULL,NULL),(79,'Israel',NULL,NULL),(80,'Italy',NULL,NULL),(81,'Jamaica',NULL,NULL),(82,'Japan',NULL,NULL),(83,'Jordan',NULL,NULL),(84,'Kazakhstan',NULL,NULL),(85,'Kenya',NULL,NULL),(86,'Kiribati',NULL,NULL),(87,'Kosovo',NULL,NULL),(88,'Kuwait',NULL,NULL),(89,'Kyrgyzstan',NULL,NULL),(90,'Laos',NULL,NULL),(91,'Latvia',NULL,NULL),(92,'Lebanon',NULL,NULL),(93,'Lesotho',NULL,NULL),(94,'Liberia',NULL,NULL),(95,'Libya',NULL,NULL),(96,'Liechtenstein',NULL,NULL),(97,'Lithuania',NULL,NULL),(98,'Luxembourg',NULL,NULL),(99,'Macedonia',NULL,NULL),(100,'Madagascar',NULL,NULL),(101,'Malawi',NULL,NULL),(102,'Malaysia',NULL,NULL),(103,'Maldives',NULL,NULL),(104,'Mali',NULL,NULL),(105,'Malta',NULL,NULL),(106,'Marshall Islands',NULL,NULL),(107,'Mauritania',NULL,NULL),(108,'Mauritius',NULL,NULL),(109,'Mexico',NULL,NULL),(110,'Micronesia',NULL,NULL),(111,'Moldova',NULL,NULL),(112,'Monaco',NULL,NULL),(113,'Mongolia',NULL,NULL),(114,'Montenegro',NULL,NULL),(115,'Morocco',NULL,NULL),(116,'Mozambique',NULL,NULL),(117,'Myanmar',NULL,NULL),(118,'Namibia',NULL,NULL),(119,'Nauru',NULL,NULL),(120,'Nepal',NULL,NULL),(121,'Netherlands',NULL,NULL),(122,'New Zealand',NULL,NULL),(123,'Nicaragua',NULL,NULL),(124,'Niger',NULL,NULL),(125,'Nigeria',NULL,NULL),(126,'North Korea',NULL,NULL),(127,'Norway',NULL,NULL),(128,'Oman',NULL,NULL),(129,'Pakistan',NULL,NULL),(130,'Palau',NULL,NULL),(131,'Palestine',NULL,NULL),(132,'Panama',NULL,NULL),(133,'Papua New Guinea',NULL,NULL),(134,'Paraguay',NULL,NULL),(135,'Peru',NULL,NULL),(136,'Philippines',NULL,NULL),(137,'Poland',NULL,NULL),(138,'Portugal',NULL,NULL),(139,'Qatar',NULL,NULL),(140,'Romania',NULL,NULL),(141,'Russia',NULL,NULL),(142,'Rwanda',NULL,NULL),(143,'Saint Kitts and Nevis',NULL,NULL),(144,'Saint Lucia',NULL,NULL),(145,'Saint Vincent and the Grenadines',NULL,NULL),(146,'Samoa',NULL,NULL),(147,'San Marino',NULL,NULL),(148,'Sao Tome and Principe',NULL,NULL),(149,'Saudi Arabia',NULL,NULL),(150,'Senegal',NULL,NULL),(151,'Serbia',NULL,NULL),(152,'Seychelles',NULL,NULL),(153,'Sierra Leone',NULL,NULL),(154,'Singapore',NULL,NULL),(155,'Slovakia',NULL,NULL),(156,'Slovenia',NULL,NULL),(157,'Solomon Islands',NULL,NULL),(158,'Somalia',NULL,NULL),(159,'South Africa',NULL,NULL),(160,'South Korea',NULL,NULL),(161,'South Sudan',NULL,NULL),(162,'Spain',NULL,NULL),(163,'Sri Lanka',NULL,NULL),(164,'Sudan',NULL,NULL),(165,'Suriname',NULL,NULL),(166,'Swaziland',NULL,NULL),(167,'Sweden',NULL,NULL),(168,'Switzerland',NULL,NULL),(169,'Syria',NULL,NULL),(170,'Taiwan',NULL,NULL),(171,'Tajikistan',NULL,NULL),(172,'Tanzania',NULL,NULL),(173,'Thailand',NULL,NULL),(174,'Timor-Leste',NULL,NULL),(175,'Togo',NULL,NULL),(176,'Tonga',NULL,NULL),(177,'Trinidad and Tobago',NULL,NULL),(178,'Tunisia',NULL,NULL),(179,'Turkey',NULL,NULL),(180,'Turkmenistan',NULL,NULL),(181,'Tuvalu',NULL,NULL),(182,'Uganda',NULL,NULL),(183,'Ukraine',NULL,NULL),(184,'United Arab Emirates',NULL,NULL),(185,'United Kingdom',NULL,NULL),(186,'United States',NULL,NULL),(187,'Uruguay',NULL,NULL),(188,'Uzbekistan',NULL,NULL),(189,'Vanuatu',NULL,NULL),(190,'Vatican City',NULL,NULL),(191,'Venezuela',NULL,NULL),(192,'Vietnam',NULL,NULL),(193,'Yemen',NULL,NULL),(194,'Zambia',NULL,NULL),(195,'Zimbabwe',NULL,NULL);
/*!40000 ALTER TABLE `countries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `health_reasons`
--

DROP TABLE IF EXISTS `health_reasons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `health_reasons` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `health_reasons`
--

LOCK TABLES `health_reasons` WRITE;
/*!40000 ALTER TABLE `health_reasons` DISABLE KEYS */;
INSERT INTO `health_reasons` VALUES (1,'Pain in head',1,'2026-01-02 13:36:47','2026-01-02 13:36:47'),(2,'Fever or chills',1,'2026-01-06 11:00:09','2026-01-06 11:00:09'),(3,'Headache or migraine',1,'2026-01-06 11:00:16','2026-01-06 11:00:16'),(4,'Cough or sore throat',1,'2026-01-06 11:00:22','2026-01-06 11:00:22'),(5,'Body or joint pain',1,'2026-01-06 11:00:38','2026-01-06 11:00:38'),(6,'Nausea or stomach discomfort',1,'2026-01-06 11:00:45','2026-01-06 11:00:45'),(7,'Shortness of breath',1,'2026-01-06 11:00:53','2026-01-06 11:00:53');
/*!40000 ALTER TABLE `health_reasons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medicines`
--

DROP TABLE IF EXISTS `medicines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `medicines` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `symptom_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`symptom_ids`)),
  `name` varchar(255) NOT NULL,
  `type` varchar(255) DEFAULT NULL,
  `dosage` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medicines`
--

LOCK TABLES `medicines` WRITE;
/*!40000 ALTER TABLE `medicines` DISABLE KEYS */;
INSERT INTO `medicines` VALUES (4,'[1]','Donepezil','tablet','5 mg',1,'2026-01-29 00:40:20','2026-01-29 00:40:20'),(5,'[1]','Memantine','tablet','10 mg',1,'2026-01-29 00:40:20','2026-01-29 00:42:22'),(6,'[1]','Citicoline','tablet','500 mg',1,'2026-01-29 00:40:20','2026-01-29 00:40:20'),(7,'[1,22,25]','Vitamin B12 (Methylcobalamin)','tablet','1500 mcg',1,'2026-01-29 00:40:20','2026-01-29 00:40:20'),(8,'[1]','Omega 3 Fatty Acids','capsule','1000 mg',1,'2026-01-29 00:40:20','2026-01-29 00:40:20'),(9,'[\"28\"]','Dextromethorphan Syrup','syrup','10 ml',1,'2026-10-19 00:03:50','2026-10-19 00:03:50');
/*!40000 ALTER TABLE `medicines` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'2014_10_12_000000_create_users_table',1),(2,'2014_10_12_100000_create_password_reset_tokens_table',1),(3,'2019_08_19_000000_create_failed_jobs_table',1),(4,'2019_12_14_000001_create_personal_access_tokens_table',1),(5,'2025_09_29_074450_create_countries_table',1),(6,'2025_09_29_074451_create_states_table',1),(7,'2025_09_29_074452_create_cities_table',1),(8,'2025_09_29_074454_create_programs_table',1),(9,'2025_09_29_074455_create_specialities_table',1),(10,'2025_09_29_074457_create_health_reasons_table',1),(11,'2025_09_29_074502_create_body_sections_table',1),(12,'2025_09_29_074514_create_patients_table',1),(13,'2025_09_29_074515_create_projects_table',1),(14,'2025_09_29_074532_create_records_table',1),(15,'2025_09_29_074533_create_record_diagnoses_table',1),(16,'2025_09_29_074535_create_record_comments_table',1),(17,'2025_09_29_074536_create_record_prescriptions_table',1),(18,'2025_09_29_074537_create_scheduled_calls_table',1),(19,'2025_09_29_074539_create_user_schedules_table',1),(20,'2025_09_29_074545_create_symptoms_table',1),(21,'2025_09_29_074551_create_questions_table',1),(22,'2025_09_29_074552_create_answers_table',1),(24,'2025_12_25_125356_update_patient_uploads_to_text',1),(25,'2025_12_25_125649_2025_12_25_125356_update_patient_uploads_to_text',1),(26,'2025_12_26_054205_add_symptom_fields_to_records_table',1),(27,'2025_09_29_175026_create_permission_tables',2),(29,'2026_01_28_130333_create_medicines_table',3),(30,'2026_03_09_061009_add_two_factor_authentication_columns',4),(31,'2026_03_09_063303_create_activity_log_table',4),(32,'2026_03_09_063304_add_event_column_to_activity_log_table',4),(33,'2026_03_09_063305_add_batch_uuid_column_to_activity_log_table',4),(35,'2026_03_09_063827_add_deleted_at_to_patients_and_records_table',5),(36,'2026_03_09_080856_add_performance_indexes_to_tables',6),(38,'2026_06_24_070000_add_patient_status_to_records',7);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `model_has_permissions`
--

DROP TABLE IF EXISTS `model_has_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) unsigned NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `model_has_permissions`
--

LOCK TABLES `model_has_permissions` WRITE;
/*!40000 ALTER TABLE `model_has_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `model_has_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `model_has_roles`
--

DROP TABLE IF EXISTS `model_has_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) unsigned NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `model_has_roles`
--

LOCK TABLES `model_has_roles` WRITE;
/*!40000 ALTER TABLE `model_has_roles` DISABLE KEYS */;
INSERT INTO `model_has_roles` VALUES (1,'App\\Models\\User',6),(2,'App\\Models\\User',2),(2,'App\\Models\\User',5),(3,'App\\Models\\User',1),(4,'App\\Models\\User',4),(4,'App\\Models\\User',8),(5,'App\\Models\\User',3),(5,'App\\Models\\User',7);
/*!40000 ALTER TABLE `model_has_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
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
-- Table structure for table `patients`
--

DROP TABLE IF EXISTS `patients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `patients` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `filenumber` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `mobile` varchar(255) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `height` double(8,2) DEFAULT NULL,
  `heightunit` text DEFAULT NULL,
  `weight` double(8,2) DEFAULT NULL,
  `weightunit` text DEFAULT NULL,
  `smoke` tinyint(1) NOT NULL DEFAULT 0,
  `drinkalcohol` tinyint(1) NOT NULL DEFAULT 0,
  `generalhealth` text DEFAULT NULL,
  `generalhealthupload` text DEFAULT NULL,
  `reasonvisit` text DEFAULT NULL,
  `bp` varchar(255) DEFAULT NULL,
  `heartrate` varchar(255) DEFAULT NULL,
  `occupation` varchar(255) DEFAULT NULL,
  `gender` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `profile` varchar(255) DEFAULT NULL,
  `reasontovisit` text DEFAULT NULL,
  `medication` text DEFAULT NULL,
  `medicationupload` text DEFAULT NULL,
  `familyhealthreason` text DEFAULT NULL,
  `malariatest` text DEFAULT NULL,
  `malariatestupload` text DEFAULT NULL,
  `hivtest` text DEFAULT NULL,
  `hivtestupload` text DEFAULT NULL,
  `preferredphysician` varchar(255) DEFAULT NULL,
  `oxygensaturation` double(8,2) DEFAULT NULL,
  `temperature` double(8,2) DEFAULT NULL,
  `additionalcomment` text DEFAULT NULL,
  `programid` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `patients_filenumber_unique` (`filenumber`),
  KEY `patients_programid_index` (`programid`),
  KEY `patients_created_at_index` (`created_at`),
  CONSTRAINT `patients_programid_foreign` FOREIGN KEY (`programid`) REFERENCES `programs` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients`
--

LOCK TABLES `patients` WRITE;
/*!40000 ALTER TABLE `patients` DISABLE KEYS */;
INSERT INTO `patients` VALUES (1,'Sunil Bhutari','IN1438','SB@example.com','9123456789','1985-08-20',175.00,'CM',75.00,'KG',0,0,'Generally healthy, mild back pain occasionally',NULL,'Annual health camp checkup','130/85','78','Teacher','Male',1,NULL,'Routine screening','None',NULL,'Mother has diabetes','Negative',NULL,'Negative',NULL,'Dr. Patel',97.00,98.40,'No known allergies',1,'2026-01-29 01:07:20','2026-01-29 01:07:20',NULL),(2,'Asha Patil','TH-2026-0142',NULL,'9876543210','1984-06-12',158.00,'CM',54.00,'KG',0,0,NULL,'[]','Cough for four weeks, mild fever in the evenings.','128/84','88','Farm worker','Female',1,NULL,NULL,NULL,'[]','Mother treated for tuberculosis in 2019.','Rapid test negative, 14 October.','[\"patients\\/TH-2026-0142\\/malaria-rdt-result.png\"]',NULL,'[]','Female',95.00,37.80,NULL,NULL,'2026-10-19 00:09:58','2026-10-19 00:09:58',NULL);
/*!40000 ALTER TABLE `patients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `permissions` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=152 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` VALUES (1,'view_answer','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(2,'view_any_answer','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(3,'create_answer','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(4,'update_answer','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(5,'restore_answer','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(6,'restore_any_answer','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(7,'replicate_answer','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(8,'reorder_answer','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(9,'delete_answer','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(10,'delete_any_answer','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(11,'force_delete_answer','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(12,'force_delete_any_answer','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(13,'view_body::section','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(14,'view_any_body::section','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(15,'create_body::section','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(16,'update_body::section','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(17,'restore_body::section','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(18,'restore_any_body::section','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(19,'replicate_body::section','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(20,'reorder_body::section','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(21,'delete_body::section','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(22,'delete_any_body::section','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(23,'force_delete_body::section','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(24,'force_delete_any_body::section','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(25,'view_health::reason','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(26,'view_any_health::reason','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(27,'create_health::reason','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(28,'update_health::reason','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(29,'restore_health::reason','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(30,'restore_any_health::reason','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(31,'replicate_health::reason','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(32,'reorder_health::reason','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(33,'delete_health::reason','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(34,'delete_any_health::reason','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(35,'force_delete_health::reason','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(36,'force_delete_any_health::reason','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(37,'view_patient','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(38,'view_any_patient','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(39,'create_patient','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(40,'update_patient','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(41,'restore_patient','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(42,'restore_any_patient','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(43,'replicate_patient','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(44,'reorder_patient','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(45,'delete_patient','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(46,'delete_any_patient','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(47,'force_delete_patient','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(48,'force_delete_any_patient','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(49,'view_program','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(50,'view_any_program','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(51,'create_program','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(52,'update_program','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(53,'restore_program','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(54,'restore_any_program','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(55,'replicate_program','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(56,'reorder_program','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(57,'delete_program','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(58,'delete_any_program','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(59,'force_delete_program','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(60,'force_delete_any_program','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(61,'view_project','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(62,'view_any_project','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(63,'create_project','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(64,'update_project','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(65,'restore_project','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(66,'restore_any_project','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(67,'replicate_project','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(68,'reorder_project','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(69,'delete_project','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(70,'delete_any_project','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(71,'force_delete_project','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(72,'force_delete_any_project','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(73,'view_question','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(74,'view_any_question','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(75,'create_question','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(76,'update_question','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(77,'restore_question','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(78,'restore_any_question','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(79,'replicate_question','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(80,'reorder_question','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(81,'delete_question','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(82,'delete_any_question','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(83,'force_delete_question','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(84,'force_delete_any_question','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(85,'view_record','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(86,'view_any_record','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(87,'create_record','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(88,'update_record','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(89,'restore_record','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(90,'restore_any_record','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(91,'replicate_record','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(92,'reorder_record','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(93,'delete_record','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(94,'delete_any_record','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(95,'force_delete_record','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(96,'force_delete_any_record','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(97,'view_role','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(98,'view_any_role','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(99,'create_role','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(100,'update_role','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(101,'delete_role','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(102,'delete_any_role','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(103,'view_scheduled::call','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(104,'view_any_scheduled::call','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(105,'create_scheduled::call','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(106,'update_scheduled::call','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(107,'restore_scheduled::call','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(108,'restore_any_scheduled::call','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(109,'replicate_scheduled::call','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(110,'reorder_scheduled::call','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(111,'delete_scheduled::call','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(112,'delete_any_scheduled::call','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(113,'force_delete_scheduled::call','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(114,'force_delete_any_scheduled::call','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(115,'view_speciality','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(116,'view_any_speciality','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(117,'create_speciality','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(118,'update_speciality','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(119,'restore_speciality','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(120,'restore_any_speciality','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(121,'replicate_speciality','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(122,'reorder_speciality','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(123,'delete_speciality','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(124,'delete_any_speciality','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(125,'force_delete_speciality','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(126,'force_delete_any_speciality','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(127,'view_symptom','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(128,'view_any_symptom','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(129,'create_symptom','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(130,'update_symptom','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(131,'restore_symptom','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(132,'restore_any_symptom','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(133,'replicate_symptom','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(134,'reorder_symptom','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(135,'delete_symptom','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(136,'delete_any_symptom','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(137,'force_delete_symptom','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(138,'force_delete_any_symptom','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(139,'view_user','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(140,'view_any_user','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(141,'create_user','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(142,'update_user','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(143,'restore_user','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(144,'restore_any_user','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(145,'replicate_user','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(146,'reorder_user','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(147,'delete_user','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(148,'delete_any_user','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(149,'force_delete_user','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(150,'force_delete_any_user','web','2026-01-20 04:45:07','2026-01-20 04:45:07'),(151,'widget_PatientsPerProgram','web','2026-01-20 04:45:07','2026-01-20 04:45:07');
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
INSERT INTO `personal_access_tokens` VALUES (1,'App\\Models\\User',4,'android','d42807d38bd038dfcd224e44b1fa100e658a93ee2d4b433fe29da357a0b6289b','[\"*\"]','2026-01-19 03:44:20',NULL,'2026-01-15 03:48:07','2026-01-19 03:44:20'),(2,'App\\Models\\User',4,'android','c8d3021b26d137fd4ba290e58c5926ac57ce24678a1b5b25fa10134cee9696fc','[\"*\"]',NULL,NULL,'2026-01-16 00:28:11','2026-01-16 00:28:11'),(3,'App\\Models\\User',4,'android','1c168c400999a8a08c9c1b63161b6e5eda29a761f16a4acf5b5d040b36af8425','[\"*\"]',NULL,NULL,'2026-01-16 00:30:18','2026-01-16 00:30:18'),(4,'App\\Models\\User',4,'android','e8b609a722e0a409ddf7e401389a184c7c7060a8b32edfbdd90959e507bd53dd','[\"*\"]',NULL,NULL,'2026-01-16 00:31:21','2026-01-16 00:31:21'),(5,'App\\Models\\User',4,'android','0331a3e067e4e0cab9ade6f78218063f84fce8920ff75a809990932f3d6143de','[\"*\"]',NULL,NULL,'2026-01-16 00:34:24','2026-01-16 00:34:24'),(6,'App\\Models\\User',4,'android','7a646d53a01a814fcc4d50eef09b34c86f5ec98a5208562db97a04a36640cd09','[\"*\"]',NULL,NULL,'2026-01-16 00:35:04','2026-01-16 00:35:04'),(7,'App\\Models\\User',4,'android','fa48b52a28cab117bf2a7a09f3082f7b18e61e631e741afd2138bd3c5d476f96','[\"*\"]',NULL,NULL,'2026-01-16 01:06:16','2026-01-16 01:06:16'),(8,'App\\Models\\User',4,'android','6afd34901a6fcefaf664a7131fa3813e3e3d46497e286569305fbe717715f922','[\"*\"]',NULL,NULL,'2026-01-16 01:11:41','2026-01-16 01:11:41'),(9,'App\\Models\\User',4,'android','2aed9a75bacd4a0bd8641633024649dca5ba6d79de348535d7e51b68f2b6c869','[\"*\"]',NULL,NULL,'2026-01-16 01:13:20','2026-01-16 01:13:20'),(10,'App\\Models\\User',4,'android','6c4d6320e6d58a333a6ef5c538c3e7584a412a2e8a7f2e78311c4b6d2fd0662d','[\"*\"]',NULL,NULL,'2026-01-16 01:41:45','2026-01-16 01:41:45'),(11,'App\\Models\\User',4,'android','d813ad3eecb70162e62ed8588ee90b9e901e89a04cbe4d42601ba76e9ab59063','[\"*\"]',NULL,NULL,'2026-01-16 01:42:34','2026-01-16 01:42:34'),(12,'App\\Models\\User',4,'android','6e42c53bd030b239bd89f13c172af9252bc5f246d53dc4ce4c3df00a0a88352d','[\"*\"]',NULL,NULL,'2026-01-16 01:43:15','2026-01-16 01:43:15'),(13,'App\\Models\\User',4,'android','ec6bde419b7d663581dd06db5106f7d64d21cc7ed18d39f72f383b3e38ca8c0f','[\"*\"]',NULL,NULL,'2026-01-16 01:44:32','2026-01-16 01:44:32'),(14,'App\\Models\\User',4,'android','bbd9863cebd16991d8dab9a8cfa9734aa486e6b9e3c9d9f763fd198f24211708','[\"*\"]',NULL,NULL,'2026-01-19 04:02:40','2026-01-19 04:02:40'),(15,'App\\Models\\User',4,'android','3e98617c10029c75e296555e897e9d9de57c8b37fda217000ecfa23879a0f1f9','[\"*\"]',NULL,NULL,'2026-01-19 04:13:32','2026-01-19 04:13:32'),(16,'App\\Models\\User',4,'android','beb43cf4815494d95bbec79bee4f21c04ade708c720c40e7f1b0675ea995e688','[\"*\"]',NULL,NULL,'2026-01-19 04:13:40','2026-01-19 04:13:40'),(17,'App\\Models\\User',4,'android','a5a0cf921f03d8d751011c558527df4296b34b2c2142e8dc12787fc744ff765d','[\"*\"]',NULL,NULL,'2026-01-19 04:14:35','2026-01-19 04:14:35'),(18,'App\\Models\\User',4,'android','78530dc811b5af996b841ef781a7fde7c4c26bf55539c0d921c0269134064475','[\"*\"]',NULL,NULL,'2026-01-19 04:17:23','2026-01-19 04:17:23'),(19,'App\\Models\\User',4,'android','22ee583fe77d8a5b739275d1f8515511450e844e22cbf53da686435a5469dcb5','[\"*\"]',NULL,NULL,'2026-01-19 04:18:41','2026-01-19 04:18:41'),(20,'App\\Models\\User',4,'android','9e60eef724045cf760a775e35edebcd8866c04243fe07e1aac7c3be3cd04eab4','[\"*\"]',NULL,NULL,'2026-01-19 04:19:01','2026-01-19 04:19:01'),(21,'App\\Models\\User',4,'android','65da1183be269a2dcc90d9ca71266da0bc4c7fa7179dc5df27ec214fc0ea37c1','[\"*\"]',NULL,NULL,'2026-01-19 04:19:11','2026-01-19 04:19:11'),(22,'App\\Models\\User',4,'android','c6cbedfb03849fd09facf6fa9e93b67f5d4775be6d8151324ca349ef9dd885af','[\"*\"]',NULL,NULL,'2026-01-19 04:19:18','2026-01-19 04:19:18'),(23,'App\\Models\\User',4,'android','4d87955481b36d66b3b43a2524bc00cf516daffd751b3933ccb0ad58cd4a026f','[\"*\"]',NULL,NULL,'2026-01-19 04:19:34','2026-01-19 04:19:34'),(24,'App\\Models\\User',4,'android','45e72d5d550a9b404b14635448c018d224f5b44cab36aab176e921c0d5828770','[\"*\"]',NULL,NULL,'2026-01-19 04:19:41','2026-01-19 04:19:41'),(25,'App\\Models\\User',4,'android','a49bf23d8754da69c3e2e1344984a6c99a34363c74e0f7061d8dd5b2e46fe905','[\"*\"]',NULL,NULL,'2026-01-19 04:20:46','2026-01-19 04:20:46'),(26,'App\\Models\\User',4,'android','a425b1f7266dcbf3109713dd71ead94650fbf6089b4508fd4034dfd7ac43003f','[\"*\"]',NULL,NULL,'2026-01-19 04:26:11','2026-01-19 04:26:11'),(27,'App\\Models\\User',4,'postman','880f3ffe953a45a8fc9b76daf54bfab7f31591891daf55c3a4339af138c30d6e','[\"*\"]',NULL,NULL,'2026-01-19 06:08:33','2026-01-19 06:08:33'),(28,'App\\Models\\User',4,'postman','5d953d2852e2fc23746fd955dec031e3f6c86952811edf8dca830af72a3e6c32','[\"*\"]',NULL,NULL,'2026-01-19 06:09:00','2026-01-19 06:09:00'),(29,'App\\Models\\User',4,'android','f276aa426afdf5394c817fef47a59df57c2e32b2afdef56c1edd49f819024ca4','[\"*\"]',NULL,NULL,'2026-01-19 06:10:09','2026-01-19 06:10:09'),(30,'App\\Models\\User',4,'android','1df6ff5f3545dab0d7350f83a334979b10e2ed0076ca5ebafd30dbdc1da12e37','[\"*\"]',NULL,NULL,'2026-01-19 06:12:47','2026-01-19 06:12:47'),(31,'App\\Models\\User',4,'android','9ce0f753b454315c44b6da0ef69cf7a04e34703bb12e868fa580731bdf65e95a','[\"*\"]',NULL,NULL,'2026-01-19 06:13:23','2026-01-19 06:13:23'),(32,'App\\Models\\User',4,'android','7f40faba1f8cdf318406525dc1a1297ce9e14a7bd810ccaa4e4f738397595900','[\"*\"]',NULL,NULL,'2026-01-19 06:16:27','2026-01-19 06:16:27'),(33,'App\\Models\\User',4,'android','79eb11b8cece8d0b9f07dbc194882291cfdf0040a47764325ca591fbb3e1e5bc','[\"*\"]',NULL,NULL,'2026-01-19 06:58:44','2026-01-19 06:58:44'),(34,'App\\Models\\User',4,'android','06d8db710d40c627807961452c238a9beb050e17790852b7acd3729ea67393fc','[\"*\"]',NULL,NULL,'2026-01-19 06:59:29','2026-01-19 06:59:29'),(35,'App\\Models\\User',4,'android','a2a0310c7873b597dd5b8dd1e8e1bb3b17c4b3bbe754093c0174bfc9d85459d6','[\"*\"]',NULL,NULL,'2026-01-19 07:00:37','2026-01-19 07:00:37'),(36,'App\\Models\\User',4,'android','60fe2efd409b8dc8e277f38c838242e866bf85097f6e7e4500ab7230b32eb637','[\"*\"]',NULL,NULL,'2026-01-19 07:04:14','2026-01-19 07:04:14'),(37,'App\\Models\\User',4,'android','15bc24c5ffbf123f3c1086a9b8131d8460c9b49b90f81a0e843a91d6275dad20','[\"*\"]',NULL,NULL,'2026-01-19 07:06:36','2026-01-19 07:06:36'),(38,'App\\Models\\User',4,'android','a30b078ff262e9c6ec924f9ce9269d8c832605b53ea822b67f2448c7dd6a1ec7','[\"*\"]','2026-01-28 08:32:43',NULL,'2026-01-28 08:02:14','2026-01-28 08:32:43'),(39,'App\\Models\\User',4,'android','0294168e15f7e32db23439d8a4a4c048c8c0656c0c3f727c1be0c773b99ef13b','[\"*\"]','2026-01-29 00:22:41',NULL,'2026-01-29 00:19:24','2026-01-29 00:22:41'),(40,'App\\Models\\User',4,'android','699cf70fb9b14d84870d2087a0814723b6abb8c9e89c03b748c01e90e6817adf','[\"*\"]','2026-01-29 01:27:26',NULL,'2026-01-29 00:23:02','2026-01-29 01:27:26'),(41,'App\\Models\\User',4,'android','150a9d8a0c9a8c2937b9128e0697fe47d3dd1896145ac6ccfb00d4c58d66add3','[\"*\"]','2026-01-29 05:04:02',NULL,'2026-01-29 04:50:25','2026-01-29 05:04:02'),(42,'App\\Models\\User',4,'android','b1e87038fc03f09d85b1e2f1b2e2a0deb1ab982ac0074e25af8fb335b2ea2acf','[\"*\"]','2026-01-29 05:18:01',NULL,'2026-01-29 05:12:25','2026-01-29 05:18:01'),(43,'App\\Models\\User',4,'android','a4f0382ea25565e6fe83b86c0336e7b38020476d2b5eabdce6393c73b071e11f','[\"*\"]','2026-01-29 05:36:58',NULL,'2026-01-29 05:34:48','2026-01-29 05:36:58'),(44,'App\\Models\\User',4,'android','ef587fbf4a77cd4937a4ea71a25ae10a43c489710cc154480dbebc145dba77d8','[\"*\"]','2026-02-02 06:10:47',NULL,'2026-02-02 05:47:40','2026-02-02 06:10:47');
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `programs`
--

DROP TABLE IF EXISTS `programs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `programs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `programs`
--

LOCK TABLES `programs` WRITE;
/*!40000 ALTER TABLE `programs` DISABLE KEYS */;
INSERT INTO `programs` VALUES (1,'Camp IN Navi Mubai','Test',1,'2026-01-16 01:12:14','2026-01-16 02:56:10'),(2,'Community Wellness 2026','Primary care and screening camps across Thane district villages.',1,'2026-10-18 23:59:55','2026-10-18 23:59:55');
/*!40000 ALTER TABLE `programs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `projects`
--

DROP TABLE IF EXISTS `projects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `projects` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `cityid` bigint(20) unsigned NOT NULL,
  `gpid` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`gpid`)),
  `volunteerid` bigint(20) unsigned DEFAULT NULL,
  `stateid` bigint(20) unsigned NOT NULL,
  `countryid` bigint(20) unsigned NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `startdate` date DEFAULT NULL,
  `enddate` date DEFAULT NULL,
  `budget` double DEFAULT NULL,
  `programid` bigint(20) unsigned DEFAULT NULL,
  `othercity` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `projects_cityid_foreign` (`cityid`),
  KEY `projects_stateid_foreign` (`stateid`),
  KEY `projects_countryid_foreign` (`countryid`),
  KEY `projects_programid_index` (`programid`),
  KEY `projects_volunteerid_index` (`volunteerid`),
  KEY `projects_is_active_index` (`is_active`),
  CONSTRAINT `projects_cityid_foreign` FOREIGN KEY (`cityid`) REFERENCES `cities` (`id`),
  CONSTRAINT `projects_countryid_foreign` FOREIGN KEY (`countryid`) REFERENCES `countries` (`id`),
  CONSTRAINT `projects_programid_foreign` FOREIGN KEY (`programid`) REFERENCES `programs` (`id`),
  CONSTRAINT `projects_stateid_foreign` FOREIGN KEY (`stateid`) REFERENCES `states` (`id`),
  CONSTRAINT `projects_volunteerid_foreign` FOREIGN KEY (`volunteerid`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `projects`
--

LOCK TABLES `projects` WRITE;
/*!40000 ALTER TABLE `projects` DISABLE KEYS */;
INSERT INTO `projects` VALUES (1,'New Year','test',64,'[\"3\",\"2\",\"5\"]',4,14,74,1,'2026-01-09','2026-01-09',800,1,'Kharghar','2026-01-16 01:13:15','2026-01-19 06:06:16'),(2,'Thane Village Outreach',NULL,60,'[\"7\"]',8,14,74,1,'2026-10-01','2027-03-31',250000,2,NULL,'2026-10-19 00:00:58','2026-10-19 00:00:58');
/*!40000 ALTER TABLE `projects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `questions`
--

DROP TABLE IF EXISTS `questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `questions` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `symptomid` bigint(20) unsigned DEFAULT NULL,
  `question_text` text NOT NULL,
  `gender` varchar(255) DEFAULT NULL,
  `answers` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`answers`)),
  `question_index` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `questions_symptomid_foreign` (`symptomid`),
  CONSTRAINT `questions_symptomid_foreign` FOREIGN KEY (`symptomid`) REFERENCES `symptoms` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=149 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `questions`
--

LOCK TABLES `questions` WRITE;
/*!40000 ALTER TABLE `questions` DISABLE KEYS */;
INSERT INTO `questions` VALUES (1,1,'Other than forgetting people’s names, words for things, and where you left your keys, is your memory generally okay?','Female','[{\"answer\":\"Yes, my memory is generally okay.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I am more forgetful than this.\",\"next_question_id\":\"2\"}]','1',1,'2026-01-15 06:36:17','2026-01-15 06:36:17'),(2,1,'Are any of these true for you?Have you ever left the house for a familiar destination and gotten lost on the way there or when returning home?Have you ever forgotten how to do a familiar activity, such as doing the laundry or cooking dinner?Do you sometimes repeat the same stories in the same conversation?Is your memory very much worse than it was one year ago?','Female','[{\"answer\":\"Yes, at least one of these is true for me.\",\"next_question_id\":\"false\"},{\"answer\":\"No, none of these are true for me.\",\"next_question_id\":\"false\"}]','2',1,'2026-01-15 06:36:17','2026-01-15 06:36:17'),(3,2,'<p>With your hair loss, have you noticed any of the following changes of the skin on your scalp?</p><ul><li>Redness</li><li>Flaking</li><li>Irritation or itching</li><li>Scarring</li><li>Open sores</li></ul>','Female','[{\"answer\":\"Yes, I am experiencing one or more of these skin changes.\",\"next_question_id\":\"4\"},{\"answer\":\"No, the skin on my scalp is normal.\",\"next_question_id\":\"5\"}]','1',1,'2026-01-15 06:37:52','2026-01-15 06:37:52'),(4,2,'<p>Do you think your scalp problem and hair loss is related to a new hair product?</p>','Female','[{\"answer\":\"Yes, I think this is likely.\",\"next_question_id\":\"false\"},{\"answer\":\"No, this does not apply to me.\",\"next_question_id\":\"false\"}]','2',1,'2026-01-15 06:37:52','2026-01-15 06:37:52'),(5,2,'<p>Are you losing hair from all over your head, or just from certain places?</p>','Female','[{\"answer\":\"I am losing my hair just from certain places.\",\"next_question_id\":\"6\"},{\"answer\":\"I\\u2019m losing hair all over my head.\",\"next_question_id\":\"7\"}]','3',1,'2026-01-15 06:37:52','2026-01-15 06:37:52'),(6,2,'<p>Which pattern of hair loss best describes your situation?</p>','Female','[{\"answer\":\"Loss of discrete patches of hair.\",\"next_question_id\":\"8\"},{\"answer\":\"From the top and center, behind the hairline.\",\"next_question_id\":\"false\"},{\"answer\":\"Hair loss in another pattern or place.\",\"next_question_id\":\"false\"}]','4',1,'2026-01-15 06:37:52','2026-01-15 06:37:52'),(7,2,'<p>Do more than usual amounts of hair fall out on your pillow, when you’re in the tub or shower, or when you comb or brush your hair?</p>','Female','[{\"answer\":\"Yes, I have noticed this.\",\"next_question_id\":\"9\"},{\"answer\":\"No, this isn\\u2019t happening.\",\"next_question_id\":\"10\"}]','5',1,'2026-01-15 06:37:52','2026-01-15 06:37:52'),(8,2,'<p>Do you frequently braid, straighten, or pull your hair into a certain hairstyle?</p>','Female','[{\"answer\":\"Yes, I frequently pull, straighten, or braid my hair.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I don\\u2019t pull, straighten, or braid my hair.\",\"next_question_id\":\"false\"}]','6',1,'2026-01-15 06:37:52','2026-01-15 06:37:52'),(9,2,'<p>Is the hair on your scalp thinning, or does it appear nearly normal?</p>','Female','[{\"answer\":\"Yes, the hair on my scalp is thinning.\",\"next_question_id\":\"11\"},{\"answer\":\"The hair on my scalp seems normal.\",\"next_question_id\":\"12\"}]','7',1,'2026-01-15 06:37:52','2026-01-15 06:37:52'),(10,2,'<p>Within the past 6 months have you had or experienced any of the following?</p><ul><li>Been pregnant</li><li>Gone through menopause</li><li>Had a serious medical illness or major surgery</li><li>Lost a large amount of weight</li><li>Some other serious form of stress</li></ul>','Female','[{\"answer\":\"Yes, I\\u2019ve had one of these conditions.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I haven\\u2019t.\",\"next_question_id\":\"13\"}]','8',1,'2026-01-15 06:37:52','2026-01-15 06:37:52'),(11,2,'<p>Are you taking birth control pills (oral contraceptives) or hormone replacement (estrogen) therapy?</p>','Female','[{\"answer\":\"Yes, I am taking one of these drugs.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I am not taking either of these drugs.\",\"next_question_id\":\"14\"}]','9',1,'2026-01-15 06:37:52','2026-01-15 06:37:52'),(12,2,'<p>Within the past 6 months have you had or experienced any of the following?</p><ul><li>Been pregnant</li><li>Gone through menopause</li><li>Had a serious medical illness or major surgery</li><li>Lost a large amount of weight</li><li>Some other serious form of stress</li></ul>','Female','[{\"answer\":\"Yes, I\\u2019ve recently had one of these conditions.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I\\u2019ve not experienced any of these conditions.\",\"next_question_id\":\"15\"}]','10',1,'2026-01-15 06:37:52','2026-01-15 06:37:52'),(13,2,'<p>Have you noticed that your hair is thinning or becoming sparser?</p>','Female','[{\"answer\":\"Yes, the hair on my scalp is thinning.\",\"next_question_id\":\"11\"},{\"answer\":\"No, I have not noticed any of these symptoms.\",\"next_question_id\":\"false\"}]','11',1,'2026-01-15 06:37:52','2026-01-15 06:37:52'),(14,2,'<p>Have you recently started experiencing symptoms of menopause, such as changes in your menstrual cycle or hot flashes?</p>','Female','[{\"answer\":\"Yes, I am experiencing symptoms of menopause.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I am not experiencing symptoms of menopause.\",\"next_question_id\":\"16\"}]','12',1,'2026-01-15 06:37:52','2026-01-15 06:37:52'),(15,2,'<p>Have you recently begun taking a new prescription or non-prescription medication?</p>','Female','[{\"answer\":\"Yes, I\\u2019ve recently started a new medication.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I\\u2019ve not recently started any new medications.\",\"next_question_id\":\"false\"}]','13',1,'2026-01-15 06:37:52','2026-01-15 06:37:52'),(16,2,'<p>Have you recently noticed any of the following symptoms?</p><ul><li>New acne</li><li>Loss of or change in the pattern of body hair</li><li>Changes in your menstrual periods</li></ul>','Female','[{\"answer\":\"Yes, I have noticed one or more of these symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I have not noticed any of these symptoms.\",\"next_question_id\":\"17\"}]','14',1,'2026-01-15 06:37:52','2026-01-15 06:37:52'),(17,2,'<p>Have you recently started using a new type of shampoo, hair dye, hair treatment, or other chemical on your scalp?</p>','Female','[{\"answer\":\"Yes, I recently started using a new product.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I have not recently started using a new product.\",\"next_question_id\":\"18\"}]','15',1,'2026-01-15 06:37:52','2026-01-15 06:37:52'),(18,2,'<p>Have you recently begun taking a new prescription or non-prescription medication?</p>','Female','[{\"answer\":\"Yes, I\\u2019ve recently started taking a new medication.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I\\u2019ve not recently started a new medication.\",\"next_question_id\":\"false\"}]','16',1,'2026-01-15 06:37:52','2026-01-15 06:37:52'),(19,3,'<p>Is this the worst headache of your life?</p>','Female','[{\"answer\":\"Yes, this is the worst headache ever.\",\"next_question_id\":\"false\"},{\"answer\":\"No, this is not the worst one.\",\"next_question_id\":\"20\"}]','1',1,'2026-01-15 08:15:23','2026-01-15 08:15:23'),(20,3,'<p>Did your headache begin following a head injury?</p>','Female','[{\"answer\":\"Yes, it started after a head injury.\",\"next_question_id\":\"21\"},{\"answer\":\"No, my headache did not occur after a blow to the head.\",\"next_question_id\":\"22\"}]','2',1,'2026-01-15 08:15:23','2026-01-15 08:15:23'),(21,3,'<p>Are you experiencing any of the following symptoms?</p><ul><li>Nausea and vomiting</li><li>Memory problems</li><li>Difficulty communicating</li><li>Blurred vision</li></ul>','Female','[{\"answer\":\"Yes, I have one or more of these symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I don\\u2019t have any of those symptoms.\",\"next_question_id\":\"22\"}]','3',1,'2026-01-15 08:15:23','2026-01-15 08:15:23'),(22,3,'<p>Do you have symptoms suggestive of the flu or a cold, such as a sore throat, nasal congestion, cough, muscle aches, and fever?</p>','Female','[{\"answer\":\"Yes, I think I have a cold or the flu.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I don\\u2019t have those symptoms.\",\"next_question_id\":\"23\"}]','4',1,'2026-01-15 08:15:23','2026-01-15 08:15:23'),(23,3,'<p>Do you have a history of migraine or recurrent headaches?</p>','Female','[{\"answer\":\"Yes, I have problems with recurrent headaches.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I rarely get headaches.\",\"next_question_id\":\"false\"}]','5',1,'2026-01-15 08:15:23','2026-01-15 08:15:23'),(24,4,'<p>Is this the worst headache of your life?</p>','Female','[{\"answer\":\"Yes, this is the worst headache ever.\",\"next_question_id\":\"false\"},{\"answer\":\"No, this is not the worst one.\",\"next_question_id\":\"25\"}]','1',1,'2026-01-18 23:53:23','2026-01-18 23:53:23'),(25,4,'<p>Is the headache getting progressively worse?</p>','Female','[{\"answer\":\"Yes, it is.\",\"next_question_id\":\"26\"},{\"answer\":\"No, the headache is about the same.\",\"next_question_id\":\"29\"}]','2',1,'2026-01-18 23:53:23','2026-01-18 23:53:23'),(26,4,'<p>Did your headache begin following a head injury?</p>','Female','[{\"answer\":\"Yes, it started after a head injury.\",\"next_question_id\":\"27\"},{\"answer\":\"No, my headache did not occur after a blow to the head.\",\"next_question_id\":\"28\"}]','3',1,'2026-01-18 23:53:23','2026-01-18 23:53:23'),(27,4,'<p>Are you experiencing any of the following symptoms?</p><ul><li>Nausea and vomiting</li><li>Memory problems</li><li>Difficulty communicating</li><li>Blurred vision</li></ul>','Female','[{\"answer\":\"Yes, I have one or more of these symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I don\\u2019t have any of those symptoms.\",\"next_question_id\":\"false\"}]','4',1,'2026-01-18 23:53:23','2026-01-18 23:53:23'),(28,4,'<p>Do any of the following apply to you?</p><ul><li>A prior history of toxemia or preeclampsia</li><li>Mention of your blood pressure being high, even a little high</li><li>Swelling of your feet or ankles</li><li>Marked weight gain recently</li><li>Discomfort in the belly, especially on the right side</li></ul>','Female','[{\"answer\":\"Yes, one or more of these applies to me.\",\"next_question_id\":\"false\"},{\"answer\":\"No, none of these applies to me.\",\"next_question_id\":\"false\"}]','5',1,'2026-01-18 23:53:23','2026-01-18 23:53:23'),(29,4,'<p>Are you experiencing any of the following symptoms?</p><ul><li>Unexplained fever (for example, no flu or cold symptoms)</li><li>Marked increased pain when you bend your head forward</li><li>Stiff neck</li><li>Blurred or double vision</li><li>Confusion</li></ul>','Female','[{\"answer\":\"Yes, I am experiencing one or more of those symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I am not experiencing any of those symptoms.\",\"next_question_id\":\"30\"}]','6',1,'2026-01-18 23:53:23','2026-01-18 23:53:23'),(30,4,'<p>Are you past 6 months of your pregnancy?</p>','Female','[{\"answer\":\"Yes, I am more than 6 months pregnant.\",\"next_question_id\":\"false\"},{\"answer\":\"No, my pregnancy is not that far along.\",\"next_question_id\":\"31\"}]','7',1,'2026-01-18 23:53:23','2026-01-18 23:53:23'),(31,4,'<p>Do you have symptoms suggestive of the flu or a cold, such as a sore throat, nasal congestion, cough, muscle aches, and fever?</p>','Female','[{\"answer\":\"Yes, I think I have a cold or the flu.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I don\\u2019t have those symptoms.\",\"next_question_id\":\"32\"}]','8',1,'2026-01-18 23:53:23','2026-01-18 23:53:23'),(32,4,'<p>Do you have a history of migraine or recurrent headaches?</p>','Female','[{\"answer\":\"Yes, I have problems with recurrent headaches.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I rarely get headaches.\",\"next_question_id\":\"false\"}]','9',1,'2026-01-18 23:53:23','2026-01-18 23:53:23'),(33,5,'<p>Are you experiencing jaw pain when you exert yourself or with emotional reactions? Do you have jaw pain that is associated with chest pain, shortness of breath, sweats, or nausea?</p>','Female','[{\"answer\":\"Yes, I have one or more of these symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I do not have any of these symptoms.\",\"next_question_id\":\"34\"}]','1',1,'2026-01-18 23:54:20','2026-01-18 23:54:20'),(34,5,'<p>Do you have jaw or tooth pain along with facial swelling, high fever, shaking chills, a severe headache, or feeling faint?</p>','Female','[{\"answer\":\"Yes, I do have those symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I do not have any of these symptoms.\",\"next_question_id\":\"35\"}]','2',1,'2026-01-18 23:54:20','2026-01-18 23:54:20'),(35,5,'<p>Is the pain localized to only one tooth?</p>','Female','[{\"answer\":\"Yes, only one tooth hurts.\",\"next_question_id\":\"36\"},{\"answer\":\"No, it\\u2019s not just one tooth.\",\"next_question_id\":\"41\"}]','3',1,'2026-01-18 23:54:20','2026-01-18 23:54:20'),(36,5,'<p>Does the one painful tooth have any redness or swelling around the gum?</p>','Female','[{\"answer\":\"Yes, there is redness or swelling around the gum.\",\"next_question_id\":\"37\"},{\"answer\":\"No, there\\u2019s no redness or swelling around the gum.\",\"next_question_id\":\"38\"}]','4',1,'2026-01-18 23:54:20','2026-01-18 23:54:20'),(37,5,'<p>Do you take a medication for osteoporosis or other bone disease, such as alendronate (Fosamax), risedronate (Actonel), ibandronate (Boniva), or the intravenous medication zoledronic acid (Zometa or Reclast)?</p>','Female','[{\"answer\":\"Yes, I am taking one of those medicines.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I\\u2019m not taking one of those medicines.\",\"next_question_id\":\"false\"}]','5',1,'2026-01-18 23:54:20','2026-01-18 23:54:20'),(38,5,'<p>Have you had a recent filling or crown?</p>','Female','[{\"answer\":\"Yes, I\\u2019ve had a recent filling or crown.\",\"next_question_id\":\"39\"},{\"answer\":\"No, I haven\\u2019t had a recent filling or crown.\",\"next_question_id\":\"39\"}]','6',1,'2026-01-18 23:54:20','2026-01-18 23:54:20'),(39,5,'<p>Do you take a medication for osteoporosis or other bone disease, such as alendronate (Fosamax), risedronate (Actonel), ibandronate (Boniva), or the intravenous medication zoledronic acid (Zometa or Reclast)?</p>','Female','[{\"answer\":\"Yes, I am taking one of those medicines.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I\\u2019m not taking one of those medicines.\",\"next_question_id\":\"false\"}]','7',1,'2026-01-18 23:54:20','2026-01-18 23:54:20'),(40,5,'<p>Do you clinch or grind your teeth when you sleep?</p>','Female','[{\"answer\":\"Yes, I grind my teeth.\",\"next_question_id\":\"false\"},{\"answer\":\"Grind my teeth? Not that I know of!\",\"next_question_id\":\"false\"}]','8',1,'2026-01-18 23:54:20','2026-01-18 23:54:20'),(41,5,'<p>Okay, sorry to hear that. Is your toothache actually located in the jaw?</p>','Female','[{\"answer\":\"Yes, the pain is actually in the jaw.\",\"next_question_id\":\"40\"},{\"answer\":\"No, the pain is not in the jaw.\",\"next_question_id\":\"41\"}]','9',1,'2026-01-18 23:54:20','2026-01-18 23:54:20'),(42,6,'<p>Do you feel like you are about to faint or lose consciousness?</p>','Female','[{\"answer\":\"Yes, I feel like I might pass out.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I don\'t feel like I am going to faint.\",\"next_question_id\":\"43\"}]','1',1,'2026-01-18 23:55:33','2026-01-18 23:55:33'),(43,6,'<p>Do you have any of the following symptoms?</p><ul><li>Chest pain</li><li>Shortness of breath</li><li>Palpitations</li><li>Fainting</li></ul>','Female','[{\"answer\":\"Yes, I have one or more of these symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I don\'t have any of these symptoms.\",\"next_question_id\":\"44\"}]','2',1,'2026-01-18 23:55:33','2026-01-18 23:55:33'),(44,6,'<p>Have you recently started a new medication?</p>','Female','[{\"answer\":\"Yes, I started a new medication recently.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I haven\'t started a new medication.\",\"next_question_id\":\"45\"}]','3',1,'2026-01-18 23:55:33','2026-01-18 23:55:33'),(45,6,'<p>Do you have any of the following symptoms?</p><ul><li>Loss of vision</li><li>Slurred speech</li><li>Weakness in one arm or leg</li><li>Confusion</li></ul>','Female','[{\"answer\":\"Yes, I have one or more of these symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I don\'t have any of these symptoms.\",\"next_question_id\":\"false\"}]','4',1,'2026-01-18 23:55:33','2026-01-18 23:55:33'),(46,7,'<p>Do you have one or more of the following:</p><ul><li>Weakness or inability to move one or both hands, arms, or legs</li><li>Numbness or tingling in one or both hands, arms or legs</li><li>Severe neck pain that moves from the neck down one or both arms</li><li>Neck pain that moves into the jaw, shoulder or chest associated with exertion</li><li>Fever</li><li>Difficulty swallowing</li><li>Difficulty breathing</li><li>Incontinence of urine or stool</li><li>Marked pain when pressing on one area of the neck</li><li>Neck pain that followed significant trauma, such as car accident or sports injury?</li></ul>','Female','[{\"answer\":\"Yes, I have one or more of these symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I do not have any of these symptoms.\",\"next_question_id\":\"47\"}]','1',1,'2026-01-18 23:55:34','2026-01-18 23:55:34'),(47,7,'<p>Are you at least 40 years old?</p>','Female','[{\"answer\":\"Yes, I am at least 40 years old.\",\"next_question_id\":\"48\"},{\"answer\":\"No, I am younger than 40.\",\"next_question_id\":\"48\"}]','2',1,'2026-01-18 23:55:34','2026-01-18 23:55:34'),(48,7,'<p>Has your neck pain lasted at least 14 days?</p>','Female','[{\"answer\":\"Yes, I\\u2019ve been in pain for at least 14 days.\",\"next_question_id\":\"49\"},{\"answer\":\"No, I\\u2019ve been in pain less than 14 days.\",\"next_question_id\":\"49\"}]','3',1,'2026-01-18 23:55:34','2026-01-18 23:55:34'),(49,7,'<p>Does it hurt more when you press on the back or sides of the neck?</p>','Female','[{\"answer\":\"Yes, it hurts more when I press on my neck.\",\"next_question_id\":\"false\"},{\"answer\":\"No, it does not hurt more when I press on my neck.\",\"next_question_id\":\"false\"}]','4',1,'2026-01-18 23:55:34','2026-01-18 23:55:34'),(50,8,'<p>Have you suffered a recent head injury?</p>','Female','[{\"answer\":\"Yes, I have had a recent blow to the head.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I have not had a recent head injury.\",\"next_question_id\":\"51\"}]','1',1,'2026-01-19 00:04:17','2026-01-19 00:04:17'),(51,8,'<p>In addition to the dizziness, do you have any of the following?</p><ul><li>Sudden onset of a severe headache</li><li>Weakness or numbness on one side of the body or face</li><li>Difficulty speaking</li><li>Impaired vision</li></ul>','Female','[{\"answer\":\"Yes, I have one or more of these symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, none of these apply to me.\",\"next_question_id\":\"52\"}]','2',1,'2026-01-19 00:04:17','2026-01-19 00:04:17'),(52,8,'<p>Would you describe your dizziness as spinning, imbalance, or feeling like you are about to topple over?</p>','Female','[{\"answer\":\"Yes.\",\"next_question_id\":\"53\"},{\"answer\":\"No, I do not have dizziness\",\"next_question_id\":\"54\"}]','3',1,'2026-01-19 00:04:17','2026-01-19 00:04:17'),(53,8,'<p>Did your dizziness begin recently, within the last 14 days?</p>','Female','[{\"answer\":\"Yes, it started within the last couple weeks.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I have had it for longer than that.\",\"next_question_id\":\"false\"}]','4',1,'2026-01-19 00:04:17','2026-01-19 00:04:17'),(54,8,'<p>Some people use the term dizziness to describe a lightheaded sensation or just felling like they are “out of it” – like a head full of cobwebs that won’t clear. Does this describe how you feel?</p>','Female','[{\"answer\":\"Yes.\",\"next_question_id\":\"56\"},{\"answer\":\"No.\",\"next_question_id\":\"57\"}]','5',1,'2026-01-19 00:04:17','2026-01-19 00:04:17'),(55,8,'<p>Does it get worse if you turn your head quickly?</p>','Female','[{\"answer\":\"Yes.\",\"next_question_id\":\"false\"},{\"answer\":\"No.\",\"next_question_id\":\"57\"}]','6',1,'2026-01-19 00:04:17','2026-01-19 00:04:17'),(56,8,'<p>Are you taking any new medications or have you recently increased the dose of a medication?</p>','Female','[{\"answer\":\"Yes, I think what I am experiencing may be a medication side effect.\",\"next_question_id\":\"false\"},{\"answer\":\"No, my medications are the same.\",\"next_question_id\":\"false\"}]','7',1,'2026-01-19 00:04:17','2026-01-19 00:04:17'),(57,9,'<p>Have your glands been swollen for more than one month?</p>','Female','[{\"answer\":\"Yes, they are swollen for more than one month.\",\"next_question_id\":\"58\"},{\"answer\":\"No, they are swollen for less than one month.\",\"next_question_id\":\"59\"}]','1',1,'2026-01-19 00:04:17','2026-01-19 00:04:17'),(58,9,'<p>Which of the below describes the location of swollen lymph nodes?</p>','Female','[{\"answer\":\"Groin one side.\",\"next_question_id\":\"false\"},{\"answer\":\"Armpit one side.\",\"next_question_id\":\"false\"},{\"answer\":\"Neck one side.\",\"next_question_id\":\"false\"},{\"answer\":\"Neck and the Groin one side.\",\"next_question_id\":\"false\"},{\"answer\":\"Neck and Armpit one side.\",\"next_question_id\":\"false\"},{\"answer\":\"Neck, Groin and Armpit one side.\",\"next_question_id\":\"false\"},{\"answer\":\"Groin both sides.\",\"next_question_id\":\"false\"},{\"answer\":\"Armpit both sides.\",\"next_question_id\":\"false\"},{\"answer\":\"Neck both sides.\",\"next_question_id\":\"false\"},{\"answer\":\"Neck and the Groin both sides.\",\"next_question_id\":\"false\"},{\"answer\":\"Neck and Armpit both sides.\",\"next_question_id\":\"false\"},{\"answer\":\"Neck, Groin and Armpit both sides.\",\"next_question_id\":\"false\"}]','2',1,'2026-01-19 00:04:17','2026-01-19 00:04:17'),(59,10,'<p>In addition to the dry eyes and dry mouth, do you have one or more of the following?</p><p>Swelling in the parotid gland(s) – these are salivary glands located on the sides of the face, just below and in front of the ears.</p><p>Abnormalities on specialized tests of tear or saliva production performed by your doctor, usually an eye doctor or ear-nose-and-throat doctor. These tests include the Schirmer’s test, Rose-Bengal staining, basal and stimulated salivary flow, or lip biopsy.</p><p>A positive (abnormal) ANA (anti-nuclear antibody) blood test, in the blood, especially with one type of ANA called anti-Ro.</p>','Female','[{\"answer\":\"Yes, I have one or more of those.\",\"next_question_id\":\"60\"},{\"answer\":\"No, none of those are true for me.\",\"next_question_id\":\"61\"}]','1',1,'2026-01-19 03:12:16','2026-01-19 03:12:16'),(60,10,'<p>Have you ever been told you have blepharitis, an inflammation of the eyelids?</p>','Female','[{\"answer\":\"Yes, I think I may have blepharitis.\",\"next_question_id\":\"62\"},{\"answer\":\"No, I have not been told I have blepharitis.\",\"next_question_id\":\"63\"}]','2',1,'2026-01-19 03:12:16','2026-01-19 03:12:16'),(61,10,'<p>Do you wear contact lenses?</p>','Female','[{\"answer\":\"Yes, I wear contact lenses.\",\"next_question_id\":\"64\"},{\"answer\":\"No, I do not wear contact lenses.\",\"next_question_id\":\"64\"}]','3',1,'2026-01-19 03:12:16','2026-01-19 03:12:16'),(62,10,'<p>Do you take any medications regularly?</p>','Female','[{\"answer\":\"Yes, I do take medications regularly.\",\"next_question_id\":\"64\"},{\"answer\":\"No, I don\\u2019t take any medications regularly.\",\"next_question_id\":\"64\"}]','4',1,'2026-01-19 03:12:16','2026-01-19 03:12:16'),(63,10,'<p>Do you have diabetes?</p>','Female','[{\"answer\":\"Yes, I do have diabetes.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I don\\u2019t have diabetes.\",\"next_question_id\":\"false\"}]','5',1,'2026-01-19 03:12:16','2026-01-19 03:12:16'),(64,10,'<p>Do you think you may be dehydrated?</p>','Female','[{\"answer\":\"Yes, I think I may be dehydrated.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I don\\u2019t think I\\u2019m dehydrated.\",\"next_question_id\":\"false\"}]','6',1,'2026-01-19 03:12:16','2026-01-19 03:12:16'),(65,11,'<p>In addition to the discharge, have you noticed any of the following symptoms?</p><ul><li>Swollen face or hands</li><li>Itching or hives</li><li>Wheezing</li></ul>','Female','[{\"answer\":\"Yes, I do have one or more of these symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I do not have any of these symptoms.\",\"next_question_id\":\"66\"}]','1',1,'2026-01-19 03:14:49','2026-01-19 03:14:49'),(66,11,'<p>Do you have any of the following symptoms?</p><ul><li>Eyelid drooping</li><li>Facial weakness</li><li>Pain in the ear</li></ul>','Female','[{\"answer\":\"Yes, I have one or more of those symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I have not noticed any of those symptoms.\",\"next_question_id\":\"67\"}]','2',1,'2026-01-19 03:14:49','2026-01-19 03:14:49'),(67,11,'<p>Do you have redness in one eye or both eyes and is there also an itchy, thick, yellow discharge, or discomfort?</p>','Female','[{\"answer\":\"Yes, I have one or more of these symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I have not noticed any of those problems.\",\"next_question_id\":\"68\"}]','3',1,'2026-01-19 03:14:49','2026-01-19 03:14:49'),(68,11,'<p>Have you noticed swelling of one or both eyelids or a pimple or lump on your eyelid?</p>','Female','[{\"answer\":\"Yes, I have one or more of those symptoms.\",\"next_question_id\":\"69\"},{\"answer\":\"No, I have not noticed any of those symptoms.\",\"next_question_id\":\"71\"}]','4',1,'2026-01-19 03:14:49','2026-01-19 03:14:49'),(69,11,'<p>Okay, another question about that – do you have crusty or scaly eyelids and a burning sensation or sensitivity to light?</p>','Female','[{\"answer\":\"Yes, I have crusty\\/scaly lids with burning or light sensitivity.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I have none of those.\",\"next_question_id\":\"70\"}]','5',1,'2026-01-19 03:14:49','2026-01-19 03:14:49'),(70,11,'<p>Good. Speaking of eyelids, do you have a painful pimple on the edge of your eyelid?</p>','Female','[{\"answer\":\"Yes, my eyelid has a painful pimple on it.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I don\\u2019t have a painful pimple on my eyelid.\",\"next_question_id\":\"71\"}]','6',1,'2026-01-19 03:14:49','2026-01-19 03:14:49'),(71,11,'<p>Excellent. But have you noticed a blister on your eyelid?</p>','Female','[{\"answer\":\"Yes, there is a blister on my eyelid.\",\"next_question_id\":\"false\"},{\"answer\":\"No, no blister.\",\"next_question_id\":\"72\"}]','7',1,'2026-01-19 03:14:49','2026-01-19 03:14:49'),(72,11,'<p>Do you have cold symptoms, such as a sore throat, cough or a runny or stuffy nose?</p>','Female','[{\"answer\":\"Yes, I do have those symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I don\\u2019t have those symptoms.\",\"next_question_id\":\"73\"}]','8',1,'2026-01-19 03:14:49','2026-01-19 03:14:49'),(73,11,'<p>Along with the watery discharge, do you have any of the following symptoms?</p><ul><li>Pain in the eye</li><li>A change in vision (including blurring)</li><li>Light sensitivity</li></ul>','Female','[{\"answer\":\"Yes, I do have one or more of those symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I have none of those symptoms.\",\"next_question_id\":\"false\"}]','9',1,'2026-01-19 03:14:49','2026-01-19 03:14:49'),(74,12,'<p>My eye is</p>','Female','[{\"answer\":\"Painful\",\"next_question_id\":\"75\"},{\"answer\":\"Irritated or itchy but not painful\",\"next_question_id\":\"false\"}]','1',1,'2026-01-19 03:17:42','2026-01-19 03:17:42'),(75,12,'<p>Did your eye pain start suddenly?</p>','Female','[{\"answer\":\"Yes, the eye pain began suddenly.\",\"next_question_id\":\"76\"},{\"answer\":\"No, the eye pain did not start suddenly.\",\"next_question_id\":\"80\"}]','2',1,'2026-01-19 03:17:42','2026-01-19 03:17:42'),(76,12,'<p>Has there been recent trauma to the head or directly to the eye OR Something got into the eye (including a chemical, an airborne particle or object)?</p>','Female','[{\"answer\":\"Yes, it is likely I had recent trauma or something in my eye.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I don\\u2019t think this happened.\",\"next_question_id\":\"77\"}]','3',1,'2026-01-19 03:17:42','2026-01-19 03:17:42'),(77,12,'<p>Has your vision changed?</p>','Female','[{\"answer\":\"Yes, my vision is worse.\",\"next_question_id\":\"false\"},{\"answer\":\"No, my vision is unchanged.\",\"next_question_id\":\"78\"}]','4',1,'2026-01-19 03:17:42','2026-01-19 03:17:42'),(78,12,'<p>Do you have a headache in addition to eye pain?</p>','Female','[{\"answer\":\"Yes, I have a headache.\",\"next_question_id\":\"79\"},{\"answer\":\"No, I do not have a headache.\",\"next_question_id\":\"82\"}]','5',1,'2026-01-19 03:17:42','2026-01-19 03:17:42'),(79,12,'<p>Do you have any of the following symptoms: Fever, Nausea and vomiting, Halos around lights, Extreme light sensitivity, Stiff neck, Confusion?</p>','Female','[{\"answer\":\"Yes, I have one or more of these symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I have none of these symptoms.\",\"next_question_id\":\"81\"}]','6',1,'2026-01-19 03:17:42','2026-01-19 03:17:42'),(80,12,'<p>Have you recently had cold or allergy symptoms and do you have pain that worsens when you bend your head forward?</p>','Female','[{\"answer\":\"Yes, this applies to me.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I do not have these symptoms.\",\"next_question_id\":\"false\"}]','7',1,'2026-01-19 03:17:42','2026-01-19 03:17:42'),(81,12,'<p>Are you having discomfort on the upper or lower eyelid?</p>','Female','[{\"answer\":\"Yes, I am.\",\"next_question_id\":\"false\"},{\"answer\":\"No, my eyelids feel fine.\",\"next_question_id\":\"false\"}]','8',1,'2026-01-19 03:17:42','2026-01-19 03:17:42'),(82,12,'<p>Do you have any of the following symptoms: Nausea or vomiting, Halos around lights, Extreme light sensitivity?</p>','Female','[{\"answer\":\"Yes, I have one or more of these symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I do not have any of these symptoms.\",\"next_question_id\":\"82\"}]','9',1,'2026-01-19 03:17:42','2026-01-19 03:17:42'),(83,12,'<p>Have you recently had cold or allergy symptoms and do you have pain that worsens when you bend your head forward?</p>','Female','[{\"answer\":\"Yes, this applies to me.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I do not have these symptoms.\",\"next_question_id\":\"false\"}]','10',1,'2026-01-19 03:17:42','2026-01-19 03:17:42'),(84,13,'<p>Are you having any eye pain or eye discharge?</p>','Female','[{\"answer\":\"Yes, I have one of these symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I have no eye pain or discharge.\",\"next_question_id\":\"85\"}]','1',1,'2026-01-19 03:27:29','2026-01-19 03:27:29'),(85,13,'<p>Have you noticed the sudden onset of any of these symptoms: Vision loss, Seeing double (or double vision), The feeling of a shade over the eye, Lights are surrounded by halos, Light sensitivity?</p>','Female','[{\"answer\":\"Yes, I am experiencing one or more of these symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I have not noticed any of those symptoms.\",\"next_question_id\":\"86\"}]','2',1,'2026-01-19 03:27:29','2026-01-19 03:27:29'),(86,13,'<p>Although your vision may be normal now, have you experienced episodes of vision loss in one eye, even briefly, more than once?</p>','Female','[{\"answer\":\"Yes, I have lost vision temporarily more than once before.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I have not lost vision temporarily more than once before.\",\"next_question_id\":\"87\"}]','3',1,'2026-01-19 03:27:29','2026-01-19 03:27:29'),(87,13,'<p>Over the last few months, have you had a gradual, constant blurring of vision?</p>','Female','[{\"answer\":\"Yes, I have noticed gradual blurry vision.\",\"next_question_id\":\"88\"},{\"answer\":\"No, it has happened over one to three weeks.\",\"next_question_id\":\"95\"}]','4',1,'2026-01-19 03:27:29','2026-01-19 03:27:29'),(88,13,'<p>Is your vision loss primarily in the periphery? That is, when you look straight ahead, is the loss of vision mainly to the sides of what you are looking at?</p>','Female','[{\"answer\":\"Yes, it\\u2019s my peripheral vision that\\u2019s the biggest problem.\",\"next_question_id\":\"false\"},{\"answer\":\"No, my visual decrease is not that specific.\",\"next_question_id\":\"89\"}]','5',1,'2026-01-19 03:27:29','2026-01-19 03:27:29'),(89,13,'<p>Have you been thirstier than usual or urinating more frequently?</p>','Female','[{\"answer\":\"Yes, I have noticed more thirst and\\/or urination.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I have not noticed a change in my thirst or urination.\",\"next_question_id\":\"90\"}]','6',1,'2026-01-19 03:27:29','2026-01-19 03:27:29'),(90,13,'<p>Is your blurred vision most noticeable when you try to read?</p>','Female','[{\"answer\":\"Yes, mostly when trying to read.\",\"next_question_id\":\"91\"},{\"answer\":\"No, it is blurry with many activities.\",\"next_question_id\":\"93\"}]','7',1,'2026-01-19 03:27:29','2026-01-19 03:27:29'),(91,13,'<p>Is your blurred vision worsened or associated with any of the following: Viewing near and far objects, Bright light, Night driving, Poor appreciation of colors?</p>','Female','[{\"answer\":\"Yes, one or more of those is true about my blurry vision.\",\"next_question_id\":\"false\"},{\"answer\":\"No, none of those apply to me.\",\"next_question_id\":\"92\"}]','8',1,'2026-01-19 03:27:29','2026-01-19 03:27:29'),(92,13,'<p>Did it begin soon after starting a new medicine (whether by prescription or over-the-counter)?</p>','Female','[{\"answer\":\"Yes, now that you ask, it did!\",\"next_question_id\":\"false\"},{\"answer\":\"No, my blurry vision did not follow my taking a new medicine.\",\"next_question_id\":\"false\"}]','9',1,'2026-01-19 03:27:29','2026-01-19 03:27:29'),(93,13,'<p>Have you noticed any of the following: Itchy eyes, Swollen glands around the neck, Severe light sensitivity?</p>','Female','[{\"answer\":\"Yes, I have noticed one or more of those symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, none of those are present.\",\"next_question_id\":\"96\"}]','10',1,'2026-01-19 03:27:29','2026-01-19 03:27:29'),(94,13,'<p>Are your eye problems occurring with headaches, flashes of light, nausea and/or vomiting?</p>','Female','[{\"answer\":\"Yes, I\\u2019ve noticed flashes of light with headache and\\/or nausea.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I see no flashes of light.\",\"next_question_id\":\"97\"}]','11',1,'2026-01-19 03:27:29','2026-01-19 03:27:29'),(95,13,'<p>Do you see two images (double vision)?</p>','Female','[{\"answer\":\"Yes, I do see double.\",\"next_question_id\":\"98\"},{\"answer\":\"No, I do not have double vision.\",\"next_question_id\":\"103\"}]','12',1,'2026-01-19 03:27:29','2026-01-19 03:27:29'),(96,13,'<p>Do you have a persistent headache in addition to double vision?</p>','Female','[{\"answer\":\"Yes, I have a persistent headache.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I don\\u2019t have a new and persistent headache.\",\"next_question_id\":\"99\"}]','13',1,'2026-01-19 03:27:29','2026-01-19 03:27:29'),(97,13,'<p>Do you have bulging eyes?</p>','Female','[{\"answer\":\"Yes, my eyes are rather prominent.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I do not have prominent eyes.\",\"next_question_id\":\"100\"}]','14',1,'2026-01-19 03:27:29','2026-01-19 03:27:29'),(98,13,'<p>Along with double vision, have you noticed any of the following: Eyelid(s) drooping, Difficulty swallowing, Difficulty breathing, Arm and/or leg weakness?</p>','Female','[{\"answer\":\"Yes, I have one or more of these symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I have none of those symptoms.\",\"next_question_id\":\"101\"}]','15',1,'2026-01-19 03:27:29','2026-01-19 03:27:29'),(99,13,'<p>Do you have a problem with depth perception or are your eyes crossed?</p>','Female','[{\"answer\":\"Yes, my depth perception isn\\u2019t good and\\/or I have crossed eyes.\",\"next_question_id\":\"false\"},{\"answer\":\"No, my depth perception is okay and I don\\u2019t have crossed eyes.\",\"next_question_id\":\"102\"}]','16',1,'2026-01-19 03:27:29','2026-01-19 03:27:29'),(100,13,'<p>Is your night vision a problem?</p>','Female','[{\"answer\":\"Yes, I have poor night vision.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I do not have poor night vision.\",\"next_question_id\":\"false\"}]','17',1,'2026-01-19 03:27:29','2026-01-19 03:27:29'),(101,14,'<p>Are you having any eye pain or eye discharge?</p>','Female','[{\"answer\":\"Yes, I have one of these symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I have no eye pain or discharge.\",\"next_question_id\":\"102\"}]','1',1,'2026-01-19 03:29:52','2026-01-19 03:29:52'),(102,14,'<p>Have you noticed the sudden onset of any of these symptoms: Vision loss, Seeing double (or double vision), The feeling of a shade over the eye, Lights are surrounded by halos, Light sensitivity?</p>','Female','[{\"answer\":\"Yes, I am experiencing one or more of these symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I have not noticed any of those symptoms.\",\"next_question_id\":\"103\"}]','2',1,'2026-01-19 03:29:52','2026-01-19 03:29:52'),(103,14,'<p>Although your vision may be normal now, have you experienced episodes of vision loss in one eye, even briefly, more than once?</p>','Female','[{\"answer\":\"Yes, I have lost vision temporarily more than once before.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I have not lost vision temporarily more than once before.\",\"next_question_id\":\"104\"}]','3',1,'2026-01-19 03:29:52','2026-01-19 03:29:52'),(104,14,'<p>Over the last few months, have you had a gradual, constant blurring of vision?</p>','Female','[{\"answer\":\"Yes, I have noticed gradual blurry vision.\",\"next_question_id\":\"105\"},{\"answer\":\"No, it has happened over one to three weeks.\",\"next_question_id\":\"112\"}]','4',1,'2026-01-19 03:29:52','2026-01-19 03:29:52'),(105,14,'<p>Is your vision loss primarily in the periphery? That is, when you look straight ahead, is the loss of vision mainly to the sides of what you are looking at?</p>','Female','[{\"answer\":\"Yes, it\\u2019s my peripheral vision that\\u2019s the biggest problem.\",\"next_question_id\":\"false\"},{\"answer\":\"No, my visual decrease is not that specific.\",\"next_question_id\":\"106\"}]','5',1,'2026-01-19 03:29:52','2026-01-19 03:29:52'),(106,14,'<p>Have you been thirstier than usual or urinating more frequently?</p>','Female','[{\"answer\":\"Yes, I have noticed more thirst and\\/or urination.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I have not noticed a change in my thirst or urination.\",\"next_question_id\":\"107\"}]','6',1,'2026-01-19 03:29:52','2026-01-19 03:29:52'),(107,14,'<p>Is your blurred vision most noticeable when you try to read?</p>','Female','[{\"answer\":\"Yes, mostly when trying to read.\",\"next_question_id\":\"108\"},{\"answer\":\"No, it is blurry with many activities.\",\"next_question_id\":\"110\"}]','7',1,'2026-01-19 03:29:52','2026-01-19 03:29:52'),(108,14,'<p>Is your blurred vision worsened or associated with any of the following: Viewing near and far objects, Bright light, Night driving, Poor appreciation of colors?</p>','Female','[{\"answer\":\"Yes, one or more of those is true about my blurry vision.\",\"next_question_id\":\"false\"},{\"answer\":\"No, none of those apply to me.\",\"next_question_id\":\"109\"}]','8',1,'2026-01-19 03:29:52','2026-01-19 03:29:52'),(109,14,'<p>Did it begin soon after starting a new medicine (whether by prescription or over-the-counter)?</p>','Female','[{\"answer\":\"Yes, now that you ask, it did!\",\"next_question_id\":\"false\"},{\"answer\":\"No, my blurry vision did not follow my taking a new medicine.\",\"next_question_id\":\"false\"}]','9',1,'2026-01-19 03:29:52','2026-01-19 03:29:52'),(110,14,'<p>Have you noticed any of the following: Itchy eyes, Swollen glands around the neck, Severe light sensitivity?</p>','Female','[{\"answer\":\"Yes, I have noticed one or more of those symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, none of those are present.\",\"next_question_id\":\"111\"}]','10',1,'2026-01-19 03:29:52','2026-01-19 03:29:52'),(111,14,'<p>Are your eye problems occurring with headaches, flashes of light, nausea and/or vomiting?</p>','Female','[{\"answer\":\"Yes, I\\u2019ve noticed flashes of light with headache and\\/or nausea.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I see no flashes of light.\",\"next_question_id\":\"112\"}]','11',1,'2026-01-19 03:29:52','2026-01-19 03:29:52'),(112,14,'<p>Do you see two images (double vision)?</p>','Female','[{\"answer\":\"Yes, I do see double.\",\"next_question_id\":\"113\"},{\"answer\":\"No, I do not have double vision.\",\"next_question_id\":\"false\"}]','12',1,'2026-01-19 03:29:52','2026-01-19 03:29:52'),(113,14,'<p>Do you have a persistent headache in addition to double vision?</p>','Female','[{\"answer\":\"Yes, I have a persistent headache.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I don\\u2019t have a new and persistent headache.\",\"next_question_id\":\"114\"}]','13',1,'2026-01-19 03:29:52','2026-01-19 03:29:52'),(114,14,'<p>Do you have bulging eyes?</p>','Female','[{\"answer\":\"Yes, my eyes are rather prominent.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I do not have prominent eyes.\",\"next_question_id\":\"115\"}]','14',1,'2026-01-19 03:29:52','2026-01-19 03:29:52'),(115,14,'<p>Along with double vision, have you noticed any of the following: Eyelid(s) drooping, Difficulty swallowing, Difficulty breathing, Arm and/or leg weakness?</p>','Female','[{\"answer\":\"Yes, I have one or more of these symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I have none of those symptoms.\",\"next_question_id\":\"116\"}]','15',1,'2026-01-19 03:29:52','2026-01-19 03:29:52'),(116,14,'<p>Do you have a problem with depth perception or are your eyes crossed?</p>','Female','[{\"answer\":\"Yes, my depth perception isn\\u2019t good and\\/or I have crossed eyes.\",\"next_question_id\":\"false\"},{\"answer\":\"No, my depth perception is okay and I don\\u2019t have crossed eyes.\",\"next_question_id\":\"117\"}]','16',1,'2026-01-19 03:29:52','2026-01-19 03:29:52'),(117,14,'<p>Is your night vision a problem?</p>','Female','[{\"answer\":\"Yes, I have poor night vision.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I do not have poor night vision.\",\"next_question_id\":\"false\"}]','17',1,'2026-01-19 03:29:52','2026-01-19 03:29:52'),(118,15,'<p>Are you at least 60 years old?</p>','Female','[{\"answer\":\"Yes, I\\u2019m at least 60 years old.\",\"next_question_id\":\"119\"},{\"answer\":\"No, I\\u2019m younger than age 60.\",\"next_question_id\":\"122\"}]','1',1,'2026-01-19 03:34:04','2026-01-19 03:34:04'),(119,15,'<p>Do you also have dry eyes?</p>','Female','[{\"answer\":\"Yes, I have dry eyes as well as dry mouth.\",\"next_question_id\":\"120\"},{\"answer\":\"No, I don\\u2019t have dry eyes.\",\"next_question_id\":\"121\"}]','2',1,'2026-01-19 03:34:04','2026-01-19 03:34:04'),(120,15,'<p>In addition to the dry eyes and dry mouth, do you have one or more of the following?</p><ul><li>Swelling in the parotid gland(s) – these are salivary glands located on the sides of the face, just below and in front of the ears (we’ll return to this later in the guide).</li><li>Abnormalities on specialized tests of tear or saliva production performed by your doctors, usually an eye doctor or ear-nose-and-throat doctor. (If you aren’t sure if you’ve had any of these checked, just ask your doctors!). These tests include the Schirmer’s test, Rose-Bengal staining, basal and stimulated salivary flow, or lip biopsy.</li><li>Positive (abnormal) antibody in the blood, called anti-nuclear antibody (ANA), especially with one type of ANA called anti-Ro. Again, if you aren’t sure whether this has been checked, ask your doctor.</li></ul>','Female','[{\"answer\":\"Yes, one or more apply to me.\",\"next_question_id\":\"false\"},{\"answer\":\"No, none of those are true for me.\",\"next_question_id\":\"123\"}]','3',1,'2026-01-19 03:34:04','2026-01-19 03:34:04'),(121,15,'<p>Have you had a significant injury to your head or neck? Have you ever had radiation therapy to your head or neck?</p>','Female','[{\"answer\":\"Yes, I\\u2019ve had an injury or radiation.\",\"next_question_id\":\"false\"},{\"answer\":\"Nope, no injury and no radiation.\",\"next_question_id\":\"false\"}]','4',1,'2026-01-19 03:34:04','2026-01-19 03:34:04'),(122,15,'<p>Do you take any medications regularly?</p>','Female','[{\"answer\":\"Yes, I do take medications regularly.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I don\\u2019t take any medications regularly.\",\"next_question_id\":\"124\"}]','5',1,'2026-01-19 03:34:04','2026-01-19 03:34:04'),(123,15,'<p>Do you have diabetes?</p>','Female','[{\"answer\":\"Yes, I do have diabetes.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I don\\u2019t have diabetes.\",\"next_question_id\":\"false\"}]','6',1,'2026-01-19 03:34:04','2026-01-19 03:34:04'),(124,15,'<p>Do you think you may be dehydrated?</p>','Female','[{\"answer\":\"Yes, I think I may be dehydrated.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I don\\u2019t think I\\u2019m dehydrated.\",\"next_question_id\":\"false\"}]','7',1,'2026-01-19 03:34:04','2026-01-19 03:34:04'),(125,16,'<p>Which of the following descriptions applies to your skin?</p>','Female','[{\"answer\":\"My skin is only dry and\\/or flaky.\",\"next_question_id\":\"126\"}]','1',1,'2026-01-19 03:37:14','2026-01-19 03:37:14'),(126,16,'<p>Do you drink enough fluids each day?</p>','Female','[{\"answer\":\"Yes, I think I drink enough fluid every day.\",\"next_question_id\":\"127\"},{\"answer\":\"No, I don\'t think I drink enough fluids.\",\"next_question_id\":\"false\"}]','2',1,'2026-01-19 03:37:14','2026-01-19 03:37:14'),(127,16,'<p>Is the weather dry where you live?</p>','Female','[{\"answer\":\"Yes, it is currently dry.\",\"next_question_id\":\"128\"},{\"answer\":\"No, the weather is not dry.\",\"next_question_id\":\"129\"}]','3',1,'2026-01-19 03:37:14','2026-01-19 03:37:14'),(128,16,'<p>Do you frequently take hot baths or showers?</p>','Female','[{\"answer\":\"Yes, I often take hot baths or showers.\",\"next_question_id\":\"130\"},{\"answer\":\"No, I don\'t take hot baths\\/showers frequently.\",\"next_question_id\":\"131\"}]','4',1,'2026-01-19 03:37:14','2026-01-19 03:37:14'),(129,16,'<p>Do you also wash your hands frequently?</p>','Female','[{\"answer\":\"Yes, I wash my hands often.\",\"next_question_id\":\"132\"},{\"answer\":\"No, I don\'t wash hands excessively.\",\"next_question_id\":\"133\"}]','5',1,'2026-01-19 03:37:14','2026-01-19 03:37:14'),(130,16,'<p>Have you ever had a thyroid problem?</p>','Female','[{\"answer\":\"Yes, I have had a thyroid problem.\",\"next_question_id\":\"134\"},{\"answer\":\"No, not that I am aware of.\",\"next_question_id\":\"135\"}]','6',1,'2026-01-19 03:37:14','2026-01-19 03:37:14'),(131,16,'<p>Are you currently taking thyroid pills?</p>','Female','[{\"answer\":\"Yes, I am taking thyroid pills.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I am not taking thyroid pills.\",\"next_question_id\":\"136\"}]','7',1,'2026-01-19 03:37:14','2026-01-19 03:37:14'),(132,16,'<p>Do you have diabetes?</p>','Female','[{\"answer\":\"Yes, I have diabetes.\",\"next_question_id\":\"137\"},{\"answer\":\"No, I have not been diagnosed with diabetes.\",\"next_question_id\":\"false\"}]','8',1,'2026-01-19 03:37:14','2026-01-19 03:37:14'),(133,16,'<p>Are you able to keep your blood sugar under good control?</p>','Female','[{\"answer\":\"Yes, my blood sugar is under control.\",\"next_question_id\":\"false\"},{\"answer\":\"No, my blood sugar is higher than it should be.\",\"next_question_id\":\"false\"},{\"answer\":\"I\\u2019m not sure.\",\"next_question_id\":\"false\"}]','9',1,'2026-01-19 03:37:14','2026-01-19 03:37:14'),(134,16,'<p>The more common symptoms of fatigue, dry mouth, urinating frequently and increased thirst. Do you have any of these symptoms in addition to dry skin?</p>','Female','[{\"answer\":\"Yes, I do.\",\"next_question_id\":\"false\"},{\"answer\":\"Nope, just the dry skin.\",\"next_question_id\":\"false\"}]','10',1,'2026-01-19 03:37:14','2026-01-19 03:37:14'),(135,17,'<p>Do you see any redness or swelling on the outside part of the ear?</p>','Female','[{\"answer\":\"Yes, the outside of my ear is red and\\/or swollen.\",\"next_question_id\":\"false\"},{\"answer\":\"No, the outside of my ear is not red or swollen.\",\"next_question_id\":\"136\"}]','1',1,'2026-01-19 03:41:03','2026-01-19 03:41:03'),(136,17,'<p>Do you have one or more of the following symptoms?</p><ul><li>Feeling unwell</li><li>Fever</li><li>Nasal congestion or other cold symptoms</li><li>Pain when you tug on your earlobe.</li></ul>','Female','[{\"answer\":\"Yes, I have one or more of these symptoms.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I don\\u2019t have these other symptoms.\",\"next_question_id\":\"137\"}]','2',1,'2026-01-19 03:41:03','2026-01-19 03:41:03'),(137,17,'<p>Are you feeling pressure in your ear, rather than pain?</p>','Female','[{\"answer\":\"Yes, it feels like pressure in my ear.\",\"next_question_id\":\"138\"},{\"answer\":\"No, there is more pain than pressure.\",\"next_question_id\":\"139\"}]','3',1,'2026-01-19 03:41:03','2026-01-19 03:41:03'),(138,17,'<p>Is your nose congested?</p>','Female','[{\"answer\":\"Yes, my nose is congested.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I am not congested.\",\"next_question_id\":\"false\"}]','4',1,'2026-01-19 03:41:03','2026-01-19 03:41:03'),(139,17,'<p>Do you have new hearing loss associated with the pain?</p>','Female','[{\"answer\":\"Yes, I have new hearing loss.\",\"next_question_id\":\"false\"},{\"answer\":\"No, my hearing has not changed.\",\"next_question_id\":\"140\"}]','5',1,'2026-01-19 03:41:03','2026-01-19 03:41:03'),(140,17,'<p>Do you think you may have a problem with your jaw, teeth or gums?</p>','Female','[{\"answer\":\"Yes, this sounds like my problem.\",\"next_question_id\":\"false\"},{\"answer\":\"No, my teeth, gums and jaw are fine.\",\"next_question_id\":\"141\"}]','6',1,'2026-01-19 03:41:03','2026-01-19 03:41:03'),(141,17,'<p>Do you have a rash on your scalp or face?</p>','Female','[{\"answer\":\"Yes, I have a rash.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I do not have a rash.\",\"next_question_id\":\"false\"}]','7',1,'2026-01-19 03:41:03','2026-01-19 03:41:03'),(142,18,'<p>When your cough began, did you have any other symptoms that suggest that you had a cold, bronchitis or a viral illness?</p>','Female','[{\"answer\":\"Yes, I had some or all of these symptoms.\",\"next_question_id\":\"143\"},{\"answer\":\"No, I did not have symptoms of a cold or viral illness.\",\"next_question_id\":\"false\"}]','1',1,'2026-01-19 03:44:20','2026-01-19 03:44:20'),(143,18,'<p>Are you currently smoking or did you quit smoking within the past month?</p>','Female','[{\"answer\":\"Yes, I am a current smoker or quit recently.\",\"next_question_id\":\"144\"},{\"answer\":\"No, I am not a smoker and haven\'t quit recently.\",\"next_question_id\":\"false\"}]','2',1,'2026-01-19 03:44:20','2026-01-19 03:44:20'),(144,18,'<p>Do you sometimes make a wheezing noise or feel short of breath?</p>','Female','[{\"answer\":\"Yes, I do wheeze or feel short of breath.\",\"next_question_id\":\"145\"},{\"answer\":\"No, I don\\u2019t wheeze or feel short of breath.\",\"next_question_id\":\"false\"}]','3',1,'2026-01-19 03:44:20','2026-01-19 03:44:20'),(145,18,'<p>Do you have a recurring sour taste in your mouth, or do you frequently notice burning pain (called heartburn) behind your breastbone (sternum)?</p>','Female','[{\"answer\":\"Yes, I have symptoms that suggest acid reflux.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I don\\u2019t have acid reflux symptoms.\",\"next_question_id\":\"false\"}]','4',1,'2026-01-19 03:44:20','2026-01-19 03:44:20'),(146,18,'<p>Are you short of breath, or do you feel out of breath after minimal activity?</p>','Female','[{\"answer\":\"Yes, I am short of breath or get out of breath easily.\",\"next_question_id\":\"false\"},{\"answer\":\"No, I am not short of breath.\",\"next_question_id\":\"false\"}]','5',1,'2026-01-19 03:44:20','2026-01-19 03:44:20'),(147,28,'<p>Have you coughed up any blood?</p>','Female','[{\"answer\":\"Yes\",\"next_question_id\":false},{\"answer\":\"No\",\"next_question_id\":false}]','2',1,'2026-10-19 00:06:19','2026-10-19 00:06:19'),(148,28,'<p>How long have you had the cough?</p>','Female','[{\"answer\":\"Less than three weeks\",\"next_question_id\":false},{\"answer\":\"More than three weeks\",\"next_question_id\":147}]','1',1,'2026-10-19 00:07:07','2026-10-19 00:07:07');
/*!40000 ALTER TABLE `questions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `record_comments`
--

DROP TABLE IF EXISTS `record_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `record_comments` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `userid` bigint(20) unsigned NOT NULL,
  `recordid` bigint(20) unsigned NOT NULL,
  `description` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `record_comments_userid_foreign` (`userid`),
  KEY `record_comments_recordid_foreign` (`recordid`),
  CONSTRAINT `record_comments_recordid_foreign` FOREIGN KEY (`recordid`) REFERENCES `records` (`id`),
  CONSTRAINT `record_comments_userid_foreign` FOREIGN KEY (`userid`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `record_comments`
--

LOCK TABLES `record_comments` WRITE;
/*!40000 ALTER TABLE `record_comments` DISABLE KEYS */;
INSERT INTO `record_comments` VALUES (1,1,1,'Take rest for 2 days at least','2026-07-09 02:19:18','2026-07-09 02:19:18'),(14,4,1,'No known allergies','2026-01-29 01:07:20','2026-01-29 01:07:20'),(15,1,2,'Ravi: please collect a sputum sample at Thursday’s visit.','2026-10-19 00:13:40','2026-10-19 00:13:40');
/*!40000 ALTER TABLE `record_comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `record_diagnoses`
--

DROP TABLE IF EXISTS `record_diagnoses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `record_diagnoses` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `recordid` bigint(20) unsigned NOT NULL,
  `diagnosis` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `record_diagnoses_recordid_foreign` (`recordid`),
  CONSTRAINT `record_diagnoses_recordid_foreign` FOREIGN KEY (`recordid`) REFERENCES `records` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `record_diagnoses`
--

LOCK TABLES `record_diagnoses` WRITE;
/*!40000 ALTER TABLE `record_diagnoses` DISABLE KEYS */;
/*!40000 ALTER TABLE `record_diagnoses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `record_prescriptions`
--

DROP TABLE IF EXISTS `record_prescriptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `record_prescriptions` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `recordid` bigint(20) unsigned NOT NULL,
  `medicine_name` varchar(255) DEFAULT NULL,
  `dosage` varchar(255) DEFAULT NULL,
  `frequency` varchar(255) DEFAULT NULL,
  `instructions` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `record_prescriptions_recordid_foreign` (`recordid`),
  CONSTRAINT `record_prescriptions_recordid_foreign` FOREIGN KEY (`recordid`) REFERENCES `records` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `record_prescriptions`
--

LOCK TABLES `record_prescriptions` WRITE;
/*!40000 ALTER TABLE `record_prescriptions` DISABLE KEYS */;
INSERT INTO `record_prescriptions` VALUES (1,1,'Keterol DT','1','1-1','take it with warm milk','2026-07-09 02:18:56','2026-07-09 02:18:56'),(2,2,'Dextromethorphan Syrup','10 ml','Three times a day','Take after meals for five days.','2026-10-19 00:13:20','2026-10-19 00:13:20');
/*!40000 ALTER TABLE `record_prescriptions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `records`
--

DROP TABLE IF EXISTS `records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `records` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `patientid` bigint(20) unsigned NOT NULL,
  `doctorid` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`doctorid`)),
  `gpid` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`gpid`)),
  `volunteerid` bigint(20) unsigned DEFAULT NULL,
  `projectid` bigint(20) unsigned DEFAULT NULL,
  `programid` bigint(20) unsigned DEFAULT NULL,
  `medicineid` longtext DEFAULT NULL,
  `record_type` varchar(255) DEFAULT NULL,
  `symptom_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`symptom_ids`)),
  `question_summary` longtext DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `attachments` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`attachments`)),
  `status` enum('draft','submitted','reviewed') NOT NULL DEFAULT 'draft',
  `patient_status` varchar(255) DEFAULT NULL,
  `submitted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `records_patientid_index` (`patientid`),
  KEY `records_projectid_index` (`projectid`),
  KEY `records_programid_index` (`programid`),
  KEY `records_volunteerid_index` (`volunteerid`),
  KEY `records_created_at_index` (`created_at`),
  CONSTRAINT `records_patientid_foreign` FOREIGN KEY (`patientid`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `records_programid_foreign` FOREIGN KEY (`programid`) REFERENCES `programs` (`id`) ON DELETE SET NULL,
  CONSTRAINT `records_projectid_foreign` FOREIGN KEY (`projectid`) REFERENCES `projects` (`id`) ON DELETE SET NULL,
  CONSTRAINT `records_volunteerid_foreign` FOREIGN KEY (`volunteerid`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `records`
--

LOCK TABLES `records` WRITE;
/*!40000 ALTER TABLE `records` DISABLE KEYS */;
INSERT INTO `records` VALUES (1,1,'[\"2\"]','[\"3\"]',4,1,1,'[\"4\",\"5\",\"6\", \"[other:[\'abc, xyz\']\"]','Demo Record',NULL,NULL,NULL,'[]','reviewed','Video call Scheduled',NULL,'2026-01-29 01:09:26','2026-07-09 02:18:08',NULL),(2,2,'[\"2\"]','[\"7\"]',8,2,2,'[\"9\"]','Follow-up consultation',NULL,NULL,'Productive cough for four weeks, evening fever. Chest clear. Rule out TB: sputum test requested.','[]','draft','Medicine Prescribed',NULL,'2026-10-19 00:12:47','2026-10-19 00:12:47',NULL);
/*!40000 ALTER TABLE `records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_has_permissions`
--

DROP TABLE IF EXISTS `role_has_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) unsigned NOT NULL,
  `role_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `role_has_permissions_role_id_foreign` (`role_id`),
  CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_has_permissions`
--

LOCK TABLES `role_has_permissions` WRITE;
/*!40000 ALTER TABLE `role_has_permissions` DISABLE KEYS */;
INSERT INTO `role_has_permissions` VALUES (1,1),(1,3),(2,1),(2,3),(3,1),(3,3),(4,1),(4,3),(5,1),(5,3),(6,1),(6,3),(7,1),(7,3),(8,1),(8,3),(9,1),(9,3),(10,1),(10,3),(11,1),(11,3),(12,1),(12,3),(13,1),(13,3),(14,1),(14,3),(15,1),(15,3),(16,1),(16,3),(17,1),(17,3),(18,1),(18,3),(19,1),(19,3),(20,1),(20,3),(21,1),(21,3),(22,1),(22,3),(23,1),(23,3),(24,1),(24,3),(25,1),(25,3),(26,1),(26,3),(27,1),(27,3),(28,1),(28,3),(29,1),(29,3),(30,1),(30,3),(31,1),(31,3),(32,1),(32,3),(33,1),(33,3),(34,1),(34,3),(35,1),(35,3),(36,1),(36,3),(37,1),(37,3),(38,1),(38,3),(39,1),(39,3),(40,1),(40,3),(41,1),(41,3),(42,1),(42,3),(43,1),(43,3),(44,1),(44,3),(45,1),(45,3),(46,1),(46,3),(47,1),(47,3),(48,1),(48,3),(49,1),(49,3),(50,1),(50,3),(51,1),(51,3),(52,1),(52,3),(53,1),(53,3),(54,1),(54,3),(55,1),(55,3),(56,1),(56,3),(57,1),(57,3),(58,1),(58,3),(59,1),(59,3),(60,1),(60,3),(61,1),(61,3),(62,1),(62,3),(63,1),(63,3),(64,1),(64,3),(65,1),(65,3),(66,1),(66,3),(67,1),(67,3),(68,1),(68,3),(69,1),(69,3),(70,1),(70,3),(71,1),(71,3),(72,1),(72,3),(73,1),(73,3),(74,1),(74,3),(75,1),(75,3),(76,1),(76,3),(77,1),(77,3),(78,1),(78,3),(79,1),(79,3),(80,1),(80,3),(81,1),(81,3),(82,1),(82,3),(83,1),(83,3),(84,1),(84,3),(85,1),(85,3),(85,5),(86,1),(86,3),(86,5),(87,1),(87,3),(87,5),(88,1),(88,3),(88,5),(89,1),(89,3),(89,5),(90,1),(90,3),(90,5),(91,1),(91,3),(91,5),(92,1),(92,3),(92,5),(93,1),(93,3),(93,5),(94,1),(94,3),(94,5),(95,1),(95,3),(95,5),(96,1),(96,3),(96,5),(97,3),(98,3),(99,3),(100,3),(101,3),(102,3),(103,1),(103,3),(103,5),(104,1),(104,3),(104,5),(105,1),(105,3),(105,5),(106,1),(106,3),(106,5),(107,1),(107,3),(107,5),(108,1),(108,3),(108,5),(109,1),(109,3),(109,5),(110,1),(110,3),(110,5),(111,1),(111,3),(111,5),(112,1),(112,3),(112,5),(113,1),(113,3),(113,5),(114,1),(114,3),(114,5),(115,1),(115,3),(116,1),(116,3),(117,1),(117,3),(118,1),(118,3),(119,1),(119,3),(120,1),(120,3),(121,1),(121,3),(122,1),(122,3),(123,1),(123,3),(124,1),(124,3),(125,1),(125,3),(126,1),(126,3),(127,1),(127,3),(128,1),(128,3),(129,1),(129,3),(130,1),(130,3),(131,1),(131,3),(132,1),(132,3),(133,1),(133,3),(134,1),(134,3),(135,1),(135,3),(136,1),(136,3),(137,1),(137,3),(138,1),(138,3),(139,3),(140,3),(141,3),(142,3),(143,3),(144,3),(145,3),(146,3),(147,3),(148,3),(149,3),(150,3),(151,1),(151,3);
/*!40000 ALTER TABLE `role_has_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `roles` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'admin','web','2026-01-20 04:37:44','2026-01-20 04:37:44'),(2,'doctor','web','2026-01-20 04:37:53','2026-01-20 04:37:53'),(3,'super_admin','web','2026-01-20 04:45:06','2026-01-20 04:45:06'),(4,'volunteer','web','2026-01-20 04:46:47','2026-01-20 04:46:47'),(5,'gp','web','2026-01-20 04:49:17','2026-01-20 04:49:17');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `scheduled_calls`
--

DROP TABLE IF EXISTS `scheduled_calls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `scheduled_calls` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `patientid` bigint(20) unsigned NOT NULL,
  `recordid` bigint(20) unsigned NOT NULL,
  `volunteer_id` bigint(20) unsigned DEFAULT NULL,
  `assigned_gp_doctor_id` bigint(20) unsigned DEFAULT NULL,
  `schedule_date` date NOT NULL,
  `schedule_start_time` time NOT NULL,
  `schedule_end_time` time NOT NULL,
  `zoom_meeting_id` varchar(255) DEFAULT NULL,
  `zoom_join_url` varchar(255) DEFAULT NULL,
  `zoom_start_url` varchar(255) DEFAULT NULL,
  `room_name` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'scheduled',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `scheduled_calls_patientid_foreign` (`patientid`),
  KEY `scheduled_calls_volunteer_id_foreign` (`volunteer_id`),
  KEY `scheduled_calls_assigned_gp_doctor_id_foreign` (`assigned_gp_doctor_id`),
  KEY `scheduled_calls_recordid_index` (`recordid`),
  KEY `scheduled_calls_schedule_date_index` (`schedule_date`),
  CONSTRAINT `scheduled_calls_assigned_gp_doctor_id_foreign` FOREIGN KEY (`assigned_gp_doctor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `scheduled_calls_patientid_foreign` FOREIGN KEY (`patientid`) REFERENCES `patients` (`id`) ON DELETE CASCADE,
  CONSTRAINT `scheduled_calls_recordid_foreign` FOREIGN KEY (`recordid`) REFERENCES `records` (`id`) ON DELETE CASCADE,
  CONSTRAINT `scheduled_calls_volunteer_id_foreign` FOREIGN KEY (`volunteer_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `scheduled_calls`
--

LOCK TABLES `scheduled_calls` WRITE;
/*!40000 ALTER TABLE `scheduled_calls` DISABLE KEYS */;
INSERT INTO `scheduled_calls` VALUES (5,1,1,4,3,'2026-07-30','13:00:00','14:00:00',NULL,NULL,NULL,'xyz','scheduled','2026-07-09 02:18:03','2026-07-09 02:18:03'),(6,2,2,8,7,'2026-10-22','10:30:00','10:50:00',NULL,NULL,NULL,'Asha Patil · cough review','scheduled','2026-10-19 00:15:36','2026-10-19 00:15:36');
/*!40000 ALTER TABLE `scheduled_calls` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `specialities`
--

DROP TABLE IF EXISTS `specialities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `specialities` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `specialities`
--

LOCK TABLES `specialities` WRITE;
/*!40000 ALTER TABLE `specialities` DISABLE KEYS */;
INSERT INTO `specialities` VALUES (1,'Neurologists',1,'2026-01-02 13:44:34','2026-01-06 09:55:25'),(2,'Cardiologists',1,'2026-01-06 09:33:30','2026-01-06 09:33:30'),(3,'Dermatologists',1,'2026-01-06 09:33:38','2026-01-06 09:33:38'),(4,'Surgeons',1,'2026-01-06 09:33:57','2026-01-06 09:33:57'),(5,'Pediatricians',1,'2026-01-06 09:34:04','2026-01-06 09:34:04'),(6,'Oncologists',1,'2026-01-06 09:34:12','2026-01-06 09:34:12'),(7,'Gastroenterologists',1,'2026-01-06 09:34:20','2026-01-06 09:34:20'),(8,'Radiologists',1,'2026-01-06 09:34:34','2026-01-06 09:34:34'),(9,'Pulmonologists',1,'2026-10-19 00:02:38','2026-10-19 00:02:38');
/*!40000 ALTER TABLE `specialities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `states`
--

DROP TABLE IF EXISTS `states`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `states` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `countryid` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `states_countryid_foreign` (`countryid`),
  CONSTRAINT `states_countryid_foreign` FOREIGN KEY (`countryid`) REFERENCES `countries` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=87 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `states`
--

LOCK TABLES `states` WRITE;
/*!40000 ALTER TABLE `states` DISABLE KEYS */;
INSERT INTO `states` VALUES (1,'Andhra Pradesh',74,NULL,NULL),(2,'Arunachal Pradesh',74,NULL,NULL),(3,'Assam',74,NULL,NULL),(4,'Bihar',74,NULL,NULL),(5,'Chhattisgarh',74,NULL,NULL),(6,'Goa',74,NULL,NULL),(7,'Gujarat',74,NULL,NULL),(8,'Haryana',74,NULL,NULL),(9,'Himachal Pradesh',74,NULL,NULL),(10,'Jharkhand',74,NULL,NULL),(11,'Karnataka',74,NULL,NULL),(12,'Kerala',74,NULL,NULL),(13,'Madhya Pradesh',74,NULL,NULL),(14,'Maharashtra',74,NULL,NULL),(15,'Manipur',74,NULL,NULL),(16,'Meghalaya',74,NULL,NULL),(17,'Mizoram',74,NULL,NULL),(18,'Nagaland',74,NULL,NULL),(19,'Odisha',74,NULL,NULL),(20,'Punjab',74,NULL,NULL),(21,'Rajasthan',74,NULL,NULL),(22,'Sikkim',74,NULL,NULL),(23,'Tamil Nadu',74,NULL,NULL),(24,'Telangana',74,NULL,NULL),(25,'Tripura',74,NULL,NULL),(26,'Uttar Pradesh',74,NULL,NULL),(27,'Uttarakhand',74,NULL,NULL),(28,'West Bengal',74,NULL,NULL),(29,'Andaman and Nicobar Islands',74,NULL,NULL),(30,'Chandigarh',74,NULL,NULL),(31,'Dadra and Nagar Haveli and Daman and Diu',74,NULL,NULL),(32,'Delhi',74,NULL,NULL),(33,'Jammu and Kashmir',74,NULL,NULL),(34,'Ladakh',74,NULL,NULL),(35,'Lakshadweep',74,NULL,NULL),(36,'Puducherry',74,NULL,NULL),(37,'Alabama',186,NULL,NULL),(38,'Alaska',186,NULL,NULL),(39,'Arizona',186,NULL,NULL),(40,'Arkansas',186,NULL,NULL),(41,'California',186,NULL,NULL),(42,'Colorado',186,NULL,NULL),(43,'Connecticut',186,NULL,NULL),(44,'Delaware',186,NULL,NULL),(45,'Florida',186,NULL,NULL),(46,'Georgia',186,NULL,NULL),(47,'Hawaii',186,NULL,NULL),(48,'Idaho',186,NULL,NULL),(49,'Illinois',186,NULL,NULL),(50,'Indiana',186,NULL,NULL),(51,'Iowa',186,NULL,NULL),(52,'Kansas',186,NULL,NULL),(53,'Kentucky',186,NULL,NULL),(54,'Louisiana',186,NULL,NULL),(55,'Maine',186,NULL,NULL),(56,'Maryland',186,NULL,NULL),(57,'Massachusetts',186,NULL,NULL),(58,'Michigan',186,NULL,NULL),(59,'Minnesota',186,NULL,NULL),(60,'Mississippi',186,NULL,NULL),(61,'Missouri',186,NULL,NULL),(62,'Montana',186,NULL,NULL),(63,'Nebraska',186,NULL,NULL),(64,'Nevada',186,NULL,NULL),(65,'New Hampshire',186,NULL,NULL),(66,'New Jersey',186,NULL,NULL),(67,'New Mexico',186,NULL,NULL),(68,'New York',186,NULL,NULL),(69,'North Carolina',186,NULL,NULL),(70,'North Dakota',186,NULL,NULL),(71,'Ohio',186,NULL,NULL),(72,'Oklahoma',186,NULL,NULL),(73,'Oregon',186,NULL,NULL),(74,'Pennsylvania',186,NULL,NULL),(75,'Rhode Island',186,NULL,NULL),(76,'South Carolina',186,NULL,NULL),(77,'South Dakota',186,NULL,NULL),(78,'Tennessee',186,NULL,NULL),(79,'Texas',186,NULL,NULL),(80,'Utah',186,NULL,NULL),(81,'Vermont',186,NULL,NULL),(82,'Virginia',186,NULL,NULL),(83,'Washington',186,NULL,NULL),(84,'West Virginia',186,NULL,NULL),(85,'Wisconsin',186,NULL,NULL),(86,'Wyoming',186,NULL,NULL);
/*!40000 ALTER TABLE `states` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `symptoms`
--

DROP TABLE IF EXISTS `symptoms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `symptoms` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `body_section_id` bigint(20) unsigned NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `tag` varchar(255) DEFAULT NULL,
  `iscritical` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `symptoms_body_section_id_foreign` (`body_section_id`),
  CONSTRAINT `symptoms_body_section_id_foreign` FOREIGN KEY (`body_section_id`) REFERENCES `body_sections` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `symptoms`
--

LOCK TABLES `symptoms` WRITE;
/*!40000 ALTER TABLE `symptoms` DISABLE KEYS */;
INSERT INTO `symptoms` VALUES (1,'Forgetfulness Memory Loss',1,1,'head-neck',0,'2026-01-15 03:51:29','2026-01-15 03:51:29'),(2,'Hair Loss in Women',1,1,'head-neck',0,'2026-01-15 03:51:29','2026-01-15 03:51:29'),(3,'Headache',1,1,'head-neck',0,'2026-01-15 03:51:29','2026-01-15 03:51:29'),(4,'Headache in Pregnancy',1,1,'head-neck',0,'2026-01-15 03:51:29','2026-01-15 03:51:29'),(5,'Jaw, Gum, or Tooth Pain',1,1,'head-neck',0,'2026-01-15 03:51:29','2026-01-15 03:51:29'),(6,'Lightheaded with Standing',1,1,'head-neck',0,'2026-01-15 03:51:29','2026-01-15 03:51:29'),(7,'Neck Pain',2,1,'head-neck',0,'2026-01-15 03:51:29','2026-01-15 03:51:29'),(8,'New Onset Dizziness',1,1,'head-neck',0,'2026-01-15 03:51:29','2026-01-15 03:51:29'),(9,'Swollen Glands',2,1,'head-neck',0,'2026-01-15 03:51:29','2026-01-15 03:51:29'),(10,'Dry Eyes and Mouth',1,1,'head-neck',0,'2026-01-15 03:51:29','2026-01-15 03:51:29'),(11,'Eye Discharge',1,1,'head-neck',0,'2026-01-15 03:51:29','2026-01-15 03:51:29'),(12,'Pain in the Eye',1,1,'head-neck',0,'2026-01-15 03:51:29','2026-01-19 03:15:42'),(13,'Problems With Vision',1,1,'head-neck',0,'2026-01-15 03:51:29','2026-01-19 03:23:39'),(14,'Coughs and Colds',1,1,'head-neck',0,'2026-01-15 03:51:29','2026-01-19 03:29:36'),(15,'Dry Mouth and Excessive Thirst',10,1,'general',0,'2026-01-15 03:51:29','2026-01-19 03:35:09'),(16,'Dry Skin',1,1,'head-neck',0,'2026-01-15 03:51:29','2026-01-19 03:35:55'),(17,'Earache in Adults',8,1,'skin-hair',0,'2026-01-15 03:51:29','2026-01-19 03:39:01'),(18,'Persistent Cough',6,1,'muscles-joints',0,'2026-01-15 03:51:29','2026-01-19 03:42:14'),(19,'Smell and Taste Loss',8,1,'skin-hair',0,'2026-01-15 03:51:29','2026-01-19 03:45:20'),(20,'Hot Flashes',10,1,'general',0,'2026-01-15 03:51:29','2026-01-15 03:51:29'),(21,'Imbalance',9,1,'nervous-system',0,'2026-01-15 03:51:29','2026-01-15 03:51:29'),(22,'Insomnia',9,1,'nervous-system',0,'2026-01-15 03:51:29','2026-01-15 03:51:29'),(23,'Itching Without Rash',8,1,'skin-hair',0,'2026-01-15 03:51:29','2026-01-15 03:51:29'),(24,'Jaundice in Adults',5,1,'abdomen-digestive',0,'2026-01-15 03:51:29','2026-01-15 03:51:29'),(25,'Numbness or Tingling',9,1,'nervous-system',0,'2026-01-15 03:51:29','2026-01-15 03:51:29'),(26,'Unexplained Weight Gain',10,1,'general',0,'2026-01-15 03:51:29','2026-01-15 03:51:29'),(27,'Unintentional Weight Loss',10,1,'general',0,'2026-01-15 03:51:29','2026-01-15 03:51:29'),(28,'Chronic Cough',3,1,'respiratory',0,'2026-10-19 00:03:20','2026-10-19 00:03:20');
/*!40000 ALTER TABLE `symptoms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_schedules`
--

DROP TABLE IF EXISTS `user_schedules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_schedules` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `userid` bigint(20) unsigned NOT NULL,
  `weekname` varchar(255) NOT NULL,
  `ismorning` tinyint(1) NOT NULL DEFAULT 0,
  `isafternoon` tinyint(1) NOT NULL DEFAULT 0,
  `isevening` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_schedules_userid_foreign` (`userid`),
  CONSTRAINT `user_schedules_userid_foreign` FOREIGN KEY (`userid`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_schedules`
--

LOCK TABLES `user_schedules` WRITE;
/*!40000 ALTER TABLE `user_schedules` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_schedules` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `two_factor_secret` text DEFAULT NULL,
  `two_factor_recovery_codes` text DEFAULT NULL,
  `two_factor_confirmed_at` timestamp NULL DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `nextkin` varchar(255) DEFAULT NULL,
  `mobile` varchar(255) DEFAULT NULL,
  `nlnumber` varchar(255) DEFAULT NULL,
  `proofid` varchar(255) DEFAULT NULL,
  `isactive` tinyint(1) NOT NULL DEFAULT 1,
  `doctorid` longtext DEFAULT NULL,
  `gender` varchar(255) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Super admin','admin@example.com','$2y$12$vPoPVyIbmaJaM.8A58HwIuo6ui262FHiaAqoy09hV56i4sA0pfl36',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,'2026-01-15 03:33:45','2026-01-20 05:11:21',NULL),(2,'Dr. Naresh Trehan','doctor@example.com','$2y$12$Qz74u9Vn9PXzr6Q9dhJbZ.mHzEfJxF7ZY0jOKyanTZ2wnqfarkpXO',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,'Male',NULL,NULL,'2026-01-15 03:33:45','2026-01-29 01:08:41',NULL),(3,'gp','gp@example.com','$2y$12$yhFaQb53fGs9jTN8139iP./LhU5wPqFcaLAMUpsmSM3b5nEmQz2FO',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,'2026-01-15 03:33:46','2026-01-20 04:49:59',NULL),(4,'Mayuresh Mhatre','mayuresh.mhatre@conexus-ns.com','$2y$12$vKeZDU7296NTqW06hN0j9.NclgivcuF2jQzIV64/E/k2Xnda2UDH.',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,'[\"2\",\"5\",\"3\"]','Male',NULL,NULL,'2026-01-15 03:48:04','2026-01-28 08:02:10',NULL),(5,'Mayuresh Mhatre 49','mayuresh.mhatre49@conexus-ns.com','$2y$12$uhCis739RiTLSbmDF6N/sOz9AdP159aFVgHzHjy7t6UDtb.1HNSim',NULL,NULL,NULL,'At. post Dhokawade, Alibaug, Raigad, Maharashtra 402201',NULL,'8329013368','3214577','8787',1,NULL,'Male',NULL,NULL,'2026-01-15 23:53:34','2026-02-02 06:10:44',NULL),(6,'Admin','test@admin.com','$2y$12$w9mFxGUkkFt/uKRU1iGDVeuFGAlBQvJ94EB9mRXtfwPvdf01ypqQO',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,'[]',NULL,NULL,NULL,'2026-01-20 05:06:42','2026-01-20 05:06:42',NULL),(7,'Dr. Meera Joshi','meera.joshi@demo.healthapp.test','$2y$12$R33wuKBUpmLs48aRopcbQu6z3169JKciJwzQDyWpcczyH5hpCPIba',NULL,NULL,NULL,NULL,NULL,'9820054321',NULL,NULL,1,'[]',NULL,NULL,NULL,'2026-10-18 23:55:27','2026-10-18 23:55:27',NULL),(8,'Ravi Kulkarni','ravi.kulkarni@demo.healthapp.test','$2y$12$HUQLu/mCWoC1kSMDXNTh9OlWW0D7EzGBkSaqPn8XVrfGyIfybJRlO',NULL,NULL,NULL,NULL,NULL,'9820012345',NULL,NULL,1,'[\"7\"]',NULL,NULL,NULL,'2026-10-18 23:56:00','2026-10-18 23:56:00',NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'happ_demo'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-10-19 11:17:18
