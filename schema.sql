-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: gadget_shop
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
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_id` bigint DEFAULT NULL,
  `product_id` bigint DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,1,1),(2,2,1,1),(3,3,1,1),(4,4,1,3),(5,5,1,2),(6,6,1,2),(7,6,2,1),(8,6,3,1),(9,7,1,1),(10,7,2,1),(11,7,3,1),(12,8,1,1),(13,8,2,1),(14,9,1,1),(15,10,1,1),(16,11,2,1),(17,12,1,1),(18,13,1,1),(19,14,1,1),(20,15,1,1),(21,15,6,1),(22,16,5,1),(23,17,1,1),(24,18,1,1),(25,19,1,5),(26,20,3,2),(27,21,17,2),(28,22,8,1),(29,23,1,1),(30,24,1,5),(31,25,2,5),(32,26,1,6),(33,27,1,1),(34,28,36,1),(35,29,36,1),(36,30,2,1),(37,31,1,5);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint DEFAULT NULL,
  `total` double DEFAULT NULL,
  `orderDate` timestamp NULL DEFAULT NULL,
  `status` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,1,12000,'2026-04-29 09:29:33','Pending'),(2,1,12000,'2026-04-29 09:30:08','Pending'),(3,1,12000,'2026-04-29 09:30:20','Pending'),(4,1,36000,'2026-04-29 09:30:52','delivered'),(5,1,24000,'2026-04-29 10:57:43','confirm'),(6,1,61000,'2026-04-29 10:58:07','Pending'),(7,3,49000,'2026-04-30 06:57:39','Pending'),(8,3,27000,'2026-04-30 14:19:14','Pending'),(9,3,12000,'2026-04-30 14:20:23','Pending'),(10,3,12000,'2026-04-30 19:08:14','Pending'),(11,3,15000,'2026-05-01 04:01:06','Pending'),(12,1,12000,'2026-05-03 06:38:34','Pending'),(13,1,12000,'2026-05-03 06:58:12','shipping'),(14,3,12000,'2026-05-03 10:25:50','confirm'),(15,4,20000,'2026-05-03 11:55:42','delivered'),(16,4,10000,'2026-05-04 21:11:15','shipping'),(17,4,12000,'2026-05-07 14:03:34','delivered'),(18,4,12000,'2026-05-10 06:41:28','confirm'),(19,4,60000,'2026-05-15 07:37:46','pending'),(20,3,44000,'2026-05-15 08:05:36','Pending'),(21,3,300000,'2026-05-15 08:05:56','Pending'),(22,4,65000,'2026-05-17 05:43:36','Pending'),(23,3,12000,'2026-05-17 05:50:05','Pending'),(24,3,60000,'2026-05-17 20:40:11','Pending'),(25,3,75000,'2026-05-18 09:27:24','confirm'),(26,3,72000,'2026-05-19 06:58:44','Pending'),(27,4,12000,'2026-05-19 07:12:22','Pending'),(28,4,100000,'2026-05-19 07:14:05','Pending'),(29,3,100000,'2026-05-19 07:26:07','confirm'),(30,4,15000,'2026-05-19 14:37:48','Pending'),(31,4,60000,'2026-05-20 03:34:38','confirm');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_image`
--

DROP TABLE IF EXISTS `product_image`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_image` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `product_id` bigint NOT NULL,
  `image_path` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_product` (`product_id`),
  CONSTRAINT `fk_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_image`
--

LOCK TABLES `product_image` WRITE;
/*!40000 ALTER TABLE `product_image` DISABLE KEYS */;
INSERT INTO `product_image` VALUES (1,1,'admin/uploads/products/protector1.png'),(2,2,'admin/uploads/products/protector2.png'),(3,3,'admin/uploads/products/case1.png'),(4,4,'admin/uploads/products/case2.png'),(5,5,'admin/uploads/products/skin1.png'),(6,6,'admin/uploads/products/skin2.png'),(7,7,'admin/uploads/products/charger.png'),(8,8,'admin/uploads/products/powerbank.png'),(9,9,'admin/uploads/products/fan.png'),(10,10,'admin/uploads/products/earbuds.png'),(11,11,'admin/uploads/products/cable.png'),(12,12,'admin/uploads/products/stand.png'),(13,13,'admin/uploads/products/image (2).png'),(14,14,'admin/uploads/products/cameralens.jpg'),(16,17,'admin/uploads/products/bag.png'),(17,21,'admin/uploads/products/fan1.png'),(19,30,'admin/uploads/products/pb.webp'),(20,31,'admin/uploads/products/speaker.jpg'),(22,33,'admin/uploads/products/cable.jpg'),(23,34,'admin/uploads/products/cable1.png'),(24,35,'admin/uploads/products/powerbank1.webp'),(25,36,'admin/uploads/products/powerbank2.webp'),(26,38,'admin/uploads/products/powerbank3.webp'),(27,39,'admin/uploads/products/case6.webp'),(28,40,'admin/uploads/products/case5.webp'),(29,41,'admin/uploads/products/case4.jpg'),(30,42,'admin/uploads/products/case3.webp'),(31,48,'admin/uploads/products/sticker1.webp'),(32,50,'admin/uploads/products/sticker.webp'),(33,44,'admin/uploads/products/chargera.jpg'),(34,45,'admin/uploads/products/acc4.webp'),(35,46,'admin/uploads/products/acc2.webp'),(36,52,'admin/uploads/products/acc4.webp');
/*!40000 ALTER TABLE `product_image` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `price` double NOT NULL,
  `category` varchar(50) DEFAULT NULL,
  `stock` int NOT NULL,
  `barcode` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `barcode` (`barcode`)
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'Armor Screen Protector',12000,'Protector',94,'ACC01'),(2,'Privacy Glass Protector',15000,'Protector',49,'ACC02'),(3,'Premium Silicone Case',22000,'Case',40,'ACC03'),(4,'Clear Magsafe Case',28000,'Case',30,'ACC04'),(5,'Full Body Skin Sticker',10000,'Sticker',60,'ACC05'),(6,'Carbon Fiber Back Film',8000,'Sticker',100,'ACC06'),(7,'20W Fast Charger',35000,'Power',20,'ACC07'),(8,'20000mAh Power Bank',65000,'PowerBank',15,'ACC08'),(9,'Portable Mini Fan',18000,'Accessory',25,'ACC09'),(10,'TWS Wireless Earbuds',45000,'Accessory',10,'ACC10'),(11,'Braided USB-C Cable',12000,'Power',150,'ACC11'),(12,'Universal Phone Stand',9500,'Accessory',40,'ACC12'),(13,'Gaming Mouse',80000,'accessory',15,'ACC13'),(14,'Camera Lens Protector',20000,'accessory',20,'ACC14'),(17,'City pack',150000,'accessory',10,'ACC15'),(21,'Icy Ivy Fan',100000,'accessory',7,'ACC16'),(30,'PowerBank',70000,'accessory',2,'ACC17'),(31,'Speaker',100000,'accessory',2,'ACC18'),(33,'i phone cable',90000,'Power',4,'ACC19'),(34,'Anker Cable',45000,'Power',3,'ACC20'),(35,'PowerBank',95000,'powerbank',2,'ACC21'),(36,'PowerBank',100000,'powerbank',-1,'ACC22'),(38,'Power Bank',110000,'powerbank',4,'ACC23'),(39,'Wallet Case',45000,'case',12,'ACC24'),(40,'Bling Case',45000,'case',3,'ACC25'),(41,'V jun Case',35000,'case',10,'ACC27'),(42,'Fancy Case',35000,'case',4,'ACC26'),(44,'i phone charger',99000,'Power',7,'ACC28'),(45,'Extension',110000,'accessory',2,'ACC29'),(46,'pencil pro',70000,'accessory',5,'ACC30'),(48,'Jujutsukaisen sticker',15000,'sticker',2,'ACC31'),(50,'Sticker',15000,'sticker',2,'ACC32'),(52,'Case',25000,'accessory',2,'ACC35');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(45) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `password` text,
  `role` varchar(20) DEFAULT NULL,
  `active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'suthwal','suthwal@gmail.com','1234','USER',1),(2,'Raiden','raidenh3@gmail.com','1234','ADMIN',1),(3,'JennieKim','jennie@gmail.com','1234','USER',1),(4,'david','david@gmail.com','12345','USER',1),(7,'Arthur','arthur@gmail.com','12345','USER',1);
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

-- Dump completed on 2026-05-29 16:15:32
