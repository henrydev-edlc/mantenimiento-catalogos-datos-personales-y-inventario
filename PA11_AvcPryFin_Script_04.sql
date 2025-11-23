--
-- Generated from mysql2pgsql.perl
-- http://gborg.postgresql.org/project/mysql2psql/
-- (c) 2001 - 2007 Jose M. Duarte, Joseph Speigle
--

-- warnings are printed for drop tables if they do not exist
-- please see http://archives.postgresql.org/pgsql-novice/2004-10/msg00158.php

-- ##############################################################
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
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
--
-- Host: localhost    Database: comprasventasbsdt
-- ------------------------------------------------------
-- Server version	8.0.36


--
-- Table structure for table caficion
--

CREATE TABLE  "caficion" (
   "cvaficion" serial8 ,
   "dsaficion"   varchar(25) NOT NULL, 
   primary key ("cvaficion")
)   ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE caficion DISABLE KEYS */;

--
-- Dumping data for table caficion
--
INSERT INTO "caficion" VALUES 
(1, E'MUSICA'),
(2, E'PESCA'),
(3, E'BAILE'),
(4, E'FOTOGRAFIA'),
(5, E'CINE'),
(6, E'TEATRO'),
(7, E'MOD. DE PLASTICO'),
(8, E'LECTURA'),
(9, E'PINTURA'),
(10, E'NATACION');
/*!40000 ALTER TABLE caficion ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table capellido
--

CREATE TABLE  "capellido" (
   "cvapellido" serial8 ,
   "dsapellido"   varchar(25) NOT NULL, 
   primary key ("cvapellido")
)   ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE capellido DISABLE KEYS */;

--
-- Dumping data for table capellido
--

INSERT INTO "capellido" VALUES 
(1, E'ROSADO'),
(2, E'RUEDAS'),
(3, E'RODAS'),
(4, E'MANCHADO'),
(5, E'CALLES'),
(6, E'MORENO'),
(7, E'ORTIZ'),
(8, E'MENCHACA'),
(9, E'MORENO'),
(10, E'URIAS'),
(11, E'ANTONIO'),
(12, E'ZANTON'),
(13, E'ZUNUN'),
(14, E'MERCED'),
(15, E'JARIAS'),
(16, E'CAMPOS'),
(17, E'POLICARPO'),
(18, E'MOON'),
(19, E'NARVAEZ'),
(20, E'HERIBERTO'),
(21, E'HOLANDA'),
(22, E'HIDALGO'),
(23, E'CLEMENTE'),
(24, E'VIENTOS'),
(25, E'MADALENO'),
(26, E'DOLORES'),
(27, E'TOVAR'),
(28, E'TAVARES'),
(29, E'BENITEZ'),
(30, E'TURRUBIATES'),
(31, E'BRIONES'),
(32, E'BAUTISTA'),
(33, E'ZENA'),
(34, E'ZINTALAN'),
(35, E'BENITO'),
(36, E'ZETA'),
(37, E'CRUZ'),
(38, E'MOONTES'),
(39, E'LUNA'),
(40, E'HIEDRA'),
(41, E'LEON'),
(42, E'TREJO'),
(43, E'TARAVILLA'),
(44, E'TOBILLA'),
(45, E'TRUJILLO'),
(46, E'PIMENTEL'),
(47, E'BARRAZA'),
(48, E'MARIN');
/*!40000 ALTER TABLE capellido ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table ccalle
--

CREATE TABLE  "ccalle" (
   "cvcalle" serial8 ,
   "dscalle"   varchar(25) NOT NULL, 
   primary key ("cvcalle")
)   ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE ccalle DISABLE KEYS */;

--
-- Dumping data for table ccalle
--
INSERT INTO "ccalle" VALUES 
(1, E'GARDENIA'),
(2, E'AZUCENA'),
(3, E'ARBOLEDAS'),
(4, E'BUGANBILIA'),
(5, E'TIZIMIN'),
(6, E'2A AVE. PTE. NTE'),
(7, E'3A AVE. PTE. NTE'),
(8, E'4A AVE. PTE. NTE'),
(9, E'2A AVE. PTE. SUR'),
(10, E'3A AVE. PTE. SUR'),
(11, E'3A. CALLE SUR OTE.'),
(12, E'2A. CALLE SUR OTE.'),
(13, E'4A AVE. PTE. SUR'),
(14, E'5A AVE. PTE. SUR');
/*!40000 ALTER TABLE ccalle ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table ccapacidad
--

CREATE TABLE  "ccapacidad" (
   "cvcapacidad" serial8 ,
   "dscapacidad"   varchar(25) NOT NULL, 
   primary key ("cvcapacidad")
)   ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE ccapacidad DISABLE KEYS */;

--
-- Dumping data for table ccapacidad
--

INSERT INTO "ccapacidad" VALUES 
(1, E'KB'),
(2, E'MB'),
(3, E'GB'),
(4, E'TB'),
(5, E'CIENTO'),
(6, E'DOCENA'),
(7, E'DECENA'),
(8, E'100 MTS'),
(9, E'50 MTS'),
(10, E'UNIDAD'),
(11, E'METRO'),
(12, E'KILO'),
(13, E'GRAMOS');
/*!40000 ALTER TABLE ccapacidad ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table cciudad
--

CREATE TABLE  "cciudad" (
   "cvciudad" serial8 ,
   "dsciudad"   varchar(25) NOT NULL, 
   primary key ("cvciudad")
)   ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE cciudad DISABLE KEYS */;

--
-- Dumping data for table cciudad
--

INSERT INTO "cciudad" VALUES (1,E'CHIAPAS'),(2,E'TABASCO'),(3,E'OAXACA'); 
/*!40000 ALTER TABLE cciudad ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table ccolonia
--

CREATE TABLE  "ccolonia" (
   "cvcolonia" serial8 ,
   "dscolonia"   varchar(25) NOT NULL, 
   primary key ("cvcolonia")
)   ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE ccolonia DISABLE KEYS */;

--
-- Dumping data for table ccolonia
--

INSERT INTO "ccolonia" VALUES 
(1, E'ZAPOTAL'),
(2, E'LAS FLORES'),
(3, E'ISLAS'),
(4, E'GRECIA'),
(5, E'CENICERO'),
(6, E'PASTHON'),
(7, E'LOS SABINOS'),
(8, E'CANDELARIA'),
(9, E'LAS LAURELES'),
(10, E'CRUZ GRANDE'),
(11, E'SAN SEBASTIAN'),
(12, E'SAN CARALAMPIO'),
(13, E'BOSQUES'),
(14, E'TINAJAB'),
(15, E'TINAJAS'),
(16, E'LAS CRUCES');
/*!40000 ALTER TABLE ccolonia ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table cdepto
--

CREATE TABLE  "cdepto" (
   "cvdepto" serial8 ,
   "dsdepto"   varchar(25) NOT NULL, 
   primary key ("cvdepto")
)   ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE cdepto DISABLE KEYS */;

--
-- Dumping data for table cdepto
--

INSERT INTO "cdepto" VALUES 
(1, E'PUBLICIDAD'),
(2, E'VENTAS'),
(3, E'COMPRAS'),
(4, E'INVENTARIOS'),
(5, E'BODEGA'),
(6, E'PEDIDOS');
/*!40000 ALTER TABLE cdepto ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table cdeptoproduct
--

CREATE TABLE  "cdeptoproduct" (
   "cvdeptoproduct" serial8 ,
   "dsdeptoproduct"   varchar(25) NOT NULL, 
   primary key ("cvdeptoproduct")
)   ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE cdeptoproduct DISABLE KEYS */;

--
-- Dumping data for table cdeptoproduct
--

INSERT INTO "cdeptoproduct" VALUES (1,E'CONECTORES'),(2,E'CABLEADO'),(3,E'HERRAMIENTAS'),(4,E'HOGAR'); 
/*!40000 ALTER TABLE cdeptoproduct ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table cfrmpago
--

CREATE TABLE  "cfrmpago" (
   "cvfrmpago" serial8 ,
   "dsfrmpago"   varchar(50) NOT NULL, 
   primary key ("cvfrmpago")
)   ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE cfrmpago DISABLE KEYS */;

--
-- Dumping data for table cfrmpago
--

INSERT INTO "cfrmpago" VALUES 
(1, E'EFECTIVO'),
(2, E'TARJETA DE DEBITO'),
(3, E'TARJETA DE CREDITO'),
(4, E'TRANSFERENCIA'),
(5, E'PAYPAL'),
(6, E'CREDITO'),
(7, E'OTRO');
/*!40000 ALTER TABLE cfrmpago ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table cgenero
--

CREATE TABLE  "cgenero" (
   "cvgenero" serial8 ,
   "dsgenero"   varchar(25) NOT NULL, 
   primary key ("cvgenero")
)   ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE cgenero DISABLE KEYS */;

--
-- Dumping data for table cgenero
--

INSERT INTO "cgenero" VALUES (1,E'MUJER'),(2,E'HOMBRE'); 
/*!40000 ALTER TABLE cgenero ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table cmarca
--

CREATE TABLE  "cmarca" (
   "cvmarca" serial8 ,
   "dsmarca"   varchar(25) NOT NULL, 
   primary key ("cvmarca")
)   ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE cmarca DISABLE KEYS */;

--
-- Dumping data for table cmarca
--

INSERT INTO "cmarca" VALUES 
(1, E'STEREN'),
(2, E'ROCKWELL'),
(3, E'KINGSTON'),
(4, E'SANDISK'),
(5, E'DELL'),
(6, E'XENON'),
(7, E'CHI'),
(8, E'3M'),
(9, E'MEDLEY'),
(10, E'XEROX GRAND');
/*!40000 ALTER TABLE cmarca ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table cmunicipio
--

CREATE TABLE  "cmunicipio" (
   "cvmunicipio" serial8 ,
   "dsmunicipio"   varchar(25) NOT NULL, 
   primary key ("cvmunicipio")
)   ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE cmunicipio DISABLE KEYS */;

--
-- Dumping data for table cmunicipio
--

INSERT INTO "cmunicipio" VALUES 
(1, E'LAS MARGARITAS'),
(2, E'LA TRINITARIA'),
(3, E'CENTRO'),
(4, E'MACUSPANA'),
(5, E'PALENQUE'),
(6, E'IXTEPEC'),
(7, E'VILLA LAS ROSAS'),
(8, E'PUJILTIC'),
(9, E'V. CARRANZA'),
(10, E'ZINANCANTAN'),
(11, E'OCOZOCOAUTLA'),
(12, E'BERRIOZABAL'),
(13, E'IXTACOMITAN'),
(14, E'SILTEPEC'),
(15, E'TECPATAN'),
(16, E'TAPACHULA'),
(17, E'TONALA');
/*!40000 ALTER TABLE cmunicipio ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table cnombre
--

CREATE TABLE  "cnombre" (
   "cvnombre" serial8 ,
   "dsnombre"   varchar(25) NOT NULL, 
   primary key ("cvnombre")
)   ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE cnombre DISABLE KEYS */;

--
-- Dumping data for table cnombre
--

INSERT INTO "cnombre" VALUES 
(1, E'JUAN'),
(2, E'ROSALIA'),
(3, E'ROSARIO'),
(4, E'APOLINAR'),
(5, E'GUADALUPE'),
(6, E'DANTE'),
(7, E'GLENDY'),
(8, E'RITA'),
(9, E'VICTOR'),
(10, E'ZENON'),
(11, E'ZACARIAS'),
(12, E'ANTONIO'),
(13, E'GUILLERMO'),
(14, E'CARALAMPIO'),
(15, E'DIOGENES'),
(16, E'POLICARPO'),
(17, E'PANFILO'),
(18, E'HORACIO'),
(19, E'HORTENCIA'),
(20, E'HIPOLITO'),
(21, E'ARTURO'),
(22, E'TEOFILO'),
(23, E'GUMERCINDA'),
(24, E'TIMOTEO'),
(25, E'TEOFILA'),
(26, E'TORCUATA'),
(27, E'TARZICIO'),
(28, E'GENOVEVA');
/*!40000 ALTER TABLE cnombre ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table cperpag
--

CREATE TABLE  "cperpag" (
   "cvperpag" serial8 ,
   "dsperpag"   varchar(25) NOT NULL, 
   primary key ("cvperpag")
)   ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE cperpag DISABLE KEYS */;

--
-- Dumping data for table cperpag
--

INSERT INTO "cperpag" VALUES 
(1, E'1 MES'),
(2, E'2 MESES'),
(3, E'3 MESES'),
(4, E'4 MESES'),
(5, E'6 MESES'),
(6, E'1 ANIO'),
(7, E'QUINCENAL');
/*!40000 ALTER TABLE cperpag ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table cpresentproduct
--

CREATE TABLE  "cpresentproduct" (
   "cvpresentproduct" serial8 ,
   "dspresentproduct"   varchar(25) NOT NULL, 
   primary key ("cvpresentproduct")
)   ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE cpresentproduct DISABLE KEYS */;

--
-- Dumping data for table cpresentproduct
--

INSERT INTO "cpresentproduct" VALUES (1,E'DOCENA'),(2,E'DECENA'),(3,E'PAQUETE'); 
/*!40000 ALTER TABLE cpresentproduct ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table cpuesto
--

CREATE TABLE  "cpuesto" (
   "cvpuesto" serial8 ,
   "dspuesto"   varchar(25) NOT NULL, 
   primary key ("cvpuesto")
)   ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE cpuesto DISABLE KEYS */;

--
-- Dumping data for table cpuesto
--

INSERT INTO "cpuesto" VALUES 
(1, E'MANTENIMIENTO'),
(2, E'INTENDENCIA'),
(3, E'PROGRAMADOR'),
(4, E'GERENTE'),
(5, E'SECRETARIA'),
(6, E'VENTAS'),
(7, E'DISENIO'),
(8, E'PEDIDOS'),
(9, E'HOGAR'),
(10, E'CAJERO'),
(11, E'COBRANZA'),
(12, E'SUPERVISOR DE CAJAS'),
(13, E'GERENTE'),
(14, E'ADMINISTRADOR'),
(15, E'ENCARGADO'),
(16, E'VENDEDOR'),
(17, E'VENDEDORA');
/*!40000 ALTER TABLE cpuesto ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table csize
--

CREATE TABLE  "csize" (
   "cvsize" serial8 ,
   "dssize"   varchar(25) NOT NULL, 
   primary key ("cvsize")
)   ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE csize DISABLE KEYS */;

--
-- Dumping data for table csize
--

INSERT INTO "csize" VALUES (1,E'XCH'),(2,E'CH'),(3,E'M'),(4,E'G'),(5,E'XG'),(6,E'XXG'); 
/*!40000 ALTER TABLE csize ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table cstatus
--

CREATE TABLE  "cstatus" (
   "cvstatus" serial8 ,
   "dsstatus"   varchar(20) NOT NULL, 
   primary key ("cvstatus")
)   ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE cstatus DISABLE KEYS */;

--
-- Dumping data for table cstatus
--

INSERT INTO "cstatus" VALUES (1,E'PAGADO'),(2,E'EN PROCESO'),(3,E'RETRASADO'),(4,E'NO PROCEDE'); 
/*!40000 ALTER TABLE cstatus ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table ctipoprodct
--

CREATE TABLE  "ctipoprodct" (
   "cvtipoprodct" serial8 ,
   "dstipoprodct"   varchar(25) NOT NULL, 
   primary key ("cvtipoprodct")
)   ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE ctipoprodct DISABLE KEYS */;

--
-- Dumping data for table ctipoprodct
--

INSERT INTO "ctipoprodct" VALUES (1,E'RESIDENCIAL'),(2,E'INDUSTRIAL'),(3,E'DECORACION'); 
/*!40000 ALTER TABLE ctipoprodct ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table ctpperson
--

CREATE TABLE  "ctpperson" (
   "cvtpperson" serial8 ,
   "dstpperson"   varchar(25) NOT NULL, 
   primary key ("cvtpperson")
)   ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE ctpperson DISABLE KEYS */;

--
-- Dumping data for table ctpperson
--

INSERT INTO "ctpperson" VALUES (1,E'CLIENTE'),(2,E'PROVEEDOR'),(3,E'EMPLEADO'); 
/*!40000 ALTER TABLE ctpperson ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table ctpvta
--

CREATE TABLE  "ctpvta" (
   "cvtpvta" serial8 ,
   "dstpvta"   varchar(20) NOT NULL, 
   primary key ("cvtpvta")
)   ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE ctpvta DISABLE KEYS */;

--
-- Dumping data for table ctpvta
--

INSERT INTO "ctpvta" VALUES (1,E'CONTADO'),(2,E'CREDITO'),(3,E'AMBOS'); 
/*!40000 ALTER TABLE ctpvta ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table lstfaltante
--

CREATE TABLE  "lstfaltante" (
   "codproduct"   int NOT NULL, 
   "cvproveed"   int NOT NULL, 
   "fecha"   date DEFAULT NULL, 
   "surtido"    smallint DEFAULT NULL, 
   primary key ("codproduct", "cvproveed")
)  ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE lstfaltante DISABLE KEYS */;

--
-- Dumping data for table lstfaltante
--

INSERT INTO "lstfaltante" VALUES (2,20,NULL,0),(10,19,NULL,0); 
/*!40000 ALTER TABLE lstfaltante ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table mcompras
--

CREATE TABLE  "mcompras" (
   "codcompra"   int NOT NULL, 
   "codigempleado"   int DEFAULT NULL, 
   "codigproveedor"   int DEFAULT NULL, 
   "fechapedido"   date DEFAULT NULL, 
   "fechaentrega"   date DEFAULT NULL, 
   "fecharecepc"   date DEFAULT NULL, 
   "fechacompra"   date DEFAULT NULL, 
   "subtotal"   decimal(10,2) DEFAULT NULL, 
   "impuesto"   decimal(10,2) DEFAULT NULL, 
   "total"   decimal(10,2) DEFAULT NULL, 
   "pagado"    smallint DEFAULT NULL, 
   "cvfrmpago"   int DEFAULT NULL, 
   primary key ("codcompra")
)  ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE mcompras DISABLE KEYS */;

--
-- Dumping data for table mcompras
--

INSERT INTO "mcompras" VALUES (123123123,30,1,E'2023-11-09',E'2023-11-12',E'2023-11-12',E'2023-11-12',3660.00,585.60,4245.60,1,1),(123124124,23,3,E'2023-11-12',E'2023-11-15',E'2023-11-16',E'2023-11-16',4200.00,672.00,4872.00,0,1),(234234234,27,2,E'2023-11-09',E'2023-11-12',E'2023-11-14',E'2023-11-14',4520.00,723.20,5243.20,0,1),(234235235,24,1,E'2023-11-12',E'2023-11-15',E'2023-11-15',E'2023-11-15',4725.00,756.00,5481.00,0,1),(345345345,29,3,E'2023-11-09',E'2023-11-12',E'2023-11-12',E'2023-11-12',6800.00,1088.00,7888.00,1,2),(345346346,25,3,E'2023-11-12',E'2023-11-15',E'2023-11-17',E'2023-11-17',3475.00,556.00,4031.00,0,2),(456456456,22,2,E'2023-11-12',E'2023-11-15',E'2023-11-15',E'2023-11-15',4150.00,664.00,4814.00,1,3),(456457456,26,1,E'2023-11-13',E'2023-11-18',E'2023-11-18',E'2023-11-18',9625.00,1540.00,11165.00,1,3),(456457457,27,3,E'2023-11-13',E'2023-11-18',E'2023-11-18',E'2023-11-18',5200.00,832.00,6032.00,1,1),(567567567,28,2,E'2023-11-15',E'2023-11-24',E'2023-11-24',E'2023-11-24',2700.00,432.00,3132.00,1,3); 
/*!40000 ALTER TABLE mcompras ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table mdireccion
--

CREATE TABLE  "mdireccion" (
   "cvdireccion" serial8 ,
   "cvcalle"   int NOT NULL, 
   "numero"   varchar(6) NOT NULL, 
   "cvcolonia"   int NOT NULL, 
   "cvmunicipio"   int NOT NULL, 
   "cvciudad"   int NOT NULL, 
   "codpos"   varchar(5) NOT NULL, 
   primary key ("cvdireccion")
)   ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE mdireccion DISABLE KEYS */;

--
-- Dumping data for table mdireccion
--

INSERT INTO "mdireccion" VALUES (1,1,E'120',1,1,1,E'30187'),(2,2,E'345',1,2,1,E'30160'),(3,3,E'213',2,3,2,E'86280'),(4,1,E'456',3,4,2,E'86700'),(5,2,E'395',3,5,1,E'29963'),(6,4,E'342',2,6,3,E'70110'),(7,3,E'332',4,6,3,E'70112'),(8,5,E'332',4,6,3,E'70011'),(9,6,E'1235',5,7,1,E'12345'),(10,7,E'1234',6,8,1,E'23456'),(11,8,E'1233',7,9,1,E'34567'),(12,9,E'2346',8,1,1,E'45678'),(13,10,E'2345',9,7,1,E'56789'),(14,8,E'2344',10,8,1,E'67890'),(15,9,E'3457',11,10,1,E'78901'),(16,11,E'3456',12,11,1,E'89012'),(17,12,E'3455',13,12,1,E'90123'),(18,6,E'1234',8,2,3,E'12121'),(19,9,E'2345',10,8,3,E'23232'),(20,13,E'3456',5,9,2,E'34343'),(21,1,E'1234',11,11,3,E'45454'),(22,6,E'2345',8,9,1,E'56565'),(23,9,E'3456',10,8,2,E'67676'),(24,12,E'1237',5,2,3,E'78787'),(25,7,E'2348',13,13,1,E'89898'),(26,10,E'3459',14,14,2,E'90909'),(27,11,E'1230',15,15,3,E'10101'),(28,8,E'2340',11,5,2,E'21212'),(29,13,E'3456',12,16,3,E'32323'),(30,14,E'4567',16,17,1,E'43434'); 
/*!40000 ALTER TABLE mdireccion ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table mdtperson
--

CREATE TABLE  "mdtperson" (
   "cvperson" serial8 ,
   "empresa"   varchar(50) DEFAULT NULL, 
   "cvnombre"   int DEFAULT NULL, 
   "cvapepat"   int DEFAULT NULL, 
   "cvapemat"   int DEFAULT NULL, 
   "cvdireccion"   int DEFAULT NULL, 
   "cvgenero"   int DEFAULT NULL, 
   "e_mail"   varchar(100) DEFAULT NULL, 
   "cvpuesto"   int DEFAULT NULL, 
   "notas"   text, 
   "fecnac"   date DEFAULT NULL, 
   "cvtpperson"   int DEFAULT NULL, 
   "cvaficion"   int DEFAULT NULL, 
   "telefono"   varchar(18) DEFAULT ' ', 
   primary key ("cvperson")
)   ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE mdtperson DISABLE KEYS */;

--
-- Dumping data for table mdtperson
--

INSERT INTO "mdtperson" VALUES (1,NULL,1,1,4,8,2,E'jrm@prodigy.net.mx',NULL,NULL,E'1990-09-09',1,10,E'01 993 356 02 16'),(2,NULL,2,2,5,6,1,E'rrc@hotmail.com',NULL,E'6',E'1980-09-09',2,9,E'01 963 632 25 17'),(3,NULL,1,3,8,3,2,E'jrm@prodigy.net.mx',NULL,E'4',E'1970-09-09',2,8,E'01 963 632 62 70'),(4,NULL,3,4,2,2,1,E'rmr@hotmail.com',NULL,NULL,E'1990-08-08',1,7,E'01 963 632 31 49'),(5,NULL,4,5,1,1,2,E'ccuu@gmail.com',NULL,E'4',E'1980-08-08',2,8,E'01 963 632 31 94'),(6,NULL,9,9,10,5,2,E'nndc@gmail.com',NULL,E'6',E'1970-08-08',3,10,E'01 963 632 62 07'),(7,NULL,8,7,9,7,1,E'nul',NULL,E'6',E'1990-09-09',3,9,E'01 963 632 25 71'),(8,NULL,7,5,10,30,1,E'nul',NULL,NULL,E'1970-09-09',1,6,E'01 963 637 25 75'),(9,NULL,6,10,2,4,2,E'nul',NULL,NULL,E'1980-08-08',1,6,E'01 963 631 25 77'),(10,NULL,1,11,32,9,2,E'nul',NULL,NULL,E'1980-09-09',1,NULL,NULL),(11,NULL,10,12,33,10,2,E'nul',NULL,NULL,E'1980-10-10',1,NULL,NULL),(12,NULL,11,13,34,11,2,E'nul',NULL,NULL,E'1980-01-01',1,NULL,NULL),(13,NULL,12,14,35,12,2,E'nul',NULL,NULL,E'1980-02-02',1,NULL,NULL),(14,NULL,13,15,36,13,2,E'nul',NULL,NULL,E'1980-03-03',1,NULL,NULL),(15,NULL,14,16,37,14,2,E'nul',NULL,NULL,E'1980-11-11',1,NULL,NULL),(16,NULL,15,17,38,15,2,E'nul',NULL,NULL,E'1980-12-12',1,NULL,NULL),(17,NULL,16,18,39,16,2,E'nul',NULL,NULL,E'1980-04-04',1,NULL,NULL),(18,NULL,17,19,7,17,2,E'nul',NULL,NULL,E'1980-05-05',1,NULL,NULL),(19,E'Horacio\'s House',18,20,22,18,2,E'nul',NULL,E'13',E'1980-06-06',2,NULL,NULL),(20,E'Hortencia\'s Boutique',19,21,40,19,1,E'nul',NULL,E'14',E'1980-07-07',2,NULL,NULL),(21,E'Hipolito\'s Suite',20,22,20,20,2,E'nul',NULL,E'15',E'1981-08-08',2,NULL,NULL),(22,NULL,21,23,48,21,2,E'nul',NULL,E'16',E'1981-09-09',3,NULL,NULL),(23,NULL,18,24,7,22,2,E'nul',NULL,E'13',E'1981-10-10',3,NULL,NULL),(24,NULL,22,25,41,23,2,E'nul',NULL,E'16',E'1981-01-01',3,NULL,NULL),(25,NULL,23,26,42,24,1,E'nul',NULL,E'13',E'1981-02-02',3,NULL,NULL),(26,NULL,24,27,43,25,2,E'nul',NULL,E'16',E'1981-03-03',3,NULL,NULL),(27,NULL,25,28,44,26,1,E'nul',17,NULL,E'1981-11-11',3,NULL,NULL),(28,NULL,26,29,45,27,1,NULL,17,NULL,E'1981-12-12',3,NULL,NULL),(29,NULL,27,30,46,28,2,NULL,13,NULL,E'1981-04-04',3,NULL,NULL),(30,NULL,28,31,47,29,1,NULL,17,NULL,E'1981-05-05',3,NULL,NULL); 
/*!40000 ALTER TABLE mdtperson ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table mpedidos
--

CREATE TABLE  "mpedidos" (
   "codpedido"   int NOT NULL, 
   "codigempleado"   int DEFAULT NULL, 
   "codigproveedor"   int DEFAULT NULL, 
   "fechapedido"   date DEFAULT NULL, 
   "fechaentrega"   date DEFAULT NULL, 
   "subtotal"   decimal(10,2) DEFAULT NULL, 
   "impuesto"   decimal(10,2) DEFAULT NULL, 
   "total"   decimal(10,2) DEFAULT NULL, 
   "pagado"    smallint DEFAULT NULL, 
   "cvfrmpago"   int DEFAULT NULL, 
   primary key ("codpedido")
)  ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE mpedidos DISABLE KEYS */;

--
-- Dumping data for table mpedidos
--

INSERT INTO "mpedidos" VALUES (123123123,22,1,E'2023-11-09',E'2023-11-12',3750.00,600.00,4350.00,1,6),(123124124,26,3,E'2023-11-12',E'2023-11-15',4200.00,672.00,4872.00,0,6),(234234234,23,2,E'2023-11-09',E'2023-11-12',4975.00,796.00,5771.00,0,3),(234235235,27,1,E'2023-11-12',E'2023-11-15',4675.00,748.00,5423.00,0,4),(345345345,24,3,E'2023-11-09',E'2023-11-12',6800.00,1088.00,7888.00,1,2),(345346346,28,3,E'2023-11-12',E'2023-11-15',3475.00,556.00,4031.00,0,6),(456456456,25,2,E'2023-11-12',E'2023-11-15',4150.00,664.00,4814.00,1,3),(456457456,30,1,E'2023-11-13',E'2023-11-18',9425.00,1508.00,10933.00,1,3),(456457457,27,3,E'2023-11-13',E'2023-11-18',5000.00,800.00,5800.00,1,1),(567567567,29,2,E'2023-11-15',E'2023-11-24',2700.00,432.00,3132.00,1,6); 
/*!40000 ALTER TABLE mpedidos ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table mproductos
--

CREATE TABLE  "mproductos" (
   "codproduct" serial8 ,
   "descripcproduct"   varchar(50) NOT NULL, 
   "imgproducto"   varchar(100) DEFAULT NULL, 
   "cvtipoprodct"   int DEFAULT NULL, 
   "cvdeptoproduct"   int DEFAULT NULL, 
   "cvpresentproduct"   int DEFAULT NULL, 
   "cvmarca"   int DEFAULT NULL, 
   "cvsize"   int DEFAULT NULL, 
   "cvcapacidad"   int DEFAULT NULL, 
   "unimedida"   varchar(10) DEFAULT NULL, 
   "fechacaduc"   date DEFAULT NULL, 
   "preciocosto"   decimal(10,2) DEFAULT NULL, 
   "precioventa"   decimal(10,2) DEFAULT NULL, 
   "valorunitario"   decimal(10,2) DEFAULT NULL, 
   "cantidad"   int DEFAULT NULL, 
   "stock"   int DEFAULT NULL, 
   "cvproveed"   int DEFAULT NULL, 
   primary key ("codproduct")
)   ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE mproductos DISABLE KEYS */;

--
-- Dumping data for table mproductos
--

INSERT INTO "mproductos" VALUES (1,E'Jack RJ45',E'Jack 1',1,1,1,4,1,1,E'Unidad',NULL,1.00,2.00,1.00,100,10,19),(2,E'Roceta RJ45',E'Roceta 1',1,1,1,5,2,3,E'Unidad',NULL,2.00,3.00,2.00,100,10,20),(3,E'Cable utp c6',E'Cable C6',2,2,2,1,3,4,E'Unidad',NULL,3.00,4.00,3.00,1000,50,21),(4,E'Pinza',E'Pinza',2,3,1,2,4,6,E'Unidad',NULL,20.00,25.00,20.00,10,3,19),(5,E'Cortador',E'Cortadora',2,3,1,3,5,6,E'Unidad',NULL,20.00,25.00,20.00,10,3,20),(6,E'Ponchador',E'Ponchador',2,3,1,5,2,6,E'Unidad',NULL,20.00,25.00,20.00,10,3,21),(7,E'Jack RJ11',E'Jack 2',1,1,1,1,3,1,E'Unidad',NULL,1.00,2.00,1.00,50,10,19),(8,E'Roceta RJ11',E'Roceta 2',1,1,1,2,4,3,E'Unidad',NULL,2.00,3.00,2.00,50,10,20),(9,E'Cable utp c3',E'Cable C3',2,2,2,3,5,5,E'Unidad',NULL,3.00,4.00,3.00,100,50,21),(10,E'Gatito',E'Misho',3,4,3,4,1,6,E'Unidad',NULL,90.00,100.00,10.00,200,100,19),(11,E'Silvestre',E'Minino',3,4,3,1,3,6,E'Unidad',NULL,80.00,90.00,9.00,300,150,20),(12,E'Bird',E'Piolin',3,4,3,2,4,6,E'Unidad',NULL,80.00,95.00,9.00,200,50,21),(13,E'Lindo',E'Silvestre',3,4,3,3,5,6,E'Unidad',NULL,70.00,90.00,9.00,400,60,19),(14,E'Negro',E'Gato',3,4,3,4,1,6,E'Unidad',NULL,85.00,90.00,9.00,200,50,20),(15,E'Piolin',E'Piolin',3,4,3,5,2,6,E'Unidad',NULL,90.00,95.00,9.00,300,100,21); 
/*!40000 ALTER TABLE mproductos ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table mrecepcion
--

CREATE TABLE  "mrecepcion" (
   "codrecepc"   int NOT NULL, 
   "codigempleado"   int DEFAULT NULL, 
   "codigproveedor"   int DEFAULT NULL, 
   "fechapedido"   date DEFAULT NULL, 
   "fechaentrega"   date DEFAULT NULL, 
   "fecharecepc"   date DEFAULT NULL, 
   "subtotal"   decimal(10,2) DEFAULT NULL, 
   "impuesto"   decimal(10,2) DEFAULT NULL, 
   "total"   decimal(10,2) DEFAULT NULL, 
   "recibido"    smallint DEFAULT NULL, 
   "observaciones"   varchar(255) DEFAULT NULL, 
   primary key ("codrecepc")
)  ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE mrecepcion DISABLE KEYS */;

--
-- Dumping data for table mrecepcion
--

INSERT INTO "mrecepcion" VALUES (123123123,28,1,E'2023-11-09',E'2023-11-12',E'2023-11-12',3660.00,585.60,4245.60,1,E'Faltaron productos'),(123124124,22,3,E'2023-11-12',E'2023-11-15',E'2023-11-16',4200.00,672.00,4872.00,0,NULL),(234234234,30,2,E'2023-11-09',E'2023-11-12',E'2023-11-14',4520.00,723.20,5243.20,0,E'Faltaron productos'),(234235235,23,1,E'2023-11-12',E'2023-11-15',E'2023-11-15',4725.00,756.00,5481.00,0,E'Aumento de precios'),(345345345,27,3,E'2023-11-09',E'2023-11-12',E'2023-11-12',6800.00,1088.00,7888.00,1,NULL),(345346346,24,3,E'2023-11-12',E'2023-11-15',E'2023-11-17',3475.00,556.00,4031.00,0,NULL),(456456456,29,2,E'2023-11-12',E'2023-11-15',E'2023-11-15',4150.00,664.00,4814.00,1,NULL),(456457456,25,1,E'2023-11-13',E'2023-11-18',E'2023-11-18',9625.00,1540.00,11165.00,1,E'Aumento de precios'),(456457457,26,3,E'2023-11-13',E'2023-11-18',E'2023-11-18',5200.00,832.00,6032.00,1,E'Aumento de precios'),(567567567,27,2,E'2023-11-15',E'2023-11-24',E'2023-11-24',2800.00,448.00,3248.00,1,NULL); 
/*!40000 ALTER TABLE mrecepcion ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table mventas
--

CREATE TABLE  "mventas" (
   "codventa"   int NOT NULL, 
   "codigvendedor"   int DEFAULT NULL, 
   "codigcliente"   int DEFAULT NULL, 
   "fechaventa"   date DEFAULT NULL, 
   "subtotal"   decimal(10,2) DEFAULT NULL, 
   "impuesto"   decimal(10,2) DEFAULT NULL, 
   "total"   decimal(10,2) DEFAULT NULL, 
   "facturado"    smallint DEFAULT NULL, 
   "cvtpvta"   int DEFAULT NULL, 
   "cvstatus"   int DEFAULT NULL, 
   primary key ("codventa")
)  ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE mventas DISABLE KEYS */;

--
-- Dumping data for table mventas
--

INSERT INTO "mventas" VALUES (123123,22,8,E'2022-11-09',90.00,14.40,104.40,1,1,1),(123124,26,12,E'2022-11-12',110.00,17.60,127.60,1,1,1),(234234,23,9,E'2022-11-09',470.00,75.20,545.20,1,1,1),(234235,27,13,E'2022-11-12',1720.00,275.20,1995.20,1,1,1),(345345,24,10,E'2022-11-09',135.00,21.60,156.60,0,2,2),(345346,28,14,E'2022-11-12',120.00,19.20,139.20,0,2,2),(456456,25,11,E'2022-11-12',140.00,22.40,162.40,0,3,1),(456457,29,15,E'2022-11-13',110.00,17.60,127.60,0,3,1),(567567,30,16,E'2022-11-13',640.00,102.40,742.40,1,1,1); 
/*!40000 ALTER TABLE mventas ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table tcompras
--

CREATE TABLE  "tcompras" (
   "codcompra"   int NOT NULL, 
   "codproducto"   int NOT NULL, 
   "preciocompra"   decimal(10,2) DEFAULT NULL, 
   "cantidad"   int DEFAULT NULL, 
   "subtot"   decimal(10,2) DEFAULT NULL, 
   primary key ("codcompra", "codproducto")
)  ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE tcompras DISABLE KEYS */;

--
-- Dumping data for table tcompras
--

INSERT INTO "tcompras" VALUES (123123123,1,90.00,14,1260.00),(123123123,3,80.00,30,2400.00),(123124124,1,90.00,20,1800.00),(123124124,3,80.00,30,2400.00),(234234234,2,80.00,30,2400.00),(234234234,5,85.00,20,1700.00),(234234234,9,3.00,140,420.00),(234235235,2,80.00,30,2400.00),(234235235,5,85.00,25,2125.00),(234235235,9,4.00,50,200.00),(345345345,4,70.00,40,2800.00),(345345345,6,20.00,200,4000.00),(345346346,4,85.00,25,2125.00),(345346346,7,90.00,15,1350.00),(456456456,4,70.00,40,2800.00),(456456456,7,90.00,15,1350.00),(456457456,2,80.00,30,2400.00),(456457456,4,70.00,40,2800.00),(456457456,5,85.00,25,2125.00),(456457456,7,90.00,20,1800.00),(456457456,9,5.00,100,500.00),(456457457,1,80.00,30,2400.00),(456457457,3,80.00,30,2400.00),(456457457,8,4.00,100,400.00),(567567567,2,80.00,30,2400.00),(567567567,9,3.00,100,300.00); 
/*!40000 ALTER TABLE tcompras ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table tpedidos
--

CREATE TABLE  "tpedidos" (
   "codpedido"   int NOT NULL, 
   "codproducto"   int NOT NULL, 
   "preciopedido"   decimal(10,2) DEFAULT NULL, 
   "cantidad"   int DEFAULT NULL, 
   "subtot"   decimal(10,2) DEFAULT NULL, 
   primary key ("codpedido", "codproducto")
)  ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE tpedidos DISABLE KEYS */;

--
-- Dumping data for table tpedidos
--

INSERT INTO "tpedidos" VALUES (123123123,10,90.00,15,1350.00),(123123123,12,80.00,30,2400.00),(123124124,10,90.00,20,1800.00),(123124124,12,80.00,30,2400.00),(234234234,9,3.00,150,450.00),(234234234,11,80.00,30,2400.00),(234234234,14,85.00,25,2125.00),(234235235,9,3.00,50,150.00),(234235235,11,80.00,30,2400.00),(234235235,14,85.00,25,2125.00),(345345345,6,20.00,200,4000.00),(345345345,13,70.00,40,2800.00),(345346346,14,85.00,25,2125.00),(345346346,15,90.00,15,1350.00),(456456456,13,70.00,40,2800.00),(456456456,15,90.00,15,1350.00),(456457456,9,3.00,100,300.00),(456457456,11,80.00,30,2400.00),(456457456,13,70.00,40,2800.00),(456457456,14,85.00,25,2125.00),(456457456,15,90.00,20,1800.00),(456457457,8,2.00,100,200.00),(456457457,11,80.00,30,2400.00),(456457457,12,80.00,30,2400.00),(567567567,9,3.00,100,300.00),(567567567,11,80.00,30,2400.00); 
/*!40000 ALTER TABLE tpedidos ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table trecepcion
--

CREATE TABLE  "trecepcion" (
   "codrecepc"   int NOT NULL, 
   "codproducto"   int NOT NULL, 
   "preciorecepc"   decimal(10,2) DEFAULT NULL, 
   "cantidad"   int DEFAULT NULL, 
   "subtot"   decimal(10,2) DEFAULT NULL, 
   "observaciones"   varchar(255) DEFAULT NULL, 
   primary key ("codrecepc", "codproducto")
)  ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE trecepcion DISABLE KEYS */;

--
-- Dumping data for table trecepcion
--

INSERT INTO "trecepcion" VALUES (123123123,1,90.00,14,1260.00,E'1 MENOS'),(123123123,3,80.00,30,2400.00,E''),(123124124,1,90.00,20,1800.00,E''),(123124124,3,80.00,30,2400.00,E''),(234234234,2,80.00,30,2400.00,E''),(234234234,5,85.00,20,1700.00,E'5 MENOS'),(234234234,9,3.00,140,420.00,E'10 MENOS'),(234235235,2,80.00,30,2400.00,E''),(234235235,5,85.00,25,2125.00,E''),(234235235,9,4.00,50,200.00,E'SUBIO 1 PESO'),(345345345,4,70.00,40,2800.00,E''),(345345345,6,20.00,200,4000.00,E''),(345346346,4,85.00,25,2125.00,E''),(345346346,7,90.00,15,1350.00,E''),(456456456,4,70.00,40,2800.00,E''),(456456456,7,90.00,15,1350.00,E''),(456457456,2,80.00,30,2400.00,E''),(456457456,4,70.00,40,2800.00,E''),(456457456,5,85.00,25,2125.00,E''),(456457456,7,90.00,20,1800.00,E''),(456457456,9,5.00,100,500.00,E'SUBIO 2 PESOS'),(456457457,1,80.00,30,2400.00,E''),(456457457,3,80.00,30,2400.00,E''),(456457457,8,4.00,100,400.00,E'SUBIO 2 PESOS'),(567567567,2,80.00,30,2400.00,E''),(567567567,9,3.00,100,300.00,E''); 
/*!40000 ALTER TABLE trecepcion ENABLE KEYS */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;

--
-- Table structure for table tventas
--

CREATE TABLE  "tventas" (
   "codventa"   int DEFAULT NULL, 
   "codproducto"   int DEFAULT NULL, 
   "pcovta"   decimal(10,2) DEFAULT NULL, 
   "cantidad"   int DEFAULT NULL, 
   "subtot"   decimal(10,2) DEFAULT NULL
)  ;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40000 ALTER TABLE tventas DISABLE KEYS */;

--
-- Dumping data for table tventas
--

INSERT INTO "tventas" VALUES (123123,1,2.00,20,40.00),(123123,5,25.00,2,50.00),(234234,3,4.00,100,400.00),(234234,4,25.00,2,50.00),(234234,7,2.00,10,20.00),(345345,2,3.00,20,60.00),(345345,6,25.00,3,75.00),(456456,9,4.00,20,80.00),(456456,2,3.00,20,60.00),(123124,1,2.00,30,60.00),(123124,5,25.00,2,50.00),(234235,3,4.00,400,1600.00),(234235,4,25.00,4,100.00),(234235,7,2.00,10,20.00),(345346,2,3.00,20,60.00),(345346,9,4.00,15,60.00),(456457,1,2.00,15,30.00),(456457,5,25.00,2,50.00),(456457,8,3.00,10,30.00),(567567,7,4.00,150,600.00),(567567,7,2.00,20,40.00); 
/*!40000 ALTER TABLE tventas ENABLE KEYS */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
ALTER TABLE "lstfaltante" ADD FOREIGN KEY ("codproduct") REFERENCES "mproductos" ("codproduct");
CREATE INDEX "mcompras_codigempleado_idx" ON "mcompras" USING btree ("codigempleado");
CREATE INDEX "mcompras_codigproveedor_idx" ON "mcompras" USING btree ("codigproveedor");
ALTER TABLE "mcompras" ADD FOREIGN KEY ("codigempleado") REFERENCES "mdtperson" ("cvperson");
ALTER TABLE "mcompras" ADD FOREIGN KEY ("codigproveedor") REFERENCES "mdtperson" ("cvperson");
CREATE INDEX "mdireccion_cvcalle_idx" ON "mdireccion" USING btree ("cvcalle");
CREATE INDEX "mdireccion_cvcolonia_idx" ON "mdireccion" USING btree ("cvcolonia");
CREATE INDEX "mdireccion_cvmunicipio_idx" ON "mdireccion" USING btree ("cvmunicipio");
CREATE INDEX "mdireccion_cvciudad_idx" ON "mdireccion" USING btree ("cvciudad");
ALTER TABLE "mdireccion" ADD FOREIGN KEY ("cvcalle") REFERENCES "ccalle" ("cvcalle");
ALTER TABLE "mdireccion" ADD FOREIGN KEY ("cvciudad") REFERENCES "cciudad" ("cvciudad");
ALTER TABLE "mdireccion" ADD FOREIGN KEY ("cvcolonia") REFERENCES "ccolonia" ("cvcolonia");
ALTER TABLE "mdireccion" ADD FOREIGN KEY ("cvmunicipio") REFERENCES "cmunicipio" ("cvmunicipio");
CREATE INDEX "mdtperson_cvnombre_idx" ON "mdtperson" USING btree ("cvnombre");
CREATE INDEX "mdtperson_cvapepat_idx" ON "mdtperson" USING btree ("cvapepat");
CREATE INDEX "mdtperson_cvapemat_idx" ON "mdtperson" USING btree ("cvapemat");
CREATE INDEX "mdtperson_cvdireccion_idx" ON "mdtperson" USING btree ("cvdireccion");
CREATE INDEX "mdtperson_cvgenero_idx" ON "mdtperson" USING btree ("cvgenero");
CREATE INDEX "mdtperson_cvpuesto_idx" ON "mdtperson" USING btree ("cvpuesto");
CREATE INDEX "mdtperson_cvtpperson_idx" ON "mdtperson" USING btree ("cvtpperson");
CREATE INDEX "mdtperson_cvaficion_idx" ON "mdtperson" USING btree ("cvaficion");
ALTER TABLE "mdtperson" ADD FOREIGN KEY ("cvaficion") REFERENCES "caficion" ("cvaficion");
ALTER TABLE "mdtperson" ADD FOREIGN KEY ("cvapemat") REFERENCES "capellido" ("cvapellido");
ALTER TABLE "mdtperson" ADD FOREIGN KEY ("cvapepat") REFERENCES "capellido" ("cvapellido");
ALTER TABLE "mdtperson" ADD FOREIGN KEY ("cvdireccion") REFERENCES "mdireccion" ("cvdireccion");
ALTER TABLE "mdtperson" ADD FOREIGN KEY ("cvgenero") REFERENCES "cgenero" ("cvgenero");
ALTER TABLE "mdtperson" ADD FOREIGN KEY ("cvnombre") REFERENCES "cnombre" ("cvnombre");
ALTER TABLE "mdtperson" ADD FOREIGN KEY ("cvpuesto") REFERENCES "cpuesto" ("cvpuesto");
ALTER TABLE "mdtperson" ADD FOREIGN KEY ("cvtpperson") REFERENCES "ctpperson" ("cvtpperson");
CREATE INDEX "mpedidos_cvfrmpago_idx" ON "mpedidos" USING btree ("cvfrmpago");
CREATE INDEX "mpedidos_codigempleado_idx" ON "mpedidos" USING btree ("codigempleado");
CREATE INDEX "mpedidos_codigproveedor_idx" ON "mpedidos" USING btree ("codigproveedor");
ALTER TABLE "mpedidos" ADD FOREIGN KEY ("cvfrmpago") REFERENCES "cfrmpago" ("cvfrmpago");
ALTER TABLE "mpedidos" ADD FOREIGN KEY ("codigempleado") REFERENCES "mdtperson" ("cvperson");
ALTER TABLE "mpedidos" ADD FOREIGN KEY ("codigproveedor") REFERENCES "mdtperson" ("cvperson");
CREATE INDEX "mproductos_cvtipoprodct_idx" ON "mproductos" USING btree ("cvtipoprodct");
CREATE INDEX "mproductos_cvdeptoproduct_idx" ON "mproductos" USING btree ("cvdeptoproduct");
CREATE INDEX "mproductos_cvpresentproduct_idx" ON "mproductos" USING btree ("cvpresentproduct");
CREATE INDEX "mproductos_cvmarca_idx" ON "mproductos" USING btree ("cvmarca");
CREATE INDEX "mproductos_cvsize_idx" ON "mproductos" USING btree ("cvsize");
CREATE INDEX "mproductos_cvcapacidad_idx" ON "mproductos" USING btree ("cvcapacidad");
CREATE INDEX "mproductos_cvproveed_idx" ON "mproductos" USING btree ("cvproveed");
ALTER TABLE "mproductos" ADD FOREIGN KEY ("cvtipoprodct") REFERENCES "ctipoprodct" ("cvtipoprodct");
ALTER TABLE "mproductos" ADD FOREIGN KEY ("cvdeptoproduct") REFERENCES "cdeptoproduct" ("cvdeptoproduct");
ALTER TABLE "mproductos" ADD FOREIGN KEY ("cvpresentproduct") REFERENCES "cpresentproduct" ("cvpresentproduct");
ALTER TABLE "mproductos" ADD FOREIGN KEY ("cvmarca") REFERENCES "cmarca" ("cvmarca");
ALTER TABLE "mproductos" ADD FOREIGN KEY ("cvsize") REFERENCES "csize" ("cvsize");
ALTER TABLE "mproductos" ADD FOREIGN KEY ("cvcapacidad") REFERENCES "ccapacidad" ("cvcapacidad");
ALTER TABLE "mproductos" ADD FOREIGN KEY ("cvproveed") REFERENCES "mdtperson" ("cvperson");
CREATE INDEX "mrecepcion_codigempleado_idx" ON "mrecepcion" USING btree ("codigempleado");
CREATE INDEX "mrecepcion_codigproveedor_idx" ON "mrecepcion" USING btree ("codigproveedor");
ALTER TABLE "mrecepcion" ADD FOREIGN KEY ("codigempleado") REFERENCES "mdtperson" ("cvperson");
ALTER TABLE "mrecepcion" ADD FOREIGN KEY ("codigproveedor") REFERENCES "mdtperson" ("cvperson");
CREATE INDEX "mventas_codigvendedor_idx" ON "mventas" USING btree ("codigvendedor");
CREATE INDEX "mventas_codigcliente_idx" ON "mventas" USING btree ("codigcliente");
ALTER TABLE "mventas" ADD FOREIGN KEY ("codigvendedor") REFERENCES "mdtperson" ("cvperson");
ALTER TABLE "mventas" ADD FOREIGN KEY ("codigcliente") REFERENCES "mdtperson" ("cvperson");
CREATE INDEX "tcompras_codproducto_idx" ON "tcompras" USING btree ("codproducto");
ALTER TABLE "tcompras" ADD FOREIGN KEY ("codcompra") REFERENCES "mcompras" ("codcompra");
ALTER TABLE "tcompras" ADD FOREIGN KEY ("codproducto") REFERENCES "mproductos" ("codproduct");
CREATE INDEX "tpedidos_codproducto_idx" ON "tpedidos" USING btree ("codproducto");
ALTER TABLE "tpedidos" ADD FOREIGN KEY ("codpedido") REFERENCES "mpedidos" ("codpedido");
ALTER TABLE "tpedidos" ADD FOREIGN KEY ("codproducto") REFERENCES "mproductos" ("codproduct");
CREATE INDEX "trecepcion_codproducto_idx" ON "trecepcion" USING btree ("codproducto");
ALTER TABLE "trecepcion" ADD FOREIGN KEY ("codrecepc") REFERENCES "mrecepcion" ("codrecepc");
ALTER TABLE "trecepcion" ADD FOREIGN KEY ("codproducto") REFERENCES "mproductos" ("codproduct");
CREATE INDEX "tventas_codventa_idx" ON "tventas" USING btree ("codventa");
CREATE INDEX "tventas_codproducto_idx" ON "tventas" USING btree ("codproducto");
ALTER TABLE "tventas" ADD FOREIGN KEY ("codventa") REFERENCES "mventas" ("codventa");
ALTER TABLE "tventas" ADD FOREIGN KEY ("codproducto") REFERENCES "mproductos" ("codproduct");
