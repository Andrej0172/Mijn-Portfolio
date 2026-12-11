-- MySQL dump 10.13  Distrib 8.4.7, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: jamin_magazijn
-- ------------------------------------------------------
-- Server version	8.4.7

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
-- Current Database: `jamin_magazijn`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `jamin_magazijn` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `jamin_magazijn`;

--
-- Table structure for table `allergeen`
--

DROP TABLE IF EXISTS `allergeen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `allergeen` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `Naam` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Omschrijving` varchar(250) COLLATE utf8mb4_unicode_ci NOT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `DatumGewijzigd` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `allergeen`
--

LOCK TABLES `allergeen` WRITE;
/*!40000 ALTER TABLE `allergeen` DISABLE KEYS */;
INSERT INTO `allergeen` VALUES (1,'Gluten','Dit product bevat gluten',_binary '',NULL,'2026-12-10 12:40:17.034884','2026-12-10 12:40:17.034887'),(2,'Gelatine','Dit product bevat gelatine',_binary '',NULL,'2026-12-10 12:40:17.034916','2026-12-10 12:40:17.034916'),(3,'AZO-Kleurstof','Dit product bevat AZO-kleurstoffen',_binary '',NULL,'2026-12-10 12:40:17.034928','2026-12-10 12:40:17.034928'),(4,'Lactose','Dit product bevat lactose',_binary '',NULL,'2026-12-10 12:40:17.034932','2026-12-10 12:40:17.034932'),(5,'Soja','Dit product bevat soja',_binary '',NULL,'2026-12-10 12:40:17.034934','2026-12-10 12:40:17.034934');
/*!40000 ALTER TABLE `allergeen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
INSERT INTO `cache` VALUES ('laravel-cache-medewerker@jamin.nl|127.0.0.1','i:1;',1796904218),('laravel-cache-medewerker@jamin.nl|127.0.0.1:timer','i:1796904218;',1796904218);
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact`
--

DROP TABLE IF EXISTS `contact`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `Straat` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Huisnummer` varchar(6) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Postcode` varchar(6) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Stad` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `DatumGewijzigd` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact`
--

LOCK TABLES `contact` WRITE;
/*!40000 ALTER TABLE `contact` DISABLE KEYS */;
INSERT INTO `contact` VALUES (1,'Van Gilslaan','34','1045CB','Hilvarenbeek',_binary '',NULL,'2026-12-10 12:40:17.047113','2026-12-10 12:40:17.047116'),(2,'Den Dolderpad','2','1067RC','Utrecht',_binary '',NULL,'2026-12-10 12:40:17.047149','2026-12-10 12:40:17.047149'),(3,'Fredo Raalteweg','257','1236OP','Nijmegen',_binary '',NULL,'2026-12-10 12:40:17.047163','2026-12-10 12:40:17.047163'),(4,'Bertrand Russellhof','21','2034AP','Den Haag',_binary '',NULL,'2026-12-10 12:40:17.047168','2026-12-10 12:40:17.047169'),(5,'Leon van Bonstraat','213','145XC','Lunteren',_binary '',NULL,'2026-12-10 12:40:17.047173','2026-12-10 12:40:17.047173'),(6,'Bea van Lingenlaan','234','2197FG','Sint Pancras',_binary '',NULL,'2026-12-10 12:40:17.047177','2026-12-10 12:40:17.047177');
/*!40000 ALTER TABLE `contact` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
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
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `leverancier`
--

DROP TABLE IF EXISTS `leverancier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `leverancier` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `Naam` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ContactPersoon` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `LeverancierNummer` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Mobiel` varchar(12) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ContactId` tinyint unsigned DEFAULT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `DatumGewijzigd` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`Id`),
  UNIQUE KEY `UQ_Leverancier_LeverancierNummer` (`LeverancierNummer`),
  KEY `FK_Leverancier_ContactId_Contact_Id` (`ContactId`),
  CONSTRAINT `FK_Leverancier_ContactId_Contact_Id` FOREIGN KEY (`ContactId`) REFERENCES `contact` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `leverancier`
--

LOCK TABLES `leverancier` WRITE;
/*!40000 ALTER TABLE `leverancier` DISABLE KEYS */;
INSERT INTO `leverancier` VALUES (1,'Venco','Bert van Linge','L1029384719','06-28493827',1,_binary '',NULL,'2026-12-10 12:40:17.070726','2026-12-10 12:40:17.070729'),(2,'Astra Sweets','Jasper del Monte','L1029284315','06-39398734',2,_binary '',NULL,'2026-12-10 12:40:17.070754','2026-12-10 12:40:17.070754'),(3,'Haribo','Sven Stalman','L1029324748','06-24383291',3,_binary '',NULL,'2026-12-10 12:40:17.070768','2026-12-10 12:40:17.070768'),(4,'Basset','Joyce Stelterberg','L1023845773','06-48293823',4,_binary '',NULL,'2026-12-10 12:40:17.070774','2026-12-10 12:40:17.070774'),(5,'De Bron','Remco Veenstra','L1023857736','06-34291234',5,_binary '',NULL,'2026-12-10 12:40:17.070779','2026-12-10 12:40:17.070780'),(6,'Quality Street','Johan Nooij','L1029234586','06-23458456',6,_binary '',NULL,'2026-12-10 12:40:17.070784','2026-12-10 12:40:17.070785'),(7,'Hom Ken Food','Hom Ken','L1029234599','06-23458477',NULL,_binary '',NULL,'2026-12-10 12:40:17.070790','2026-12-10 12:40:17.070790');
/*!40000 ALTER TABLE `leverancier` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `magazijn`
--

DROP TABLE IF EXISTS `magazijn`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `magazijn` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `ProductId` tinyint unsigned NOT NULL,
  `VerpakkingsEenheid` decimal(5,2) unsigned NOT NULL,
  `AantalAanwezig` smallint unsigned DEFAULT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `DatumGewijzigd` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`Id`),
  KEY `FK_Magazijn_ProductId_Product_Id` (`ProductId`),
  CONSTRAINT `FK_Magazijn_ProductId_Product_Id` FOREIGN KEY (`ProductId`) REFERENCES `product` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `magazijn`
--

LOCK TABLES `magazijn` WRITE;
/*!40000 ALTER TABLE `magazijn` DISABLE KEYS */;
INSERT INTO `magazijn` VALUES (1,1,5.00,453,_binary '',NULL,'2026-12-10 12:40:17.093903','2026-12-10 12:40:17.093905'),(2,2,2.50,400,_binary '',NULL,'2026-12-10 12:40:17.093931','2026-12-10 12:40:17.093931'),(3,3,5.00,1,_binary '',NULL,'2026-12-10 12:40:17.093942','2026-12-10 12:40:17.093942'),(4,4,1.00,800,_binary '',NULL,'2026-12-10 12:40:17.093946','2026-12-10 12:40:17.093946'),(5,5,3.00,234,_binary '',NULL,'2026-12-10 12:40:17.093950','2026-12-10 12:40:17.093950'),(6,6,2.00,345,_binary '',NULL,'2026-12-10 12:40:17.093953','2026-12-10 12:40:17.093953'),(7,7,1.00,795,_binary '',NULL,'2026-12-10 12:40:17.093957','2026-12-10 12:40:17.093957'),(8,8,10.00,233,_binary '',NULL,'2026-12-10 12:40:17.093960','2026-12-10 12:40:17.093960'),(9,9,2.50,123,_binary '',NULL,'2026-12-10 12:40:17.093964','2026-12-10 12:40:17.093964'),(10,10,3.00,NULL,_binary '',NULL,'2026-12-10 12:40:17.093967','2026-12-10 12:40:17.093967'),(11,11,2.00,367,_binary '',NULL,'2026-12-10 12:40:17.093971','2026-12-10 12:40:17.093971'),(12,12,1.00,467,_binary '',NULL,'2026-12-10 12:40:17.093974','2026-12-10 12:40:17.093974'),(13,13,5.00,20,_binary '',NULL,'2026-12-10 12:40:17.093977','2026-12-10 12:40:17.093977');
/*!40000 ALTER TABLE `magazijn` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_09_13_185458_create_roles_table',1),(5,'2026_09_13_185459_add_role_id_to_users_table',1),(6,'2026_10_04_000000_import_database_jamin',1),(7,'2026_10_04_000001_add_rolenum_to_users_table',1),(8,'2026_10_04_000002_import_stored_procedures_jamin',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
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
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `Naam` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `Barcode` varchar(13) COLLATE utf8mb4_unicode_ci NOT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `DatumGewijzigd` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (1,'Mintnopjes','8719587231278',_binary '',NULL,'2026-12-10 12:40:17.023520','2026-12-10 12:40:17.023524'),(2,'Schoolkrijt','8719587326713',_binary '',NULL,'2026-12-10 12:40:17.023595','2026-12-10 12:40:17.023595'),(3,'Honingdrop','8719587327836',_binary '',NULL,'2026-12-10 12:40:17.023607','2026-12-10 12:40:17.023607'),(4,'Zure Beren','8719587321441',_binary '',NULL,'2026-12-10 12:40:17.023610','2026-12-10 12:40:17.023610'),(5,'Cola Flesjes','8719587321237',_binary '',NULL,'2026-12-10 12:40:17.023613','2026-12-10 12:40:17.023613'),(6,'Turtles','8719587322245',_binary '',NULL,'2026-12-10 12:40:17.023616','2026-12-10 12:40:17.023616'),(7,'Witte Muizen','8719587328256',_binary '',NULL,'2026-12-10 12:40:17.023618','2026-12-10 12:40:17.023618'),(8,'Reuzen Slangen','8719587325641',_binary '',NULL,'2026-12-10 12:40:17.023620','2026-12-10 12:40:17.023620'),(9,'Zoute Rijen','8719587322739',_binary '',NULL,'2026-12-10 12:40:17.023623','2026-12-10 12:40:17.023623'),(10,'Winegums','8719587327527',_binary '\0',NULL,'2026-12-10 12:40:17.023626','2026-12-10 12:40:17.023626'),(11,'Drop Munten','8719587322345',_binary '',NULL,'2026-12-10 12:40:17.023628','2026-12-10 12:40:17.023628'),(12,'Kruis Drop','8719587322265',_binary '',NULL,'2026-12-10 12:40:17.023630','2026-12-10 12:40:17.023630'),(13,'Zoute Ruitjes','8719587323256',_binary '',NULL,'2026-12-10 12:40:17.023632','2026-12-10 12:40:17.023633'),(14,'Drop ninja\'s','8719587323277',_binary '',NULL,'2026-12-10 12:40:17.023635','2026-12-10 12:40:17.023635');
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productperallergeen`
--

DROP TABLE IF EXISTS `productperallergeen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productperallergeen` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `ProductId` tinyint unsigned NOT NULL,
  `AllergeenId` tinyint unsigned NOT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `DatumGewijzigd` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`Id`),
  KEY `FK_ProductPerAllergeen_ProductId_Product_Id` (`ProductId`),
  KEY `FK_ProductPerAllergeen_AllergeenId_Allergeen_Id` (`AllergeenId`),
  CONSTRAINT `FK_ProductPerAllergeen_AllergeenId_Allergeen_Id` FOREIGN KEY (`AllergeenId`) REFERENCES `allergeen` (`Id`),
  CONSTRAINT `FK_ProductPerAllergeen_ProductId_Product_Id` FOREIGN KEY (`ProductId`) REFERENCES `product` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productperallergeen`
--

LOCK TABLES `productperallergeen` WRITE;
/*!40000 ALTER TABLE `productperallergeen` DISABLE KEYS */;
INSERT INTO `productperallergeen` VALUES (1,1,2,_binary '',NULL,'2026-12-10 12:40:17.117015','2026-12-10 12:40:17.117018'),(2,1,1,_binary '',NULL,'2026-12-10 12:40:17.117043','2026-12-10 12:40:17.117044'),(3,1,3,_binary '',NULL,'2026-12-10 12:40:17.117056','2026-12-10 12:40:17.117056'),(4,3,4,_binary '',NULL,'2026-12-10 12:40:17.117061','2026-12-10 12:40:17.117061'),(5,6,5,_binary '',NULL,'2026-12-10 12:40:17.117066','2026-12-10 12:40:17.117066'),(6,9,2,_binary '',NULL,'2026-12-10 12:40:17.117070','2026-12-10 12:40:17.117070'),(7,9,5,_binary '',NULL,'2026-12-10 12:40:17.117075','2026-12-10 12:40:17.117075'),(8,10,2,_binary '',NULL,'2026-12-10 12:40:17.117079','2026-12-10 12:40:17.117079'),(9,12,4,_binary '',NULL,'2026-12-10 12:40:17.117084','2026-12-10 12:40:17.117084'),(10,13,1,_binary '',NULL,'2026-12-10 12:40:17.117088','2026-12-10 12:40:17.117088'),(11,13,4,_binary '',NULL,'2026-12-10 12:40:17.117092','2026-12-10 12:40:17.117092'),(12,13,5,_binary '',NULL,'2026-12-10 12:40:17.117096','2026-12-10 12:40:17.117096'),(13,14,5,_binary '',NULL,'2026-12-10 12:40:17.117100','2026-12-10 12:40:17.117101');
/*!40000 ALTER TABLE `productperallergeen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productperleverancier`
--

DROP TABLE IF EXISTS `productperleverancier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productperleverancier` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `LeverancierId` tinyint unsigned NOT NULL,
  `ProductId` tinyint unsigned NOT NULL,
  `DatumLevering` date NOT NULL,
  `Aantal` smallint unsigned NOT NULL,
  `DatumEerstVolgendeLevering` date DEFAULT NULL,
  `IsActief` bit(1) NOT NULL DEFAULT b'1',
  `Opmerking` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `DatumAangemaakt` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `DatumGewijzigd` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`Id`),
  KEY `FK_ProductPerLeverancier_LeverancierId_Leverancier_Id` (`LeverancierId`),
  KEY `FK_ProductPerLeverancier_ProductId_Product_Id` (`ProductId`),
  CONSTRAINT `FK_ProductPerLeverancier_LeverancierId_Leverancier_Id` FOREIGN KEY (`LeverancierId`) REFERENCES `leverancier` (`Id`),
  CONSTRAINT `FK_ProductPerLeverancier_ProductId_Product_Id` FOREIGN KEY (`ProductId`) REFERENCES `product` (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productperleverancier`
--

LOCK TABLES `productperleverancier` WRITE;
/*!40000 ALTER TABLE `productperleverancier` DISABLE KEYS */;
INSERT INTO `productperleverancier` VALUES (1,1,1,'2023-04-09',23,'2023-04-16',_binary '',NULL,'2026-12-10 12:40:17.146365','2026-12-10 12:40:17.146384'),(2,1,1,'2023-04-18',21,'2023-04-25',_binary '',NULL,'2026-12-10 12:40:17.146438','2026-12-10 12:40:17.146438'),(3,1,2,'2023-04-09',12,'2023-04-16',_binary '',NULL,'2026-12-10 12:40:17.146452','2026-12-10 12:40:17.146452'),(4,1,3,'2023-04-10',11,'2023-04-17',_binary '',NULL,'2026-12-10 12:40:17.146460','2026-12-10 12:40:17.146460'),(5,2,4,'2023-04-14',16,'2023-04-21',_binary '',NULL,'2026-12-10 12:40:17.146481','2026-12-10 12:40:17.146481'),(6,2,4,'2023-04-21',23,'2023-04-28',_binary '',NULL,'2026-12-10 12:40:17.146490','2026-12-10 12:40:17.146490'),(7,2,5,'2023-04-14',45,'2023-04-21',_binary '',NULL,'2026-12-10 12:40:17.146499','2026-12-10 12:40:17.146499'),(8,2,6,'2023-04-14',30,'2023-04-21',_binary '',NULL,'2026-12-10 12:40:17.146508','2026-12-10 12:40:17.146508'),(9,3,7,'2023-04-12',12,'2023-04-19',_binary '',NULL,'2026-12-10 12:40:17.146518','2026-12-10 12:40:17.146518'),(10,3,7,'2023-04-19',23,'2023-04-26',_binary '',NULL,'2026-12-10 12:40:17.146527','2026-12-10 12:40:17.146527'),(11,3,8,'2023-04-10',12,'2023-04-17',_binary '',NULL,'2026-12-10 12:40:17.146536','2026-12-10 12:40:17.146536'),(12,3,9,'2023-04-11',1,'2023-04-18',_binary '',NULL,'2026-12-10 12:40:17.146544','2026-12-10 12:40:17.146545'),(13,4,10,'2023-04-16',24,'2023-04-30',_binary '',NULL,'2026-12-10 12:40:17.146554','2026-12-10 12:40:17.146554'),(14,5,11,'2023-04-10',47,'2023-04-17',_binary '',NULL,'2026-12-10 12:40:17.146562','2026-12-10 12:40:17.146563'),(15,5,11,'2023-04-19',60,'2023-04-26',_binary '',NULL,'2026-12-10 12:40:17.146571','2026-12-10 12:40:17.146571'),(16,5,12,'2023-04-11',45,NULL,_binary '',NULL,'2026-12-10 12:40:17.146579','2026-12-10 12:40:17.146579'),(17,5,13,'2023-04-12',23,NULL,_binary '',NULL,'2026-12-10 12:40:17.146587','2026-12-10 12:40:17.146587'),(18,7,14,'2023-04-14',20,NULL,_binary '',NULL,'2026-12-10 12:40:17.146596','2026-12-10 12:40:17.146596');
/*!40000 ALTER TABLE `productperleverancier` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'Gebruiker','Zonder magazijntoegang','2026-12-10 10:40:17','2026-12-10 10:40:17'),(2,'Magazijnmedewerker','Mag het magazijn bekijken','2026-12-10 10:40:17','2026-12-10 10:40:17'),(3,'Administrator','Alle rechten','2026-12-10 10:40:17','2026-12-10 10:40:17'),(4,'Manager','Mag leveranciergegevens wijzigen','2026-12-10 10:40:17','2026-12-10 10:40:17');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('39lQGzsYHUPCifO2buEO4064a9DQdE7bnrYRHQpp',3,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/18.57950.2 Chrome/156.0.8078.129 Safari/537.36 MSIX','eyJfdG9rZW4iOiI3V1I4MjFIRnBBMklDcUR1Mk1ZZktYUXdaSXczdUV6N0J4R0dkV1RnIiwidXJsIjpbXSwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdDo4MDAwXC9hbGxlcmdlbmVuXC9wcm9kdWN0XC8xNFwvbGV2ZXJhbmNpZXIiLCJyb3V0ZSI6ImFsbGVyZ2VuZW4ubGV2ZXJhbmNpZXIifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI6MywicGFzc3dvcmRfaGFzaF93ZWIiOiJkNzkxOWY1MjQ5NDk3YzVlNzJmMmZmZjAwMmY5NWEzYzRkMTJjODQ3YzRhZDQyOTFhY2E2YTNmOTVmNWM2NmU3In0=',1796903056),('3Rmbn81cD1xrFBcPMwgmBoxzXTFmQmVbTKklgvpE',3,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','eyJfdG9rZW4iOiJWOVRhZW5OYWNicVcxSnVid0Y5bjdyMGQxaFVhNnh5clZPb3lUTGZMIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9sb2dpbiIsInJvdXRlIjoibG9naW4ifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI6MywicGFzc3dvcmRfaGFzaF93ZWIiOiJkNzkxOWY1MjQ5NDk3YzVlNzJmMmZmZjAwMmY5NWEzYzRkMTJjODQ3YzRhZDQyOTFhY2E2YTNmOTVmNWM2NmU3In0=',1796977595),('dQWCl0iq7emaPJTIYKDvPFATJgOOt6Hyg3pBqI0F',3,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','eyJfdG9rZW4iOiIzQzJydVI4YzlvWmdyWk9QbnRINWNWTWw5UUxXbWRRTFB6R09RNGp0IiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2FsbGVyZ2VuZW4iLCJyb3V0ZSI6ImFsbGVyZ2VuZW4ub3ZlcnppY2h0In0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjozLCJwYXNzd29yZF9oYXNoX3dlYiI6ImQ3OTE5ZjUyNDk0OTdjNWU3MmYyZmZmMDAyZjk1YTNjNGQxMmM4NDdjNGFkNDI5MWFjYTZhM2Y5NWY1YzY2ZTcifQ==',1796978390),('KYeIaZ7RIMAYvBXWwhucLonNHcezRTCiLhcLKooL',NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','eyJfdG9rZW4iOiJoa2lrMm1FOHFTU3Z3aEpITE00N09GcUFTOFBWUGU2Q1FhMm5veHhVIiwidXJsIjp7ImludGVuZGVkIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL21hZ2F6aWpuP3BhZ2U9MiJ9LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19',1796911465),('VK0sySlN7H0P4IS7WkNFJGdP6ngRqtFs4ps90dg3',3,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/18.57950.2 Chrome/156.0.8078.129 Safari/537.36 MSIX','eyJfdG9rZW4iOiI0NnQ1TTFPUnVmM1Nya3lDZ2x2WU1DZDlkMFdNd1Z3NlhMNlZsd01ZIiwidXJsIjpbXSwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdDo4MDAwXC9sb2dpbiIsInJvdXRlIjoibG9naW4ifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI6MywicGFzc3dvcmRfaGFzaF93ZWIiOiJkNzkxOWY1MjQ5NDk3YzVlNzJmMmZmZjAwMmY5NWEzYzRkMTJjODQ3YzRhZDQyOTFhY2E2YTNmOTVmNWM2NmU3In0=',1796902956),('wnqtjE2D9YoFDi4lGE84MewAqYjP9fgzzIgyOhIf',3,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Claude/18.57950.2 Chrome/156.0.8078.129 Safari/537.36 MSIX','eyJfdG9rZW4iOiJheW1jalFWSFJMTkpqYXFWbHZhV2pzelVrS0RlSjJIaE55WjRVMzM3IiwidXJsIjpbXSwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9hbGxlcmdlbmVuP3BhZ2luYT0yIiwicm91dGUiOiJhbGxlcmdlbmVuLm92ZXJ6aWNodCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjozLCJwYXNzd29yZF9oYXNoX3dlYiI6ImQ3OTE5ZjUyNDk0OTdjNWU3MmYyZmZmMDAyZjk1YTNjNGQxMmM4NDdjNGFkNDI5MWFjYTZhM2Y5NWY1YzY2ZTcifQ==',1796978828),('x2ZCW0KAKuP53qezVxldrLhEj01PSqiksf4pJqxS',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','eyJfdG9rZW4iOiJYanNJb0x2Y1dLMjVwY0dBejBvaDRBanI0VzJHQ3FLSkFVZjI5N2NnIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9tYWdhemlqbj9wYWdlPTEiLCJyb3V0ZSI6Im1hZ2F6aWpuLmluZGV4In0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjEsInBhc3N3b3JkX2hhc2hfd2ViIjoiN2QxNWVhZmNlMWUyNzlhZTJiYmU4ZWRkNTQzZDdlNTAxNTVjYjNiODJhZjI2MWM0OWZhOWEwZWJhMDlmZDBiZiJ9',1796904186);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `role_id` bigint unsigned NOT NULL DEFAULT '2',
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rolenum` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Magazijnmedewerker',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  KEY `users_role_id_foreign` (`role_id`),
  CONSTRAINT `users_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,2,'Magazijnmedewerker Jamin','magazijn@jamin.nl','2026-12-10 10:40:17','$2y$12$jPb2VQGtjr02YxNkas3URupmUtEo0ga2U874a9jdThfMLZ/8U4Jt2','Magazijnmedewerker',NULL,'2026-12-10 10:40:18','2026-12-10 10:40:18'),(2,2,'Administrator Jamin','admin@jamin.nl','2026-12-10 10:40:18','$2y$12$1EhjJ4t84DLZwBruqp9Lv.h7hDrYIfyTPkCWHy1gl8l0GyiIxus4i','Administrator',NULL,'2026-12-10 10:40:19','2026-12-10 10:40:19'),(3,2,'Manager Jamin','manager@jamin.nl','2026-12-10 10:40:19','$2y$12$ZGqgVRbQD.C0dm8Tu8UWT.rhayYOqAPIVORyAeX0yUFQZWjzS0.5q','Manager',NULL,'2026-12-10 10:40:19','2026-12-10 10:40:19'),(4,2,'Gebruiker Jamin','gebruiker@jamin.nl','2026-12-10 10:40:19','$2y$12$3fPY98iuyeDMfwHpiqIBbelIvJPgqszq4wo7jDUgE3sQILRhGHfyC','Gebruiker',NULL,'2026-12-10 10:40:19','2026-12-10 10:40:19'),(5,2,'Test Magazijnmedewerker','test@example.com','2026-12-10 10:40:19','$2y$12$lAKuoh.m6G0fd2wQ5M.DfejclYNQmtCwSBDK6MdxazmqpandBZvg.','Magazijnmedewerker',NULL,'2026-12-10 10:40:20','2026-12-10 10:40:20');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'jamin_magazijn'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_AantalAllergenenProducten` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_AantalAllergenenProducten`(IN p_AllergeenId TINYINT UNSIGNED)
BEGIN
    SELECT   COUNT(*) AS Aantal
    FROM     Product P
    JOIN     ProductPerAllergeen PPA ON PPA.ProductId = P.Id AND PPA.IsActief = 1
    JOIN     Allergeen A             ON A.Id = PPA.AllergeenId AND A.IsActief = 1
    WHERE    P.IsActief = 1
    AND      (p_AllergeenId IS NULL OR A.Id = p_AllergeenId);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_AantalLeveranciers` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_AantalLeveranciers`()
BEGIN
    SELECT   COUNT(*) AS Aantal
    FROM     Leverancier
    WHERE    IsActief = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_AlleAllergenen` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_AlleAllergenen`()
BEGIN
    SELECT   Id
            ,Naam
    FROM     Allergeen
    WHERE    IsActief = 1
    ORDER BY Naam ASC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_GeleverdeProducten` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_GeleverdeProducten`(IN p_LeverancierId TINYINT UNSIGNED)
BEGIN
    SELECT   P.Id                   AS ProductId
            ,P.Naam                 AS ProductNaam
            ,P.Barcode
            ,IFNULL(M.AantalAanwezig, 0) AS AantalInMagazijn
            ,M.VerpakkingsEenheid
            ,MAX(PPL.DatumLevering) AS LaatsteLevering
    FROM     ProductPerLeverancier PPL
    JOIN     Product P              ON P.Id = PPL.ProductId
    LEFT JOIN Magazijn M            ON M.ProductId = P.Id
    WHERE    PPL.LeverancierId = p_LeverancierId
    GROUP BY P.Id, P.Naam, P.Barcode, M.AantalAanwezig, M.VerpakkingsEenheid
    ORDER BY AantalInMagazijn DESC
            ,P.Naam ASC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_GetLeveringInfo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_GetLeveringInfo`(IN p_ProductId TINYINT UNSIGNED
                                   ,IN p_LeverancierId TINYINT UNSIGNED)
BEGIN
    SELECT   P.Id           AS ProductId
            ,P.Naam         AS ProductNaam
            ,P.Barcode
            ,CAST(P.IsActief AS UNSIGNED) AS ProductIsActief
            ,L.Id           AS LeverancierId
            ,L.Naam         AS LeverancierNaam
            ,L.ContactPersoon
            ,L.Mobiel
    FROM     Product P
    CROSS JOIN Leverancier L
    WHERE    P.Id = p_ProductId
    AND      L.Id = p_LeverancierId
    AND      EXISTS (
                 SELECT 1
                 FROM   ProductPerLeverancier PPL
                 WHERE  PPL.ProductId = P.Id
                 AND    PPL.LeverancierId = L.Id
             );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_LeverancierDetails` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_LeverancierDetails`(IN p_LeverancierId TINYINT UNSIGNED)
BEGIN
    SELECT   L.Id
            ,L.Naam
            ,L.ContactPersoon
            ,L.LeverancierNummer
            ,L.Mobiel
            ,C.Id           AS ContactId
            ,C.Straat
            ,C.Huisnummer
            ,C.Postcode
            ,C.Stad
    FROM     Leverancier L
    JOIN     Contact C      ON C.Id = L.ContactId
    WHERE    L.Id = p_LeverancierId
    AND      L.IsActief = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_LeverancierOphalen` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_LeverancierOphalen`(IN p_LeverancierId TINYINT UNSIGNED)
BEGIN
    SELECT   Id
            ,Naam
            ,ContactPersoon
            ,LeverancierNummer
            ,Mobiel
    FROM     Leverancier
    WHERE    Id = p_LeverancierId
    AND      IsActief = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_LeverancierVanProduct` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_LeverancierVanProduct`(IN p_ProductId TINYINT UNSIGNED)
BEGIN
    SELECT   P.Id           AS ProductId
            ,P.Naam         AS ProductNaam
            ,L.Id           AS LeverancierId
            ,L.Naam         AS LeverancierNaam
            ,L.ContactPersoon
            ,L.Mobiel
            ,C.Straat
            ,C.Huisnummer
            ,C.Postcode
            ,C.Stad
    FROM     ProductPerLeverancier PPL
    JOIN     Product P      ON P.Id = PPL.ProductId
    JOIN     Leverancier L  ON L.Id = PPL.LeverancierId AND L.IsActief = 1
    LEFT JOIN Contact C     ON C.Id = L.ContactId
    WHERE    P.Id = p_ProductId
    GROUP BY P.Id, P.Naam, L.Id, L.Naam, L.ContactPersoon, L.Mobiel
            ,C.Straat, C.Huisnummer, C.Postcode, C.Stad
    ORDER BY MAX(PPL.DatumLevering) DESC
            ,L.Naam ASC
    LIMIT    1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_NieuweLevering` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_NieuweLevering`(IN  p_LeverancierId TINYINT UNSIGNED
                                  ,IN  p_ProductId TINYINT UNSIGNED
                                  ,IN  p_Aantal INT UNSIGNED
                                  ,IN  p_DatumEerstVolgendeLevering DATE)
BEGIN
    DECLARE v_ProductNaam       VARCHAR(50);
    DECLARE v_LeverancierNaam   VARCHAR(50);
    DECLARE v_IsActief          BIT;
    DECLARE v_Gelukt            TINYINT     DEFAULT 1;
    DECLARE v_Melding           VARCHAR(255) DEFAULT NULL;

    -- Bij elke SQL-fout: alles terugdraaien en de fout doorgeven.
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    SELECT Naam, IsActief
    INTO   v_ProductNaam, v_IsActief
    FROM   Product
    WHERE  Id = p_ProductId;

    SELECT Naam
    INTO   v_LeverancierNaam
    FROM   Leverancier
    WHERE  Id = p_LeverancierId;

    IF v_ProductNaam IS NULL THEN
        SET v_Gelukt  = 0;
        SET v_Melding = 'Het opgegeven product bestaat niet.';
    ELSEIF v_LeverancierNaam IS NULL THEN
        SET v_Gelukt  = 0;
        SET v_Melding = 'De opgegeven leverancier bestaat niet.';
    ELSEIF v_IsActief = 0 THEN
        -- Scenario 02 van user story 02: NIETS opslaan, alleen de melding.
        SET v_Gelukt  = 0;
        SET v_Melding = CONCAT('Het product ', v_ProductNaam
                              ,' van de leverancier ', v_LeverancierNaam
                              ,' wordt niet meer geproduceerd');
    ELSE
        -- Scenario 01 van user story 02: beide acties in één transactie.
        START TRANSACTION;

            INSERT INTO ProductPerLeverancier
            (
                 LeverancierId
                ,ProductId
                ,DatumLevering
                ,Aantal
                ,DatumEerstVolgendeLevering
                ,IsActief
                ,Opmerking
                ,DatumAangemaakt
                ,DatumGewijzigd
            )
            VALUES
            (
                 p_LeverancierId
                ,p_ProductId
                ,CURDATE()
                ,p_Aantal
                ,p_DatumEerstVolgendeLevering
                ,1
                ,NULL
                ,NOW(6)
                ,NOW(6)
            );

            UPDATE Magazijn
            SET    AantalAanwezig = IFNULL(AantalAanwezig, 0) + p_Aantal
                  ,DatumGewijzigd = NOW(6)
            WHERE  ProductId = p_ProductId;

        COMMIT;
    END IF;

    SELECT v_Gelukt AS Gelukt, v_Melding AS Melding;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_OverzichtAllergenen` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_OverzichtAllergenen`(IN p_Offset INT UNSIGNED
                                       ,IN p_Limiet INT UNSIGNED
                                       ,IN p_AllergeenId TINYINT UNSIGNED)
BEGIN
    SELECT   P.Id             AS ProductId
            ,P.Naam           AS ProductNaam
            ,A.Id             AS AllergeenId
            ,A.Naam           AS AllergeenNaam
            ,A.Omschrijving   AS AllergeenOmschrijving
            ,M.AantalAanwezig AS AantalAanwezig
    FROM     Product P
    JOIN     ProductPerAllergeen PPA ON PPA.ProductId = P.Id AND PPA.IsActief = 1
    JOIN     Allergeen A             ON A.Id = PPA.AllergeenId AND A.IsActief = 1
    LEFT JOIN Magazijn M             ON M.ProductId = P.Id
    WHERE    P.IsActief = 1
    AND      (p_AllergeenId IS NULL OR A.Id = p_AllergeenId)
    ORDER BY P.Naam ASC
            ,A.Naam ASC
    LIMIT    p_Limiet
    OFFSET   p_Offset;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_OverzichtLeveranciers` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_OverzichtLeveranciers`(IN p_Offset INT UNSIGNED
                                         ,IN p_Limiet INT UNSIGNED)
BEGIN
    SELECT   L.Id
            ,L.Naam
            ,L.ContactPersoon
            ,L.LeverancierNummer
            ,L.Mobiel
            ,COUNT(DISTINCT PPL.ProductId) AS AantalVerschillendeProducten
    FROM     Leverancier L
    LEFT JOIN ProductPerLeverancier PPL ON PPL.LeverancierId = L.Id
                                          AND PPL.IsActief = 1
    WHERE    L.IsActief = 1
    GROUP BY L.Id, L.Naam, L.ContactPersoon, L.LeverancierNummer, L.Mobiel
    ORDER BY AantalVerschillendeProducten DESC
            ,L.Naam ASC
    LIMIT    p_Limiet
    OFFSET   p_Offset;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_OverzichtWijzigenLeveranciers` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_OverzichtWijzigenLeveranciers`(IN p_Offset INT UNSIGNED
                                                 ,IN p_Limiet INT UNSIGNED)
BEGIN
    SELECT   L.Id
            ,L.Naam
            ,L.ContactPersoon
            ,L.LeverancierNummer
            ,L.Mobiel
    FROM     Leverancier L
    WHERE    L.IsActief = 1
    ORDER BY L.Naam ASC
            ,L.Id ASC
    LIMIT    p_Limiet
    OFFSET   p_Offset;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_WijzigLeverancier` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_WijzigLeverancier`(IN p_LeverancierId     TINYINT UNSIGNED
                                     ,IN p_Naam              VARCHAR(50)
                                     ,IN p_ContactPersoon    VARCHAR(50)
                                     ,IN p_LeverancierNummer VARCHAR(15)
                                     ,IN p_Mobiel            VARCHAR(12)
                                     ,IN p_Straat            VARCHAR(50)
                                     ,IN p_Huisnummer        VARCHAR(6)
                                     ,IN p_Postcode          VARCHAR(6)
                                     ,IN p_Stad              VARCHAR(50))
BEGIN
    DECLARE v_ContactId TINYINT UNSIGNED DEFAULT NULL;

    -- Bij elke SQL-fout: alles terugdraaien en Gelukt = 0 teruggeven.
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 0 AS Gelukt;
    END;

    START TRANSACTION;

        SELECT ContactId
        INTO   v_ContactId
        FROM   Leverancier
        WHERE  Id = p_LeverancierId
        AND    IsActief = 1
        FOR UPDATE;

        IF v_ContactId IS NULL THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Leverancier bestaat niet of is niet actief';
        END IF;

        IF p_Postcode NOT REGEXP '^[1-9][0-9]{3}[A-Za-z]{2}$' THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Integriteitscontrole Contact.Postcode mislukt';
        END IF;

        UPDATE Leverancier
        SET    Naam              = p_Naam
              ,ContactPersoon    = p_ContactPersoon
              ,LeverancierNummer = p_LeverancierNummer
              ,Mobiel            = p_Mobiel
              ,DatumGewijzigd    = NOW(6)
        WHERE  Id = p_LeverancierId;

        UPDATE Contact
        SET    Straat            = p_Straat
              ,Huisnummer        = p_Huisnummer
              ,Postcode          = UPPER(p_Postcode)
              ,Stad              = p_Stad
              ,DatumGewijzigd    = NOW(6)
        WHERE  Id = v_ContactId;

    COMMIT;

    SELECT 1 AS Gelukt;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-11  9:51:28
