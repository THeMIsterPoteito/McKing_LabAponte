-- MySQL dump 10.13  Distrib 8.4.13, for Win64 (x86_64)
--
-- Host: localhost    Database: 5to_McKingYa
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
-- Table structure for table `cadena`
--

DROP TABLE IF EXISTS `cadena`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cadena` (
  `idCadena` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) NOT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`idCadena`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cadena`
--

LOCK TABLES `cadena` WRITE;
/*!40000 ALTER TABLE `cadena` DISABLE KEYS */;
INSERT INTO `cadena` VALUES (1,'McKingYa',1),(2,'BurgerSur',1);
/*!40000 ALTER TABLE `cadena` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cadenaproducto`
--

DROP TABLE IF EXISTS `cadenaproducto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cadenaproducto` (
  `idCadenaProducto` int NOT NULL AUTO_INCREMENT,
  `idCadena` int NOT NULL,
  `idProducto` int NOT NULL,
  `idCategoria` int NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `urlImagen` varchar(255) DEFAULT NULL,
  `disponible` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`idCadenaProducto`),
  UNIQUE KEY `idCadena` (`idCadena`,`idProducto`),
  UNIQUE KEY `idCadenaProducto` (`idCadenaProducto`,`idCadena`),
  KEY `idProducto` (`idProducto`),
  KEY `idCategoria` (`idCategoria`,`idCadena`),
  CONSTRAINT `cadenaproducto_ibfk_1` FOREIGN KEY (`idCadena`) REFERENCES `cadena` (`idCadena`),
  CONSTRAINT `cadenaproducto_ibfk_2` FOREIGN KEY (`idProducto`) REFERENCES `producto` (`idProducto`),
  CONSTRAINT `cadenaproducto_ibfk_3` FOREIGN KEY (`idCategoria`, `idCadena`) REFERENCES `categoria` (`idCategoria`, `idCadena`),
  CONSTRAINT `cadenaproducto_chk_1` CHECK ((`precio` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cadenaproducto`
--

LOCK TABLES `cadenaproducto` WRITE;
/*!40000 ALTER TABLE `cadenaproducto` DISABLE KEYS */;
INSERT INTO `cadenaproducto` VALUES (1,1,1,1,2400.00,'https://example.com/img/clasica.jpg',1),(2,1,2,1,1100.00,'https://example.com/img/papas.jpg',1),(3,1,3,2,900.00,'https://example.com/img/limonada.jpg',1),(4,1,4,3,3200.00,'https://example.com/img/combo-clasico.jpg',1),(5,1,5,1,2900.00,'https://example.com/img/doble-bacon.jpg',0),(6,2,1,4,2500.00,'https://example.com/img/bs-clasica.jpg',1),(7,2,2,4,1200.00,'https://example.com/img/bs-papas.jpg',1),(8,2,6,5,1000.00,'https://example.com/img/bs-cola.jpg',1),(9,2,7,6,3800.00,'https://example.com/img/bs-combo-bacon.jpg',1);
/*!40000 ALTER TABLE `cadenaproducto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria`
--

DROP TABLE IF EXISTS `categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria` (
  `idCategoria` int NOT NULL AUTO_INCREMENT,
  `idCadena` int NOT NULL,
  `nombre` varchar(45) NOT NULL,
  `activa` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`idCategoria`),
  UNIQUE KEY `idCadena` (`idCadena`,`nombre`),
  UNIQUE KEY `idCategoria` (`idCategoria`,`idCadena`),
  CONSTRAINT `categoria_ibfk_1` FOREIGN KEY (`idCadena`) REFERENCES `cadena` (`idCadena`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria`
--

LOCK TABLES `categoria` WRITE;
/*!40000 ALTER TABLE `categoria` DISABLE KEYS */;
INSERT INTO `categoria` VALUES (1,1,'Hamburguesas',1),(2,1,'Bebidas',1),(3,1,'Combos',1),(4,2,'Hamburguesas',1),(5,2,'Bebidas',1),(6,2,'Combos',1);
/*!40000 ALTER TABLE `categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `idCliente` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) NOT NULL,
  `apellido` varchar(45) NOT NULL,
  `email` varchar(100) NOT NULL,
  PRIMARY KEY (`idCliente`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES (1,'Thiago','Aponte','thiago.aponte@ejemplo.com'),(2,'Franco','Restelli','franco.restelli@ejemplo.com');
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `combocomponente`
--

DROP TABLE IF EXISTS `combocomponente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `combocomponente` (
  `idCombo` int NOT NULL,
  `idComponente` int NOT NULL,
  `idCadena` int NOT NULL,
  `cantidad` int NOT NULL,
  PRIMARY KEY (`idCombo`,`idComponente`),
  KEY `idCombo` (`idCombo`,`idCadena`),
  KEY `idComponente` (`idComponente`,`idCadena`),
  CONSTRAINT `combocomponente_ibfk_1` FOREIGN KEY (`idCombo`, `idCadena`) REFERENCES `cadenaproducto` (`idCadenaProducto`, `idCadena`) ON DELETE CASCADE,
  CONSTRAINT `combocomponente_ibfk_2` FOREIGN KEY (`idComponente`, `idCadena`) REFERENCES `cadenaproducto` (`idCadenaProducto`, `idCadena`),
  CONSTRAINT `combocomponente_chk_1` CHECK ((`cantidad` > 0)),
  CONSTRAINT `combocomponente_chk_2` CHECK ((`idCombo` <> `idComponente`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `combocomponente`
--

LOCK TABLES `combocomponente` WRITE;
/*!40000 ALTER TABLE `combocomponente` DISABLE KEYS */;
INSERT INTO `combocomponente` VALUES (4,1,1,1),(4,2,1,1),(4,3,1,1),(9,6,2,1),(9,7,2,1),(9,8,2,1);
/*!40000 ALTER TABLE `combocomponente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido`
--

DROP TABLE IF EXISTS `pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido` (
  `idPedido` int NOT NULL AUTO_INCREMENT,
  `idCliente` int NOT NULL,
  `idCadena` int NOT NULL,
  `fecha` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `estado` varchar(20) NOT NULL DEFAULT 'CONFIRMADO',
  `total` decimal(10,2) NOT NULL,
  PRIMARY KEY (`idPedido`),
  UNIQUE KEY `idPedido` (`idPedido`,`idCadena`),
  KEY `idCliente` (`idCliente`),
  KEY `idCadena` (`idCadena`),
  CONSTRAINT `pedido_ibfk_1` FOREIGN KEY (`idCliente`) REFERENCES `cliente` (`idCliente`),
  CONSTRAINT `pedido_ibfk_2` FOREIGN KEY (`idCadena`) REFERENCES `cadena` (`idCadena`),
  CONSTRAINT `pedido_chk_1` CHECK ((`total` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido`
--

LOCK TABLES `pedido` WRITE;
/*!40000 ALTER TABLE `pedido` DISABLE KEYS */;
INSERT INTO `pedido` VALUES (1,1,1,'2026-12-10 13:15:00','CONFIRMADO',7300.00),(2,2,2,'2026-12-11 20:40:00','CONFIRMADO',4800.00);
/*!40000 ALTER TABLE `pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedidolinea`
--

DROP TABLE IF EXISTS `pedidolinea`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedidolinea` (
  `idLinea` int NOT NULL AUTO_INCREMENT,
  `idPedido` int NOT NULL,
  `idCadena` int NOT NULL,
  `idCadenaProducto` int NOT NULL,
  `nombreItem` varchar(100) NOT NULL,
  `cantidad` int NOT NULL,
  `precioUnitario` decimal(10,2) NOT NULL,
  PRIMARY KEY (`idLinea`),
  UNIQUE KEY `idPedido` (`idPedido`,`idCadenaProducto`),
  KEY `idPedido_2` (`idPedido`),
  KEY `idCadenaProducto` (`idCadenaProducto`),
  KEY `idPedido_3` (`idPedido`,`idCadena`),
  KEY `idCadenaProducto_2` (`idCadenaProducto`,`idCadena`),
  CONSTRAINT `pedidolinea_ibfk_1` FOREIGN KEY (`idPedido`, `idCadena`) REFERENCES `pedido` (`idPedido`, `idCadena`),
  CONSTRAINT `pedidolinea_ibfk_2` FOREIGN KEY (`idCadenaProducto`, `idCadena`) REFERENCES `cadenaproducto` (`idCadenaProducto`, `idCadena`),
  CONSTRAINT `pedidolinea_chk_1` CHECK ((`cantidad` > 0)),
  CONSTRAINT `pedidolinea_chk_2` CHECK ((`precioUnitario` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedidolinea`
--

LOCK TABLES `pedidolinea` WRITE;
/*!40000 ALTER TABLE `pedidolinea` DISABLE KEYS */;
INSERT INTO `pedidolinea` VALUES (1,1,1,4,'Combo Clasico',2,3200.00),(2,1,1,3,'Limonada',1,900.00),(3,2,2,9,'Combo Bacon',1,3800.00),(4,2,2,8,'Gaseosa Cola',1,1000.00);
/*!40000 ALTER TABLE `pedidolinea` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto`
--

DROP TABLE IF EXISTS `producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto` (
  `idProducto` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `tipo` enum('PRODUCTO','COMBO') NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`idProducto`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto`
--

LOCK TABLES `producto` WRITE;
/*!40000 ALTER TABLE `producto` DISABLE KEYS */;
INSERT INTO `producto` VALUES (1,'Hamburguesa Clasica','PRODUCTO','Pan, medallon de carne, queso, lechuga y tomate'),(2,'Papas Fritas Medianas','PRODUCTO','Porcion clasica de papas fritas'),(3,'Limonada','PRODUCTO','Limonada fresca de 500 ml'),(4,'Combo Clasico','COMBO','Hamburguesa Clasica + Papas Fritas Medianas + Limonada'),(5,'Doble Bacon','PRODUCTO','Doble carne, cheddar y panceta ahumada'),(6,'Gaseosa Cola','PRODUCTO','Gaseosa en lata de 354 ml'),(7,'Combo Bacon','COMBO','Doble Bacon + Papas Fritas Medianas + Gaseosa Cola');
/*!40000 ALTER TABLE `producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database '5to_McKingYa'
--
/*!50003 DROP PROCEDURE IF EXISTS `adminConsultarCatalogo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `adminConsultarCatalogo`(
    unidCadena INT
)
BEGIN
    SELECT cat.idCategoria, cat.nombre, cat.activa
    FROM Categoria cat
    WHERE cat.idCadena = unidCadena
    ORDER BY cat.nombre;

    SELECT cp.idCadenaProducto,
           cp.idProducto,
           cp.idCategoria,
           pr.nombre,
           pr.tipo,
           pr.descripcion,
           cp.precio,
           cp.urlImagen,
           cp.disponible
    FROM CadenaProducto cp
    JOIN Producto pr ON pr.idProducto = cp.idProducto
    WHERE cp.idCadena = unidCadena
    ORDER BY pr.nombre;

    SELECT cc.idCombo,
           cc.idComponente,
           cc.cantidad,
           pr.nombre AS componente
    FROM ComboComponente cc
    JOIN CadenaProducto cp ON cp.idCadenaProducto = cc.idComponente
    JOIN Producto pr ON pr.idProducto = cp.idProducto
    WHERE cc.idCadena = unidCadena
    ORDER BY cc.idCombo, cc.idComponente;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `adminListarCadenas` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `adminListarCadenas`()
BEGIN
    SELECT idCadena, nombre, activo
    FROM Cadena
    ORDER BY nombre;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `agregarComponenteCombo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `agregarComponenteCombo`(
    unidCombo INT,
    unidComponente INT,
    unidCadena INT,
    uncantidad INT
)
BEGIN
    DECLARE vTipoCombo VARCHAR(20);
    DECLARE vTipoComponente VARCHAR(20);

    SELECT pr.tipo
    INTO vTipoCombo
    FROM CadenaProducto cp
    JOIN Producto pr ON pr.idProducto = cp.idProducto
    WHERE cp.idCadenaProducto = unidCombo
      AND cp.idCadena = unidCadena;

    SELECT pr.tipo
    INTO vTipoComponente
    FROM CadenaProducto cp
    JOIN Producto pr ON pr.idProducto = cp.idProducto
    WHERE cp.idCadenaProducto = unidComponente
      AND cp.idCadena = unidCadena;

    IF vTipoCombo IS NULL OR vTipoCombo <> 'COMBO' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El item principal del combo no es un COMBO de la cadena indicada.';
    END IF;

    IF vTipoComponente IS NULL OR vTipoComponente <> 'PRODUCTO' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El componente del combo debe ser un PRODUCTO de la misma cadena.';
    END IF;

    INSERT INTO ComboComponente (idCombo, idComponente, idCadena, cantidad)
    VALUES (unidCombo, unidComponente, unidCadena, uncantidad);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `agregarLineaPedido` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `agregarLineaPedido`(
    unidPedido INT,
    unidCadena INT,
    unidCadenaProducto INT,
    unnombreItem VARCHAR(100),
    uncantidad INT,
    unprecioUnitario DECIMAL(10,2)
)
BEGIN
    INSERT INTO PedidoLinea (idPedido, idCadena, idCadenaProducto, nombreItem, cantidad, precioUnitario)
    VALUES (unidPedido, unidCadena, unidCadenaProducto, unnombreItem, uncantidad, unprecioUnitario);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `asignarProductoCadena` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `asignarProductoCadena`(
    unidCadena INT,
    unidProducto INT,
    unidCategoria INT,
    unprecio DECIMAL(10,2),
    unurlImagen VARCHAR(255),
    undisponible BOOLEAN
)
BEGIN
    INSERT INTO CadenaProducto (idCadena, idProducto, idCategoria, precio, urlImagen, disponible)
    VALUES (unidCadena, unidProducto, unidCategoria, unprecio, unurlImagen, undisponible);

    SELECT LAST_INSERT_ID() AS idCadenaProducto;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `consultarDetallePedido` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `consultarDetallePedido`(
    unidPedido INT
)
BEGIN
    SELECT pe.idPedido,
           pe.idCliente,
           pe.idCadena,
           cad.nombre AS cadena,
           pe.fecha,
           pe.estado,
           pe.total
    FROM Pedido pe
    JOIN Cadena cad ON cad.idCadena = pe.idCadena
    WHERE pe.idPedido = unidPedido;

    SELECT pl.idLinea,
           pl.idCadenaProducto,
           pl.nombreItem,
           pl.cantidad,
           pl.precioUnitario,
           pl.cantidad * pl.precioUnitario AS importe
    FROM PedidoLinea pl
    WHERE pl.idPedido = unidPedido
    ORDER BY pl.idLinea;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `consultarMenu` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `consultarMenu`(
    unidCadena INT,
    unbusqueda VARCHAR(100),
    unidCategoria INT
)
BEGIN
    SELECT cp.idCadenaProducto,
           pr.idProducto,
           pr.nombre,
           pr.tipo,
           pr.descripcion,
           cp.precio,
           cp.urlImagen,
           cp.disponible,
           cat.idCategoria,
           cat.nombre AS categoria
    FROM CadenaProducto cp
    JOIN Producto pr ON pr.idProducto = cp.idProducto
    JOIN Categoria cat ON cat.idCategoria = cp.idCategoria
    WHERE cp.idCadena = unidCadena
      AND cp.disponible = TRUE
      AND cat.activa = TRUE
      AND (unidCategoria IS NULL OR cat.idCategoria = unidCategoria)
      AND (unbusqueda IS NULL OR unbusqueda = '' OR pr.nombre LIKE CONCAT('%', unbusqueda, '%'))
    ORDER BY cat.nombre, pr.nombre;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `consultarVigenciaItems` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `consultarVigenciaItems`(
    unidCadena INT
)
BEGIN
    SELECT cp.idCadenaProducto,
           cp.idCadena,
           pr.nombre,
           pr.tipo,
           cp.precio,
           cp.disponible,
           cat.activa AS categoriaActiva
    FROM CadenaProducto cp
    JOIN Producto pr ON pr.idProducto = cp.idProducto
    JOIN Categoria cat ON cat.idCategoria = cp.idCategoria
    WHERE cp.idCadena = unidCadena;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `crearCadena` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `crearCadena`(
    unnombre VARCHAR(45)
)
BEGIN
	IF unnombre IS NULL OR TRIM(unnombre) = '' THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'El nombre de la cadena no puede estar vacio.';
	END IF;
		INSERT INTO Cadena (nombre, activo)
		VALUES (unnombre, TRUE);

		SELECT LAST_INSERT_ID() AS idCadena;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `crearCategoria` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `crearCategoria`(
    unidCadena INT,
    unnombre VARCHAR(45)
)
BEGIN
	IF unnombre IS NULL OR TRIM(unnombre) = '' THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'El nombre de la categoria no puede estar vacio.';
	END IF;
		INSERT INTO Categoria (idCadena, nombre, activa)
		VALUES (unidCadena, unnombre, TRUE);

		SELECT LAST_INSERT_ID() AS idCategoria;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `crearPedido` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `crearPedido`(
    unidCliente INT,
    unidCadena INT,
    untotal DECIMAL(10,2)
)
BEGIN
    INSERT INTO Pedido (idCliente, idCadena, fecha, estado, total)
    VALUES (unidCliente, unidCadena, CURRENT_TIMESTAMP, 'CONFIRMADO', untotal);

    SELECT LAST_INSERT_ID() AS idPedido;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `crearProducto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `crearProducto`(
    unnombre VARCHAR(100),
    untipo ENUM('PRODUCTO', 'COMBO'),
    unadescripcion VARCHAR(255)
)
BEGIN
	IF unnombre IS NULL OR TRIM(unnombre) = '' THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'El nombre del producto no puede estar vacio.';
    END IF;
    
		INSERT INTO Producto (nombre, tipo, descripcion)
		VALUES (unnombre, untipo, unadescripcion);

		SELECT LAST_INSERT_ID() AS idProducto;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `editarCadena` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `editarCadena`(
    unidCadena INT,
    unnombre VARCHAR(45),
    unactivo BOOLEAN
)
BEGIN
	IF unnombre IS NULL OR TRIM(unnombre) = '' THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El nombre de la cadena no puede estar vacio.';
	END IF;
		UPDATE Cadena
		SET nombre = unnombre,
			activo = unactivo
		WHERE idCadena = unidCadena;

		SELECT ROW_COUNT() AS afectadas;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `editarCadenaProducto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `editarCadenaProducto`(
    unidCadenaProducto INT,
    unidCategoria INT,
    unprecio DECIMAL(10,2),
    unurlImagen VARCHAR(255),
    undisponible BOOLEAN
)
BEGIN
    UPDATE CadenaProducto
    SET idCategoria = unidCategoria,
        precio = unprecio,
        urlImagen = unurlImagen,
        disponible = undisponible
    WHERE idCadenaProducto = unidCadenaProducto;

    SELECT ROW_COUNT() AS afectadas;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `editarCategoria` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `editarCategoria`(
    unidCategoria INT,
    unnombre VARCHAR(45),
    unactiva BOOLEAN
)
BEGIN
	IF unnombre IS NULL OR TRIM(unnombre) = '' THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'El nombre de la categoria no puede estar vacio.';
    END IF;
		UPDATE Categoria
		SET nombre = unnombre,
			activa = unactiva
		WHERE idCategoria = unidCategoria;

		SELECT ROW_COUNT() AS afectadas;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `editarProducto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `editarProducto`(
    unidProducto INT,
    unnombre VARCHAR(100),
    unadescripcion VARCHAR(255)
)
BEGIN
    IF unnombre IS NULL OR TRIM(unnombre) = '' THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'El nombre del producto no puede estar vacio.';
    END IF;
		UPDATE Producto
		SET nombre = unnombre,
			descripcion = unadescripcion
		WHERE idProducto = unidProducto;

		SELECT ROW_COUNT() AS afectadas;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `eliminarComponentesCombo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `eliminarComponentesCombo`(
    unidCombo INT,
    unidCadena INT
)
BEGIN
    DELETE FROM ComboComponente
    WHERE idCombo = unidCombo
      AND idCadena = unidCadena;

    SELECT ROW_COUNT() AS afectadas;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `listarCadenas` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `listarCadenas`()
BEGIN
    SELECT idCadena, nombre, activo
    FROM Cadena
    WHERE activo = TRUE
    ORDER BY nombre;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `listarPedidosCliente` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `listarPedidosCliente`(
    unidCliente INT
)
BEGIN
    SELECT pe.idPedido,
           pe.idCadena,
           cad.nombre AS cadena,
           pe.fecha,
           pe.estado,
           pe.total
    FROM Pedido pe
    JOIN Cadena cad ON cad.idCadena = pe.idCadena
    WHERE pe.idCliente = unidCliente
    ORDER BY pe.fecha DESC, pe.idPedido DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `obtenerCadenaPorId` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `obtenerCadenaPorId`(
    unidCadena INT
)
BEGIN
    SELECT idCadena, nombre, activo
    FROM Cadena
    WHERE idCadena = unidCadena;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `obtenerCadenaProductoPorId` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `obtenerCadenaProductoPorId`(
    unidCadenaProducto INT
)
BEGIN
    SELECT cp.idCadenaProducto,
           cp.idCadena,
           cp.idProducto,
           cp.idCategoria,
           pr.nombre,
           pr.tipo,
           pr.descripcion,
           cp.precio,
           cp.urlImagen,
           cp.disponible,
           cat.activa AS categoriaActiva
    FROM CadenaProducto cp
    JOIN Producto pr ON pr.idProducto = cp.idProducto
    JOIN Categoria cat ON cat.idCategoria = cp.idCategoria
    WHERE cp.idCadenaProducto = unidCadenaProducto;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `obtenerCategoriaPorId` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `obtenerCategoriaPorId`(
    unidCategoria INT
)
BEGIN
    SELECT idCategoria, idCadena, nombre, activa
    FROM Categoria
    WHERE idCategoria = unidCategoria;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `obtenerClientePorId` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `obtenerClientePorId`(
    unidCliente INT
)
BEGIN
    SELECT idCliente, nombre, apellido, email
    FROM Cliente
    WHERE idCliente = unidCliente;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-15 18:06:18
