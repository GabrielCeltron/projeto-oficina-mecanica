CREATE DATABASE  IF NOT EXISTS `oficina_piracicaba` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `oficina_piracicaba`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: oficina_piracicaba
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `checklist_os`
--

DROP TABLE IF EXISTS `checklist_os`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `checklist_os` (
  `id_os` int NOT NULL,
  `num_item` int NOT NULL,
  `descricao_item` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado_constatado` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id_os`,`num_item`),
  CONSTRAINT `fk_checklist_os` FOREIGN KEY (`id_os`) REFERENCES `ordem_servico` (`id_os`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `checklist_os`
--

LOCK TABLES `checklist_os` WRITE;
/*!40000 ALTER TABLE `checklist_os` DISABLE KEYS */;
INSERT INTO `checklist_os` VALUES (1,1,'Nível de Combustível','1/2 Tanque'),(1,2,'Lataria e Pintura','Risco leve para-choque dianteiro'),(1,3,'Pneus','Desgaste normal'),(2,1,'Estepe e Macaco','Conferido e completo'),(2,2,'Nível de Combustível','1/4 Tanque'),(5,1,'Lataria e Pintura','Amassado porta traseira'),(9,1,'Documentos no veículo','CRLV presente'),(11,1,'Painel de Instrumentos','Luz de injeção acesa'),(11,2,'Nível de Combustível','Reserva'),(12,1,'Ruídos','Barulho ao engatar marchas');
/*!40000 ALTER TABLE `checklist_os` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `id_cliente` int NOT NULL AUTO_INCREMENT,
  `nome_razao` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logradouro` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `numero` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `bairro` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cidade` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Piracicaba',
  `uf` char(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'SP',
  `cep` char(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id_cliente`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES (1,'Carlos Eduardo Mendes','carlos.mendes@email.com','Rua Boa Morte','1240','Centro','Piracicaba','SP','13400-140'),(2,'Fernanda Oliveira Lima','fernanda.lima@email.com','Av. Independência','850','Alto','Piracicaba','SP','13419-155'),(3,'Roberto Almeida Souza','roberto.souza@email.com','Rua Moraes Barros','412','Centro','Piracicaba','SP','13400-350'),(4,'Juliana Costa Pereira','juliana.pereira@email.com','Rua Santa Cruz','990','Cidade Alta','Piracicaba','SP','13419-030'),(5,'Marcos Vinícius Silva','marcos.silva@email.com','Av. Carlos Botelho','510','São Dimas','Piracicaba','SP','13416-145'),(6,'Patrícia Gomes Rocha','patricia.rocha@email.com','Rua Tiradentes','320','Centro','Piracicaba','SP','13400-760'),(7,'Transportadora Piracicaba Ltda','frota@transpiracicaba.com.br','Rod. Luiz de Queiroz','Km 158','Distrito Industrial','Piracicaba','SP','13414-000'),(8,'Agropecuária Rio Claro S.A.','logistica@agrorioclaro.com.br','Av. Pádua Dias','1500','Agronomia','Piracicaba','SP','13418-260'),(9,'Construtora Horizonte Ltda','manutencao@horizonte.com.br','Rua do Porto','740','Porto','Piracicaba','SP','13405-230'),(10,'Padaria Pão Quente Ltda','contato@paoquente.com.br','Rua Gov. Pedro de Toledo','615','Centro','Piracicaba','SP','13400-070');
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente_pf`
--

DROP TABLE IF EXISTS `cliente_pf`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente_pf` (
  `id_cliente` int NOT NULL,
  `cpf` char(14) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `rg` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `data_nascimento` date NOT NULL,
  PRIMARY KEY (`id_cliente`),
  UNIQUE KEY `cpf` (`cpf`),
  UNIQUE KEY `rg` (`rg`),
  CONSTRAINT `fk_pf_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente_pf`
--

LOCK TABLES `cliente_pf` WRITE;
/*!40000 ALTER TABLE `cliente_pf` DISABLE KEYS */;
INSERT INTO `cliente_pf` VALUES (1,'111.222.333-44','12.345.678-1','1988-05-12'),(2,'222.333.444-55','23.456.789-2','1992-08-23'),(3,'333.444.555-66','34.567.890-3','1980-11-04'),(4,'444.555.666-77','45.678.901-4','1995-02-19'),(5,'555.666.777-88','56.789.012-5','1990-07-30'),(6,'666.777.888-99','67.890.123-6','1985-12-10');
/*!40000 ALTER TABLE `cliente_pf` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente_pj`
--

DROP TABLE IF EXISTS `cliente_pj`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente_pj` (
  `id_cliente` int NOT NULL,
  `cnpj` char(18) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `inscricao_estadual` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nome_fantasia` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_cliente`),
  UNIQUE KEY `cnpj` (`cnpj`),
  CONSTRAINT `fk_pj_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente_pj`
--

LOCK TABLES `cliente_pj` WRITE;
/*!40000 ALTER TABLE `cliente_pj` DISABLE KEYS */;
INSERT INTO `cliente_pj` VALUES (7,'12.345.678/0001-90','535.111.222.333','TransPira Frota'),(8,'23.456.789/0001-80','535.222.333.444','AgroRio Logística'),(9,'34.567.890/0001-70','535.333.444.555','Horizonte Engenharia'),(10,'45.678.901/0001-60','535.444.555.666','Pão Quente');
/*!40000 ALTER TABLE `cliente_pj` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fornecedor`
--

DROP TABLE IF EXISTS `fornecedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fornecedor` (
  `id_fornecedor` int NOT NULL AUTO_INCREMENT,
  `razao_social` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cnpj` char(18) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cidade` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id_fornecedor`),
  UNIQUE KEY `cnpj` (`cnpj`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fornecedor`
--

LOCK TABLES `fornecedor` WRITE;
/*!40000 ALTER TABLE `fornecedor` DISABLE KEYS */;
INSERT INTO `fornecedor` VALUES (1,'Distribuidora AutoPeças Paulista Ltda','10.111.222/0001-01','(19) 3400-1101','Piracicaba'),(2,'Freios & Suspensão Brasil S.A.','20.222.333/0001-02','(19) 3400-1102','Campinas'),(3,'Lubrificantes do Interior Ltda','30.333.444/0001-03','(19) 3400-1103','Limeira'),(4,'Elétrica Automotiva SP Ltda','40.444.555/0001-04','(19) 3400-1104','Americana'),(5,'Filtros & Correias Nacional Ltda','50.555.666/0001-05','(19) 3400-1105','Piracicaba'),(6,'Embreagens Piracicaba Comércio Ltda','60.666.777/0001-06','(19) 3400-1106','Piracicaba'),(7,'Injeção Eletrônica Tech Ltda','70.777.888/0001-07','(11) 4002-1107','São Paulo'),(8,'Baterias Energia Total S.A.','80.888.999/0001-08','(19) 3400-1108','Sorocaba'),(9,'Rolamentos & Retentores Centro Ltda','90.999.000/0001-09','(19) 3400-1109','Rio Claro'),(10,'Arrefecimento Sul Ltda','11.222.333/0001-10','(19) 3400-1110','Piracicaba');
/*!40000 ALTER TABLE `fornecedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mecanico`
--

DROP TABLE IF EXISTS `mecanico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mecanico` (
  `id_mecanico` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cpf` char(14) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `especialidade` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor_hora_custo` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_mecanico`),
  UNIQUE KEY `cpf` (`cpf`),
  CONSTRAINT `mecanico_chk_1` CHECK ((`valor_hora_custo` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mecanico`
--

LOCK TABLES `mecanico` WRITE;
/*!40000 ALTER TABLE `mecanico` DISABLE KEYS */;
INSERT INTO `mecanico` VALUES (1,'João Batista Ferreira','701.111.222-01','Motor e Injeção',45.00),(2,'Ricardo Nogueira','702.222.333-02','Freios e Suspensão',40.00),(3,'André Luiz Martins','703.333.444-03','Elétrica e Eletrônica',42.00),(4,'Tiago Henrique Dias','704.444.555-04','Revisão Geral',35.00),(5,'Sérgio Aparecido Gomes','705.555.666-05','Transmissão e Embreagem',48.00),(6,'Lucas Gabriel Prado','706.666.777-06','Alinhamento e Suspensão',36.00),(7,'Bruno César Tavares','707.777.888-07','Motor Diesel e Utilitários',50.00),(8,'Fábio Júnior Barbosa','708.888.999-08','Arrefecimento',38.00),(9,'Marcelo Augusto Reis','709.999.000-09','Diagnóstico Avançado',46.00),(10,'Diego Armando Pinto','710.000.111-10','Auxiliar Mecânico',28.00);
/*!40000 ALTER TABLE `mecanico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ordem_servico`
--

DROP TABLE IF EXISTS `ordem_servico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ordem_servico` (
  `id_os` int NOT NULL AUTO_INCREMENT,
  `data_abertura` date NOT NULL,
  `data_fechamento` date DEFAULT NULL,
  `status` enum('Aberta','Em Execucao','Concluida','Cancelada') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Aberta',
  `observacoes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `id_veiculo` int NOT NULL,
  `id_cliente_solicitante` int NOT NULL,
  PRIMARY KEY (`id_os`),
  KEY `fk_os_veiculo` (`id_veiculo`),
  KEY `fk_os_cliente` (`id_cliente_solicitante`),
  CONSTRAINT `fk_os_cliente` FOREIGN KEY (`id_cliente_solicitante`) REFERENCES `cliente` (`id_cliente`),
  CONSTRAINT `fk_os_veiculo` FOREIGN KEY (`id_veiculo`) REFERENCES `veiculo` (`id_veiculo`),
  CONSTRAINT `chk_datas_os` CHECK (((`data_fechamento` is null) or (`data_fechamento` >= `data_abertura`)))
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ordem_servico`
--

LOCK TABLES `ordem_servico` WRITE;
/*!40000 ALTER TABLE `ordem_servico` DISABLE KEYS */;
INSERT INTO `ordem_servico` VALUES (1,'2026-08-10','2026-08-11','Concluida','Revisão preventiva 60.000 km',1,1),(2,'2026-08-18','2026-08-20','Concluida','Troca de freios e suspensão frota',2,7),(3,'2026-09-05','2026-09-06','Concluida','Falha na ignição e troca de correia',1,1),(4,'2026-09-14','2026-09-15','Concluida','Revisão periódica',3,3),(5,'2026-09-22','2026-09-24','Concluida','Manutenção pesada utilitário',4,8),(6,'2026-10-03','2026-10-04','Concluida','Revisão pré-compra novo proprietário',1,2),(7,'2026-10-12','2026-10-13','Concluida','Superaquecimento no motor',5,4),(8,'2026-10-20','2026-10-21','Concluida','Alinhamento e freios traseiros',1,2),(9,'2026-11-02','2026-11-03','Concluida','Troca de amortecedores frota',6,9),(10,'2026-11-05','2026-11-06','Concluida','Revisão elétrica e arrefecimento',7,5),(11,'2026-10-15',NULL,'Aberta','Aguardando peça do fornecedor',8,6),(12,'2026-10-25',NULL,'Em Execucao','Desmontagem de câmbio e embreagem',9,7);
/*!40000 ALTER TABLE `ordem_servico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `os_peca`
--

DROP TABLE IF EXISTS `os_peca`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `os_peca` (
  `id_os` int NOT NULL,
  `id_peca` int NOT NULL,
  `quantidade` int NOT NULL,
  `valor_unitario_praticado` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_os`,`id_peca`),
  KEY `fk_ospeca_peca` (`id_peca`),
  CONSTRAINT `fk_ospeca_os` FOREIGN KEY (`id_os`) REFERENCES `ordem_servico` (`id_os`),
  CONSTRAINT `fk_ospeca_peca` FOREIGN KEY (`id_peca`) REFERENCES `peca` (`id_peca`),
  CONSTRAINT `os_peca_chk_1` CHECK ((`quantidade` > 0)),
  CONSTRAINT `os_peca_chk_2` CHECK ((`valor_unitario_praticado` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `os_peca`
--

LOCK TABLES `os_peca` WRITE;
/*!40000 ALTER TABLE `os_peca` DISABLE KEYS */;
INSERT INTO `os_peca` VALUES (1,1,4,48.00),(1,2,1,35.00),(2,3,1,140.00),(2,4,1,170.00),(3,1,4,50.00),(3,5,1,280.00),(4,2,1,36.00),(4,6,1,500.00),(5,7,1,410.00),(5,8,1,42.00),(6,1,4,52.00),(6,3,1,145.00),(7,4,1,180.00),(7,9,1,210.00),(8,2,1,38.00),(8,5,1,290.00),(9,6,1,520.00),(9,8,1,45.00),(10,3,1,145.00),(10,7,1,430.00);
/*!40000 ALTER TABLE `os_peca` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `os_servico`
--

DROP TABLE IF EXISTS `os_servico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `os_servico` (
  `id_os` int NOT NULL,
  `id_servico` int NOT NULL,
  `id_mecanico` int NOT NULL,
  `horas_trabalhadas` decimal(5,2) NOT NULL,
  `valor_hora_praticado` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_os`,`id_servico`,`id_mecanico`),
  KEY `fk_osserv_serv` (`id_servico`),
  KEY `fk_osserv_mec` (`id_mecanico`),
  CONSTRAINT `fk_osserv_mec` FOREIGN KEY (`id_mecanico`) REFERENCES `mecanico` (`id_mecanico`),
  CONSTRAINT `fk_osserv_os` FOREIGN KEY (`id_os`) REFERENCES `ordem_servico` (`id_os`),
  CONSTRAINT `fk_osserv_serv` FOREIGN KEY (`id_servico`) REFERENCES `servico` (`id_servico`),
  CONSTRAINT `os_servico_chk_1` CHECK ((`horas_trabalhadas` > 0)),
  CONSTRAINT `os_servico_chk_2` CHECK ((`valor_hora_praticado` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `os_servico`
--

LOCK TABLES `os_servico` WRITE;
/*!40000 ALTER TABLE `os_servico` DISABLE KEYS */;
INSERT INTO `os_servico` VALUES (1,1,1,1.00,110.00),(1,2,2,1.50,140.00),(2,3,2,2.00,210.00),(2,4,3,1.00,130.00),(3,1,1,1.00,115.00),(3,5,4,1.00,105.00),(4,2,3,1.50,145.00),(4,6,5,2.00,175.00),(5,7,4,2.00,155.00),(5,8,6,1.50,145.00),(6,1,1,1.00,120.00),(6,3,7,2.50,220.00),(7,4,5,1.00,140.00),(7,9,8,3.00,240.00),(8,2,6,1.50,150.00),(8,5,9,1.00,110.00),(9,6,1,2.50,180.00),(9,8,3,1.50,150.00),(10,3,2,2.00,220.00),(10,7,4,2.00,160.00);
/*!40000 ALTER TABLE `os_servico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `peca`
--

DROP TABLE IF EXISTS `peca`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `peca` (
  `id_peca` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo_fabricante` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `qtd_estoque` int NOT NULL DEFAULT '0',
  `estoque_minimo` int NOT NULL DEFAULT '5',
  `valor_venda_atual` decimal(10,2) NOT NULL,
  `id_fornecedor` int NOT NULL,
  PRIMARY KEY (`id_peca`),
  UNIQUE KEY `codigo_fabricante` (`codigo_fabricante`),
  KEY `fk_peca_fornecedor` (`id_fornecedor`),
  CONSTRAINT `fk_peca_fornecedor` FOREIGN KEY (`id_fornecedor`) REFERENCES `fornecedor` (`id_fornecedor`),
  CONSTRAINT `peca_chk_1` CHECK ((`qtd_estoque` >= 0)),
  CONSTRAINT `peca_chk_2` CHECK ((`estoque_minimo` >= 0)),
  CONSTRAINT `peca_chk_3` CHECK ((`valor_venda_atual` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `peca`
--

LOCK TABLES `peca` WRITE;
/*!40000 ALTER TABLE `peca` DISABLE KEYS */;
INSERT INTO `peca` VALUES (1,'Óleo Sintético 5W30 1L','LUB-5W30',40,15,52.00,3),(2,'Filtro de Óleo Motor 1.0/1.6','FLT-0102',3,10,38.00,5),(3,'Jogo Pastilha de Freio Dianteira','FR-9088',12,6,145.00,2),(4,'Vela de Ignição Iridium (Jogo)','IGN-4410',14,5,180.00,7),(5,'Kit Correia Dentada + Tensor','COR-7721',2,5,290.00,5),(6,'Amortecedor Dianteiro Par','SUS-3310',8,4,520.00,2),(7,'Bateria 60Ah Selada','BAT-6000',9,4,430.00,8),(8,'Filtro de Ar do Motor','FLT-2040',22,8,45.00,5),(9,'Bomba d\'Água Completa','ARR-1190',7,3,210.00,10),(10,'Sensor de Oxigênio (Sonda Lambda)','INJ-8899',6,3,310.00,7);
/*!40000 ALTER TABLE `peca` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `servico`
--

DROP TABLE IF EXISTS `servico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `servico` (
  `id_servico` int NOT NULL AUTO_INCREMENT,
  `descricao` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `valor_hora_padrao` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_servico`),
  CONSTRAINT `servico_chk_1` CHECK ((`valor_hora_padrao` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `servico`
--

LOCK TABLES `servico` WRITE;
/*!40000 ALTER TABLE `servico` DISABLE KEYS */;
INSERT INTO `servico` VALUES (1,'Troca de Óleo e Filtros',120.00),(2,'Revisão Sistema de Freios',150.00),(3,'Troca de Correia Dentada',220.00),(4,'Diagnóstico Injeção Eletrônica',140.00),(5,'Alinhamento e Balanceamento',110.00),(6,'Substituição de Amortecedores',180.00),(7,'Manutenção Sistema de Arrefecimento',160.00),(8,'Revisão Elétrica Geral',150.00),(9,'Troca de Kit Embreagem',250.00),(10,'Retífica Completa de Cabeçote',300.00);
/*!40000 ALTER TABLE `servico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `telefone_cliente`
--

DROP TABLE IF EXISTS `telefone_cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `telefone_cliente` (
  `id_cliente` int NOT NULL,
  `telefone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id_cliente`,`telefone`),
  CONSTRAINT `fk_tel_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `telefone_cliente`
--

LOCK TABLES `telefone_cliente` WRITE;
/*!40000 ALTER TABLE `telefone_cliente` DISABLE KEYS */;
INSERT INTO `telefone_cliente` VALUES (1,'(19) 3422-1001'),(1,'(19) 99111-1001'),(2,'(19) 99111-1002'),(3,'(19) 99111-1003'),(4,'(19) 99111-1004'),(5,'(19) 99111-1005'),(6,'(19) 99111-1006'),(7,'(19) 3433-2007'),(7,'(19) 99222-2007'),(8,'(19) 3433-2008'),(9,'(19) 3433-2009'),(10,'(19) 3433-2010');
/*!40000 ALTER TABLE `telefone_cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `veiculo`
--

DROP TABLE IF EXISTS `veiculo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `veiculo` (
  `id_veiculo` int NOT NULL AUTO_INCREMENT,
  `placa` char(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `marca` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `modelo` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ano` int NOT NULL,
  `cor` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_cliente_atual` int NOT NULL,
  PRIMARY KEY (`id_veiculo`),
  UNIQUE KEY `placa` (`placa`),
  KEY `fk_veiculo_cliente` (`id_cliente_atual`),
  CONSTRAINT `fk_veiculo_cliente` FOREIGN KEY (`id_cliente_atual`) REFERENCES `cliente` (`id_cliente`),
  CONSTRAINT `veiculo_chk_1` CHECK ((`ano` between 1950 and 2030))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `veiculo`
--

LOCK TABLES `veiculo` WRITE;
/*!40000 ALTER TABLE `veiculo` DISABLE KEYS */;
INSERT INTO `veiculo` VALUES (1,'ABC-1D23','Volkswagen','Gol 1.0',2012,'Prata',2),(2,'DEF-2E34','Fiat','Strada Endurance',2021,'Branco',7),(3,'GHI-3F45','Chevrolet','Onix LT',2020,'Preto',3),(4,'JKL-4G56','Toyota','Hilux CD',2022,'Prata',8),(5,'MNO-5H67','Hyundai','HB20 Comfort',2019,'Branco',4),(6,'PQR-6I78','Ford','Ranger XLS',2021,'Azul',9),(7,'STU-7J89','Honda','Civic EXL',2018,'Cinza',5),(8,'VWX-8K90','Renault','Kwid Zen',2022,'Vermelho',6),(9,'YZA-9L01','Fiat','Fiorino Furgão',2020,'Branco',7),(10,'BCD-0M12','Volkswagen','Saveiro Robust',2023,'Branco',9);
/*!40000 ALTER TABLE `veiculo` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-28 13:29:51
