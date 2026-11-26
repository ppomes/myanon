-- MySQL dump 10.13  Distrib 8.0.41, for Linux (x86_64)
--
-- Host: localhost    Database: test_regex_alternation
-- ------------------------------------------------------

--
-- Table structure for table `prod`
--

DROP TABLE IF EXISTS `prod`;
CREATE TABLE `prod` (
  `id` int NOT NULL,
  `v` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `prod`
--

LOCK TABLES `prod` WRITE;
/*!40000 ALTER TABLE `prod` DISABLE KEYS */;
INSERT INTO `prod` VALUES (1,'kept prod');
/*!40000 ALTER TABLE `prod` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `test`
--

DROP TABLE IF EXISTS `test`;
CREATE TABLE `test` (
  `id` int NOT NULL,
  `v` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `test`
--

LOCK TABLES `test` WRITE;
/*!40000 ALTER TABLE `test` DISABLE KEYS */;
INSERT INTO `test` VALUES (1,'kept test');
/*!40000 ALTER TABLE `test` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `production`
--

DROP TABLE IF EXISTS `production`;
CREATE TABLE `production` (
  `id` int NOT NULL,
  `v` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `production`
--

LOCK TABLES `production` WRITE;
/*!40000 ALTER TABLE `production` DISABLE KEYS */;
INSERT INTO `production` VALUES (1,'private production');
/*!40000 ALTER TABLE `production` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contest`
--

DROP TABLE IF EXISTS `contest`;
CREATE TABLE `contest` (
  `id` int NOT NULL,
  `v` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `contest`
--

LOCK TABLES `contest` WRITE;
/*!40000 ALTER TABLE `contest` DISABLE KEYS */;
INSERT INTO `contest` VALUES (1,'private contest');
/*!40000 ALTER TABLE `contest` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `devplayers`
--

DROP TABLE IF EXISTS `devplayers`;
CREATE TABLE `devplayers` (
  `id` int NOT NULL,
  `v` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `devplayers`
--

LOCK TABLES `devplayers` WRITE;
/*!40000 ALTER TABLE `devplayers` DISABLE KEYS */;
INSERT INTO `devplayers` VALUES (1,'private dev');
/*!40000 ALTER TABLE `devplayers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prodplayers`
--

DROP TABLE IF EXISTS `prodplayers`;
CREATE TABLE `prodplayers` (
  `id` int NOT NULL,
  `v` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `prodplayers`
--

LOCK TABLES `prodplayers` WRITE;
/*!40000 ALTER TABLE `prodplayers` DISABLE KEYS */;
INSERT INTO `prodplayers` VALUES (1,'Federer');
/*!40000 ALTER TABLE `prodplayers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `testplayers`
--

DROP TABLE IF EXISTS `testplayers`;
CREATE TABLE `testplayers` (
  `id` int NOT NULL,
  `v` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `testplayers`
--

LOCK TABLES `testplayers` WRITE;
/*!40000 ALTER TABLE `testplayers` DISABLE KEYS */;
INSERT INTO `testplayers` VALUES (1,'Nadal');
/*!40000 ALTER TABLE `testplayers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `oldprodplayers`
--

DROP TABLE IF EXISTS `oldprodplayers`;
CREATE TABLE `oldprodplayers` (
  `id` int NOT NULL,
  `v` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `oldprodplayers`
--

LOCK TABLES `oldprodplayers` WRITE;
/*!40000 ALTER TABLE `oldprodplayers` DISABLE KEYS */;
INSERT INTO `oldprodplayers` VALUES (1,'private old');
/*!40000 ALTER TABLE `oldprodplayers` ENABLE KEYS */;
UNLOCK TABLES;

-- Dump completed on 2026-11-26 12:00:00
