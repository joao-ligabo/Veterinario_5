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
-- Table structure for table `procedimento`
--

DROP TABLE IF EXISTS `procedimento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `procedimento` (
  `idProcedimento` int NOT NULL AUTO_INCREMENT,
  `tipo` varchar(200) DEFAULT NULL,
  `descricao` varchar(45) DEFAULT NULL,
  `valor` varchar(45) DEFAULT NULL,
  `duracao_procedimento` int DEFAULT NULL,
  `Consulta_idConsulta` int DEFAULT NULL,
  `Consulta_Animal_idAnimal` int DEFAULT NULL,
  `Consulta_Animal_Tutor_idTutor` int DEFAULT NULL,
  `Consulta_Veterinario_idVeterinario` int DEFAULT NULL,
  PRIMARY KEY (`idProcedimento`),
  KEY `Consulta_idConsulta` (`Consulta_idConsulta`),
  KEY `Consulta_Animal_idAnimal` (`Consulta_Animal_idAnimal`),
  KEY `Consulta_Animal_Tutor_idTutor` (`Consulta_Animal_Tutor_idTutor`),
  KEY `Consulta_Veterinario_idVeterinario` (`Consulta_Veterinario_idVeterinario`)
) ENGINE=MyISAM AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `procedimento`
--

LOCK TABLES `procedimento` WRITE;
/*!40000 ALTER TABLE `procedimento` DISABLE KEYS */;
INSERT INTO `procedimento` VALUES (1,'Consulta de Rotina','Avaliação geral do animal','150.00',30,1,1,1,1),(2,'Vacinação Antirrábica','Vacina contra raiva','90.00',20,2,2,1,1),(3,'Banho e Tosa Completa','Higiene e estética','120.00',90,3,3,2,2),(4,'Aplicação de Vermífugo','Eliminação de parasitas','60.00',15,4,4,2,2),(5,'Exame de Sangue','Hemograma completo','180.00',40,5,5,3,3),(6,'Ultrassom Abdominal','Exame de imagem','250.00',60,6,6,3,3),(7,'Cirurgia de Castração','Esterilização do animal','400.00',150,7,7,4,4),(8,'Limpeza Dental','Remoção de tártaro','220.00',70,8,8,4,4),(9,'Vacinação Polivalente','Vacina múltipla (V8 ou V10)','130.00',25,9,9,5,5),(10,'Curativo Simples','Pequena ferida superficial','70.00',20,10,10,5,5),(11,'Consulta de Rotina','Atendimento simples','150.00',30,11,11,6,6),(12,'Exame de Raio-X','Imagem radiográfica','210.00',45,12,12,6,6),(13,'Retorno Pós-Cirúrgico','Acompanhamento do pós-operatório','100.00',30,13,13,7,7),(14,'Coleta de Urina','Exame urinário','80.00',15,14,14,7,7),(15,'Consulta de Rotina','Avaliação dos dentes','95.00',25,15,15,8,8);
/*!40000 ALTER TABLE `procedimento` ENABLE KEYS */;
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
