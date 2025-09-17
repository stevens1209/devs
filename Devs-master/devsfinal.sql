-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: devscorregida
-- ------------------------------------------------------
-- Server version	8.0.42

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
-- Table structure for table `almacen`
--

DROP TABLE IF EXISTS `almacen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `almacen` (
  `ID_Almacen` int NOT NULL AUTO_INCREMENT,
  `ID_Producto` int DEFAULT NULL,
  `ubicacion` varchar(255) DEFAULT NULL,
  `stock` int DEFAULT NULL,
  PRIMARY KEY (`ID_Almacen`),
  KEY `fk_almacen_producto` (`ID_Producto`),
  CONSTRAINT `FK6v0i4hy132qemvgeajp5iac11` FOREIGN KEY (`ID_Producto`) REFERENCES `producto` (`ID_Producto`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `almacen`
--

LOCK TABLES `almacen` WRITE;
/*!40000 ALTER TABLE `almacen` DISABLE KEYS */;
INSERT INTO `almacen` VALUES (1,9,'Pasillo A',NULL),(2,5,'Pasillo B',NULL),(3,6,'Pasillo C',NULL),(4,3,'Pasillo D',NULL),(5,13,'Pasillo E',NULL),(6,11,'Pasillo F',NULL),(7,16,'Pasillo G',NULL),(8,8,'Pasillo H',NULL),(9,2,'Pasillo I',NULL),(10,14,'Pasillo J',NULL),(11,19,'Pasillo K',NULL),(12,17,'Pasillo L',NULL),(13,7,'Pasillo M',NULL),(14,10,'Pasillo N',NULL),(15,12,'Pasillo O',NULL),(16,1,'Pasillo P',NULL),(17,18,'Pasillo Q',NULL),(18,15,'Pasillo R',NULL),(19,20,'Pasillo S',NULL),(20,4,'Pasillo T',NULL),(21,2,'asas',NULL);
/*!40000 ALTER TABLE `almacen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bodega`
--

DROP TABLE IF EXISTS `bodega`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bodega` (
  `ID_Bodega` int NOT NULL AUTO_INCREMENT,
  `ID_Proveedor` int DEFAULT NULL,
  `nombre_material` varchar(255) DEFAULT NULL,
  `Cantidad` int DEFAULT NULL,
  `fecha_recepcion` datetime(6) DEFAULT NULL,
  `ubicacion` varchar(255) DEFAULT NULL,
  `id_producto` int DEFAULT NULL,
  PRIMARY KEY (`ID_Bodega`),
  KEY `fk_bodega_proveedor` (`ID_Proveedor`),
  KEY `FK29dr6o6xdesmiq811n50rfkwg` (`id_producto`),
  CONSTRAINT `FK29dr6o6xdesmiq811n50rfkwg` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`ID_Producto`),
  CONSTRAINT `fk_bodega_proveedor` FOREIGN KEY (`ID_Proveedor`) REFERENCES `proveedor` (`ID_Proveedor`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bodega`
--

LOCK TABLES `bodega` WRITE;
/*!40000 ALTER TABLE `bodega` DISABLE KEYS */;
INSERT INTO `bodega` VALUES (1,2,'Material_0',166,'2025-01-08 00:00:00.000000',NULL,NULL),(2,6,'Material_1',89,'2024-10-23 00:00:00.000000',NULL,NULL),(3,11,'Material_2',87,'2025-03-01 00:00:00.000000',NULL,NULL),(4,4,'Material_3',163,'2024-09-17 00:00:00.000000',NULL,NULL),(5,14,'Material_4',188,'2024-07-13 00:00:00.000000',NULL,NULL),(6,3,'Material_5',133,'2025-03-17 00:00:00.000000',NULL,NULL),(7,9,'Material_6',61,'2025-04-15 00:00:00.000000',NULL,NULL),(8,10,'Material_7',147,'2024-06-26 00:00:00.000000',NULL,NULL),(9,13,'Material_8',189,'2025-03-02 00:00:00.000000',NULL,NULL),(10,7,'Material_9',121,'2024-08-03 00:00:00.000000',NULL,NULL),(11,1,'Material_10',155,'2024-07-10 00:00:00.000000',NULL,NULL),(12,8,'Material_11',115,'2024-09-05 00:00:00.000000',NULL,NULL),(13,5,'Material_12',107,'2024-12-15 00:00:00.000000',NULL,NULL),(14,18,'Material_13',130,'2024-11-14 00:00:00.000000',NULL,NULL),(15,12,'Material_14',155,'2024-07-24 00:00:00.000000',NULL,NULL),(16,17,'Material_15',160,'2024-11-27 00:00:00.000000',NULL,NULL),(17,15,'Material_16',61,'2025-04-28 00:00:00.000000',NULL,NULL),(18,16,'Material_17',60,'2024-08-10 00:00:00.000000',NULL,NULL),(19,20,'Material_18',125,'2024-09-03 00:00:00.000000',NULL,NULL),(20,19,'Material_19',77,'2024-10-05 00:00:00.000000',NULL,NULL);
/*!40000 ALTER TABLE `bodega` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `carrito`
--

DROP TABLE IF EXISTS `carrito`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carrito` (
  `id_carrito` bigint NOT NULL AUTO_INCREMENT,
  `id_cliente` int DEFAULT NULL,
  `token` varchar(255) DEFAULT NULL,
  `subtotal` decimal(12,2) DEFAULT '0.00',
  `descuento` decimal(12,2) DEFAULT '0.00',
  `impuestos` decimal(12,2) DEFAULT '0.00',
  `total` decimal(12,2) DEFAULT '0.00',
  `actualizado_en` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `actualizando_en` datetime DEFAULT NULL,
  PRIMARY KEY (`id_carrito`),
  UNIQUE KEY `uk_carrito_token` (`token`),
  KEY `fk_carrito_cliente` (`id_cliente`),
  CONSTRAINT `fk_carrito_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`ID_Cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carrito`
--

LOCK TABLES `carrito` WRITE;
/*!40000 ALTER TABLE `carrito` DISABLE KEYS */;
INSERT INTO `carrito` VALUES (1,NULL,'563b5506-8206-4a35-8904-a764b7c028ab',23.30,0.00,3.50,26.80,'2025-09-08 23:48:51',NULL),(2,NULL,'e6347f35-41a9-41d0-be3a-30ff96c281a9',0.00,0.00,0.00,0.00,'2025-09-07 21:48:48',NULL),(3,NULL,'a6e09540-acbf-4148-b645-a9ebf113afa6',0.00,0.00,0.00,0.00,'2025-09-07 21:49:13',NULL),(4,NULL,'b4b762e9-c847-44bb-bea4-858b963ec069',0.00,0.00,0.00,0.00,'2025-09-07 21:49:49',NULL),(5,NULL,'71ed92f4-1958-47ae-9603-ac71d9e6a920',0.00,0.00,0.00,0.00,'2025-09-08 16:00:08',NULL),(6,NULL,'d2ba0810-8d49-488c-a456-441a64eb1df6',0.00,0.00,0.00,0.00,'2025-09-08 16:00:12',NULL),(7,NULL,'ff1e7102-e05c-4f6c-98fa-4c4893d29c66',0.00,0.00,0.00,0.00,'2025-09-08 16:04:36',NULL),(8,NULL,'0e528642-2a34-4c5d-9747-7b92cebd8a5e',0.00,0.00,0.00,0.00,'2025-09-08 16:04:57',NULL),(9,NULL,'8b6eb520-1a30-480f-a7e6-5a8f115c0755',0.00,0.00,0.00,0.00,'2025-09-08 16:06:01',NULL),(10,NULL,'019e797a-7414-4820-84e7-1eebdde2f3ff',0.00,0.00,0.00,0.00,'2025-09-08 16:06:10',NULL),(11,NULL,'0244b4c7-2443-4e82-bf49-8adecf28ad1e',0.00,0.00,0.00,0.00,'2025-09-08 16:08:08',NULL),(12,NULL,'d5501b1c-cbcb-437d-85ee-384c399154f1',0.00,0.00,0.00,0.00,'2025-09-08 16:14:47',NULL),(13,NULL,'756a4446-1365-4e81-8418-4bfedd2ad16b',0.00,0.00,0.00,0.00,'2025-09-08 16:14:56',NULL),(14,NULL,'6e2c9eab-efc9-407f-aa74-86440a830e99',0.00,0.00,0.00,0.00,'2025-09-08 16:17:01',NULL),(15,NULL,'dbde4f6d-3347-4b41-9af3-b065726e7113',0.00,0.00,0.00,0.00,'2025-09-08 16:17:06',NULL),(16,NULL,'4070edcc-aa94-4bf4-a9fb-baccb9baca1f',0.00,0.00,0.00,0.00,'2025-09-08 16:17:38',NULL),(17,NULL,'ca8dadf0-9980-47d3-919c-689ee8a3f95e',0.00,0.00,0.00,0.00,'2025-09-08 16:23:07',NULL),(18,NULL,'df6f6d0e-9746-4d76-afb0-2ef8f7d36fbe',0.00,0.00,0.00,0.00,'2025-09-08 16:23:34',NULL),(19,NULL,'0d442bbd-cdc2-47e5-8094-436a9434b8ad',0.00,0.00,0.00,0.00,'2025-09-08 16:23:42',NULL),(20,NULL,'c04107cd-9014-4dc9-a411-1a55f58e2e42',0.00,0.00,0.00,0.00,'2025-09-08 16:24:29',NULL),(21,NULL,'62d39e90-3c9f-4d46-8bf9-f62c0831a8aa',0.00,0.00,0.00,0.00,'2025-09-08 17:06:53',NULL),(22,NULL,'6ec66787-cd4e-4077-941c-e5007989cb6c',0.00,0.00,0.00,0.00,'2025-09-08 17:10:37',NULL),(23,NULL,'72e321dd-30f0-4cc3-8f69-acc344ff079f',0.00,0.00,0.00,0.00,'2025-09-08 17:10:57',NULL);
/*!40000 ALTER TABLE `carrito` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `carrito_item`
--

DROP TABLE IF EXISTS `carrito_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `carrito_item` (
  `id_carrito_item` bigint NOT NULL AUTO_INCREMENT,
  `id_carrito` bigint NOT NULL,
  `ID_Producto` int NOT NULL,
  `cantidad` int NOT NULL,
  `precio_unitario` decimal(38,2) DEFAULT NULL,
  `total` decimal(38,2) DEFAULT NULL,
  PRIMARY KEY (`id_carrito_item`),
  UNIQUE KEY `uk_carrito_libro` (`id_carrito`,`ID_Producto`),
  UNIQUE KEY `UKlnuahmdb7rru7fylej17ix92i` (`id_carrito`,`ID_Producto`),
  KEY `idx_ci_carrito` (`id_carrito`),
  KEY `idx_ci_producto` (`ID_Producto`),
  CONSTRAINT `fk_ci_carrito` FOREIGN KEY (`id_carrito`) REFERENCES `carrito` (`id_carrito`),
  CONSTRAINT `fk_ci_producto` FOREIGN KEY (`ID_Producto`) REFERENCES `producto` (`ID_Producto`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carrito_item`
--

LOCK TABLES `carrito_item` WRITE;
/*!40000 ALTER TABLE `carrito_item` DISABLE KEYS */;
/*!40000 ALTER TABLE `carrito_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `ID_Cliente` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) DEFAULT NULL,
  `dirección` varchar(255) DEFAULT NULL,
  `teléfono` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `dni_ruc` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID_Cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES (1,'Carlos Pérez','Av. Lima 123','987654321','carlos@email.com','12345678'),(2,'Ana Torres','Calle Arequipa 456','912345678','ana@email.com','23456789'),(3,'Luis Mendoza','Jr. Cusco 789','999888777','luis@email.com','34567890'),(4,'María Ruiz','Mz J Lote 5','911222333','maria@email.com','45678901'),(5,'Pedro Vargas','Pasaje 9','966554433','pedro@email.com','56789012'),(6,'Lucía Castro','Av. Brasil 1010','922334455','lucia@email.com','67890123'),(7,'José Salas','Jr. Trujillo 2020','955667788','jose@email.com','78901234'),(8,'Elena Díaz','Calle Cuzco 3030','911122233','elena@email.com','89012345'),(9,'Marco Vidal','Av. Puno 4040','977889900','marco@email.com','90123456'),(10,'Rosa Silva','Calle Piura 5050','933112244','rosa@email.com','01234567'),(11,'Javier Gómez','Av. Tumbes 6060','944223355','javier@email.com','12345098'),(12,'Andrea Ríos','Jr. Tacna 7070','955334466','andrea@email.com','23456109'),(13,'Sofía León','Mz K Lt 8','966445577','sofia@email.com','34567210'),(14,'Diego Quispe','Urb. Los Olivos','977556688','diego@email.com','45678321'),(15,'Patricia Núñez','Av. Miraflores 8080','988667799','patricia@email.com','56789432'),(16,'Gonzalo Cárdenas','Jr. Ayacucho 9090','999778800','gonzalo@email.com','67890543'),(17,'Laura Herrera','Pasaje 7','933889900','laura@email.com','78901654'),(18,'Ricardo Valdez','Mz E Lt 3','922445566','ricardo@email.com','89012765'),(19,'Teresa Méndez','Calle Bolívar 111','911556677','teresa@email.com','90123876'),(20,'Esteban Ramírez','Av. Grau 222','988667788','esteban@email.com','01234987'),(23,'Steven','Lumbisi','954566856','stevens@mail.com','1726695396'),(24,'Cristian','Cumbaya','999999999','mail@mail.com','1111111111');
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_factura_compra`
--

DROP TABLE IF EXISTS `detalle_factura_compra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_factura_compra` (
  `ID_Detalle_Compra` int NOT NULL AUTO_INCREMENT,
  `ID_Factura_Compra` int DEFAULT NULL,
  `ID_Bodega` int DEFAULT NULL,
  `cantidad` varchar(255) DEFAULT NULL,
  `precio_unitario` float DEFAULT NULL,
  `iva` varchar(255) DEFAULT NULL,
  `Subtotal` float NOT NULL,
  PRIMARY KEY (`ID_Detalle_Compra`),
  KEY `fk_det_compra_factura` (`ID_Factura_Compra`),
  CONSTRAINT `fk_det_compra_factura` FOREIGN KEY (`ID_Factura_Compra`) REFERENCES `factura_compra` (`ID_Factura_Compra`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_factura_compra`
--

LOCK TABLES `detalle_factura_compra` WRITE;
/*!40000 ALTER TABLE `detalle_factura_compra` DISABLE KEYS */;
INSERT INTO `detalle_factura_compra` VALUES (1,1,1,'10',3.5,'0.18',41.3),(2,2,2,'15',4.2,'0.18',74.34),(3,3,3,'12',5.8,'0.18',82.27),(4,4,4,'25',2.9,'0.18',85.55),(5,5,5,'10',6,'0.18',70.8),(6,6,6,'18',7.5,'0.18',159.3),(7,7,7,'20',4.7,'0.18',110.92),(8,8,8,'10',3.2,'0.18',37.76),(9,9,9,'10',6.4,'0.18',75.52),(10,10,10,'5',5.5,'0.18',32.45),(11,11,11,'20',2.5,'0.18',59),(12,12,12,'15',3.8,'0.18',67.23),(13,13,13,'30',2.6,'0.18',91.79),(14,14,14,'18',3.9,'0.18',82.88),(15,15,15,'12',8,'0.18',113.57),(16,16,16,'22',4.4,'0.18',114.34),(17,17,17,'17',5.1,'0.18',102.33),(18,18,18,'10',6.3,'0.18',74.34),(19,19,19,'9',6.9,'0.18',73.3),(20,20,20,'8',7,'0.18',66.08);
/*!40000 ALTER TABLE `detalle_factura_compra` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_factura_venta`
--

DROP TABLE IF EXISTS `detalle_factura_venta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_factura_venta` (
  `ID_Detalle_Venta` int NOT NULL AUTO_INCREMENT,
  `ID_Factura_Venta` int DEFAULT NULL,
  `ID_Producto` int DEFAULT NULL,
  `Cantidad` int DEFAULT NULL,
  `precio_unitario` decimal(38,2) DEFAULT NULL,
  `iva` decimal(38,2) DEFAULT NULL,
  `subtotal` decimal(38,2) DEFAULT NULL,
  PRIMARY KEY (`ID_Detalle_Venta`),
  KEY `fk_det_venta_factura` (`ID_Factura_Venta`),
  KEY `fk_det_venta_producto` (`ID_Producto`),
  CONSTRAINT `fk_det_venta_factura` FOREIGN KEY (`ID_Factura_Venta`) REFERENCES `factura_venta` (`ID_Factura_Venta`),
  CONSTRAINT `fk_det_venta_producto` FOREIGN KEY (`ID_Producto`) REFERENCES `producto` (`ID_Producto`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_factura_venta`
--

LOCK TABLES `detalle_factura_venta` WRITE;
/*!40000 ALTER TABLE `detalle_factura_venta` DISABLE KEYS */;
INSERT INTO `detalle_factura_venta` VALUES (1,1,1,3,3.50,0.18,12.39),(2,2,2,5,4.20,0.18,24.78),(3,3,3,2,5.80,0.18,13.67),(4,4,4,4,2.90,0.18,13.70),(5,5,5,3,6.00,0.18,21.24),(6,6,6,6,7.50,0.18,53.10),(7,7,7,5,4.70,0.18,27.73),(8,8,8,4,3.20,0.18,15.10),(9,9,9,2,6.40,0.18,15.10),(10,10,10,3,5.50,0.18,19.43),(11,11,11,4,2.50,0.18,11.80),(12,12,12,2,3.80,0.18,8.96),(13,13,13,3,2.60,0.18,9.20),(14,14,14,5,3.90,0.18,22.95),(15,15,15,4,8.00,0.18,37.76),(16,16,16,2,4.40,0.18,10.38),(17,17,17,6,5.10,0.18,36.13),(18,18,18,1,6.30,0.18,7.43),(19,19,19,4,6.90,0.18,32.59),(20,20,20,3,7.00,0.18,24.78),(21,22,1,1,NULL,NULL,2.00),(22,23,2,4,NULL,NULL,24.00),(23,24,1,1,NULL,NULL,2.00),(24,25,1,8,NULL,NULL,16.00),(25,26,2,1,NULL,NULL,6.00),(26,27,1,1,NULL,NULL,2.00),(27,28,1,1,NULL,NULL,2.00),(28,29,1,1,NULL,NULL,2.00),(29,30,2,1,NULL,NULL,6.00),(30,31,3,1,NULL,NULL,5.80),(31,31,4,1,NULL,NULL,2.50),(32,32,12,2,NULL,NULL,6.40),(33,32,13,2,NULL,NULL,5.20),(34,32,14,3,NULL,NULL,11.70);
/*!40000 ALTER TABLE `detalle_factura_venta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `factura_compra`
--

DROP TABLE IF EXISTS `factura_compra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `factura_compra` (
  `ID_Factura_Compra` int NOT NULL AUTO_INCREMENT,
  `fecha` datetime(6) DEFAULT NULL,
  `ID_Proveedor` int DEFAULT NULL,
  `faccompra` varchar(255) DEFAULT NULL,
  `monto_total` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID_Factura_Compra`),
  KEY `fk_factura_compra_proveedor` (`ID_Proveedor`),
  CONSTRAINT `fk_factura_compra_proveedor` FOREIGN KEY (`ID_Proveedor`) REFERENCES `proveedor` (`ID_Proveedor`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `factura_compra`
--

LOCK TABLES `factura_compra` WRITE;
/*!40000 ALTER TABLE `factura_compra` DISABLE KEYS */;
INSERT INTO `factura_compra` VALUES (1,'2025-01-16 00:00:00.000000',1,NULL,'0.00'),(2,'2025-01-02 00:00:00.000000',2,NULL,'0.00'),(3,'2025-01-03 00:00:00.000000',3,NULL,'0.00'),(4,'2025-01-04 00:00:00.000000',4,NULL,'0.00'),(5,'2025-01-05 00:00:00.000000',5,NULL,'0.00'),(6,'2025-01-06 00:00:00.000000',6,NULL,'0.00'),(7,'2025-01-07 00:00:00.000000',7,NULL,'0.00'),(8,'2025-01-08 00:00:00.000000',8,NULL,'0.00'),(9,'2025-01-09 00:00:00.000000',9,NULL,'0.00'),(10,'2025-01-10 00:00:00.000000',10,NULL,'0.00'),(11,'2025-01-11 00:00:00.000000',11,NULL,'0.00'),(12,'2025-01-12 00:00:00.000000',12,NULL,'0.00'),(13,'2025-01-13 00:00:00.000000',13,NULL,'0.00'),(14,'2025-01-14 00:00:00.000000',14,NULL,'0.00'),(15,'2025-01-15 00:00:00.000000',15,NULL,'0.00'),(16,'2025-01-16 00:00:00.000000',16,NULL,'0.00'),(17,'2025-01-17 00:00:00.000000',17,NULL,'0.00'),(18,'2025-01-18 00:00:00.000000',18,NULL,'0.00'),(19,'2025-01-19 00:00:00.000000',19,NULL,'0.00'),(20,'2025-01-20 00:00:00.000000',20,NULL,'0.00');
/*!40000 ALTER TABLE `factura_compra` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `factura_venta`
--

DROP TABLE IF EXISTS `factura_venta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `factura_venta` (
  `ID_Factura_Venta` int NOT NULL AUTO_INCREMENT,
  `fecha` datetime(6) DEFAULT NULL,
  `ID_Cliente` int DEFAULT NULL,
  `facventa` varchar(255) DEFAULT NULL,
  `TotalNeto` decimal(10,2) NOT NULL DEFAULT '0.00',
  `iva` decimal(38,2) DEFAULT NULL,
  `total` decimal(38,2) DEFAULT NULL,
  `num_factura` varchar(255) DEFAULT NULL,
  `total_neto` decimal(38,2) DEFAULT NULL,
  PRIMARY KEY (`ID_Factura_Venta`),
  KEY `fk_factura_venta_cliente` (`ID_Cliente`),
  CONSTRAINT `fk_factura_venta_cliente` FOREIGN KEY (`ID_Cliente`) REFERENCES `cliente` (`ID_Cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `factura_venta`
--

LOCK TABLES `factura_venta` WRITE;
/*!40000 ALTER TABLE `factura_venta` DISABLE KEYS */;
INSERT INTO `factura_venta` VALUES (1,'2025-03-01 00:00:00.000000',19,'facturas/946d4abb-1ed4-4b16-a67a-2a58eddc719f_Formato Factura IVA.pdf',0.00,0.00,0.00,NULL,NULL),(2,'2024-07-10 00:00:00.000000',4,NULL,0.00,0.00,0.00,NULL,NULL),(3,'2025-04-27 00:00:00.000000',15,NULL,0.00,0.00,0.00,NULL,NULL),(4,'2024-11-16 00:00:00.000000',3,NULL,0.00,0.00,0.00,NULL,NULL),(5,'2024-08-01 00:00:00.000000',7,NULL,0.00,0.00,0.00,NULL,NULL),(6,'2024-09-17 00:00:00.000000',16,NULL,0.00,0.00,0.00,NULL,NULL),(7,'2025-05-24 00:00:00.000000',13,NULL,0.00,0.00,0.00,NULL,NULL),(8,'2025-05-04 00:00:00.000000',15,NULL,0.00,0.00,0.00,NULL,NULL),(9,'2025-01-01 00:00:00.000000',17,NULL,0.00,0.00,0.00,NULL,NULL),(10,'2024-09-20 00:00:00.000000',10,NULL,0.00,0.00,0.00,NULL,NULL),(11,'2024-11-24 00:00:00.000000',2,NULL,0.00,0.00,0.00,NULL,NULL),(12,'2024-12-08 00:00:00.000000',4,NULL,0.00,0.00,0.00,NULL,NULL),(13,'2025-02-05 00:00:00.000000',2,NULL,0.00,0.00,0.00,NULL,NULL),(14,'2025-06-03 00:00:00.000000',5,NULL,0.00,0.00,0.00,NULL,NULL),(15,'2024-06-08 00:00:00.000000',13,NULL,0.00,0.00,0.00,NULL,NULL),(16,'2025-02-21 00:00:00.000000',19,NULL,0.00,0.00,0.00,NULL,NULL),(17,'2025-03-02 00:00:00.000000',7,NULL,0.00,0.00,0.00,NULL,NULL),(18,'2024-10-29 00:00:00.000000',14,NULL,0.00,0.00,0.00,NULL,NULL),(19,'2025-02-03 00:00:00.000000',17,NULL,0.00,0.00,0.00,NULL,NULL),(20,'2024-10-17 00:00:00.000000',4,NULL,0.00,0.00,0.00,NULL,NULL),(22,'2025-09-08 13:11:37.787000',NULL,NULL,0.00,0.30,2.30,'F-20250908131137',2.00),(23,'2025-09-08 14:41:31.909000',NULL,NULL,0.00,3.60,27.60,'F-20250908144131',24.00),(24,'2025-09-08 14:41:49.755000',NULL,NULL,0.00,0.30,2.30,'F-20250908144149',2.00),(25,'2025-09-08 15:07:23.490000',NULL,NULL,0.00,2.40,18.40,'F-20250908150723',16.00),(26,'2025-09-08 15:09:26.023000',NULL,NULL,0.00,0.90,6.90,'F-20250908150926',6.00),(27,'2025-09-08 15:12:12.327000',NULL,NULL,0.00,0.30,2.30,'F-20250908151212',2.00),(28,'2025-09-08 15:22:01.618000',NULL,NULL,0.00,0.30,2.30,'F-20250908152201',2.00),(29,'2025-09-08 15:36:02.795000',NULL,NULL,0.00,0.30,2.30,'F-20250908153602',2.00),(30,'2025-09-08 15:39:11.430000',NULL,NULL,0.00,0.90,6.90,'F-20250908153911',6.00),(31,'2025-09-08 18:37:33.589000',NULL,NULL,0.00,1.25,9.55,'F-20250908183733',8.30),(32,'2025-09-08 18:48:52.187000',NULL,NULL,0.00,3.50,26.80,'F-20250908184852',23.30);
/*!40000 ALTER TABLE `factura_venta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produccion`
--

DROP TABLE IF EXISTS `produccion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produccion` (
  `ID_Produccion` int NOT NULL AUTO_INCREMENT,
  `ID_Producto` int DEFAULT NULL,
  `fecha_producción` datetime(6) DEFAULT NULL,
  `fecha_vencimiento` datetime(6) DEFAULT NULL,
  `lote` varchar(255) DEFAULT NULL,
  `Cantidad_Producida` int DEFAULT NULL,
  PRIMARY KEY (`ID_Produccion`),
  KEY `fk_produccion_producto` (`ID_Producto`),
  CONSTRAINT `fk_produccion_producto` FOREIGN KEY (`ID_Producto`) REFERENCES `producto` (`ID_Producto`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produccion`
--

LOCK TABLES `produccion` WRITE;
/*!40000 ALTER TABLE `produccion` DISABLE KEYS */;
INSERT INTO `produccion` VALUES (1,13,'2025-02-16 00:00:00.000000','2026-02-16 00:00:00.000000','Lote002',500),(2,19,'2025-01-12 00:00:00.000000','2026-01-12 00:00:00.000000','Lote002',992),(3,7,'2025-02-11 00:00:00.000000','2026-02-11 00:00:00.000000','Lote003',708),(4,3,'2025-04-13 00:00:00.000000','2026-04-13 00:00:00.000000','Lote004',161),(5,15,'2025-05-05 00:00:00.000000','2026-05-05 00:00:00.000000','Lote005',938),(6,4,'2025-01-08 00:00:00.000000','2026-01-08 00:00:00.000000','Lote006',680),(7,5,'2025-03-03 00:00:00.000000','2026-03-03 00:00:00.000000','Lote007',509),(8,18,'2025-02-18 00:00:00.000000','2026-02-18 00:00:00.000000','Lote008',163),(9,1,'2025-03-24 00:00:00.000000','2026-03-24 00:00:00.000000','Lote009',473),(10,8,'2025-03-08 00:00:00.000000','2026-03-08 00:00:00.000000','Lote010',647),(11,10,'2025-03-07 00:00:00.000000','2026-03-07 00:00:00.000000','Lote011',191),(12,2,'2025-02-11 00:00:00.000000','2026-02-11 00:00:00.000000','Lote012',934),(13,11,'2025-05-06 00:00:00.000000','2026-05-06 00:00:00.000000','Lote013',386),(14,14,'2025-03-30 00:00:00.000000','2026-03-30 00:00:00.000000','Lote014',823),(15,12,'2025-01-30 00:00:00.000000','2026-01-30 00:00:00.000000','Lote015',260),(16,6,'2025-01-26 00:00:00.000000','2026-01-26 00:00:00.000000','Lote016',900),(17,9,'2025-02-14 00:00:00.000000','2026-02-14 00:00:00.000000','Lote017',172),(18,17,'2025-04-15 00:00:00.000000','2026-04-15 00:00:00.000000','Lote018',130),(19,16,'2025-03-23 00:00:00.000000','2026-03-23 00:00:00.000000','Lote019',250),(20,20,'2025-02-08 00:00:00.000000','2026-02-08 00:00:00.000000','Lote020',374),(22,20,'2025-08-12 00:00:00.000000','2025-08-31 00:00:00.000000','1526',25),(24,2,'2025-08-15 00:00:00.000000','2025-08-14 00:00:00.000000','1526',25),(25,3,'2025-08-07 00:00:00.000000','2025-08-08 00:00:00.000000','5555',121),(26,20,'2025-08-08 00:00:00.000000','2025-08-07 00:00:00.000000','asdasdada',15),(27,3,'2025-08-08 00:00:00.000000','2025-08-08 00:00:00.000000','6565',112),(31,2,'2025-08-15 00:00:00.000000','2026-08-15 00:00:00.000000','H2508001',1520);
/*!40000 ALTER TABLE `produccion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produccion_insumos`
--

DROP TABLE IF EXISTS `produccion_insumos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produccion_insumos` (
  `ID_produccion` int NOT NULL,
  `ID_bodega` int NOT NULL,
  `ID_Producto` int NOT NULL,
  `cantidad_usada` int DEFAULT NULL,
  PRIMARY KEY (`ID_produccion`,`ID_bodega`,`ID_Producto`),
  KEY `ID_bodega` (`ID_bodega`),
  KEY `ID_Producto` (`ID_Producto`),
  CONSTRAINT `fk_produccion_insumos_produccion` FOREIGN KEY (`ID_produccion`) REFERENCES `produccion` (`ID_Produccion`),
  CONSTRAINT `FKe18rump7ieoydbu8lmts812ds` FOREIGN KEY (`ID_Producto`) REFERENCES `producto` (`ID_Producto`),
  CONSTRAINT `produccion_insumos_ibfk_2` FOREIGN KEY (`ID_bodega`) REFERENCES `bodega` (`ID_Bodega`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produccion_insumos`
--

LOCK TABLES `produccion_insumos` WRITE;
/*!40000 ALTER TABLE `produccion_insumos` DISABLE KEYS */;
/*!40000 ALTER TABLE `produccion_insumos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto`
--

DROP TABLE IF EXISTS `producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto` (
  `ID_Producto` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) DEFAULT NULL,
  `descripción` varchar(255) DEFAULT NULL,
  `unidad_medida` varchar(255) DEFAULT NULL,
  `categoría` varchar(255) DEFAULT NULL,
  `precio_base` double DEFAULT NULL,
  `ID_Almacen` int DEFAULT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  `Stock` int NOT NULL,
  PRIMARY KEY (`ID_Producto`),
  KEY `fk_producto_almacen` (`ID_Almacen`),
  CONSTRAINT `fk_producto_almacen` FOREIGN KEY (`ID_Almacen`) REFERENCES `almacen` (`ID_Almacen`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto`
--

LOCK TABLES `producto` WRITE;
/*!40000 ALTER TABLE `producto` DISABLE KEYS */;
INSERT INTO `producto` VALUES (1,'Paracetamol','El paracetamol es un fármaco analgésico y antipirético que se utiliza para aliviar temporalmente el dolor leve a moderado y la fiebre. ','Tabletas','Analgésico y antipirético',2,NULL,'portadas/abb07e91-5343-4b3b-940c-c28aa935808c_paracetamol.jpg',7),(2,'Ibuprofeno','Indicado para el tratamiento sintomático del dolor leve a moderado y de la fiebre. Tratamiento de los signos y síntomas de la artritis reumatoidea, osteoartrosis y artritis juvenil. Tratamiento sintomático de la dismenorrea primaria.','Capsulas Blandas','Antiinflamatorio no esteroide',6,NULL,'portadas/ed86491d-34c6-490b-9343-16a7aacac2d2_ibuprofeno.jpg',4),(3,'Amoxicilina','Bactericida. Inhibe la acción de peptidasas y carboxipeptidasas impidiendo la síntesis de la pared celular bacteriana.','Tabletas','Antibióticos',5.8,NULL,'portadas/1da08ca9-d000-483b-81f7-a523cdb49648_AMOXICININA.jpg',4),(4,'Loratadina','Antihistamínico de segunda generación. Indicado para el tratamiento de la rinitis alérgica y urticaria crónica.','Tabletas','Antihistamínico ',2.5,NULL,'portadas/5f8dfbda-c64b-44a4-9cb5-f4011b616cf2_Loratadina.jpg',29),(5,'Omeprazol','Inhibidor de la bomba de protones. Utilizado para el tratamiento de úlceras gástricas, esofagitis por reflujo, y úlceras duodenales.','Cápsulas','Gastrointestinales',3,NULL,'portadas/9ea2f73d-8d9f-4aba-acb5-dec07dc71af9_Omeprazol.jpg',7),(6,'Salbutamol','Broncodilatador. Se usa para el tratamiento del asma y otras enfermedades respiratorias obstructivas.','Aerosol','Respiratorios',4.25,NULL,'portadas/330380e4-37e9-4643-bb71-b4e8b54b642d_Salbutamol.png',6),(7,'Metformina','Antidiabético oral, utilizado para controlar los niveles de glucosa en sangre en pacientes con diabetes tipo 2.','Tabletas','Endocrinos',2.99,NULL,'portadas/b46ba78e-fa72-41e6-82be-02ca502441d0_Metformina.png',10),(8,'Aspirina','Usado para el tratamiento de dolores leves a moderados, fiebre y para la prevención de enfermedades cardiovasculares.','Tabletas','Analgésico, antiinflamatorio y antipirético.',2,NULL,'portadas/8c50dee9-4712-49e6-b425-a8a18471a6c1_Aspirina.jpg',30),(9,'Ciprofloxacino','Antibiótico de la clase fluoro quinolonas, usado en infecciones del tracto urinario, respiratorio, entre otras.','Tabletas','Antibióticos',6.4,NULL,'portadas/5a95bd94-e03e-48bc-954a-b20dcc10500b_CIPROFLOXACINA.jpg',21),(10,'Ketoconazol','Antifúngico, utilizado en infecciones cutáneas y en el tratamiento de la dermatitis seborreica.','Crema de uso tópico','Dermatológicos',5.5,NULL,'portadas/dbfa325d-34d5-40b1-bfdc-155185a1a830_Ketoconazol.jpg',18),(11,'Vitamina C','Suplemento vitamínico utilizado para prevenir o tratar deficiencias de vitamina C, como el escorbuto.','Tabletas','Suplementos',2.5,NULL,'portadas/d67d2b5f-860b-4ca0-a12a-224b15603822_vit c.png',33),(12,'Hierro','Suplemento utilizado para prevenir y tratar la anemia ferropénica.','Tabletas','Suplementos',3.2,NULL,'portadas/cdcaba3b-87b2-4e98-a48c-4307872db00f_Hierro.jpg',19),(13,'Clorfenamina','Antihistamínico utilizado en el tratamiento de alergias, rinitis y urticaria.','Tabletas','Antialérgicos',2.6,NULL,'portadas/04fb4207-5bc2-4334-9306-e262c0eadba3_Clorfenamina.jpg',22),(14,'Ranitidina','Antiácido, utilizado para el tratamiento de úlceras gástricas, reflujo y gastritis.','Tabletas','Gastrointestinales',3.9,NULL,'portadas/d5bfec74-86b3-461c-8977-dd0438a2edea_Ranitidina.jpg',37),(15,'Insulina','Hormona utilizada en el tratamiento de la diabetes tipo 1 y tipo 2.','Solución Inyectable','Endocrinos',20.99,NULL,'portadas/c595f2a1-4a43-4d94-888a-7028e351e65c_Insulina.jpg',24),(16,'Enalapril','Antihipertensivo utilizado en el tratamiento de la hipertensión arterial y la insuficiencia cardíaca.','Tabletas','Cardiovasculares',5.5,NULL,'portadas/5bc933eb-cefa-4737-8569-ebe94c3f3f30_Enalapril.jpg',21),(17,'Atorvastatina','Reductor de colesterol, utilizado para tratar dislipidemias y prevenir enfermedades cardiovasculares.','Tabletas','Cardiovasculares',9,NULL,'portadas/fcca3f56-0cf3-4df9-95e3-520f7739dc34_Atorvastatina..jpeg',31),(18,'Dexametasona','Corticoide utilizado en el tratamiento de inflamación y enfermedades autoinmunes.','Solución Inyectable','Antiinflamatorios',6.3,NULL,'portadas/9e0595bc-f8a8-4bdf-9d0a-19e9520e33d8_Dexametasona.png',15),(19,'Azitromicina','Antibiótico utilizado en infecciones bacterianas del tracto respiratorio, piel y otras.','Cápsulas','Antibióticos',6.9,NULL,'portadas/dd704527-3a21-4820-bd82-33e27a601dc1_Azitromicina.png',18),(20,'Lidocaína','Anestésico local utilizado en procedimientos quirúrgicos y odontológicos.','Gel','Anestésicos',4,NULL,'portadas/af1b56ff-a151-45b9-856b-ad860b41445e_Lidocaína.png',11),(22,'Fluoxetina','Inhibidor selectivo de la recaptación de serotonina (ISRS), utilizado principalmente en el tratamiento de la depresión mayor, trastornos de ansiedad, trastorno obsesivo-compulsivo (TOC), bulimia nerviosa y trastornos premenstruales.','Capsulas','Antidepresivos',8,NULL,'portadas/8f11dd0e-6948-421a-8c35-2131e0fc8e26_FLUOXETINA 20 MG X 100 TAB.png',22),(23,'Penicilina Benzatina','Antibiótico bactericida de amplio espectro correspondiente a la familia de los antibióticos betalactámicos, que actúan inhibiendo la formación de la pared celular de las bacterias.','Suspensión Inyectable','Antibiotico',7.5,NULL,'portadas/f9983b2b-d933-4ee6-913d-037b8226147d_penincilina.png',10);
/*!40000 ALTER TABLE `producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proveedor`
--

DROP TABLE IF EXISTS `proveedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proveedor` (
  `ID_Proveedor` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(255) DEFAULT NULL,
  `dirección` varchar(255) DEFAULT NULL,
  `teléfono` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `ruc` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID_Proveedor`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proveedor`
--

LOCK TABLES `proveedor` WRITE;
/*!40000 ALTER TABLE `proveedor` DISABLE KEYS */;
INSERT INTO `proveedor` VALUES (1,'FarmaPlus','Av. Industria 101','900111222','contacto@farmaplus.com','20123456789'),(2,'Laboratorios Medic','Jr. Producción 202','900222333','ventas@medic.com','20234567890'),(3,'BioPharma','Av. Salud 303','900333444','info@biopharma.com','20345678901'),(4,'Salud Integral','Urb. Proveedores 404','900444555','admin@saludint.com','20456789012'),(5,'NutriMed','Mz G Lt 5','900555666','nutrimed@email.com','20567890123'),(6,'GenéticaLab','Av. Ciencia 606','900666777','genetica@lab.com','20678901234'),(7,'PharmaDepot','Av. Mayoristas 707','900777888','depot@pharma.com','20789012345'),(8,'Insumos Perú','Jr. Comercial 808','900888999','contacto@insumos.pe','20890123456'),(9,'MedicControl','Mz C Lt 1','900999000','info@mediccontrol.com','20901234567'),(10,'QuimLab','Av. Química 909','901000111','ventas@quimlab.com','21012345678'),(11,'FarmaAndes','Calle Sierra 111','901111222','contacto@farmaandes.com','21123456789'),(12,'SaludYa','Pasaje Esperanza 222','901222333','admin@saludya.com','21234567890'),(13,'NaturaMed','Calle Verde 333','901333444','ventas@naturamed.com','21345678901'),(14,'BioControl','Av. Bio 444','901444555','contacto@biocontrol.com','21456789012'),(15,'PharmaLima','Jr. Medicinal 555','901555666','ventas@pharmalima.com','21567890123'),(16,'LabQ','Av. Ensayos 666','901666777','admin@labq.com','21678901234'),(17,'Clininsumos','Av. Clínica 777','901777888','info@clininsumos.com','21789012345'),(18,'VitalExpress','Calle Urgencias 888','901888999','contacto@vitalexpress.com','21890123456'),(19,'Salud Total','Pasaje Vital 999','901999000','ventas@saludtotal.com','21901234567'),(20,'FarmaGlobal','Av. Global 000','902000111','info@farmaglobal.com','22012345678'),(22,'COOPSI','Av Infinito y mas alla','99999999','coopsi@mail.com','172665464001');
/*!40000 ALTER TABLE `proveedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ventas`
--

DROP TABLE IF EXISTS `ventas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ventas` (
  `ID_Venta` int NOT NULL AUTO_INCREMENT,
  `ID_Cliente` int DEFAULT NULL,
  `fecha_venta` datetime(6) DEFAULT NULL,
  `forma_pago` varchar(255) DEFAULT NULL,
  `total_venta` varchar(255) DEFAULT NULL,
  `ID_Factura_Venta` int DEFAULT NULL,
  PRIMARY KEY (`ID_Venta`),
  KEY `fk_ventas_cliente` (`ID_Cliente`),
  KEY `fk_ventas_factura` (`ID_Factura_Venta`),
  CONSTRAINT `fk_ventas_cliente` FOREIGN KEY (`ID_Cliente`) REFERENCES `cliente` (`ID_Cliente`),
  CONSTRAINT `fk_ventas_factura` FOREIGN KEY (`ID_Factura_Venta`) REFERENCES `factura_venta` (`ID_Factura_Venta`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ventas`
--

LOCK TABLES `ventas` WRITE;
/*!40000 ALTER TABLE `ventas` DISABLE KEYS */;
INSERT INTO `ventas` VALUES (1,19,'2025-03-01 00:00:00.000000','Yape','61.67',1),(2,4,'2024-07-10 00:00:00.000000','Transferencia','268.61',2),(3,15,'2025-04-27 00:00:00.000000','Plin','397.49',3),(4,3,'2024-11-16 00:00:00.000000','Plin','388.56',4),(5,7,'2024-08-01 00:00:00.000000','Yape','91.61',5),(6,16,'2024-09-17 00:00:00.000000','Plin','270.16',6),(7,13,'2025-05-24 00:00:00.000000','Tarjeta','178.59',7),(8,15,'2025-05-04 00:00:00.000000','Transferencia','271.09',8),(9,17,'2025-01-01 00:00:00.000000','Plin','328.84',9),(10,10,'2024-09-20 00:00:00.000000','Plin','115.75',10),(11,2,'2024-11-24 00:00:00.000000','Plin','115.08',11),(12,4,'2024-12-08 00:00:00.000000','Transferencia','329.47',12),(13,2,'2025-02-05 00:00:00.000000','Tarjeta','183.25',13),(14,5,'2025-06-03 00:00:00.000000','Efectivo','135.22',14),(15,13,'2024-06-08 00:00:00.000000','Transferencia','70.53',15),(16,19,'2025-02-21 00:00:00.000000','Yape','21.98',16),(17,7,'2025-03-02 00:00:00.000000','Plin','392.55',17),(18,14,'2024-10-29 00:00:00.000000','Plin','64.07',18),(19,17,'2025-02-03 00:00:00.000000','Efectivo','56.94',19),(20,4,'2024-10-17 00:00:00.000000','Tarjeta','414.17',20);
/*!40000 ALTER TABLE `ventas` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-08 19:02:25
