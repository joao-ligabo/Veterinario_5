-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: focinhobicovet5
-- ------------------------------------------------------
-- Server version	9.1.0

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
-- Table structure for table `animal`
--

DROP TABLE IF EXISTS `animal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `animal` (
  `idAnimal` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(200) NOT NULL,
  `data_nascimento` datetime DEFAULT NULL,
  `especie` varchar(45) DEFAULT NULL,
  `raca` varchar(45) DEFAULT NULL,
  `sexo` varchar(45) DEFAULT NULL,
  `Tutor_idTutor` int DEFAULT NULL,
  PRIMARY KEY (`idAnimal`),
  KEY `Tutor_idTutor` (`Tutor_idTutor`)
) ENGINE=MyISAM AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `animal`
--

LOCK TABLES `animal` WRITE;
/*!40000 ALTER TABLE `animal` DISABLE KEYS */;
INSERT INTO `animal` VALUES (1,'Rex','2019-03-12 00:00:00','Cachorro','Labrador','Macho',1),(2,'Mimi','2020-07-25 00:00:00','Gato','Siamês','Fêmea',2),(3,'Thor','2018-11-05 00:00:00','Cachorro','Pastor Alemão','Macho',3),(4,'Luna','2021-02-14 00:00:00','Gato','Persa','Fêmea',4),(5,'Bidu','2017-09-30 00:00:00','Cachorro','Poodle','Macho',5),(6,'Nina','2020-04-22 00:00:00','Cachorro','Golden Retriever','Fêmea',6),(7,'Tico','2022-01-18 00:00:00','Pássaro','Calopsita','Macho',7),(8,'Mel','2019-08-09 00:00:00','Cachorro','Beagle','Fêmea',8),(9,'Bob','2016-05-27 00:00:00','Cachorro','Bulldog','Macho',9),(10,'Frajola','2021-06-03 00:00:00','Gato','Vira-lata','Macho',10),(11,'Lili','2020-10-19 00:00:00','Gato','Angorá','Fêmea',11),(12,'Tobias','2018-12-07 00:00:00','Cachorro','Husky Siberiano','Macho',12),(13,'Amora','2022-03-11 00:00:00','Gato','Maine Coon','Fêmea',13),(14,'Spike','2017-08-01 00:00:00','Cachorro','Rottweiler','Macho',14),(15,'Dora','2021-11-29 00:00:00','Cachorro','Shih Tzu','Fêmea',15);
/*!40000 ALTER TABLE `animal` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-22 10:51:19
