-- MySQL dump 10.13  Distrib 8.4.13, for Linux (x86_64)
--
-- Host: localhost    Database: firma_abogados
-- ------------------------------------------------------
-- Server version	8.4.13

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
-- Current Database: `firma_abogados`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `firma_abogados` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `firma_abogados`;

--
-- Table structure for table `abogados`
--

DROP TABLE IF EXISTS `abogados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `abogados` (
  `id_abogado` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  PRIMARY KEY (`id_abogado`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `abogados`
--

LOCK TABLES `abogados` WRITE;
/*!40000 ALTER TABLE `abogados` DISABLE KEYS */;
INSERT INTO `abogados` VALUES (1,'Diane Campbell'),(2,'Harold Gray'),(3,'William Harris'),(4,'Keith Lee'),(5,'Samuel Jackson'),(6,'Ana Torres');
/*!40000 ALTER TABLE `abogados` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aseguradoras`
--

DROP TABLE IF EXISTS `aseguradoras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aseguradoras` (
  `id_aseguradora` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  PRIMARY KEY (`id_aseguradora`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aseguradoras`
--

LOCK TABLES `aseguradoras` WRITE;
/*!40000 ALTER TABLE `aseguradoras` DISABLE KEYS */;
INSERT INTO `aseguradoras` VALUES (2,'ANCON'),(1,'ASSA'),(3,'CONANCE'),(4,'INTEROCEANICA'),(6,'MAPFRE'),(5,'PARTICULAR');
/*!40000 ALTER TABLE `aseguradoras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `expedientes`
--

DROP TABLE IF EXISTS `expedientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `expedientes` (
  `id_expediente` int NOT NULL AUTO_INCREMENT,
  `conductor` varchar(100) NOT NULL,
  `numero_caso` varchar(30) NOT NULL,
  `id_aseguradora` int NOT NULL,
  `id_tipo_caso` int NOT NULL,
  `id_abogado` int NOT NULL,
  `id_juzgado` int NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_finalizacion` date DEFAULT NULL,
  `formato` varchar(50) DEFAULT NULL,
  `estado` enum('Pendiente','En curso','Cerrado') DEFAULT 'Pendiente',
  PRIMARY KEY (`id_expediente`),
  KEY `id_aseguradora` (`id_aseguradora`),
  KEY `id_tipo_caso` (`id_tipo_caso`),
  KEY `id_abogado` (`id_abogado`),
  KEY `id_juzgado` (`id_juzgado`),
  CONSTRAINT `expedientes_ibfk_1` FOREIGN KEY (`id_aseguradora`) REFERENCES `aseguradoras` (`id_aseguradora`),
  CONSTRAINT `expedientes_ibfk_2` FOREIGN KEY (`id_tipo_caso`) REFERENCES `tipos_casos` (`id_tipo_caso`),
  CONSTRAINT `expedientes_ibfk_3` FOREIGN KEY (`id_abogado`) REFERENCES `abogados` (`id_abogado`),
  CONSTRAINT `expedientes_ibfk_4` FOREIGN KEY (`id_juzgado`) REFERENCES `juzgados` (`id_juzgado`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expedientes`
--

LOCK TABLES `expedientes` WRITE;
/*!40000 ALTER TABLE `expedientes` DISABLE KEYS */;
INSERT INTO `expedientes` VALUES (1,'Franco Campbell','5435435',1,2,2,2,'2019-01-09','2019-03-15','5435435','Cerrado'),(2,'Anthony Trejo','1002',1,1,1,5,'2019-01-07',NULL,'1002','Pendiente'),(3,'Angel Delgado','1003',2,2,2,4,'2019-01-07',NULL,'1003','En curso'),(4,'Ricardo de Alba','1004',1,1,3,3,'2019-01-07',NULL,'1004','Pendiente'),(5,'Martin Amado Martinez','1005',1,2,4,1,'2017-03-09',NULL,'1005','En curso'),(6,'Carlos Perez','1006',2,1,3,2,'2026-12-08',NULL,'1006','Pendiente');
/*!40000 ALTER TABLE `expedientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `juzgados`
--

DROP TABLE IF EXISTS `juzgados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `juzgados` (
  `id_juzgado` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  PRIMARY KEY (`id_juzgado`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `juzgados`
--

LOCK TABLES `juzgados` WRITE;
/*!40000 ALTER TABLE `juzgados` DISABLE KEYS */;
INSERT INTO `juzgados` VALUES (1,'Juzgado 1ro (Pedregal)'),(2,'Juzgado 2do (Pedregal)'),(3,'Juzgado 3ro (Pedregal)'),(4,'Juzgado 4to (Pedregal)'),(5,'Juzgado 5to (Pedregal)'),(6,'Juzgado de Panama');
/*!40000 ALTER TABLE `juzgados` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipos_casos`
--

DROP TABLE IF EXISTS `tipos_casos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipos_casos` (
  `id_tipo_caso` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  PRIMARY KEY (`id_tipo_caso`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipos_casos`
--

LOCK TABLES `tipos_casos` WRITE;
/*!40000 ALTER TABLE `tipos_casos` DISABLE KEYS */;
INSERT INTO `tipos_casos` VALUES (3,'Civil'),(2,'Penal'),(1,'Transito');
/*!40000 ALTER TABLE `tipos_casos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `usuario` varchar(50) NOT NULL,
  `contrasena` varchar(255) NOT NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `usuario` (`usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'Juan Perez','juan','scrypt:32768:8:1$1MDFPtQtrwIy2Cza$acd20c803c1f440083c9a22d3bd9240908e09cc77b6f21766f96f93b7dfe3ba4cacc59f8e1f1920d465d2a63c544b3d37fff3abb95c126d3f0a2820bec837903');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vista_cerrados`
--

DROP TABLE IF EXISTS `vista_cerrados`;
/*!50001 DROP VIEW IF EXISTS `vista_cerrados`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vista_cerrados` AS SELECT 
 1 AS `id_expediente`,
 1 AS `conductor`,
 1 AS `numero_caso`,
 1 AS `fecha_finalizacion`,
 1 AS `estado`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vista_expedientes`
--

DROP TABLE IF EXISTS `vista_expedientes`;
/*!50001 DROP VIEW IF EXISTS `vista_expedientes`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vista_expedientes` AS SELECT 
 1 AS `id_expediente`,
 1 AS `conductor`,
 1 AS `numero_caso`,
 1 AS `aseguradora`,
 1 AS `tipo_caso`,
 1 AS `abogado`,
 1 AS `juzgado`,
 1 AS `fecha_inicio`,
 1 AS `fecha_finalizacion`,
 1 AS `estado`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vista_pendientes`
--

DROP TABLE IF EXISTS `vista_pendientes`;
/*!50001 DROP VIEW IF EXISTS `vista_pendientes`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vista_pendientes` AS SELECT 
 1 AS `id_expediente`,
 1 AS `conductor`,
 1 AS `numero_caso`,
 1 AS `fecha_inicio`,
 1 AS `estado`*/;
SET character_set_client = @saved_cs_client;

--
-- Current Database: `firma_abogados`
--

USE `firma_abogados`;

--
-- Final view structure for view `vista_cerrados`
--

/*!50001 DROP VIEW IF EXISTS `vista_cerrados`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = latin1 */;
/*!50001 SET character_set_results     = latin1 */;
/*!50001 SET collation_connection      = latin1_swedish_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_cerrados` AS select `expedientes`.`id_expediente` AS `id_expediente`,`expedientes`.`conductor` AS `conductor`,`expedientes`.`numero_caso` AS `numero_caso`,`expedientes`.`fecha_finalizacion` AS `fecha_finalizacion`,`expedientes`.`estado` AS `estado` from `expedientes` where (`expedientes`.`estado` = 'Cerrado') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vista_expedientes`
--

/*!50001 DROP VIEW IF EXISTS `vista_expedientes`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = latin1 */;
/*!50001 SET character_set_results     = latin1 */;
/*!50001 SET collation_connection      = latin1_swedish_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_expedientes` AS select `expedientes`.`id_expediente` AS `id_expediente`,`expedientes`.`conductor` AS `conductor`,`expedientes`.`numero_caso` AS `numero_caso`,`aseguradoras`.`nombre` AS `aseguradora`,`tipos_casos`.`nombre` AS `tipo_caso`,`abogados`.`nombre` AS `abogado`,`juzgados`.`nombre` AS `juzgado`,`expedientes`.`fecha_inicio` AS `fecha_inicio`,`expedientes`.`fecha_finalizacion` AS `fecha_finalizacion`,`expedientes`.`estado` AS `estado` from ((((`expedientes` join `aseguradoras` on((`expedientes`.`id_aseguradora` = `aseguradoras`.`id_aseguradora`))) join `tipos_casos` on((`expedientes`.`id_tipo_caso` = `tipos_casos`.`id_tipo_caso`))) join `abogados` on((`expedientes`.`id_abogado` = `abogados`.`id_abogado`))) join `juzgados` on((`expedientes`.`id_juzgado` = `juzgados`.`id_juzgado`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vista_pendientes`
--

/*!50001 DROP VIEW IF EXISTS `vista_pendientes`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = latin1 */;
/*!50001 SET character_set_results     = latin1 */;
/*!50001 SET collation_connection      = latin1_swedish_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_pendientes` AS select `expedientes`.`id_expediente` AS `id_expediente`,`expedientes`.`conductor` AS `conductor`,`expedientes`.`numero_caso` AS `numero_caso`,`expedientes`.`fecha_inicio` AS `fecha_inicio`,`expedientes`.`estado` AS `estado` from `expedientes` where (`expedientes`.`estado` = 'Pendiente') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-08 23:41:17
