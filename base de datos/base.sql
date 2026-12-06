-- base de datos completa del proyecto inscripciones a cursos
-- crea la base proyecto con todas las tablas y los datos (usuarios demo incluidos)
-- y al final crea el usuario gestion_app que usa el programa
--
-- como usarlo: abrir HeidiSQL con root > archivo > cargar archivo sql > elegir este archivo > F9
-- despues copiar conexion\conexion.ini.ejemplo como conexion\conexion.ini y listo, ya tienen la misma clave
--
-- si ya existe una base proyecto en esa pc, este archivo borra sus tablas y las vuelve a crear

/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.8.8-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: proyecto
-- ------------------------------------------------------
-- Server version	11.8.8-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Current Database: `proyecto`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `proyecto` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci */;

USE `proyecto`;

--
-- Table structure for table `administradores`
--

DROP TABLE IF EXISTS `administradores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `administradores` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(20) NOT NULL,
  `apellido` varchar(20) NOT NULL,
  `dni` varchar(8) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password_hash` varchar(100) NOT NULL,
  `estado` enum('activo','inactivo') NOT NULL DEFAULT 'activo',
  `fecha_creacion` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_administradores_dni` (`dni`),
  UNIQUE KEY `uq_administradores_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `administradores`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `administradores` WRITE;
/*!40000 ALTER TABLE `administradores` DISABLE KEYS */;
INSERT INTO `administradores` VALUES
(1,'Matias','Caballero','43025150','matiezecaba19@gmail.com','$2a$11$zct12tJEB5biWqJPkUjuRemNW60EIKTFj7HncNt/EG1zOPYeE08da','activo','2026-09-21 17:57:43'),
(8,'Admin','Demo','11111111','admin@demo.com','$2a$11$b/aOqXoBIZnlMxroioY4f.aexqJuH1rFxgbH23zpA57kXlmt9RUaC','activo','2026-10-29 17:09:59');
/*!40000 ALTER TABLE `administradores` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `alumnos`
--

DROP TABLE IF EXISTS `alumnos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `alumnos` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(20) NOT NULL,
  `apellido` varchar(20) NOT NULL,
  `dni` varchar(8) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password_hash` varchar(100) NOT NULL,
  `estado` enum('pendiente','activo','inactivo') NOT NULL DEFAULT 'pendiente',
  `fecha_creacion` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_alumnos_dni` (`dni`),
  UNIQUE KEY `uq_alumnos_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alumnos`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `alumnos` WRITE;
/*!40000 ALTER TABLE `alumnos` DISABLE KEYS */;
INSERT INTO `alumnos` VALUES
(1,'Ana','Gomez','40111222','ana.gomez@prueba.com','$2a$11$hd.uSqkdBBsu9mUyAsu0Qu/WxF2v9TQPEI1bLjxu25obWtEotE8Ty','activo','2026-09-21 18:57:40'),
(3,'Carlos','Lopez','40222333','carlos.lopez@prueba.com','$2a$11$hd.uSqkdBBsu9mUyAsu0Qu/WxF2v9TQPEI1bLjxu25obWtEotE8Ty','activo','2026-09-24 07:25:22'),
(4,'Lucia','Fernandez','40333444','lucia.fernandez@prueba.com','$2a$11$hd.uSqkdBBsu9mUyAsu0Qu/WxF2v9TQPEI1bLjxu25obWtEotE8Ty','activo','2026-09-24 07:25:22'),
(5,'Martin','Sosa','40444555','martin.sosa@prueba.com','$2a$11$hd.uSqkdBBsu9mUyAsu0Qu/WxF2v9TQPEI1bLjxu25obWtEotE8Ty','activo','2026-09-24 07:25:22'),
(6,'Sofia','Ruiz','40555666','sofia.ruiz@prueba.com','$2a$11$hd.uSqkdBBsu9mUyAsu0Qu/WxF2v9TQPEI1bLjxu25obWtEotE8Ty','activo','2026-09-24 07:25:22'),
(28,'Lucas','Fernandez','44444444','lucas.fernandez@demo.com','$2a$11$b/aOqXoBIZnlMxroioY4f.aexqJuH1rFxgbH23zpA57kXlmt9RUaC','activo','2026-10-29 17:09:59'),
(29,'Sofia','Benitez','55555555','sofia.benitez@demo.com','$2a$11$b/aOqXoBIZnlMxroioY4f.aexqJuH1rFxgbH23zpA57kXlmt9RUaC','pendiente','2026-10-29 17:09:59');
/*!40000 ALTER TABLE `alumnos` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `categorias`
--

DROP TABLE IF EXISTS `categorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorias` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(30) NOT NULL,
  `descripcion` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_categorias_nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorias`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `categorias` WRITE;
/*!40000 ALTER TABLE `categorias` DISABLE KEYS */;
INSERT INTO `categorias` VALUES
(1,'Programación','Cursos de desarrollo de software'),
(2,'Diseño','Diseño gráfico y web'),
(3,'Idiomas','Cursos de idiomas'),
(4,'Marketing','Marketing digital y redes');
/*!40000 ALTER TABLE `categorias` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `cobranza`
--

DROP TABLE IF EXISTS `cobranza`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cobranza` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(20) NOT NULL,
  `apellido` varchar(20) NOT NULL,
  `dni` varchar(8) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password_hash` varchar(100) NOT NULL,
  `estado` enum('pendiente','activo','inactivo','rechazado') NOT NULL DEFAULT 'pendiente',
  `fecha_creacion` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_cobranza_dni` (`dni`),
  UNIQUE KEY `uq_cobranza_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cobranza`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `cobranza` WRITE;
/*!40000 ALTER TABLE `cobranza` DISABLE KEYS */;
INSERT INTO `cobranza` VALUES
(1,'Laura','Diaz','35111222','laura.diaz@prueba.com','$2a$11$5H3q3fJGFZtETsi60zxlQePCz.xPIcOO6R/z4RXGaqyF8AgEof2h.','activo','2026-09-21 19:33:16'),
(10,'Carla','Ruiz','33333333','carla.ruiz@demo.com','$2a$11$b/aOqXoBIZnlMxroioY4f.aexqJuH1rFxgbH23zpA57kXlmt9RUaC','activo','2026-10-29 17:09:59');
/*!40000 ALTER TABLE `cobranza` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `cursos`
--

DROP TABLE IF EXISTS `cursos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cursos` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `titulo` varchar(30) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `profesor_id` int(10) unsigned NOT NULL,
  `categoria_id` int(10) unsigned NOT NULL,
  `precio` decimal(10,2) NOT NULL DEFAULT 0.00,
  `estado` enum('borrador','publicado','cerrado') NOT NULL DEFAULT 'borrador',
  `nivel` enum('inicial','intermedio','avanzado') NOT NULL DEFAULT 'inicial',
  `fecha_creacion` datetime NOT NULL DEFAULT current_timestamp(),
  `portada` longblob DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_cursos_profesor` (`profesor_id`),
  KEY `idx_cursos_categoria` (`categoria_id`),
  KEY `idx_cursos_titulo` (`titulo`),
  CONSTRAINT `fk_cursos_categoria` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`),
  CONSTRAINT `fk_cursos_profesor` FOREIGN KEY (`profesor_id`) REFERENCES `profesores` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cursos`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `cursos` WRITE;
/*!40000 ALTER TABLE `cursos` DISABLE KEYS */;
INSERT INTO `cursos` VALUES
(2,'Introducción a VB.NET','Primeros pasos con Visual Basic',1,1,15000.00,'publicado','intermedio','2026-09-24 07:25:22',NULL),
(3,'Diseño web básico','HTML y CSS desde cero',1,2,12000.00,'borrador','intermedio','2026-09-24 07:25:22',NULL),
(12,'Marketing en redes sociales','Cómo armar contenido para Instagram y TikTok y medir resultados.',22,4,18000.00,'publicado','inicial','2026-10-29 17:09:59',NULL);
/*!40000 ALTER TABLE `cursos` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `imagenes_leccion`
--

DROP TABLE IF EXISTS `imagenes_leccion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `imagenes_leccion` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `leccion_id` int(10) unsigned NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `imagen` mediumblob NOT NULL,
  `orden` smallint(5) unsigned NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  KEY `idx_imagenes_leccion` (`leccion_id`),
  CONSTRAINT `fk_imagenes_leccion` FOREIGN KEY (`leccion_id`) REFERENCES `lecciones` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `imagenes_leccion`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `imagenes_leccion` WRITE;
/*!40000 ALTER TABLE `imagenes_leccion` DISABLE KEYS */;
/*!40000 ALTER TABLE `imagenes_leccion` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `inscripciones`
--

DROP TABLE IF EXISTS `inscripciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `inscripciones` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `alumno_id` int(10) unsigned NOT NULL,
  `curso_id` int(10) unsigned NOT NULL,
  `numero_orden` varchar(20) NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `estado` enum('pendiente_pago','aceptada','rechazada') NOT NULL DEFAULT 'pendiente_pago',
  `autorizado_por` int(10) unsigned DEFAULT NULL,
  `completado` tinyint(1) NOT NULL DEFAULT 0,
  `fecha_solicitud` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_inscripciones_numero_orden` (`numero_orden`),
  KEY `fk_inscripciones_cobranza` (`autorizado_por`),
  KEY `idx_inscripciones_alumno` (`alumno_id`),
  KEY `idx_inscripciones_curso` (`curso_id`),
  CONSTRAINT `fk_inscripciones_alumno` FOREIGN KEY (`alumno_id`) REFERENCES `alumnos` (`id`),
  CONSTRAINT `fk_inscripciones_cobranza` FOREIGN KEY (`autorizado_por`) REFERENCES `cobranza` (`id`),
  CONSTRAINT `fk_inscripciones_curso` FOREIGN KEY (`curso_id`) REFERENCES `cursos` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inscripciones`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `inscripciones` WRITE;
/*!40000 ALTER TABLE `inscripciones` DISABLE KEYS */;
INSERT INTO `inscripciones` VALUES
(1,1,2,'ORD-0001',15000.00,'aceptada',1,0,'2026-09-01 10:00:00'),
(2,3,2,'ORD-0002',15000.00,'aceptada',1,0,'2026-09-10 11:30:00'),
(3,4,2,'ORD-0003',15000.00,'aceptada',1,0,'2026-08-20 09:15:00'),
(4,5,2,'ORD-0004',15000.00,'pendiente_pago',NULL,0,'2026-09-20 18:00:00'),
(5,6,3,'ORD-0005',12000.00,'aceptada',1,0,'2026-09-05 14:00:00'),
(6,1,3,'ORD-0006',12000.00,'aceptada',1,0,'2026-08-15 16:45:00'),
(12,28,2,'ORD-0007',15000.00,'pendiente_pago',NULL,0,'2026-10-29 17:09:59');
/*!40000 ALTER TABLE `inscripciones` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `lecciones`
--

DROP TABLE IF EXISTS `lecciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `lecciones` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `curso_id` int(10) unsigned NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `contenido` text DEFAULT NULL,
  `orden` smallint(5) unsigned NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  KEY `idx_lecciones_curso` (`curso_id`),
  CONSTRAINT `fk_lecciones_curso` FOREIGN KEY (`curso_id`) REFERENCES `cursos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lecciones`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `lecciones` WRITE;
/*!40000 ALTER TABLE `lecciones` DISABLE KEYS */;
INSERT INTO `lecciones` VALUES
(1,2,'Instalar Visual Studio','Descarga e instalación',1),
(2,2,'Variables y tipos','Dim, As, tipos básicos',2),
(3,2,'Condicionales','If, Else, Select Case',3),
(4,2,'Formularios','Controles y eventos',4),
(5,3,'Estructura HTML','Etiquetas básicas',1),
(6,3,'Estilos con CSS','Selectores y propiedades',2),
(7,3,'Maquetado','Flexbox',3),
(21,12,'Qué es el marketing digital',NULL,1),
(22,12,'Conocer a tu público',NULL,2),
(23,12,'Armar un calendario de publicaciones',NULL,3),
(24,12,'Medir resultados',NULL,4);
/*!40000 ALTER TABLE `lecciones` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `profesores`
--

DROP TABLE IF EXISTS `profesores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `profesores` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(20) NOT NULL,
  `apellido` varchar(20) NOT NULL,
  `dni` varchar(8) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password_hash` varchar(100) NOT NULL,
  `estado` enum('pendiente','activo','inactivo','rechazado') NOT NULL DEFAULT 'pendiente',
  `descripcion` varchar(200) DEFAULT NULL,
  `fecha_creacion` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_profesores_dni` (`dni`),
  UNIQUE KEY `uq_profesores_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `profesores`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `profesores` WRITE;
/*!40000 ALTER TABLE `profesores` DISABLE KEYS */;
INSERT INTO `profesores` VALUES
(1,'Juan','Perez','30111222','juan.perez@prueba.com','$2a$11$vf5Q1xd1usapTqvvHddv4u2.NyqghMXAenDwL0ZgT6G8/abhMUYp6','activo','Programador .NET con 10 años de experiencia. Me gusta enseñar desde cero y con ejemplos prácticos.','2026-09-21 18:57:40'),
(22,'Paula','Martinez','22222222','paula.martinez@demo.com','$2a$11$b/aOqXoBIZnlMxroioY4f.aexqJuH1rFxgbH23zpA57kXlmt9RUaC','activo','Community manager con 8 años de experiencia.','2026-10-29 17:09:59'),
(23,'Pedro','Gimenez','66666666','pedro.gimenez@demo.com','$2a$11$b/aOqXoBIZnlMxroioY4f.aexqJuH1rFxgbH23zpA57kXlmt9RUaC','pendiente',NULL,'2026-10-29 17:09:59');
/*!40000 ALTER TABLE `profesores` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `progreso_leccion`
--

DROP TABLE IF EXISTS `progreso_leccion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `progreso_leccion` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `inscripcion_id` int(10) unsigned NOT NULL,
  `leccion_id` int(10) unsigned NOT NULL,
  `completada` tinyint(1) NOT NULL DEFAULT 0,
  `fecha_completado` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_progreso_inscripcion_leccion` (`inscripcion_id`,`leccion_id`),
  KEY `fk_progreso_leccion` (`leccion_id`),
  CONSTRAINT `fk_progreso_inscripcion` FOREIGN KEY (`inscripcion_id`) REFERENCES `inscripciones` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_progreso_leccion` FOREIGN KEY (`leccion_id`) REFERENCES `lecciones` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_spanish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `progreso_leccion`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `progreso_leccion` WRITE;
/*!40000 ALTER TABLE `progreso_leccion` DISABLE KEYS */;
INSERT INTO `progreso_leccion` VALUES
(1,1,1,1,'2026-09-24 07:25:22'),
(2,1,2,1,'2026-09-24 07:25:22'),
(3,3,1,1,'2026-09-24 07:25:22'),
(4,3,2,1,'2026-09-24 07:25:22'),
(5,3,3,1,'2026-09-24 07:25:22'),
(6,3,4,1,'2026-09-24 07:25:22'),
(7,5,5,1,'2026-09-24 07:25:22'),
(8,6,5,1,'2026-09-24 07:25:22'),
(9,6,6,1,'2026-09-24 07:25:22'),
(10,6,7,1,'2026-09-24 07:25:22');
/*!40000 ALTER TABLE `progreso_leccion` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Temporary table structure for view `vista_progreso_alumno`
--

DROP TABLE IF EXISTS `vista_progreso_alumno`;
/*!50001 DROP VIEW IF EXISTS `vista_progreso_alumno`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `vista_progreso_alumno` AS SELECT
 NULL AS `inscripcion_id`,
 NULL AS `alumno_id`,
 NULL AS `alumno`,
 NULL AS `curso_id`,
 NULL AS `curso`,
 NULL AS `estado_inscripcion`,
 NULL AS `total_lecciones`,
 NULL AS `lecciones_completadas`,
 NULL AS `porcentaje_avance` */;
SET character_set_client = @saved_cs_client;

--
-- Current Database: `proyecto`
--

USE `proyecto`;

--
-- Final view structure for view `vista_progreso_alumno`
--

/*!50001 DROP VIEW IF EXISTS `vista_progreso_alumno`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_uca1400_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_progreso_alumno` AS select `i`.`id` AS `inscripcion_id`,`a`.`id` AS `alumno_id`,concat(`a`.`nombre`,' ',`a`.`apellido`) AS `alumno`,`c`.`id` AS `curso_id`,`c`.`titulo` AS `curso`,`i`.`estado` AS `estado_inscripcion`,count(distinct `l`.`id`) AS `total_lecciones`,count(distinct case when `pl`.`completada` = 1 then `pl`.`leccion_id` end) AS `lecciones_completadas`,round(count(distinct case when `pl`.`completada` = 1 then `pl`.`leccion_id` end) * 100.0 / nullif(count(distinct `l`.`id`),0),2) AS `porcentaje_avance` from ((((`inscripciones` `i` join `alumnos` `a` on(`a`.`id` = `i`.`alumno_id`)) join `cursos` `c` on(`c`.`id` = `i`.`curso_id`)) join `lecciones` `l` on(`l`.`curso_id` = `c`.`id`)) left join `progreso_leccion` `pl` on(`pl`.`inscripcion_id` = `i`.`id` and `pl`.`leccion_id` = `l`.`id`)) group by `i`.`id`,`a`.`id`,`a`.`nombre`,`a`.`apellido`,`c`.`id`,`c`.`titulo`,`i`.`estado` */;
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
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed

-- profesores nuevos, uno por materia
-- todos con clave 123456, camila queda pendiente para mostrar como la apruebo desde admin
INSERT INTO `profesores` (`id`, `nombre`, `apellido`, `dni`, `email`, `password_hash`, `estado`, `descripcion`) VALUES
(24,'Laura','Gómez','28456123','laura.gomez@demo.com','$2a$11$EoKwLaqzunCgfBQkcO2PLe82Ofr2GiSUME2r..Z076LtLoH9sG5BG','activo','Bases de datos con SQL y MariaDB'),
(25,'Diego','Fernández','31789456','diego.fernandez@demo.com','$2a$11$FkgNzzZRNnwIAVSTTKqEyu5lYlegAQgKEbG1HBjgzuMUD1oiYbfyS','activo','Programación en Python'),
(26,'Sofía','Romero','33214587','sofia.romero@demo.com','$2a$11$51kiRysVq9AuEN/sqg3QtuzrmqNsVyCs4RVBqBg8qkh3tX9TjurwG','activo','Diseño UX/UI para apps y webs'),
(27,'Martín','Rojas','29874563','martin.rojas@demo.com','$2a$11$0qY3q8TVT0PMvrU6drG4Yur/QQh5X9QHr3IAgDlWN1fKBKGQT1ujq','activo','Diseño gráfico con Photoshop'),
(28,'Valentina','Díaz','35698741','valentina.diaz@demo.com','$2a$11$roGW.RLbxo5uXBuzgH7ZE.v.Td8kCmieNxN349de5NIYX4MHdhan.','activo','Inglés técnico para informática'),
(29,'Lucas','Torres','27563219','lucas.torres@demo.com','$2a$11$CuO0Lqojr6P18N73YV9X/uJAKBd5TfBVFZdPp0LWLmi3mkpNFshtW','activo','Portugués inicial'),
(30,'Camila','Acosta','34125896','camila.acosta@demo.com','$2a$11$vybgWpUJ3ptkPcu/SG/XheqK0oVyTdnl3wQzI4kiKPz8/eORk0Fr6','pendiente','Desarrollo web con HTML, CSS y JavaScript');

-- cursos de los profesores nuevos
-- el de camila queda en borrador porque todavia no esta aprobada, y el de valentina cerrado
INSERT INTO `cursos` (`id`, `titulo`, `descripcion`, `profesor_id`, `categoria_id`, `precio`, `estado`, `nivel`) VALUES
(13,'SQL desde cero con MariaDB','Aprendé a crear tablas, cargar datos y hacer consultas con SELECT, JOIN y GROUP BY.',24,1,16000.00,'publicado','inicial'),
(14,'SQL avanzado','Vistas, procedimientos almacenados, índices y transacciones.',24,1,22000.00,'publicado','avanzado'),
(15,'Python para principiantes','Variables, condicionales, bucles y funciones con ejercicios prácticos.',25,1,17000.00,'publicado','inicial'),
(16,'Diseño UX/UI con Figma','Cómo pensar una app desde el usuario y armar prototipos en Figma.',26,2,20000.00,'publicado','intermedio'),
(17,'Photoshop para redes','Retoque de fotos y armado de publicaciones para Instagram.',27,2,14000.00,'publicado','inicial'),
(18,'Inglés técnico IT','Vocabulario y lectura de documentación técnica en inglés.',28,3,13000.00,'cerrado','intermedio'),
(19,'Portugués nivel 1','Saludos, presentaciones y conversaciones básicas del día a día.',29,3,12000.00,'publicado','inicial'),
(20,'Web con HTML, CSS y JS','Armá tu primera página web desde cero y dale interacción con JavaScript.',30,1,15000.00,'borrador','inicial');

-- lecciones de los cursos nuevos, entre 7 y 10 por curso
INSERT INTO `lecciones` (`id`, `curso_id`, `titulo`, `contenido`, `orden`) VALUES
(25,13,'Qué es una base de datos','Tablas, filas, columnas y para qué sirve un motor como MariaDB',1),
(26,13,'Instalar MariaDB y HeidiSQL','Instalación paso a paso y primera conexión con root',2),
(27,13,'Crear una base y sus tablas','CREATE DATABASE, CREATE TABLE y tipos de datos',3),
(28,13,'Claves primarias y foráneas','PRIMARY KEY, FOREIGN KEY y cómo se relacionan las tablas',4),
(29,13,'Cargar datos con INSERT','Insertar una o varias filas a la vez',5),
(30,13,'Consultas con SELECT','Elegir columnas, filtrar con WHERE y ordenar con ORDER BY',6),
(31,13,'Modificar y borrar datos','UPDATE y DELETE sin romper nada',7),
(32,13,'Unir tablas con JOIN','INNER JOIN y LEFT JOIN con ejemplos',8),
(33,13,'Agrupar con GROUP BY','COUNT, SUM, AVG y filtrar grupos con HAVING',9),
(34,14,'Repaso de consultas','SELECT, JOIN y GROUP BY en un caso real',1),
(35,14,'Subconsultas','Consultas dentro de otras en el WHERE y en el FROM',2),
(36,14,'Vistas','Guardar una consulta como vista y usarla como una tabla',3),
(37,14,'Índices','Cuándo conviene crear un índice y cómo cambia la velocidad',4),
(38,14,'Procedimientos almacenados','CREATE PROCEDURE con parámetros de entrada y salida',5),
(39,14,'Funciones propias','CREATE FUNCTION y en qué se diferencia de un procedimiento',6),
(40,14,'Transacciones','START TRANSACTION, COMMIT y ROLLBACK',7),
(41,14,'Usuarios y permisos','CREATE USER, GRANT y REVOKE',8),
(42,15,'Instalar Python y VS Code','Preparar la compu para programar',1),
(43,15,'Primer programa','Mostrar y pedir datos con print e input',2),
(44,15,'Variables y tipos de datos','int, float, str y bool',3),
(45,15,'Operadores','Operadores matemáticos, de comparación y lógicos',4),
(46,15,'Condicionales','if, elif y else',5),
(47,15,'Bucles','for, while y range',6),
(48,15,'Listas y tuplas','Guardar varios datos y recorrerlos',7),
(49,15,'Diccionarios','Datos con clave y valor',8),
(50,15,'Funciones','def, parámetros y return',9),
(51,15,'Proyecto final','Armar una agenda de contactos por consola',10),
(52,16,'Qué es UX y qué es UI','Diferencias entre experiencia e interfaz de usuario',1),
(53,16,'Investigar al usuario','Entrevistas, encuestas y perfiles de usuario',2),
(54,16,'Armar un user flow','Dibujar el camino que hace el usuario en la app',3),
(55,16,'Wireframes','Bocetos en papel y después en Figma',4),
(56,16,'Primeros pasos en Figma','Frames, formas, textos y capas',5),
(57,16,'Colores, tipografías y grillas','Armar una guía de estilo simple',6),
(58,16,'Componentes y estilos','Botones y elementos reutilizables',7),
(59,16,'Prototipo navegable','Conectar pantallas y probarlo con usuarios',8),
(60,17,'Conocer la interfaz','Herramientas, paneles y espacio de trabajo',1),
(61,17,'Capas y máscaras','Trabajar sin destruir la imagen original',2),
(62,17,'Tamaños para cada red','Recortar para posteos, historias y portadas',3),
(63,17,'Luz y color','Niveles, curvas y saturación',4),
(64,17,'Limpiar fondos','Quitar objetos y recortar personas',5),
(65,17,'Textos y tipografías','Agregar textos que se lean bien',6),
(66,17,'Plantilla para publicaciones','Armar un diseño propio para reutilizar',7),
(67,18,'Vocabulario de informática','Las palabras que más aparecen en el día a día',1),
(68,18,'Leer mensajes de error','Entender qué dice el error antes de buscarlo',2),
(69,18,'Verbos de programación','Run, build, deploy, fix y otros',3),
(70,18,'Leer documentación oficial','Cómo encontrar lo que necesito en una doc',4),
(71,18,'Comentarios y commits','Escribir mensajes cortos y claros en inglés',5),
(72,18,'Foros y preguntas','Entender preguntas y respuestas de foros',6),
(73,18,'Email técnico','Escribir un email para reportar un problema',7),
(74,18,'Práctica final','Traducir el README de un proyecto',8),
(75,19,'Alfabeto y pronunciación','Sonidos que cambian con respecto al español',1),
(76,19,'Saludos y despedidas','Oi, tudo bem, tchau y otras',2),
(77,19,'Presentarse','Decir nombre, edad y de dónde sos',3),
(78,19,'Números, días y meses','Contar y decir fechas',4),
(79,19,'La familia','Nombrar a los miembros de la familia',5),
(80,19,'En el restaurante','Pedir comida y la cuenta',6),
(81,19,'Pedir indicaciones','Preguntar cómo llegar a un lugar',7),
(82,19,'De compras','Preguntar precios y talles',8),
(83,19,'Conversación final','Charla completa usando todo lo visto',9),
(84,20,'Cómo funciona una página web','Navegador, servidor y archivos de una web',1),
(85,20,'Estructura de HTML','html, head, body y etiquetas básicas',2),
(86,20,'Textos, enlaces e imágenes','Títulos, párrafos, links e img',3),
(87,20,'Listas, tablas y formularios','Mostrar datos y pedirlos al usuario',4),
(88,20,'Primeros estilos con CSS','Selectores, colores y fuentes',5),
(89,20,'Modelo de caja','margin, padding y border',6),
(90,20,'Maquetar con Flexbox','Ordenar elementos en filas y columnas',7),
(91,20,'Diseño responsive','Que se vea bien en el celular con media queries',8),
(92,20,'Introducción a JavaScript','Variables, condicionales y funciones',9),
(93,20,'Eventos','Hacer que la página responda a los clics',10);

-- completo las lecciones de los cursos que ya estaban
INSERT INTO `lecciones` (`id`, `curso_id`, `titulo`, `contenido`, `orden`) VALUES
(94,2,'Bucles','For, While y Do Loop',5),
(95,2,'Arreglos y listas','Guardar varios datos y recorrerlos',6),
(96,2,'Procedimientos y funciones','Sub, Function y parámetros',7),
(97,2,'Conectar con una base de datos','MySqlConnector y consultas desde el formulario',8),
(98,3,'Imágenes y fondos','Tamaños, formatos y background',4),
(99,3,'Formularios con estilo','Inputs, botones y validación básica',5),
(100,3,'Diseño responsive','Que se vea bien en el celular con media queries',6),
(101,3,'Publicar la página','Subir la web para que la vea cualquiera',7),
(102,12,'Contenido para Instagram','Posteos, carruseles e historias',5),
(103,12,'Videos cortos','Ideas y edición para TikTok y Reels',6),
(104,12,'Publicidad paga','Armar una campaña simple con presupuesto chico',7),
(105,12,'Comentarios y mensajes','Responder y cuidar la comunidad',8);

-- alumnos nuevos, con estos quedan 50 en total
-- nicolas y daniela quedan inactivos, florencia y kevin pendientes para aprobarlos desde admin
INSERT INTO `alumnos` (`id`, `nombre`, `apellido`, `dni`, `email`, `password_hash`, `estado`, `fecha_creacion`) VALUES
(30,'Valentín','Morales','41799648','valentin.morales@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-08-18 12:16:00'),
(31,'Julieta','Herrera','44698202','julieta.herrera@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-08-09 21:55:00'),
(32,'Tomás','Castro','44127918','tomas.castro@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-08-13 05:50:00'),
(33,'Agustina','Medina','45301052','agustina.medina@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-08-17 01:51:00'),
(34,'Facundo','Suárez','43001125','facundo.suarez@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-08-20 19:31:00'),
(35,'Micaela','Ortiz','41116863','micaela.ortiz@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-09-20 21:00:00'),
(36,'Nicolás','Aguirre','44182410','nicolas.aguirre@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','inactivo','2026-09-13 16:37:00'),
(37,'Florencia','Vega','45439201','florencia.vega@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','pendiente','2026-11-28 21:49:00'),
(38,'Santiago','Molina','41634024','santiago.molina@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-09-14 16:35:00'),
(39,'Martina','Silva','43013503','martina.silva@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-09-05 21:13:00'),
(40,'Mateo','Cabrera','42687545','mateo.cabrera@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-08-23 10:22:00'),
(41,'Catalina','Ríos','42830027','catalina.rios@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-09-09 14:27:00'),
(42,'Benjamín','Navarro','41372704','benjamin.navarro@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-09-13 23:01:00'),
(43,'Delfina','Peralta','44816030','delfina.peralta@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-08-04 03:42:00'),
(44,'Thiago','Ledesma','41243689','thiago.ledesma@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-09-16 12:05:00'),
(45,'Milagros','Quiroga','45838588','milagros.quiroga@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-08-17 13:54:00'),
(46,'Bruno','Figueroa','43857820','bruno.figueroa@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-08-24 21:33:00'),
(47,'Rocío','Domínguez','45981263','rocio.dominguez@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-09-11 11:10:00'),
(48,'Ignacio','Vázquez','45811134','ignacio.vazquez@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-09-29 07:04:00'),
(49,'Abril','Correa','45227185','abril.correa@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-09-26 03:46:00'),
(50,'Franco','Luna','43851526','franco.luna@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-09-17 00:14:00'),
(51,'Malena','Godoy','42219600','malena.godoy@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-09-09 21:36:00'),
(52,'Gonzalo','Paz','44784194','gonzalo.paz@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-08-14 04:19:00'),
(53,'Antonella','Ibarra','44403558','antonella.ibarra@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-08-05 07:12:00'),
(54,'Lautaro','Ojeda','44215466','lautaro.ojeda@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-08-31 13:21:00'),
(55,'Pilar','Villalba','43891745','pilar.villalba@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-08-27 14:11:00'),
(56,'Emiliano','Cardozo','44103044','emiliano.cardozo@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-09-03 16:51:00'),
(57,'Victoria','Moreno','43202933','victoria.moreno@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-08-06 16:07:00'),
(58,'Ezequiel','Blanco','43214639','ezequiel.blanco@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-08-31 22:02:00'),
(59,'Guadalupe','Ponce','44853605','guadalupe.ponce@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-09-04 20:21:00'),
(60,'Ramiro','Arias','42096773','ramiro.arias@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-08-07 02:02:00'),
(61,'Brenda','Maidana','45346454','brenda.maidana@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-08-03 07:39:00'),
(62,'Maximiliano','Vera','45623192','maximiliano.vera@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-08-03 21:24:00'),
(63,'Carolina','Juárez','42540648','carolina.juarez@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-08-30 22:58:00'),
(64,'Leandro','Bustos','41740671','leandro.bustos@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-08-28 16:22:00'),
(65,'Daniela','Sánchez','43109523','daniela.sanchez@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','inactivo','2026-09-24 02:41:00'),
(66,'Gastón','Ferreyra','41745738','gaston.ferreyra@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-08-04 11:44:00'),
(67,'Natalia','Campos','44245167','natalia.campos@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-09-18 22:36:00'),
(68,'Federico','Méndez','45351423','federico.mendez@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-08-13 16:42:00'),
(69,'Lorena','Ayala','44638863','lorena.ayala@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-09-02 21:32:00'),
(70,'Germán','Toledo','41634061','german.toledo@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-09-27 17:44:00'),
(71,'Jazmín','Carrizo','43979009','jazmin.carrizo@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','activo','2026-09-04 16:41:00'),
(72,'Kevin','Ramos','41935753','kevin.ramos@demo.com','$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe','pendiente','2026-11-28 07:09:00');

-- inscripciones de los alumnos nuevos, el numero de orden sigue la misma regla que la app
INSERT INTO `inscripciones` (`id`, `alumno_id`, `curso_id`, `numero_orden`, `monto`, `estado`, `autorizado_por`, `completado`, `fecha_solicitud`) VALUES
(13,30,19,'ORD-0013',12000.00,'aceptada',1,0,'2026-11-14 02:51:00'),
(14,30,2,'ORD-0014',15000.00,'aceptada',10,1,'2026-09-01 04:36:00'),
(15,30,16,'ORD-0015',20000.00,'pendiente_pago',NULL,0,'2026-11-17 18:15:00'),
(16,31,18,'ORD-0016',13000.00,'aceptada',1,1,'2026-08-16 02:15:00'),
(17,32,17,'ORD-0017',14000.00,'pendiente_pago',NULL,0,'2026-11-19 01:33:00'),
(18,33,18,'ORD-0018',13000.00,'aceptada',10,1,'2026-09-25 14:16:00'),
(19,33,16,'ORD-0019',20000.00,'aceptada',1,0,'2026-09-07 03:28:00'),
(20,33,13,'ORD-0020',16000.00,'aceptada',1,0,'2026-11-23 17:06:00'),
(21,34,19,'ORD-0021',12000.00,'aceptada',10,0,'2026-11-05 21:09:00'),
(22,35,16,'ORD-0022',20000.00,'aceptada',1,0,'2026-09-24 06:10:00'),
(23,36,15,'ORD-0023',17000.00,'aceptada',10,0,'2026-11-24 03:46:00'),
(24,38,15,'ORD-0024',17000.00,'aceptada',10,0,'2026-10-23 14:36:00'),
(25,38,14,'ORD-0025',22000.00,'aceptada',1,1,'2026-10-04 04:51:00'),
(26,39,12,'ORD-0026',18000.00,'aceptada',1,0,'2026-09-12 06:37:00'),
(27,39,16,'ORD-0027',20000.00,'aceptada',10,0,'2026-11-23 09:19:00'),
(28,40,19,'ORD-0028',12000.00,'aceptada',1,1,'2026-10-05 15:54:00'),
(29,40,12,'ORD-0029',18000.00,'aceptada',1,1,'2026-10-30 08:48:00'),
(30,41,18,'ORD-0030',13000.00,'rechazada',1,0,'2026-10-07 12:21:00'),
(31,42,12,'ORD-0031',18000.00,'aceptada',10,0,'2026-09-15 23:36:00'),
(32,42,2,'ORD-0032',15000.00,'aceptada',1,1,'2026-09-21 14:39:00'),
(33,43,16,'ORD-0033',20000.00,'aceptada',10,0,'2026-09-16 06:53:00'),
(34,44,16,'ORD-0034',20000.00,'aceptada',1,0,'2026-11-27 04:18:00'),
(35,44,15,'ORD-0035',17000.00,'pendiente_pago',NULL,0,'2026-11-19 23:28:00'),
(36,44,17,'ORD-0036',14000.00,'pendiente_pago',NULL,0,'2026-11-20 05:49:00'),
(37,45,18,'ORD-0037',13000.00,'pendiente_pago',NULL,0,'2026-11-17 03:48:00'),
(38,45,2,'ORD-0038',15000.00,'pendiente_pago',NULL,0,'2026-11-16 12:24:00'),
(39,46,16,'ORD-0039',20000.00,'aceptada',1,0,'2026-10-26 07:41:00'),
(40,46,13,'ORD-0040',16000.00,'aceptada',1,0,'2026-10-11 22:31:00'),
(41,47,14,'ORD-0041',22000.00,'aceptada',1,0,'2026-11-09 13:48:00'),
(42,47,2,'ORD-0042',15000.00,'aceptada',10,0,'2026-11-15 05:02:00'),
(43,48,14,'ORD-0043',22000.00,'rechazada',1,0,'2026-11-23 02:05:00'),
(44,49,12,'ORD-0044',18000.00,'pendiente_pago',NULL,0,'2026-11-29 03:53:00'),
(45,49,2,'ORD-0045',15000.00,'aceptada',1,0,'2026-11-18 03:13:00'),
(46,50,17,'ORD-0046',14000.00,'rechazada',10,0,'2026-10-30 11:30:00'),
(47,50,14,'ORD-0047',22000.00,'aceptada',1,0,'2026-11-19 23:37:00'),
(48,51,17,'ORD-0048',14000.00,'aceptada',10,0,'2026-10-25 22:01:00'),
(49,51,19,'ORD-0049',12000.00,'aceptada',1,0,'2026-09-12 04:29:00'),
(50,51,13,'ORD-0050',16000.00,'aceptada',1,0,'2026-11-19 05:14:00'),
(51,52,17,'ORD-0051',14000.00,'aceptada',1,0,'2026-10-25 16:54:00'),
(52,53,18,'ORD-0052',13000.00,'aceptada',10,0,'2026-09-25 18:52:00'),
(53,53,2,'ORD-0053',15000.00,'aceptada',10,0,'2026-09-01 23:15:00'),
(54,54,12,'ORD-0054',18000.00,'aceptada',10,1,'2026-09-12 07:57:00'),
(55,54,16,'ORD-0055',20000.00,'aceptada',10,0,'2026-09-05 04:19:00'),
(56,55,12,'ORD-0056',18000.00,'aceptada',10,0,'2026-10-12 21:32:00'),
(57,55,2,'ORD-0057',15000.00,'aceptada',1,1,'2026-10-14 11:29:00'),
(58,56,16,'ORD-0058',20000.00,'aceptada',1,0,'2026-10-02 03:03:00'),
(59,56,14,'ORD-0059',22000.00,'aceptada',1,1,'2026-11-18 02:20:00'),
(60,56,17,'ORD-0060',14000.00,'aceptada',1,0,'2026-11-17 19:23:00'),
(61,57,19,'ORD-0061',12000.00,'aceptada',1,0,'2026-08-19 08:19:00'),
(62,58,16,'ORD-0062',20000.00,'aceptada',1,0,'2026-11-20 18:23:00'),
(63,58,19,'ORD-0063',12000.00,'aceptada',1,0,'2026-10-05 07:42:00'),
(64,59,15,'ORD-0064',17000.00,'aceptada',10,0,'2026-09-14 03:37:00'),
(65,59,14,'ORD-0065',22000.00,'aceptada',10,0,'2026-10-20 13:22:00'),
(66,59,17,'ORD-0066',14000.00,'aceptada',1,0,'2026-11-07 16:02:00'),
(67,60,2,'ORD-0067',15000.00,'aceptada',10,0,'2026-11-19 10:17:00'),
(68,61,14,'ORD-0068',22000.00,'aceptada',10,0,'2026-11-10 17:40:00'),
(69,61,15,'ORD-0069',17000.00,'aceptada',1,0,'2026-11-18 08:41:00'),
(70,61,19,'ORD-0070',12000.00,'aceptada',10,1,'2026-08-13 17:08:00'),
(71,62,19,'ORD-0071',12000.00,'aceptada',1,0,'2026-10-30 23:34:00'),
(72,62,12,'ORD-0072',18000.00,'aceptada',1,1,'2026-08-11 16:19:00'),
(73,63,16,'ORD-0073',20000.00,'aceptada',10,0,'2026-11-20 18:29:00'),
(74,63,13,'ORD-0074',16000.00,'aceptada',1,0,'2026-09-22 07:59:00'),
(75,64,2,'ORD-0075',15000.00,'aceptada',10,0,'2026-10-31 03:47:00'),
(76,64,12,'ORD-0076',18000.00,'aceptada',1,0,'2026-09-30 09:17:00'),
(77,65,19,'ORD-0077',12000.00,'aceptada',1,0,'2026-11-19 00:42:00'),
(78,66,17,'ORD-0078',14000.00,'aceptada',10,0,'2026-10-29 22:41:00'),
(79,67,16,'ORD-0079',20000.00,'aceptada',10,1,'2026-10-16 00:43:00'),
(80,68,2,'ORD-0080',15000.00,'aceptada',1,0,'2026-08-14 23:51:00'),
(81,68,16,'ORD-0081',20000.00,'aceptada',1,0,'2026-10-25 00:20:00'),
(82,68,12,'ORD-0082',18000.00,'aceptada',10,0,'2026-08-20 07:16:00'),
(83,69,15,'ORD-0083',17000.00,'aceptada',1,0,'2026-11-14 15:16:00'),
(84,70,15,'ORD-0084',17000.00,'aceptada',1,0,'2026-10-09 20:30:00'),
(85,70,19,'ORD-0085',12000.00,'aceptada',1,1,'2026-11-25 20:54:00'),
(86,71,18,'ORD-0086',13000.00,'aceptada',10,0,'2026-09-28 02:53:00');

-- lecciones que ya terminaron
INSERT INTO `progreso_leccion` (`id`, `inscripcion_id`, `leccion_id`, `completada`, `fecha_completado`) VALUES
(11,13,75,1,'2026-11-17 23:51:00'),
(12,13,76,1,'2026-11-20 04:51:00'),
(13,14,1,1,'2026-09-05 10:36:00'),
(14,14,2,1,'2026-09-08 16:36:00'),
(15,14,3,1,'2026-09-09 03:36:00'),
(16,14,4,1,'2026-09-12 18:36:00'),
(17,14,94,1,'2026-09-14 14:36:00'),
(18,14,95,1,'2026-09-17 21:36:00'),
(19,14,96,1,'2026-09-19 05:36:00'),
(20,14,97,1,'2026-09-21 19:36:00'),
(21,16,67,1,'2026-08-19 13:15:00'),
(22,16,68,1,'2026-08-21 03:15:00'),
(23,16,69,1,'2026-08-24 14:15:00'),
(24,16,70,1,'2026-08-27 02:15:00'),
(25,16,71,1,'2026-08-28 12:15:00'),
(26,16,72,1,'2026-08-30 20:15:00'),
(27,16,73,1,'2026-08-31 13:15:00'),
(28,16,74,1,'2026-09-04 10:15:00'),
(29,18,67,1,'2026-09-30 20:16:00'),
(30,18,68,1,'2026-10-01 22:16:00'),
(31,18,69,1,'2026-10-04 13:16:00'),
(32,18,70,1,'2026-10-06 11:16:00'),
(33,18,71,1,'2026-10-08 21:16:00'),
(34,18,72,1,'2026-10-09 10:16:00'),
(35,18,73,1,'2026-10-11 07:16:00'),
(36,18,74,1,'2026-10-14 15:16:00'),
(37,19,52,1,'2026-09-12 02:28:00'),
(38,19,53,1,'2026-09-13 12:28:00'),
(39,19,54,1,'2026-09-17 11:28:00'),
(40,19,55,1,'2026-09-20 02:28:00'),
(41,19,56,1,'2026-09-23 20:28:00'),
(42,19,57,1,'2026-09-24 19:28:00'),
(43,20,25,1,'2026-11-29 01:06:00'),
(44,20,26,1,'2026-12-01 21:06:00'),
(45,20,27,1,'2026-12-02 20:06:00'),
(46,20,28,1,'2026-12-04 13:06:00'),
(47,20,29,1,'2026-12-05 15:32:00'),
(48,20,30,1,'2026-12-05 14:55:00'),
(49,20,31,1,'2026-12-05 14:18:00'),
(50,20,32,1,'2026-12-05 13:41:00'),
(51,23,42,1,'2026-11-28 17:46:00'),
(52,23,43,1,'2026-12-02 06:46:00'),
(53,24,42,1,'2026-10-28 01:36:00'),
(54,24,43,1,'2026-10-29 11:36:00'),
(55,25,34,1,'2026-10-08 21:51:00'),
(56,25,35,1,'2026-10-12 00:51:00'),
(57,25,36,1,'2026-10-15 16:51:00'),
(58,25,37,1,'2026-10-18 13:51:00'),
(59,25,38,1,'2026-10-20 12:51:00'),
(60,25,39,1,'2026-10-22 15:51:00'),
(61,25,40,1,'2026-10-24 06:51:00'),
(62,25,41,1,'2026-10-26 07:51:00'),
(63,26,21,1,'2026-09-17 21:37:00'),
(64,26,22,1,'2026-09-19 20:37:00'),
(65,26,23,1,'2026-09-22 01:37:00'),
(66,26,24,1,'2026-09-25 21:37:00'),
(67,28,75,1,'2026-10-08 12:54:00'),
(68,28,76,1,'2026-10-11 09:54:00'),
(69,28,77,1,'2026-10-12 16:54:00'),
(70,28,78,1,'2026-10-13 18:54:00'),
(71,28,79,1,'2026-10-16 20:54:00'),
(72,28,80,1,'2026-10-17 17:54:00'),
(73,28,81,1,'2026-10-21 03:54:00'),
(74,28,82,1,'2026-10-22 03:54:00'),
(75,28,83,1,'2026-10-25 00:54:00'),
(76,29,21,1,'2026-11-02 00:48:00'),
(77,29,22,1,'2026-11-04 08:48:00'),
(78,29,23,1,'2026-11-07 22:48:00'),
(79,29,24,1,'2026-11-10 10:48:00'),
(80,29,102,1,'2026-11-13 11:48:00'),
(81,29,103,1,'2026-11-14 08:48:00'),
(82,29,104,1,'2026-11-17 14:48:00'),
(83,29,105,1,'2026-11-21 12:48:00'),
(84,31,21,1,'2026-09-18 19:36:00'),
(85,31,22,1,'2026-09-21 22:36:00'),
(86,31,23,1,'2026-09-24 13:36:00'),
(87,32,1,1,'2026-09-26 00:39:00'),
(88,32,2,1,'2026-09-29 16:39:00'),
(89,32,3,1,'2026-09-30 09:39:00'),
(90,32,4,1,'2026-10-03 00:39:00'),
(91,32,94,1,'2026-10-05 22:39:00'),
(92,32,95,1,'2026-10-06 16:39:00'),
(93,32,96,1,'2026-10-08 05:39:00'),
(94,32,97,1,'2026-10-09 03:39:00'),
(95,33,52,1,'2026-09-20 01:53:00'),
(96,33,53,1,'2026-09-21 03:53:00'),
(97,33,54,1,'2026-09-21 17:53:00'),
(98,33,55,1,'2026-09-25 16:53:00'),
(99,33,56,1,'2026-09-27 23:53:00'),
(100,33,57,1,'2026-09-30 09:53:00'),
(101,33,58,1,'2026-10-03 23:53:00'),
(102,39,52,1,'2026-10-30 01:41:00'),
(103,39,53,1,'2026-11-01 21:41:00'),
(104,39,54,1,'2026-11-02 21:41:00'),
(105,40,25,1,'2026-10-16 09:31:00'),
(106,41,34,1,'2026-11-14 01:48:00'),
(107,41,35,1,'2026-11-17 08:48:00'),
(108,41,36,1,'2026-11-20 23:48:00'),
(109,41,37,1,'2026-11-23 14:48:00'),
(110,45,1,1,'2026-11-21 22:13:00'),
(111,45,2,1,'2026-11-24 18:13:00'),
(112,45,3,1,'2026-11-26 03:13:00'),
(113,45,4,1,'2026-11-26 16:13:00'),
(114,45,94,1,'2026-11-29 21:13:00'),
(115,48,60,1,'2026-10-30 05:01:00'),
(116,48,61,1,'2026-10-31 21:01:00'),
(117,48,62,1,'2026-11-03 21:01:00'),
(118,48,63,1,'2026-11-05 15:01:00'),
(119,48,64,1,'2026-11-08 03:01:00'),
(120,48,65,1,'2026-11-10 02:01:00'),
(121,49,75,1,'2026-09-15 16:29:00'),
(122,49,76,1,'2026-09-16 23:29:00'),
(123,49,77,1,'2026-09-19 19:29:00'),
(124,49,78,1,'2026-09-21 11:29:00'),
(125,49,79,1,'2026-09-23 21:29:00'),
(126,50,25,1,'2026-11-24 15:14:00'),
(127,50,26,1,'2026-11-25 10:14:00'),
(128,50,27,1,'2026-11-29 08:14:00'),
(129,50,28,1,'2026-12-02 04:14:00'),
(130,50,29,1,'2026-12-02 18:14:00'),
(131,50,30,1,'2026-12-05 14:55:00'),
(132,50,31,1,'2026-12-05 14:18:00'),
(133,51,60,1,'2026-10-28 03:54:00'),
(134,51,61,1,'2026-10-30 02:54:00'),
(135,51,62,1,'2026-10-31 19:54:00'),
(136,51,63,1,'2026-11-03 11:54:00'),
(137,51,64,1,'2026-11-04 20:54:00'),
(138,52,67,1,'2026-09-29 00:52:00'),
(139,52,68,1,'2026-10-01 20:52:00'),
(140,53,1,1,'2026-09-06 17:15:00'),
(141,53,2,1,'2026-09-09 13:15:00'),
(142,53,3,1,'2026-09-13 05:15:00'),
(143,53,4,1,'2026-09-14 23:15:00'),
(144,54,21,1,'2026-09-15 02:57:00'),
(145,54,22,1,'2026-09-17 12:57:00'),
(146,54,23,1,'2026-09-19 11:57:00'),
(147,54,24,1,'2026-09-23 04:57:00'),
(148,54,102,1,'2026-09-23 20:57:00'),
(149,54,103,1,'2026-09-27 17:57:00'),
(150,54,104,1,'2026-09-30 21:57:00'),
(151,54,105,1,'2026-10-04 03:57:00'),
(152,56,21,1,'2026-10-16 09:32:00'),
(153,56,22,1,'2026-10-18 07:32:00'),
(154,56,23,1,'2026-10-19 01:32:00'),
(155,57,1,1,'2026-10-18 22:29:00'),
(156,57,2,1,'2026-10-22 00:29:00'),
(157,57,3,1,'2026-10-25 12:29:00'),
(158,57,4,1,'2026-10-26 05:29:00'),
(159,57,94,1,'2026-10-27 02:29:00'),
(160,57,95,1,'2026-10-27 21:29:00'),
(161,57,96,1,'2026-10-31 03:29:00'),
(162,57,97,1,'2026-11-03 11:29:00'),
(163,58,52,1,'2026-10-06 14:03:00'),
(164,58,53,1,'2026-10-07 05:03:00'),
(165,58,54,1,'2026-10-08 18:03:00'),
(166,59,34,1,'2026-11-20 23:20:00'),
(167,59,35,1,'2026-11-23 03:20:00'),
(168,59,36,1,'2026-11-27 01:20:00'),
(169,59,37,1,'2026-11-29 03:20:00'),
(170,59,38,1,'2026-11-29 21:20:00'),
(171,59,39,1,'2026-12-02 00:20:00'),
(172,59,40,1,'2026-12-02 12:20:00'),
(173,59,41,1,'2026-12-05 13:41:00'),
(174,61,75,1,'2026-08-22 02:19:00'),
(175,61,76,1,'2026-08-23 03:19:00'),
(176,61,77,1,'2026-08-24 20:19:00'),
(177,61,78,1,'2026-08-28 01:19:00'),
(178,61,79,1,'2026-08-31 22:19:00'),
(179,62,52,1,'2026-11-25 14:23:00'),
(180,63,75,1,'2026-10-09 06:42:00'),
(181,63,76,1,'2026-10-12 15:42:00'),
(182,63,77,1,'2026-10-14 15:42:00'),
(183,63,78,1,'2026-10-15 23:42:00'),
(184,63,79,1,'2026-10-17 07:42:00'),
(185,63,80,1,'2026-10-19 23:42:00'),
(186,63,81,1,'2026-10-21 17:42:00'),
(187,64,42,1,'2026-09-18 02:37:00'),
(188,64,43,1,'2026-09-20 04:37:00'),
(189,64,44,1,'2026-09-23 12:37:00'),
(190,64,45,1,'2026-09-25 02:37:00'),
(191,65,34,1,'2026-10-24 10:22:00'),
(192,65,35,1,'2026-10-26 12:22:00'),
(193,65,36,1,'2026-10-29 09:22:00'),
(194,65,37,1,'2026-10-31 16:22:00'),
(195,65,38,1,'2026-11-03 11:22:00'),
(196,65,39,1,'2026-11-04 17:22:00'),
(197,66,60,1,'2026-11-13 05:02:00'),
(198,66,61,1,'2026-11-13 20:02:00'),
(199,68,34,1,'2026-11-13 11:40:00'),
(200,68,35,1,'2026-11-14 10:40:00'),
(201,68,36,1,'2026-11-17 08:40:00'),
(202,69,42,1,'2026-11-23 15:41:00'),
(203,69,43,1,'2026-11-25 11:41:00'),
(204,69,44,1,'2026-11-27 21:41:00'),
(205,69,45,1,'2026-11-29 14:41:00'),
(206,69,46,1,'2026-11-30 21:41:00'),
(207,69,47,1,'2026-12-03 21:41:00'),
(208,69,48,1,'2026-12-05 14:18:00'),
(209,69,49,1,'2026-12-05 13:41:00'),
(210,69,50,1,'2026-12-05 13:04:00'),
(211,70,75,1,'2026-08-18 07:08:00'),
(212,70,76,1,'2026-08-21 02:08:00'),
(213,70,77,1,'2026-08-23 09:08:00'),
(214,70,78,1,'2026-08-24 13:08:00'),
(215,70,79,1,'2026-08-27 22:08:00'),
(216,70,80,1,'2026-08-28 19:08:00'),
(217,70,81,1,'2026-08-29 07:08:00'),
(218,70,82,1,'2026-08-31 05:08:00'),
(219,70,83,1,'2026-09-03 16:08:00'),
(220,72,21,1,'2026-08-14 14:19:00'),
(221,72,22,1,'2026-08-18 03:19:00'),
(222,72,23,1,'2026-08-19 14:19:00'),
(223,72,24,1,'2026-08-20 04:19:00'),
(224,72,102,1,'2026-08-22 09:19:00'),
(225,72,103,1,'2026-08-23 10:19:00'),
(226,72,104,1,'2026-08-27 00:19:00'),
(227,72,105,1,'2026-08-29 17:19:00'),
(228,73,52,1,'2026-11-25 01:29:00'),
(229,73,53,1,'2026-11-28 09:29:00'),
(230,73,54,1,'2026-11-30 03:29:00'),
(231,73,55,1,'2026-12-03 03:29:00'),
(232,76,21,1,'2026-10-04 14:17:00'),
(233,76,22,1,'2026-10-06 17:17:00'),
(234,76,23,1,'2026-10-09 23:17:00'),
(235,76,24,1,'2026-10-12 02:17:00'),
(236,77,75,1,'2026-11-24 04:42:00'),
(237,78,60,1,'2026-11-01 13:41:00'),
(238,78,61,1,'2026-11-03 22:41:00'),
(239,78,62,1,'2026-11-06 15:41:00'),
(240,79,52,1,'2026-10-21 03:43:00'),
(241,79,53,1,'2026-10-21 21:43:00'),
(242,79,54,1,'2026-10-24 17:43:00'),
(243,79,55,1,'2026-10-28 09:43:00'),
(244,79,56,1,'2026-10-29 17:43:00'),
(245,79,57,1,'2026-11-01 04:43:00'),
(246,79,58,1,'2026-11-04 10:43:00'),
(247,79,59,1,'2026-11-06 10:43:00'),
(248,80,1,1,'2026-08-19 09:51:00'),
(249,80,2,1,'2026-08-19 21:51:00'),
(250,80,3,1,'2026-08-22 21:51:00'),
(251,80,4,1,'2026-08-26 14:51:00'),
(252,80,94,1,'2026-08-29 18:51:00'),
(253,80,95,1,'2026-08-31 00:51:00'),
(254,80,96,1,'2026-08-31 16:51:00'),
(255,81,52,1,'2026-10-30 19:20:00'),
(256,81,53,1,'2026-11-03 12:20:00'),
(257,81,54,1,'2026-11-04 23:20:00'),
(258,82,21,1,'2026-08-25 19:16:00'),
(259,82,22,1,'2026-08-27 23:16:00'),
(260,82,23,1,'2026-08-30 11:16:00'),
(261,82,24,1,'2026-09-02 23:16:00'),
(262,82,102,1,'2026-09-05 20:16:00'),
(263,83,42,1,'2026-11-19 16:16:00'),
(264,83,43,1,'2026-11-21 10:16:00'),
(265,83,44,1,'2026-11-24 12:16:00'),
(266,83,45,1,'2026-11-25 09:16:00'),
(267,83,46,1,'2026-11-25 20:16:00'),
(268,83,47,1,'2026-11-28 00:16:00'),
(269,85,75,1,'2026-11-28 12:54:00'),
(270,85,76,1,'2026-11-30 11:54:00'),
(271,85,77,1,'2026-12-03 23:54:00'),
(272,85,78,1,'2026-12-05 16:09:00'),
(273,85,79,1,'2026-12-05 15:32:00'),
(274,85,80,1,'2026-12-05 14:55:00'),
(275,85,81,1,'2026-12-05 14:18:00'),
(276,85,82,1,'2026-12-05 13:41:00'),
(277,85,83,1,'2026-12-05 13:04:00'),
(278,86,67,1,'2026-09-30 22:53:00'),
(279,86,68,1,'2026-10-03 23:53:00'),
(280,86,69,1,'2026-10-06 08:53:00'),
(281,86,70,1,'2026-10-07 06:53:00');

-- dejo a todos los usuarios con la clave 123456 para la presentacion
UPDATE `administradores` SET `password_hash` = '$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe';
UPDATE `profesores` SET `password_hash` = '$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe';
UPDATE `cobranza` SET `password_hash` = '$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe';
UPDATE `alumnos` SET `password_hash` = '$2a$11$DYHINXEler2tyF0pbGqDlurYWlMAXHzKPR8gmmJkx4v0gPAG84lVe';

-- usuario del programa
-- si ya existe no lo toca, asi no se rompe la conexion de una pc que ya lo tenia
CREATE USER IF NOT EXISTS 'gestion_app'@'localhost' IDENTIFIED BY 'TU_CLAVE';

-- solo puede leer y cambiar datos de la base proyecto, no puede borrar ni cambiar tablas
GRANT SELECT, INSERT, UPDATE, DELETE, EXECUTE, SHOW VIEW ON proyecto.* TO 'gestion_app'@'localhost';

FLUSH PRIVILEGES;

-- mi usuario para entrar a heidi sin usar root
-- tiene los mismos permisos que root, sobre todas las bases
CREATE USER IF NOT EXISTS 'mati'@'%' IDENTIFIED BY '123456';

GRANT ALL PRIVILEGES ON *.* TO 'mati'@'%' WITH GRANT OPTION;

FLUSH PRIVILEGES;
