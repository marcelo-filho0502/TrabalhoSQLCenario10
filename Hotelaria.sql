-- MySQL dump 10.13  Distrib 9.7.4, for Linux (x86_64)
--
-- Host: 127.0.0.1    Database: hotelaria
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

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '71b7e22f-dd3d-11f1-a306-983b8fd42df3:1-218';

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `consumo_servico`
--

LOCK TABLES `consumo_servico` WRITE;
/*!40000 ALTER TABLE `consumo_servico` DISABLE KEYS */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `escala_trabalho`
--

LOCK TABLES `escala_trabalho` WRITE;
/*!40000 ALTER TABLE `escala_trabalho` DISABLE KEYS */;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `funcionario`
--

LOCK TABLES `funcionario` WRITE;
/*!40000 ALTER TABLE `funcionario` DISABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hospede`
--

LOCK TABLES `hospede` WRITE;
/*!40000 ALTER TABLE `hospede` DISABLE KEYS */;
INSERT INTO `hospede` VALUES (1,'João Silva','CPF','12345678901','Brasileira','1998-05-20','joao@exemplo.com','85999999999');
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `manutencao_quarto`
--

LOCK TABLES `manutencao_quarto` WRITE;
/*!40000 ALTER TABLE `manutencao_quarto` DISABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reserva`
--

LOCK TABLES `reserva` WRITE;
/*!40000 ALTER TABLE `reserva` DISABLE KEYS */;
INSERT INTO `reserva` VALUES (1,1,2,3,NULL,'2026-12-10','2026-12-13',2,750.00);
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
INSERT INTO `reserva_quarto` VALUES (1,1,250.00);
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

-- Dump completed on 2026-11-23 10:49:22
