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
-- Table structure for table `exame`
--

DROP TABLE IF EXISTS `exame`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exame` (
  `idExame` int NOT NULL AUTO_INCREMENT,
  `tipo` varchar(45) DEFAULT NULL,
  `descricao` varchar(45) DEFAULT NULL,
  `valor` varchar(45) DEFAULT NULL,
  `Consulta_idConsulta` int DEFAULT NULL,
  `Consulta_Animal_idAnimal` int DEFAULT NULL,
  `Consulta_Animal_Tutor_idTutor` int DEFAULT NULL,
  `Consulta_Veterinario_idVeterinario` int DEFAULT NULL,
  PRIMARY KEY (`idExame`),
  KEY `Consulta_idConsulta` (`Consulta_idConsulta`),
  KEY `Consulta_Animal_idAnimal` (`Consulta_Animal_idAnimal`),
  KEY `Consulta_Animal_Tutor_idTutor` (`Consulta_Animal_Tutor_idTutor`),
  KEY `Consulta_Veterinario_idVeterinario` (`Consulta_Veterinario_idVeterinario`)
) ENGINE=MyISAM AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exame`
--

LOCK TABLES `exame` WRITE;
/*!40000 ALTER TABLE `exame` DISABLE KEYS */;
INSERT INTO `exame` VALUES (1,'Hemograma Completo','Análise de sangue geral','120.00',1,1,1,2),(2,'Raio-X','Imagem de tórax','200.00',2,3,2,1),(3,'Ultrassonografia','Avaliação abdominal','250.00',3,4,3,5),(4,'Exame de Urina','Análise urinária completa','90.00',4,2,1,4),(5,'Exame de Fezes','Detecção de parasitas','80.00',5,6,4,3),(6,'Eletrocardiograma','Avaliação cardíaca','180.00',6,7,5,2),(7,'Testes Alérgicos','Identificação de alergias','300.00',7,8,6,1),(8,'Exame de Glicose','Nível de açúcar no sangue','70.00',8,5,7,3),(9,'Exame Oftalmológico','Avaliação dos olhos','150.00',9,9,8,4),(10,'Biópsia','Análise de tecido','400.00',10,10,9,5),(11,'Cultura Bacteriana','Identificação de bactérias','230.00',2,1,10,2),(12,'Exame Dermatológico','Avaliação da pele','160.00',3,4,8,1),(13,'Teste de FIV/FELV','Doenças virais felinas','140.00',5,6,7,4),(14,'Exame Hormonal','Dosagem hormonal','260.00',7,8,6,5),(15,'Citologia','Análise celular','190.00',9,9,5,3);
/*!40000 ALTER TABLE `exame` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-22 10:51:18
