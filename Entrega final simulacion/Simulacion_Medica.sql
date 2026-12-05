-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
--
-- Host: localhost    Database: sistema_atencion
-- ------------------------------------------------------
-- Server version	8.0.36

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
-- Table structure for table `atencion`
--

DROP TABLE IF EXISTS `atencion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `atencion` (
  `idAtencion` int NOT NULL AUTO_INCREMENT,
  `idTurno` int NOT NULL,
  `idMedico` int NOT NULL,
  `hora_inicio` time NOT NULL,
  `hora_fin` time NOT NULL,
  PRIMARY KEY (`idAtencion`),
  KEY `idTurno` (`idTurno`),
  KEY `idMedico` (`idMedico`),
  CONSTRAINT `atencion_ibfk_1` FOREIGN KEY (`idTurno`) REFERENCES `turno` (`idTurno`),
  CONSTRAINT `atencion_ibfk_2` FOREIGN KEY (`idMedico`) REFERENCES `medico` (`idMedico`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `atencion`
--

LOCK TABLES `atencion` WRITE;
/*!40000 ALTER TABLE `atencion` DISABLE KEYS */;
INSERT INTO `atencion` VALUES (1,3,1,'08:25:00','08:40:00'),(2,5,2,'08:40:00','08:55:00'),(3,7,3,'09:00:00','09:15:00'),(4,9,4,'09:15:00','09:30:00'),(5,11,5,'09:30:00','09:45:00'),(6,12,6,'09:40:00','09:55:00'),(7,14,7,'10:00:00','10:15:00'),(8,16,8,'10:20:00','10:35:00'),(9,18,9,'10:40:00','10:55:00'),(10,20,10,'11:00:00','11:20:00'),(11,23,11,'11:45:00','12:05:00'),(12,25,12,'12:15:00','12:30:00'),(13,26,1,'12:30:00','12:50:00'),(14,29,2,'13:15:00','13:30:00'),(15,32,3,'14:00:00','14:20:00'),(16,34,4,'14:30:00','14:50:00'),(17,35,5,'14:45:00','15:10:00'),(18,37,6,'15:15:00','15:35:00'),(19,41,7,'16:15:00','16:30:00'),(20,43,8,'16:45:00','17:05:00'),(21,44,9,'17:00:00','17:25:00'),(22,47,10,'17:45:00','18:05:00'),(23,50,11,'18:30:00','18:55:00'),(24,52,12,'08:15:00','08:35:00'),(25,54,1,'08:45:00','09:05:00'),(26,56,2,'09:15:00','09:35:00'),(27,57,3,'09:30:00','09:55:00'),(28,60,4,'10:15:00','10:40:00'),(29,63,5,'11:00:00','11:20:00'),(30,65,6,'11:30:00','11:50:00'),(31,66,7,'11:45:00','12:10:00'),(32,68,8,'12:15:00','12:40:00'),(33,72,9,'13:15:00','13:35:00'),(34,74,10,'13:45:00','14:05:00'),(35,75,11,'14:00:00','14:25:00'),(36,78,12,'14:45:00','15:10:00'),(37,81,1,'08:00:00','08:25:00'),(38,83,2,'08:40:00','09:05:00'),(39,85,3,'09:20:00','09:40:00'),(40,88,4,'10:20:00','10:45:00'),(41,89,5,'10:40:00','11:05:00'),(42,92,6,'11:40:00','12:00:00'),(43,95,7,'12:40:00','13:05:00'),(44,97,8,'13:20:00','13:45:00'),(45,99,9,'14:00:00','14:25:00'),(46,2,10,'08:20:00','08:45:00'),(47,4,11,'08:30:00','08:50:00'),(48,6,12,'08:50:00','09:10:00'),(49,8,1,'09:10:00','09:35:00'),(50,10,2,'09:20:00','09:45:00'),(51,13,3,'09:50:00','10:10:00'),(52,15,4,'10:10:00','10:35:00'),(53,17,5,'10:30:00','10:55:00'),(54,19,6,'10:50:00','11:15:00'),(55,21,7,'11:15:00','11:40:00'),(56,22,8,'11:30:00','11:55:00'),(57,24,9,'12:00:00','12:20:00'),(58,27,10,'12:45:00','13:10:00'),(59,28,11,'13:00:00','13:25:00'),(60,30,12,'13:30:00','13:50:00'),(61,31,1,'13:45:00','14:10:00'),(62,33,2,'14:15:00','14:40:00'),(63,36,3,'15:00:00','15:25:00'),(64,38,4,'15:30:00','15:55:00'),(65,40,5,'16:00:00','16:25:00'),(66,42,6,'16:30:00','16:50:00'),(67,45,7,'17:15:00','17:40:00'),(68,46,8,'17:30:00','17:55:00'),(69,48,9,'18:00:00','18:25:00'),(70,49,10,'18:15:00','18:40:00'),(71,51,11,'08:00:00','08:20:00'),(72,53,12,'08:30:00','08:55:00'),(73,55,1,'09:00:00','09:25:00'),(74,58,2,'09:45:00','10:10:00'),(75,59,3,'10:00:00','10:25:00'),(76,61,4,'10:30:00','10:55:00'),(77,62,5,'10:45:00','11:10:00'),(78,64,6,'11:15:00','11:40:00'),(79,67,7,'12:00:00','12:25:00'),(80,69,8,'12:30:00','12:55:00'),(81,71,9,'13:00:00','13:25:00'),(82,73,10,'13:30:00','13:55:00'),(83,76,11,'14:15:00','14:40:00'),(84,77,12,'14:30:00','14:55:00'),(85,79,1,'15:00:00','15:25:00'),(86,80,2,'15:15:00','15:40:00'),(87,82,3,'08:20:00','08:45:00'),(88,84,4,'09:00:00','09:25:00'),(89,86,5,'09:40:00','10:05:00'),(90,87,6,'10:00:00','10:25:00'),(91,90,7,'11:00:00','11:25:00'),(92,91,8,'11:20:00','11:45:00'),(93,93,9,'12:00:00','12:25:00'),(94,94,10,'12:20:00','12:45:00'),(95,96,11,'13:00:00','13:25:00'),(96,98,12,'13:40:00','14:05:00'),(97,100,1,'14:20:00','14:45:00'),(98,1,2,'08:15:00','08:40:00'),(99,12,3,'09:40:00','10:05:00'),(100,13,4,'09:50:00','10:15:00');
/*!40000 ALTER TABLE `atencion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `evento`
--

DROP TABLE IF EXISTS `evento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `evento` (
  `idEvento` int NOT NULL AUTO_INCREMENT,
  `tipo_evento` varchar(255) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `impacto` varchar(255) NOT NULL,
  PRIMARY KEY (`idEvento`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evento`
--

LOCK TABLES `evento` WRITE;
/*!40000 ALTER TABLE `evento` DISABLE KEYS */;
INSERT INTO `evento` VALUES (1,'Alta demanda','Alta cantidad de pacientes en urgencias en EPS Nueva EPS','Retraso alto'),(2,'Falta de medico','Ausencia de medico general en turno','Retraso moderado'),(3,'Sistema caido','Falla en el sistema de asignacion de turnos','Retraso alto'),(4,'Paciente grave','Paciente llega con condicion critica','Atencion inmediata'),(5,'Demora administrativa','Retrasos en validacion de afiliacion EPS','Retraso moderado'),(6,'Remision hospitalaria','Paciente remitido desde otro hospital','Atencion prioritaria'),(7,'Accidente de transito','Ingreso por accidente en via publica','Emergencia'),(8,'Epidemia respiratoria','Aumento de casos respiratorios en temporada de lluvias','Retraso alto'),(9,'Falta de camas','No hay camas disponibles para hospitalizacion','Retraso alto'),(10,'Problema de autorizacion','Demora en autorizacion de procedimientos EPS','Retraso moderado'),(11,'Falla electrica','Corte de energia en el hospital','Retraso alto'),(12,'Emergencia cardiaca','Paciente con posible infarto','Emergencia');
/*!40000 ALTER TABLE `evento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `medico`
--

DROP TABLE IF EXISTS `medico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `medico` (
  `idMedico` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) NOT NULL,
  `especialidad` varchar(255) NOT NULL,
  `disponibilidad` varchar(255) NOT NULL,
  PRIMARY KEY (`idMedico`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `medico`
--

LOCK TABLES `medico` WRITE;
/*!40000 ALTER TABLE `medico` DISABLE KEYS */;
INSERT INTO `medico` VALUES (1,'Dr. Carlos Ramirez','Medicina General','Disponible'),(2,'Dra. Ana Torres','Pediatria','Disponible'),(3,'Dr. Luis Martinez','Cardiologia','Ocupado'),(4,'Dra. Paula Herrera','Medicina General','Disponible'),(5,'Dr. Jorge Salazar','Urgencias','Disponible'),(6,'Dra. Marcela Rios','Neurologia','Disponible'),(7,'Dr. Andres Gomez','Medicina Interna','Ocupado'),(8,'Dra. Laura Mejia','Pediatria','Disponible'),(9,'Dr. Felipe Castro','Traumatologia','Disponible'),(10,'Dra. Diana Vargas','Medicina General','Disponible'),(11,'Dr. Sergio Lopez','Cardiologia','Disponible'),(12,'Dra. Natalia Ruiz','Urgencias','Disponible');
/*!40000 ALTER TABLE `medico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `paciente`
--

DROP TABLE IF EXISTS `paciente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `paciente` (
  `idPaciente` int NOT NULL,
  `tipo_documento` varchar(255) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `apellido` varchar(255) NOT NULL,
  `fecha_nacimiento` date NOT NULL,
  `telefono` varchar(15) NOT NULL,
  PRIMARY KEY (`idPaciente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `paciente`
--

LOCK TABLES `paciente` WRITE;
/*!40000 ALTER TABLE `paciente` DISABLE KEYS */;
INSERT INTO `paciente` VALUES (1012456789,'TI','Juan','Perez','2015-05-12','3004567891'),(1023456781,'CC','Maria','Gomez','1988-03-21','3015678912'),(1034567892,'CC','Carlos','Ramirez','1975-11-10','3023456789'),(1045678913,'TI','Laura','Hernandez','2009-07-15','3002345678'),(1056789124,'CC','Andres','Martinez','1995-01-30','3018765432'),(1067891235,'CC','Camila','Rodriguez','1998-04-22','3021234567'),(1078912346,'CC','Santiago','Lopez','1983-09-09','3007654321'),(1089123457,'TI','Valentina','Torres','2012-12-01','3013344556'),(1091234568,'CC','Daniel','Castro','1986-06-18','3026677889'),(1102345679,'CC','Paula','Morales','1992-10-14','3009988776'),(1113456780,'CC','Sebastian','Rojas','1994-02-11','3015566778'),(1124567891,'CC','Natalia','Vargas','1997-08-23','3021122334'),(1135678912,'TI','David','Suarez','2010-05-07','3004455667'),(1146789123,'CC','Tatiana','Mejia','1993-03-19','3017788990'),(1157891234,'TI','Felipe','Cano','2014-07-25','3023344556');
/*!40000 ALTER TABLE `paciente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prioridad`
--

DROP TABLE IF EXISTS `prioridad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prioridad` (
  `idPrioridad` int NOT NULL AUTO_INCREMENT,
  `tipo_prioridad` varchar(255) NOT NULL,
  `nivel` int NOT NULL,
  PRIMARY KEY (`idPrioridad`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prioridad`
--

LOCK TABLES `prioridad` WRITE;
/*!40000 ALTER TABLE `prioridad` DISABLE KEYS */;
INSERT INTO `prioridad` VALUES (1,'Bajo',1),(2,'Normal',2),(3,'Urgente',3),(4,'Emergencia',4);
/*!40000 ALTER TABLE `prioridad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `turno`
--

DROP TABLE IF EXISTS `turno`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `turno` (
  `idTurno` int NOT NULL AUTO_INCREMENT,
  `idPaciente` int NOT NULL,
  `idEvento` int NOT NULL,
  `idPrioridad` int NOT NULL,
  `fecha_llegada` datetime NOT NULL,
  `estado_turno` varchar(255) NOT NULL,
  PRIMARY KEY (`idTurno`),
  KEY `idPaciente` (`idPaciente`),
  KEY `idEvento` (`idEvento`),
  KEY `idPrioridad` (`idPrioridad`),
  CONSTRAINT `turno_ibfk_1` FOREIGN KEY (`idPaciente`) REFERENCES `paciente` (`idPaciente`),
  CONSTRAINT `turno_ibfk_2` FOREIGN KEY (`idEvento`) REFERENCES `evento` (`idEvento`),
  CONSTRAINT `turno_ibfk_3` FOREIGN KEY (`idPrioridad`) REFERENCES `prioridad` (`idPrioridad`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `turno`
--

LOCK TABLES `turno` WRITE;
/*!40000 ALTER TABLE `turno` DISABLE KEYS */;
INSERT INTO `turno` VALUES (1,1,1,2,'2026-03-01 08:15:00','En espera'),(2,2,2,2,'2026-03-01 08:20:00','En espera'),(3,3,4,4,'2026-03-01 08:25:00','Atendido'),(4,4,3,2,'2026-03-01 08:30:00','En espera'),(5,5,7,3,'2026-03-01 08:40:00','Atendido'),(6,6,8,2,'2026-03-01 08:50:00','En espera'),(7,7,1,2,'2026-03-01 09:00:00','Atendido'),(8,8,5,2,'2026-03-01 09:10:00','En espera'),(9,9,9,3,'2026-03-01 09:15:00','Atendido'),(10,10,6,2,'2026-03-01 09:20:00','En espera'),(11,11,2,2,'2026-03-01 09:30:00','Atendido'),(12,12,4,3,'2026-03-01 09:40:00','Atendido'),(13,13,1,2,'2026-03-01 09:50:00','En espera'),(14,14,3,2,'2026-03-01 10:00:00','Atendido'),(15,15,7,3,'2026-03-01 10:10:00','En espera'),(16,1,5,2,'2026-03-01 10:20:00','Atendido'),(17,2,6,2,'2026-03-01 10:30:00','En espera'),(18,3,8,3,'2026-03-01 10:40:00','Atendido'),(19,4,10,2,'2026-03-01 10:50:00','En espera'),(20,5,11,4,'2026-03-01 11:00:00','Atendido'),(21,6,1,1,'2026-03-01 11:15:00','Cancelado'),(22,7,2,2,'2026-03-01 11:30:00','En espera'),(23,8,3,3,'2026-03-01 11:45:00','Atendido'),(24,9,4,1,'2026-03-01 12:00:00','En espera'),(25,10,5,2,'2026-03-01 12:15:00','Atendido'),(26,11,6,4,'2026-03-01 12:30:00','Atendido'),(27,12,7,2,'2026-03-01 12:45:00','En espera'),(28,13,8,3,'2026-03-01 13:00:00','En espera'),(29,14,9,2,'2026-03-01 13:15:00','Atendido'),(30,15,10,1,'2026-03-01 13:30:00','Cancelado'),(31,1,11,2,'2026-03-01 13:45:00','En espera'),(32,2,12,3,'2026-03-01 14:00:00','Atendido'),(33,3,1,2,'2026-03-01 14:15:00','En espera'),(34,4,2,2,'2026-03-01 14:30:00','Atendido'),(35,5,3,4,'2026-03-01 14:45:00','Atendido'),(36,6,4,2,'2026-03-01 15:00:00','En espera'),(37,7,5,3,'2026-03-01 15:15:00','Atendido'),(38,8,6,2,'2026-03-01 15:30:00','En espera'),(39,9,7,1,'2026-03-01 15:45:00','Cancelado'),(40,10,8,2,'2026-03-01 16:00:00','En espera'),(41,11,9,3,'2026-03-01 16:15:00','Atendido'),(42,12,10,2,'2026-03-01 16:30:00','En espera'),(43,13,11,2,'2026-03-01 16:45:00','Atendido'),(44,14,12,4,'2026-03-01 17:00:00','Atendido'),(45,15,1,2,'2026-03-01 17:15:00','En espera'),(46,1,2,3,'2026-03-01 17:30:00','En espera'),(47,2,3,2,'2026-03-01 17:45:00','Atendido'),(48,3,4,1,'2026-03-01 18:00:00','Cancelado'),(49,4,5,2,'2026-03-01 18:15:00','En espera'),(50,5,6,3,'2026-03-01 18:30:00','Atendido'),(51,6,7,2,'2026-03-02 08:00:00','En espera'),(52,7,8,4,'2026-03-02 08:15:00','Atendido'),(53,8,9,2,'2026-03-02 08:30:00','En espera'),(54,9,10,3,'2026-03-02 08:45:00','Atendido'),(55,10,11,2,'2026-03-02 09:00:00','En espera'),(56,11,12,2,'2026-03-02 09:15:00','Atendido'),(57,12,1,4,'2026-03-02 09:30:00','Atendido'),(58,13,2,2,'2026-03-02 09:45:00','En espera'),(59,14,3,3,'2026-03-02 10:00:00','En espera'),(60,15,4,2,'2026-03-02 10:15:00','Atendido'),(61,1,5,1,'2026-03-02 10:30:00','Cancelado'),(62,2,6,2,'2026-03-02 10:45:00','En espera'),(63,3,7,3,'2026-03-02 11:00:00','Atendido'),(64,4,8,2,'2026-03-02 11:15:00','En espera'),(65,5,9,2,'2026-03-02 11:30:00','Atendido'),(66,6,10,4,'2026-03-02 11:45:00','Atendido'),(67,7,11,2,'2026-03-02 12:00:00','En espera'),(68,8,12,3,'2026-03-02 12:15:00','Atendido'),(69,9,1,2,'2026-03-02 12:30:00','En espera'),(70,10,2,1,'2026-03-02 12:45:00','Cancelado'),(71,11,3,2,'2026-03-02 13:00:00','En espera'),(72,12,4,3,'2026-03-02 13:15:00','Atendido'),(73,13,5,2,'2026-03-02 13:30:00','En espera'),(74,14,6,2,'2026-03-02 13:45:00','Atendido'),(75,15,7,4,'2026-03-02 14:00:00','Atendido'),(76,1,8,2,'2026-03-02 14:15:00','En espera'),(77,2,9,3,'2026-03-02 14:30:00','En espera'),(78,3,10,2,'2026-03-02 14:45:00','Atendido'),(79,4,11,1,'2026-03-02 15:00:00','Cancelado'),(80,5,12,2,'2026-03-02 15:15:00','En espera'),(81,6,1,3,'2026-03-03 08:00:00','Atendido'),(82,7,2,2,'2026-03-03 08:20:00','En espera'),(83,8,3,4,'2026-03-03 08:40:00','Atendido'),(84,9,4,2,'2026-03-03 09:00:00','En espera'),(85,10,5,3,'2026-03-03 09:20:00','Atendido'),(86,11,6,2,'2026-03-03 09:40:00','En espera'),(87,12,7,1,'2026-03-03 10:00:00','Cancelado'),(88,13,8,2,'2026-03-03 10:20:00','Atendido'),(89,14,9,4,'2026-03-03 10:40:00','Atendido'),(90,15,10,2,'2026-03-03 11:00:00','En espera'),(91,1,11,3,'2026-03-03 11:20:00','En espera'),(92,2,12,2,'2026-03-03 11:40:00','Atendido'),(93,3,1,1,'2026-03-03 12:00:00','Cancelado'),(94,4,2,2,'2026-03-03 12:20:00','En espera'),(95,5,3,3,'2026-03-03 12:40:00','Atendido'),(96,6,4,2,'2026-03-03 13:00:00','En espera'),(97,7,5,4,'2026-03-03 13:20:00','Atendido'),(98,8,6,2,'2026-03-03 13:40:00','En espera'),(99,9,7,3,'2026-03-03 14:00:00','Atendido'),(100,10,8,2,'2026-03-03 14:20:00','En espera');
/*!40000 ALTER TABLE `turno` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-08 11:28:11
