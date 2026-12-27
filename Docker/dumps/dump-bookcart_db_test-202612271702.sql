-- MySQL dump 10.13  Distrib 8.0.19, for Win64 (x86_64)
--
-- Host: localhost    Database: bookcart_db_test
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `Book`
--

DROP TABLE IF EXISTS `Book`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Book` (
  `BookID` int NOT NULL AUTO_INCREMENT,
  `Title` varchar(100) NOT NULL,
  `Author` varchar(100) NOT NULL,
  `Category` varchar(20) NOT NULL,
  `Price` decimal(10,2) NOT NULL,
  `CoverFileName` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`BookID`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Book`
--

LOCK TABLES `Book` WRITE;
/*!40000 ALTER TABLE `Book` DISABLE KEYS */;
INSERT INTO `Book` VALUES (1,'Practical Database Internals','Robert Hayes','Databases',42.50,'database_internals.jpg'),(2,'Advanced Python Architecture','Daniel Foster','Programming',29.99,'python_architecture.jpg'),(3,'The Art of API Design','Thomas Mitchell','Software Engineering',31.50,'api_design.jpg'),(4,'Understanding Operating Systems','Richard Bennett','Computer Science',39.99,'operating_systems.jpg'),(5,'Network Protocols Explained','James Whitmore','Networking',36.00,'network_protocols.jpg'),(6,'Applied Cryptographic Systems','Alan Richardson','Cybersecurity',45.99,'cryptographic_systems.jpg'),(7,'Modern Web Security','Peter Lawson','Cybersecurity',32.50,'web_security.jpg'),(8,'Linux System Administration','Christopher Morgan','SysAdmin',28.99,'linux_administration.jpg'),(9,'Secure Software Development','Andrew Collins','Cybersecurity',37.50,'secure_development.jpg'),(10,'Linear Algebra for Computing','Nathan Brooks','Mathematics',27.99,'linear_algebra.jpg'),(11,'Introduction to Numerical Methods','Edward Clarke','Mathematics',33.50,'numerical_methods.jpg'),(12,'Digital Signal Processing Fundamentals','Victor Reynolds','Engineering',41.00,'signal_processing.jpg'),(13,'Computer Architecture and Design','Steven Parker','Computer Engineering',38.99,'computer_architecture.jpg'),(14,'Probability Theory for Engineers','Martin Edwards','Mathematics',30.00,'probability_engineering.jpg');
/*!40000 ALTER TABLE `Book` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Cart`
--

DROP TABLE IF EXISTS `Cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Cart` (
  `CartId` varchar(36) NOT NULL,
  `UserID` int NOT NULL,
  `DateCreated` datetime NOT NULL,
  PRIMARY KEY (`CartId`),
  KEY `FK_Cart_UserMaster` (`UserID`),
  CONSTRAINT `FK_Cart_UserMaster` FOREIGN KEY (`UserID`) REFERENCES `UserMaster` (`UserID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Cart`
--

LOCK TABLES `Cart` WRITE;
/*!40000 ALTER TABLE `Cart` DISABLE KEYS */;
/*!40000 ALTER TABLE `Cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `CartItems`
--

DROP TABLE IF EXISTS `CartItems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CartItems` (
  `CartItemId` int NOT NULL AUTO_INCREMENT,
  `CartId` varchar(36) NOT NULL,
  `ProductId` int NOT NULL,
  `Quantity` int NOT NULL,
  PRIMARY KEY (`CartItemId`),
  KEY `FK_CartItems_Cart` (`CartId`),
  KEY `FK_CartItems_Book` (`ProductId`),
  CONSTRAINT `FK_CartItems_Book` FOREIGN KEY (`ProductId`) REFERENCES `Book` (`BookID`),
  CONSTRAINT `FK_CartItems_Cart` FOREIGN KEY (`CartId`) REFERENCES `Cart` (`CartId`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `CartItems`
--

LOCK TABLES `CartItems` WRITE;
/*!40000 ALTER TABLE `CartItems` DISABLE KEYS */;
/*!40000 ALTER TABLE `CartItems` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Categories`
--

DROP TABLE IF EXISTS `Categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Categories` (
  `CategoryID` int NOT NULL AUTO_INCREMENT,
  `CategoryName` varchar(20) NOT NULL,
  PRIMARY KEY (`CategoryID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Categories`
--

LOCK TABLES `Categories` WRITE;
/*!40000 ALTER TABLE `Categories` DISABLE KEYS */;
INSERT INTO `Categories` VALUES (1,'Software Engineering'),(2,'Databases'),(3,'Programming'),(4,'Computer Science'),(5,'Networking'),(6,'Cybersecurity'),(7,'SysAdmin'),(8,'Mathematics'),(9,'Engineering'),(10,'Computer Engineering');
/*!40000 ALTER TABLE `Categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `CustomerOrderDetails`
--

DROP TABLE IF EXISTS `CustomerOrderDetails`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CustomerOrderDetails` (
  `OrderDetailsId` int NOT NULL AUTO_INCREMENT,
  `OrderId` varchar(20) NOT NULL,
  `ProductId` int NOT NULL,
  `Quantity` int NOT NULL,
  `Price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`OrderDetailsId`),
  KEY `FK_CustomerOrderDetails_Order` (`OrderId`),
  KEY `FK_CustomerOrderDetails_Book` (`ProductId`),
  CONSTRAINT `FK_CustomerOrderDetails_Book` FOREIGN KEY (`ProductId`) REFERENCES `Book` (`BookID`),
  CONSTRAINT `FK_CustomerOrderDetails_Order` FOREIGN KEY (`OrderId`) REFERENCES `CustomerOrders` (`OrderId`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `CustomerOrderDetails`
--

LOCK TABLES `CustomerOrderDetails` WRITE;
/*!40000 ALTER TABLE `CustomerOrderDetails` DISABLE KEYS */;
/*!40000 ALTER TABLE `CustomerOrderDetails` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `CustomerOrders`
--

DROP TABLE IF EXISTS `CustomerOrders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CustomerOrders` (
  `OrderId` varchar(20) NOT NULL,
  `UserID` int NOT NULL,
  `DateCreated` datetime NOT NULL,
  `CartTotal` decimal(10,2) NOT NULL,
  PRIMARY KEY (`OrderId`),
  KEY `FK_CustomerOrders_UserMaster` (`UserID`),
  CONSTRAINT `FK_CustomerOrders_UserMaster` FOREIGN KEY (`UserID`) REFERENCES `UserMaster` (`UserID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `CustomerOrders`
--

LOCK TABLES `CustomerOrders` WRITE;
/*!40000 ALTER TABLE `CustomerOrders` DISABLE KEYS */;
/*!40000 ALTER TABLE `CustomerOrders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `UserMaster`
--

DROP TABLE IF EXISTS `UserMaster`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `UserMaster` (
  `UserID` int NOT NULL AUTO_INCREMENT,
  `FirstName` varchar(20) NOT NULL,
  `LastName` varchar(20) NOT NULL,
  `Username` varchar(20) NOT NULL,
  `Password` varchar(255) NOT NULL,
  `Gender` varchar(6) NOT NULL,
  `UserTypeID` int NOT NULL,
  PRIMARY KEY (`UserID`),
  KEY `FK_UserMaster_UserType` (`UserTypeID`),
  CONSTRAINT `FK_UserMaster_UserType` FOREIGN KEY (`UserTypeID`) REFERENCES `UserType` (`UserTypeID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `UserMaster`
--

LOCK TABLES `UserMaster` WRITE;
/*!40000 ALTER TABLE `UserMaster` DISABLE KEYS */;
INSERT INTO `UserMaster` VALUES (1,'user','user','user','user','Male',2),(2,'admin','admin','admin','admin','Male',1);
/*!40000 ALTER TABLE `UserMaster` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `UserType`
--

DROP TABLE IF EXISTS `UserType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `UserType` (
  `UserTypeID` int NOT NULL AUTO_INCREMENT,
  `UserTypeName` varchar(20) NOT NULL,
  PRIMARY KEY (`UserTypeID`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `UserType`
--

LOCK TABLES `UserType` WRITE;
/*!40000 ALTER TABLE `UserType` DISABLE KEYS */;
INSERT INTO `UserType` VALUES (1,'Admin'),(2,'User');
/*!40000 ALTER TABLE `UserType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Wishlist`
--

DROP TABLE IF EXISTS `Wishlist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Wishlist` (
  `WishlistId` varchar(36) NOT NULL,
  `UserID` int NOT NULL,
  `DateCreated` datetime NOT NULL,
  PRIMARY KEY (`WishlistId`),
  KEY `FK_Wishlist_UserMaster` (`UserID`),
  CONSTRAINT `FK_Wishlist_UserMaster` FOREIGN KEY (`UserID`) REFERENCES `UserMaster` (`UserID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Wishlist`
--

LOCK TABLES `Wishlist` WRITE;
/*!40000 ALTER TABLE `Wishlist` DISABLE KEYS */;
/*!40000 ALTER TABLE `Wishlist` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `WishlistItems`
--

DROP TABLE IF EXISTS `WishlistItems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `WishlistItems` (
  `WishlistItemId` int NOT NULL AUTO_INCREMENT,
  `WishlistId` varchar(36) NOT NULL,
  `ProductId` int NOT NULL,
  PRIMARY KEY (`WishlistItemId`),
  KEY `FK_WishlistItems_Wishlist` (`WishlistId`),
  KEY `FK_WishlistItems_Book` (`ProductId`),
  CONSTRAINT `FK_WishlistItems_Book` FOREIGN KEY (`ProductId`) REFERENCES `Book` (`BookID`),
  CONSTRAINT `FK_WishlistItems_Wishlist` FOREIGN KEY (`WishlistId`) REFERENCES `Wishlist` (`WishlistId`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `WishlistItems`
--

LOCK TABLES `WishlistItems` WRITE;
/*!40000 ALTER TABLE `WishlistItems` DISABLE KEYS */;
/*!40000 ALTER TABLE `WishlistItems` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'bookcart_db_test'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-27 17:02:21
