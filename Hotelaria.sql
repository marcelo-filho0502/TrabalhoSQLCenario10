-- MySQL dump 10.13  Distrib 9.7.4, for Linux (x86_64)
--
-- Host: localhost    Database: hotelaria
-- ------------------------------------------------------
-- Server version	9.7.4-0ubuntu0.26.10.1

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '71b7e22f-dd3d-11f1-a306-983b8fd42df3:1-221';

--
-- Current Database: `hotelaria`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `hotelaria` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `hotelaria`;

--
-- Table structure for table `categoria_comodidade`
--

DROP TABLE IF EXISTS `categoria_comodidade`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria_comodidade` (
  `id_categoria` int NOT NULL,
  `id_comodidade` int NOT NULL,
  PRIMARY KEY (`id_categoria`,`id_comodidade`),
  KEY `fk_catcom_comodidade` (`id_comodidade`),
  CONSTRAINT `fk_catcom_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `categoria_quarto` (`id_categoria`),
  CONSTRAINT `fk_catcom_comodidade` FOREIGN KEY (`id_comodidade`) REFERENCES `comodidade` (`id_comodidade`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria_comodidade`
--

LOCK TABLES `categoria_comodidade` WRITE;
/*!40000 ALTER TABLE `categoria_comodidade` DISABLE KEYS */;
INSERT INTO `categoria_comodidade` VALUES (1,1),(2,1),(3,1),(4,1),(1,2),(2,2),(3,2),(4,2),(2,3),(3,3),(4,3),(4,4),(3,5),(4,5),(1,6),(2,6),(3,6),(4,6);
/*!40000 ALTER TABLE `categoria_comodidade` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria_quarto`
--

DROP TABLE IF EXISTS `categoria_quarto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria_quarto` (
  `id_categoria` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `metragem` decimal(6,2) NOT NULL,
  `qtd_camas` int NOT NULL,
  `capacidade_max` int NOT NULL,
  `preco_base_diaria` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_categoria`),
  UNIQUE KEY `nome` (`nome`),
  CONSTRAINT `ck_catq_camas` CHECK ((`qtd_camas` > 0)),
  CONSTRAINT `ck_catq_cap` CHECK ((`capacidade_max` > 0)),
  CONSTRAINT `ck_catq_metragem` CHECK ((`metragem` > 0)),
  CONSTRAINT `ck_catq_preco` CHECK ((`preco_base_diaria` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria_quarto`
--

LOCK TABLES `categoria_quarto` WRITE;
/*!40000 ALTER TABLE `categoria_quarto` DISABLE KEYS */;
INSERT INTO `categoria_quarto` VALUES (1,'Standard',25.00,1,2,250.00),(2,'Luxo',35.00,2,3,400.00),(3,'Premium',45.00,2,4,600.00),(4,'Suite Master',75.00,3,5,1000.00);
/*!40000 ALTER TABLE `categoria_quarto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria_servico`
--

DROP TABLE IF EXISTS `categoria_servico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria_servico` (
  `id_cat_servico` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  PRIMARY KEY (`id_cat_servico`),
  UNIQUE KEY `nome` (`nome`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria_servico`
--

LOCK TABLES `categoria_servico` WRITE;
/*!40000 ALTER TABLE `categoria_servico` DISABLE KEYS */;
INSERT INTO `categoria_servico` VALUES (3,'Frigobar'),(2,'Lavanderia'),(5,'Passeios turísticos'),(1,'Restaurante'),(4,'Spa'),(6,'Transporte');
/*!40000 ALTER TABLE `categoria_servico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `comodidade`
--

DROP TABLE IF EXISTS `comodidade`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comodidade` (
  `id_comodidade` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  PRIMARY KEY (`id_comodidade`),
  UNIQUE KEY `nome` (`nome`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comodidade`
--

LOCK TABLES `comodidade` WRITE;
/*!40000 ALTER TABLE `comodidade` DISABLE KEYS */;
INSERT INTO `comodidade` VALUES (1,'Ar-condicionado'),(3,'Frigobar'),(4,'Jacuzzi'),(2,'TV'),(5,'Varanda'),(6,'Wi-Fi');
/*!40000 ALTER TABLE `comodidade` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `consumo_servico`
--

DROP TABLE IF EXISTS `consumo_servico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `consumo_servico` (
  `id_consumo` int NOT NULL AUTO_INCREMENT,
  `id_reserva` int NOT NULL,
  `id_servico` int NOT NULL,
  `id_funcionario` int NOT NULL,
  `id_tipo_cobranca` int NOT NULL,
  `data_hora` datetime NOT NULL,
  `quantidade` int NOT NULL,
  `valor_unitario` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_consumo`),
  KEY `fk_cons_reserva` (`id_reserva`),
  KEY `fk_cons_servico` (`id_servico`),
  KEY `fk_cons_func` (`id_funcionario`),
  KEY `fk_cons_cobranca` (`id_tipo_cobranca`),
  CONSTRAINT `fk_cons_cobranca` FOREIGN KEY (`id_tipo_cobranca`) REFERENCES `tipo_cobranca` (`id_tipo_cobranca`),
  CONSTRAINT `fk_cons_func` FOREIGN KEY (`id_funcionario`) REFERENCES `funcionario` (`id_funcionario`),
  CONSTRAINT `fk_cons_reserva` FOREIGN KEY (`id_reserva`) REFERENCES `reserva` (`id_reserva`),
  CONSTRAINT `fk_cons_servico` FOREIGN KEY (`id_servico`) REFERENCES `servico` (`id_servico`),
  CONSTRAINT `ck_cons_qtd` CHECK ((`quantidade` > 0)),
  CONSTRAINT `ck_cons_valor` CHECK ((`valor_unitario` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `consumo_servico`
--

LOCK TABLES `consumo_servico` WRITE;
/*!40000 ALTER TABLE `consumo_servico` DISABLE KEYS */;
INSERT INTO `consumo_servico` VALUES (1,1001,1,1004,1,'2026-10-03 09:00:00',1,45.00),(2,1001,3,1003,2,'2026-10-04 11:00:00',2,35.00),(3,1002,2,1004,2,'2026-10-07 09:00:00',2,75.00),(4,1002,4,1008,1,'2026-10-08 11:00:00',3,25.00),(5,1002,6,1008,2,'2026-10-09 13:00:00',1,200.00),(6,1003,3,1003,1,'2026-10-11 09:00:00',3,35.00),(7,1003,5,1008,2,'2026-10-12 11:00:00',1,150.00),(8,1003,7,1008,1,'2026-10-13 13:00:00',2,120.00),(9,1003,2,1004,2,'2026-10-14 15:00:00',3,75.00),(10,1004,4,1008,2,'2026-10-15 09:00:00',1,25.00),(11,1004,6,1008,1,'2026-10-16 11:00:00',2,200.00),(12,1005,5,1008,1,'2026-10-03 09:00:00',2,150.00),(13,1005,7,1008,2,'2026-10-04 11:00:00',3,120.00),(14,1005,2,1004,1,'2026-10-05 13:00:00',1,75.00),(15,1006,6,1008,2,'2026-10-07 09:00:00',3,200.00),(16,1006,1,1004,1,'2026-10-08 11:00:00',1,45.00),(17,1006,3,1003,2,'2026-10-09 13:00:00',2,35.00),(18,1006,5,1008,1,'2026-10-10 15:00:00',3,150.00),(19,1007,7,1008,1,'2026-10-11 09:00:00',1,120.00),(20,1007,2,1004,2,'2026-10-12 11:00:00',2,75.00),(21,1008,1,1004,2,'2026-10-15 09:00:00',2,45.00),(22,1008,3,1003,1,'2026-10-16 11:00:00',3,35.00),(23,1008,5,1008,2,'2026-10-17 13:00:00',1,150.00),(24,1009,2,1004,1,'2026-10-03 09:00:00',3,75.00),(25,1009,4,1008,2,'2026-10-04 11:00:00',1,25.00),(26,1009,6,1008,1,'2026-10-05 13:00:00',2,200.00),(27,1009,1,1004,2,'2026-10-06 15:00:00',3,45.00),(28,1010,3,1003,2,'2026-10-07 09:00:00',1,35.00),(29,1010,5,1008,1,'2026-10-08 11:00:00',2,150.00),(30,1011,4,1008,1,'2026-11-03 09:00:00',2,25.00),(31,1011,6,1008,2,'2026-11-04 11:00:00',3,200.00),(32,1011,1,1004,1,'2026-11-03 13:00:00',1,45.00),(33,1012,5,1008,2,'2026-11-07 09:00:00',3,150.00),(34,1012,7,1008,1,'2026-11-08 11:00:00',1,120.00),(35,1012,2,1004,2,'2026-11-09 13:00:00',2,75.00),(36,1012,4,1008,1,'2026-11-07 15:00:00',3,25.00),(37,1013,6,1008,1,'2026-11-11 09:00:00',1,200.00),(38,1013,1,1004,2,'2026-11-12 11:00:00',2,45.00),(39,1014,7,1008,2,'2026-11-15 09:00:00',2,120.00),(40,1014,2,1004,1,'2026-11-16 11:00:00',3,75.00),(41,1014,4,1008,2,'2026-11-15 13:00:00',1,25.00),(42,1015,1,1004,1,'2026-11-03 09:00:00',3,45.00),(43,1015,3,1003,2,'2026-11-04 11:00:00',1,35.00),(44,1015,5,1008,1,'2026-11-05 13:00:00',2,150.00),(45,1015,7,1008,2,'2026-11-03 15:00:00',3,120.00),(46,1016,2,1004,2,'2026-11-07 09:00:00',1,75.00),(47,1016,4,1008,1,'2026-11-08 11:00:00',2,25.00),(48,1017,3,1003,1,'2026-11-11 09:00:00',2,35.00),(49,1017,5,1008,2,'2026-11-12 11:00:00',3,150.00),(50,1017,7,1008,1,'2026-11-11 13:00:00',1,120.00),(51,1018,4,1008,2,'2026-11-15 09:00:00',3,25.00),(52,1018,6,1008,1,'2026-11-16 11:00:00',1,200.00),(53,1018,1,1004,2,'2026-11-17 13:00:00',2,45.00),(54,1018,3,1003,1,'2026-11-15 15:00:00',3,35.00),(55,1019,5,1008,1,'2026-11-03 09:00:00',1,150.00),(56,1019,7,1008,2,'2026-11-04 11:00:00',2,120.00),(57,1020,6,1008,2,'2026-11-07 09:00:00',2,200.00),(58,1020,1,1004,1,'2026-11-08 11:00:00',3,45.00),(59,1020,3,1003,2,'2026-11-07 13:00:00',1,35.00),(60,1021,7,1008,1,'2026-11-11 09:00:00',3,120.00),(61,1021,2,1004,2,'2026-11-12 11:00:00',1,75.00),(62,1021,4,1008,1,'2026-11-13 13:00:00',2,25.00),(63,1021,6,1008,2,'2026-11-11 15:00:00',3,200.00),(64,1022,1,1004,2,'2026-11-15 09:00:00',1,45.00),(65,1022,3,1003,1,'2026-11-16 11:00:00',2,35.00);
/*!40000 ALTER TABLE `consumo_servico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipe_manutencao`
--

DROP TABLE IF EXISTS `equipe_manutencao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipe_manutencao` (
  `id_equipe` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  PRIMARY KEY (`id_equipe`),
  UNIQUE KEY `nome` (`nome`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipe_manutencao`
--

LOCK TABLES `equipe_manutencao` WRITE;
/*!40000 ALTER TABLE `equipe_manutencao` DISABLE KEYS */;
INSERT INTO `equipe_manutencao` VALUES (1,'Equipe Técnica A'),(2,'Equipe Técnica B');
/*!40000 ALTER TABLE `equipe_manutencao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `escala_trabalho`
--

DROP TABLE IF EXISTS `escala_trabalho`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `escala_trabalho` (
  `id_escala` int NOT NULL AUTO_INCREMENT,
  `id_funcionario` int NOT NULL,
  `data_escala` date NOT NULL,
  `hora_inicio` time NOT NULL,
  `hora_fim` time NOT NULL,
  PRIMARY KEY (`id_escala`),
  KEY `fk_escala_func` (`id_funcionario`),
  CONSTRAINT `fk_escala_func` FOREIGN KEY (`id_funcionario`) REFERENCES `funcionario` (`id_funcionario`)
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `escala_trabalho`
--

LOCK TABLES `escala_trabalho` WRITE;
/*!40000 ALTER TABLE `escala_trabalho` DISABLE KEYS */;
INSERT INTO `escala_trabalho` VALUES (1,1001,'2026-10-03','08:00:00','17:00:00'),(2,1001,'2026-10-11','08:00:00','17:00:00'),(3,1001,'2026-11-03','08:00:00','17:00:00'),(4,1001,'2026-11-11','08:00:00','17:00:00'),(5,1001,'2026-12-15','08:00:00','17:00:00'),(6,1001,'2026-12-21','08:00:00','17:00:00'),(7,1002,'2026-10-07','08:00:00','17:00:00'),(8,1002,'2026-10-15','08:00:00','17:00:00'),(9,1002,'2026-11-07','08:00:00','17:00:00'),(10,1002,'2026-11-15','08:00:00','17:00:00'),(11,1002,'2026-12-18','08:00:00','17:00:00'),(12,1002,'2026-12-24','08:00:00','17:00:00'),(13,1003,'2026-10-04','08:00:00','17:00:00'),(14,1003,'2026-10-07','08:00:00','17:00:00'),(15,1003,'2026-10-09','08:00:00','17:00:00'),(16,1003,'2026-10-11','08:00:00','17:00:00'),(17,1003,'2026-10-16','08:00:00','17:00:00'),(18,1003,'2026-11-04','08:00:00','17:00:00'),(19,1003,'2026-11-07','08:00:00','17:00:00'),(20,1003,'2026-11-11','08:00:00','17:00:00'),(21,1003,'2026-11-15','08:00:00','17:00:00'),(22,1003,'2026-11-16','08:00:00','17:00:00'),(23,1004,'2026-10-03','08:00:00','17:00:00'),(24,1004,'2026-10-05','08:00:00','17:00:00'),(25,1004,'2026-10-06','08:00:00','17:00:00'),(26,1004,'2026-10-07','08:00:00','17:00:00'),(27,1004,'2026-10-08','08:00:00','17:00:00'),(28,1004,'2026-10-12','08:00:00','17:00:00'),(29,1004,'2026-10-14','08:00:00','17:00:00'),(30,1004,'2026-10-15','08:00:00','17:00:00'),(31,1004,'2026-11-03','08:00:00','17:00:00'),(32,1004,'2026-11-07','08:00:00','17:00:00'),(33,1004,'2026-11-08','08:00:00','17:00:00'),(34,1004,'2026-11-09','08:00:00','17:00:00'),(35,1004,'2026-11-12','08:00:00','17:00:00'),(36,1004,'2026-11-15','08:00:00','17:00:00'),(37,1004,'2026-11-16','08:00:00','17:00:00'),(38,1004,'2026-11-17','08:00:00','17:00:00'),(39,1006,'2026-10-10','08:00:00','17:00:00'),(40,1006,'2026-11-24','08:00:00','17:00:00'),(41,1006,'2026-11-26','08:00:00','17:00:00'),(42,1007,'2026-11-25','08:00:00','17:00:00'),(43,1007,'2026-12-15','08:00:00','17:00:00'),(44,1008,'2026-10-03','08:00:00','17:00:00'),(45,1008,'2026-10-04','08:00:00','17:00:00'),(46,1008,'2026-10-05','08:00:00','17:00:00'),(47,1008,'2026-10-07','08:00:00','17:00:00'),(48,1008,'2026-10-08','08:00:00','17:00:00'),(49,1008,'2026-10-09','08:00:00','17:00:00'),(50,1008,'2026-10-10','08:00:00','17:00:00'),(51,1008,'2026-10-11','08:00:00','17:00:00'),(52,1008,'2026-10-12','08:00:00','17:00:00'),(53,1008,'2026-10-13','08:00:00','17:00:00'),(54,1008,'2026-10-15','08:00:00','17:00:00'),(55,1008,'2026-10-16','08:00:00','17:00:00'),(56,1008,'2026-10-17','08:00:00','17:00:00'),(57,1008,'2026-11-03','08:00:00','17:00:00'),(58,1008,'2026-11-04','08:00:00','17:00:00'),(59,1008,'2026-11-05','08:00:00','17:00:00'),(60,1008,'2026-11-07','08:00:00','17:00:00'),(61,1008,'2026-11-08','08:00:00','17:00:00'),(62,1008,'2026-11-11','08:00:00','17:00:00'),(63,1008,'2026-11-12','08:00:00','17:00:00'),(64,1008,'2026-11-13','08:00:00','17:00:00'),(65,1008,'2026-11-15','08:00:00','17:00:00'),(66,1008,'2026-11-16','08:00:00','17:00:00');
/*!40000 ALTER TABLE `escala_trabalho` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forma_pagamento`
--

DROP TABLE IF EXISTS `forma_pagamento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `forma_pagamento` (
  `id_forma_pagamento` int NOT NULL AUTO_INCREMENT,
  `descricao` varchar(50) NOT NULL,
  PRIMARY KEY (`id_forma_pagamento`),
  UNIQUE KEY `descricao` (`descricao`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forma_pagamento`
--

LOCK TABLES `forma_pagamento` WRITE;
/*!40000 ALTER TABLE `forma_pagamento` DISABLE KEYS */;
INSERT INTO `forma_pagamento` VALUES (1,'Cartão de crédito'),(2,'Cartão de débito'),(4,'Dinheiro'),(3,'PIX');
/*!40000 ALTER TABLE `forma_pagamento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `funcao`
--

DROP TABLE IF EXISTS `funcao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `funcao` (
  `id_funcao` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  PRIMARY KEY (`id_funcao`),
  UNIQUE KEY `nome` (`nome`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `funcao`
--

LOCK TABLES `funcao` WRITE;
/*!40000 ALTER TABLE `funcao` DISABLE KEYS */;
INSERT INTO `funcao` VALUES (2,'Camareira'),(3,'Cozinheiro'),(4,'Gerente'),(5,'Manutenção'),(1,'Recepcionista');
/*!40000 ALTER TABLE `funcao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `funcionario`
--

DROP TABLE IF EXISTS `funcionario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `funcionario` (
  `id_funcionario` int NOT NULL AUTO_INCREMENT,
  `id_funcao` int NOT NULL,
  `id_equipe` int DEFAULT NULL,
  `nome` varchar(150) NOT NULL,
  `cpf` char(11) NOT NULL,
  `data_admissao` date NOT NULL,
  PRIMARY KEY (`id_funcionario`),
  UNIQUE KEY `cpf` (`cpf`),
  KEY `fk_func_funcao` (`id_funcao`),
  KEY `fk_func_equipe` (`id_equipe`),
  CONSTRAINT `fk_func_equipe` FOREIGN KEY (`id_equipe`) REFERENCES `equipe_manutencao` (`id_equipe`),
  CONSTRAINT `fk_func_funcao` FOREIGN KEY (`id_funcao`) REFERENCES `funcao` (`id_funcao`)
) ENGINE=InnoDB AUTO_INCREMENT=1009 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `funcionario`
--

LOCK TABLES `funcionario` WRITE;
/*!40000 ALTER TABLE `funcionario` DISABLE KEYS */;
INSERT INTO `funcionario` VALUES (1001,1,NULL,'Ana Recepcao','00000000001','2025-03-01'),(1002,1,NULL,'Bruno Recepcao','00000000002','2025-03-01'),(1003,2,NULL,'Carla Camareira','00000000003','2025-03-01'),(1004,3,NULL,'Diego Cozinha','00000000004','2025-03-01'),(1005,4,NULL,'Elisa Gerencia','00000000005','2025-03-01'),(1006,5,1,'Fabio Tecnico','00000000006','2025-03-01'),(1007,5,2,'Gisele Tecnica','00000000007','2025-03-01'),(1008,1,NULL,'Helena Atendimento','00000000008','2025-03-01');
/*!40000 ALTER TABLE `funcionario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hospede`
--

DROP TABLE IF EXISTS `hospede`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hospede` (
  `id_hospede` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(150) NOT NULL,
  `tipo_documento` varchar(30) NOT NULL,
  `documento` varchar(30) NOT NULL,
  `nacionalidade` varchar(60) NOT NULL,
  `data_nascimento` date NOT NULL,
  `email` varchar(150) DEFAULT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_hospede`),
  UNIQUE KEY `uq_hospede_documento` (`tipo_documento`,`documento`)
) ENGINE=InnoDB AUTO_INCREMENT=1025 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hospede`
--

LOCK TABLES `hospede` WRITE;
/*!40000 ALTER TABLE `hospede` DISABLE KEYS */;
INSERT INTO `hospede` VALUES (1,'João Silva','CPF','12345678901','Brasileira','1998-05-20','joao@exemplo.com','85999999999'),(1001,'Maria Souza','CPF','90000000000','Brasileira','1980-05-15','hospede1@example.invalid',NULL),(1002,'Pedro Lima','CPF','90000000001','Brasileira','1981-05-15','hospede2@example.invalid',NULL),(1003,'Beatriz Costa','CPF','90000000002','Brasileira','1982-05-15','hospede3@example.invalid',NULL),(1004,'Lucas Alves','CPF','90000000003','Brasileira','1983-05-15','hospede4@example.invalid',NULL),(1005,'Camila Rocha','CPF','90000000004','Brasileira','1984-05-15','hospede5@example.invalid',NULL),(1006,'Rafael Gomes','CPF','90000000005','Brasileira','1985-05-15','hospede6@example.invalid',NULL),(1007,'Juliana Dias','CPF','90000000006','Brasileira','1986-05-15','hospede7@example.invalid',NULL),(1008,'Gabriel Melo','CPF','90000000007','Brasileira','1987-05-15','hospede8@example.invalid',NULL),(1009,'Fernanda Reis','CPF','90000000008','Brasileira','1988-05-15','hospede9@example.invalid',NULL),(1010,'André Lopes','CPF','90000000009','Brasileira','1989-05-15','hospede10@example.invalid',NULL),(1011,'Sofia Martins','CPF','90000000010','Brasileira','1990-05-15','hospede11@example.invalid',NULL),(1012,'Mateus Ribeiro','CPF','90000000011','Brasileira','1991-05-15','hospede12@example.invalid',NULL),(1013,'Isabela Castro','CPF','90000000012','Brasileira','1992-05-15','hospede13@example.invalid',NULL),(1014,'Daniel Nunes','CPF','90000000013','Brasileira','1993-05-15','hospede14@example.invalid',NULL),(1015,'Patricia Ramos','CPF','90000000014','Brasileira','1994-05-15','hospede15@example.invalid',NULL),(1016,'Eduardo Silva','CPF','90000000015','Brasileira','1995-05-15','hospede16@example.invalid',NULL),(1017,'Laura Vieira','CPF','90000000016','Brasileira','1996-05-15','hospede17@example.invalid',NULL),(1018,'Miguel Santos','CPF','90000000017','Brasileira','1997-05-15','hospede18@example.invalid',NULL),(1019,'Clara Araujo','CPF','90000000018','Brasileira','1998-05-15','hospede19@example.invalid',NULL),(1020,'Tiago Freitas','CPF','90000000019','Brasileira','1999-05-15','hospede20@example.invalid',NULL),(1021,'Emma Wilson','PASSAPORTE','TESTE0021','Britânica','1980-05-15','hospede21@example.invalid',NULL),(1022,'Liam Brown','PASSAPORTE','TESTE0022','Canadense','1981-05-15','hospede22@example.invalid',NULL),(1023,'Lucia Garcia','PASSAPORTE','TESTE0023','Argentina','1982-05-15','hospede23@example.invalid',NULL),(1024,'Hugo Ferreira','PASSAPORTE','TESTE0024','Portuguesa','1983-05-15','hospede24@example.invalid',NULL);
/*!40000 ALTER TABLE `hospede` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `manutencao_quarto`
--

DROP TABLE IF EXISTS `manutencao_quarto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `manutencao_quarto` (
  `id_manutencao` int NOT NULL AUTO_INCREMENT,
  `id_quarto` int NOT NULL,
  `id_tipo_manutencao` int NOT NULL,
  `id_equipe` int NOT NULL,
  `data_inicio` date NOT NULL,
  `data_prev_liberacao` date NOT NULL,
  `data_liberacao_real` date DEFAULT NULL,
  `custo` decimal(10,2) NOT NULL DEFAULT '0.00',
  `descricao` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_manutencao`),
  KEY `fk_manut_quarto` (`id_quarto`),
  KEY `fk_manut_tipo` (`id_tipo_manutencao`),
  KEY `fk_manut_equipe` (`id_equipe`),
  CONSTRAINT `fk_manut_equipe` FOREIGN KEY (`id_equipe`) REFERENCES `equipe_manutencao` (`id_equipe`),
  CONSTRAINT `fk_manut_quarto` FOREIGN KEY (`id_quarto`) REFERENCES `quarto` (`id_quarto`),
  CONSTRAINT `fk_manut_tipo` FOREIGN KEY (`id_tipo_manutencao`) REFERENCES `tipo_manutencao` (`id_tipo_manutencao`),
  CONSTRAINT `ck_manut_custo` CHECK ((`custo` >= 0)),
  CONSTRAINT `ck_manut_prev` CHECK ((`data_prev_liberacao` >= `data_inicio`))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `manutencao_quarto`
--

LOCK TABLES `manutencao_quarto` WRITE;
/*!40000 ALTER TABLE `manutencao_quarto` DISABLE KEYS */;
INSERT INTO `manutencao_quarto` VALUES (1,5,2,1,'2026-11-24','2026-12-02',NULL,850.00,'Reparo no ar-condicionado'),(2,10,1,2,'2026-11-25','2026-11-30',NULL,350.00,'Revisão elétrica'),(3,15,2,1,'2026-11-26','2026-12-05',NULL,1200.00,'Reparo hidráulico'),(4,20,1,2,'2026-12-15','2026-12-18',NULL,600.00,'Inspeção programada'),(5,4,2,1,'2026-10-10','2026-10-13','2026-10-12',420.00,'Troca de fechadura');
/*!40000 ALTER TABLE `manutencao_quarto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quarto`
--

DROP TABLE IF EXISTS `quarto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `quarto` (
  `id_quarto` int NOT NULL AUTO_INCREMENT,
  `id_categoria` int NOT NULL,
  `numero` varchar(10) NOT NULL,
  `andar` int NOT NULL,
  PRIMARY KEY (`id_quarto`),
  UNIQUE KEY `numero` (`numero`),
  KEY `fk_quarto_categoria` (`id_categoria`),
  CONSTRAINT `fk_quarto_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `categoria_quarto` (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quarto`
--

LOCK TABLES `quarto` WRITE;
/*!40000 ALTER TABLE `quarto` DISABLE KEYS */;
INSERT INTO `quarto` VALUES (1,1,'101',1),(2,1,'102',1),(3,1,'103',1),(4,1,'104',1),(5,1,'105',1),(6,2,'201',2),(7,2,'202',2),(8,2,'203',2),(9,2,'204',2),(10,2,'205',2),(11,3,'301',3),(12,3,'302',3),(13,3,'303',3),(14,3,'304',3),(15,3,'305',3),(16,4,'401',4),(17,4,'402',4),(18,4,'403',4),(19,4,'404',4),(20,4,'405',4);
/*!40000 ALTER TABLE `quarto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reserva`
--

DROP TABLE IF EXISTS `reserva`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reserva` (
  `id_reserva` int NOT NULL AUTO_INCREMENT,
  `id_hospede` int NOT NULL,
  `id_status` int NOT NULL,
  `id_forma_pagamento` int NOT NULL,
  `id_funcionario` int DEFAULT NULL,
  `data_checkin` date NOT NULL,
  `data_checkout` date NOT NULL,
  `qtd_hospedes` int NOT NULL,
  `valor_total` decimal(10,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id_reserva`),
  KEY `fk_reserva_hospede` (`id_hospede`),
  KEY `fk_reserva_status` (`id_status`),
  KEY `fk_reserva_forma` (`id_forma_pagamento`),
  KEY `fk_reserva_func` (`id_funcionario`),
  CONSTRAINT `fk_reserva_forma` FOREIGN KEY (`id_forma_pagamento`) REFERENCES `forma_pagamento` (`id_forma_pagamento`),
  CONSTRAINT `fk_reserva_func` FOREIGN KEY (`id_funcionario`) REFERENCES `funcionario` (`id_funcionario`),
  CONSTRAINT `fk_reserva_hospede` FOREIGN KEY (`id_hospede`) REFERENCES `hospede` (`id_hospede`),
  CONSTRAINT `fk_reserva_status` FOREIGN KEY (`id_status`) REFERENCES `status_reserva` (`id_status`),
  CONSTRAINT `ck_reserva_datas` CHECK ((`data_checkout` > `data_checkin`)),
  CONSTRAINT `ck_reserva_qtd` CHECK ((`qtd_hospedes` > 0)),
  CONSTRAINT `ck_reserva_valor` CHECK ((`valor_total` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=1035 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reserva`
--

LOCK TABLES `reserva` WRITE;
/*!40000 ALTER TABLE `reserva` DISABLE KEYS */;
INSERT INTO `reserva` VALUES (1,1,2,3,NULL,'2026-12-10','2026-12-13',2,750.00),(1001,1001,4,1,1001,'2026-10-03','2026-10-05',1,500.00),(1002,1002,4,2,1002,'2026-10-07','2026-10-10',2,750.00),(1003,1003,4,3,1001,'2026-10-11','2026-10-15',1,1000.00),(1004,1004,4,4,1002,'2026-10-15','2026-10-17',1,800.00),(1005,1005,4,1,1001,'2026-10-03','2026-10-06',2,1200.00),(1006,1006,4,2,1002,'2026-10-07','2026-10-11',3,1600.00),(1007,1007,4,3,1001,'2026-10-11','2026-10-13',3,1200.00),(1008,1008,4,4,1002,'2026-10-15','2026-10-18',4,1800.00),(1009,1009,4,1,1001,'2026-10-03','2026-10-07',1,2400.00),(1010,1010,4,2,1002,'2026-10-07','2026-10-09',5,2000.00),(1011,1011,4,3,1001,'2026-11-03','2026-11-05',1,500.00),(1012,1012,4,4,1002,'2026-11-07','2026-11-10',2,750.00),(1013,1013,4,1,1001,'2026-11-11','2026-11-15',1,1000.00),(1014,1014,4,2,1002,'2026-11-15','2026-11-17',2,800.00),(1015,1015,4,3,1001,'2026-11-03','2026-11-06',3,1200.00),(1016,1016,4,4,1002,'2026-11-07','2026-11-11',1,1600.00),(1017,1017,4,1,1001,'2026-11-11','2026-11-13',1,1200.00),(1018,1018,4,2,1002,'2026-11-15','2026-11-18',2,1800.00),(1019,1019,4,3,1001,'2026-11-03','2026-11-07',3,2400.00),(1020,1020,4,4,1002,'2026-11-07','2026-11-09',5,2000.00),(1021,1021,4,1,1001,'2026-11-11','2026-11-14',1,3000.00),(1022,1022,4,2,1002,'2026-11-15','2026-11-19',2,4000.00),(1023,1023,2,3,1001,'2026-12-15','2026-12-17',1,500.00),(1024,1024,2,4,1002,'2026-12-18','2026-12-21',2,750.00),(1025,1001,2,1,1001,'2026-12-21','2026-12-25',1,1000.00),(1026,1002,2,2,1002,'2026-12-24','2026-12-26',2,800.00),(1027,1003,2,3,1001,'2026-12-15','2026-12-18',3,1200.00),(1028,1004,2,4,1002,'2026-12-18','2026-12-22',1,1600.00),(1029,1005,2,1,1001,'2026-12-21','2026-12-23',1,1200.00),(1030,1006,2,2,1002,'2026-12-24','2026-12-27',2,1800.00),(1031,1007,2,3,1001,'2026-12-15','2026-12-19',3,2400.00),(1032,1008,2,4,1002,'2026-12-18','2026-12-20',2,2000.00),(1033,1009,3,1,1001,'2026-12-21','2026-12-24',3,3000.00),(1034,1010,1,2,1002,'2026-12-24','2026-12-28',4,4000.00);
/*!40000 ALTER TABLE `reserva` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reserva_quarto`
--

DROP TABLE IF EXISTS `reserva_quarto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reserva_quarto` (
  `id_reserva` int NOT NULL,
  `id_quarto` int NOT NULL,
  `valor_diaria` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_reserva`,`id_quarto`),
  KEY `fk_resq_quarto` (`id_quarto`),
  CONSTRAINT `fk_resq_quarto` FOREIGN KEY (`id_quarto`) REFERENCES `quarto` (`id_quarto`),
  CONSTRAINT `fk_resq_reserva` FOREIGN KEY (`id_reserva`) REFERENCES `reserva` (`id_reserva`),
  CONSTRAINT `ck_resq_valor` CHECK ((`valor_diaria` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reserva_quarto`
--

LOCK TABLES `reserva_quarto` WRITE;
/*!40000 ALTER TABLE `reserva_quarto` DISABLE KEYS */;
INSERT INTO `reserva_quarto` VALUES (1,1,250.00),(1001,1,250.00),(1002,2,250.00),(1003,3,250.00),(1004,6,400.00),(1005,7,400.00),(1006,8,400.00),(1007,11,600.00),(1008,12,600.00),(1009,13,600.00),(1010,16,1000.00),(1011,1,250.00),(1012,2,250.00),(1013,3,250.00),(1014,6,400.00),(1015,7,400.00),(1016,8,400.00),(1017,11,600.00),(1018,12,600.00),(1019,13,600.00),(1020,16,1000.00),(1021,17,1000.00),(1022,18,1000.00),(1023,1,250.00),(1024,2,250.00),(1025,3,250.00),(1026,6,400.00),(1027,7,400.00),(1028,8,400.00),(1029,11,600.00),(1030,12,600.00),(1031,13,600.00),(1032,16,1000.00),(1033,17,1000.00),(1034,18,1000.00);
/*!40000 ALTER TABLE `reserva_quarto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reserva_solicitacao`
--

DROP TABLE IF EXISTS `reserva_solicitacao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reserva_solicitacao` (
  `id_reserva` int NOT NULL,
  `id_solicitacao` int NOT NULL,
  `observacao` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_reserva`,`id_solicitacao`),
  KEY `fk_ressol_solicitacao` (`id_solicitacao`),
  CONSTRAINT `fk_ressol_reserva` FOREIGN KEY (`id_reserva`) REFERENCES `reserva` (`id_reserva`),
  CONSTRAINT `fk_ressol_solicitacao` FOREIGN KEY (`id_solicitacao`) REFERENCES `solicitacao_especial` (`id_solicitacao`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reserva_solicitacao`
--

LOCK TABLES `reserva_solicitacao` WRITE;
/*!40000 ALTER TABLE `reserva_solicitacao` DISABLE KEYS */;
INSERT INTO `reserva_solicitacao` VALUES (1001,1,'Berço para criança'),(1004,4,'Cama adicional se disponível'),(1007,3,'Preferência por vista para o mar'),(1010,2,'Acesso facilitado'),(1013,1,'Berço para criança'),(1016,4,'Cama adicional se disponível'),(1019,3,'Preferência por vista para o mar'),(1022,2,'Acesso facilitado'),(1025,1,'Berço para criança'),(1028,4,'Cama adicional se disponível'),(1031,3,'Preferência por vista para o mar'),(1034,2,'Acesso facilitado');
/*!40000 ALTER TABLE `reserva_solicitacao` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `servico`
--

DROP TABLE IF EXISTS `servico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `servico` (
  `id_servico` int NOT NULL AUTO_INCREMENT,
  `id_cat_servico` int NOT NULL,
  `nome` varchar(100) NOT NULL,
  `preco_padrao` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_servico`),
  KEY `fk_servico_cat` (`id_cat_servico`),
  CONSTRAINT `fk_servico_cat` FOREIGN KEY (`id_cat_servico`) REFERENCES `categoria_servico` (`id_cat_servico`),
  CONSTRAINT `ck_servico_preco` CHECK ((`preco_padrao` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `servico`
--

LOCK TABLES `servico` WRITE;
/*!40000 ALTER TABLE `servico` DISABLE KEYS */;
INSERT INTO `servico` VALUES (1,1,'Café da manhã',45.00),(2,1,'Almoço',75.00),(3,2,'Lavagem de roupas',35.00),(4,3,'Consumo de frigobar',25.00),(5,4,'Massagem relaxante',150.00),(6,5,'Passeio turístico',200.00),(7,6,'Transfer aeroporto',120.00);
/*!40000 ALTER TABLE `servico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `solicitacao_especial`
--

DROP TABLE IF EXISTS `solicitacao_especial`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `solicitacao_especial` (
  `id_solicitacao` int NOT NULL AUTO_INCREMENT,
  `descricao` varchar(150) NOT NULL,
  PRIMARY KEY (`id_solicitacao`),
  UNIQUE KEY `descricao` (`descricao`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `solicitacao_especial`
--

LOCK TABLES `solicitacao_especial` WRITE;
/*!40000 ALTER TABLE `solicitacao_especial` DISABLE KEYS */;
INSERT INTO `solicitacao_especial` VALUES (2,'Acessibilidade'),(1,'Berço'),(4,'Cama extra'),(3,'Vista para o mar');
/*!40000 ALTER TABLE `solicitacao_especial` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `status_reserva`
--

DROP TABLE IF EXISTS `status_reserva`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `status_reserva` (
  `id_status` int NOT NULL AUTO_INCREMENT,
  `descricao` varchar(50) NOT NULL,
  PRIMARY KEY (`id_status`),
  UNIQUE KEY `descricao` (`descricao`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `status_reserva`
--

LOCK TABLES `status_reserva` WRITE;
/*!40000 ALTER TABLE `status_reserva` DISABLE KEYS */;
INSERT INTO `status_reserva` VALUES (3,'Cancelada'),(4,'Concluída'),(2,'Confirmada'),(1,'Pendente');
/*!40000 ALTER TABLE `status_reserva` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipo_cobranca`
--

DROP TABLE IF EXISTS `tipo_cobranca`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_cobranca` (
  `id_tipo_cobranca` int NOT NULL AUTO_INCREMENT,
  `descricao` varchar(50) NOT NULL,
  PRIMARY KEY (`id_tipo_cobranca`),
  UNIQUE KEY `descricao` (`descricao`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipo_cobranca`
--

LOCK TABLES `tipo_cobranca` WRITE;
/*!40000 ALTER TABLE `tipo_cobranca` DISABLE KEYS */;
INSERT INTO `tipo_cobranca` VALUES (2,'Checkout'),(1,'Imediata');
/*!40000 ALTER TABLE `tipo_cobranca` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipo_manutencao`
--

DROP TABLE IF EXISTS `tipo_manutencao`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_manutencao` (
  `id_tipo_manutencao` int NOT NULL AUTO_INCREMENT,
  `descricao` varchar(100) NOT NULL,
  PRIMARY KEY (`id_tipo_manutencao`),
  UNIQUE KEY `descricao` (`descricao`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipo_manutencao`
--

LOCK TABLES `tipo_manutencao` WRITE;
/*!40000 ALTER TABLE `tipo_manutencao` DISABLE KEYS */;
INSERT INTO `tipo_manutencao` VALUES (2,'Corretiva'),(1,'Preventiva');
/*!40000 ALTER TABLE `tipo_manutencao` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-26 14:45:56
