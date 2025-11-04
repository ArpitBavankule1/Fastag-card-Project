-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: localhost    Database: fastag
-- ------------------------------------------------------
-- Server version	8.0.40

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
-- Table structure for table `user_vehicle_payment`
--

DROP TABLE IF EXISTS `user_vehicle_payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_vehicle_payment` (
  `id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone_number` varchar(20) NOT NULL,
  `address` text NOT NULL,
  `id_proof_type` varchar(50) NOT NULL,
  `id_number` varchar(100) NOT NULL,
  `vehicle_type` varchar(50) NOT NULL,
  `registration_number` varchar(50) NOT NULL,
  `chassis_number` varchar(100) NOT NULL,
  `manufacturer` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  `rc_document_path` varchar(255) NOT NULL,
  `amount` decimal(10,2) NOT NULL DEFAULT '800.00',
  `payment_method` varchar(50) NOT NULL,
  `card_number` varchar(20) NOT NULL,
  `card_name` varchar(100) NOT NULL,
  `expiry_date` varchar(10) NOT NULL,
  `cvv` varchar(10) NOT NULL,
  `payment_status` enum('PENDING','COMPLETED','FAILED') DEFAULT 'PENDING',
  `fastag_id` varchar(20) NOT NULL,
  `qr_code_path` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `registration_number` (`registration_number`),
  UNIQUE KEY `fastag_id` (`fastag_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_vehicle_payment`
--

LOCK TABLES `user_vehicle_payment` WRITE;
/*!40000 ALTER TABLE `user_vehicle_payment` DISABLE KEYS */;
INSERT INTO `user_vehicle_payment` VALUES (1,'Arpit Ashokrao Bavankule','arpitbavankule03@gmail.com','9022017435','Gopal Nagar','aadhar','991243751462','car','MH27AB2493','XA28AB8975','Tata','Aventura','uploads\\1741439368969_arpit.jpeg',800.00,'credit','1256345689544562','ArpitBavankule','2029-03-13','721','COMPLETED','14B45B81','qrcodes\\qr_14B45B81.png','2025-03-08 13:09:34','2025-03-19 12:13:34'),(2,'Arpit Ashokrao Bavankule','arpitbavankule03@gmail.com','9022017433','Pavan Nagar','aadhar','991243751462','car','MH27AB2494','XA23ABC2246','Mahindra','XUV500 W8','uploads\\1741874613621_Arpit Adhar.jpg',800.00,'credit','5623854697785624','Arpit','02/2029','071','COMPLETED','ECD5642F','qrcodes\\qr_ECD5642F.png','2025-03-13 14:03:35','2025-03-13 14:03:35'),(3,'Arpit Ashokrao Bavankule','arpitbavankule03@gmail.com','9022017433','Pavan Nagar, Gopal Nagar','aadhar','991243751462','suv','MH04AD4567','MA04DPE2589','TATA','Nexon','uploads\\1741927238401_560.jpg',800.00,'credit','8956213478954568','ArpitBavankule','06/2030','725','COMPLETED','6E9A9596','qrcodes\\qr_6E9A9596.png','2025-03-14 04:40:48','2025-03-14 04:40:48'),(8,'Ayush Nitin Dongare','dongareayush03@gmail.com','8767693305','Dastur Nagar','aadhar','987854651235','car','MH34AD9764','SA21KJH7546','FIAT','Aventura','uploads\\1741932779537_arpit.jpg',800.00,'credit','8546784595214578','Ayush','06/32','547','COMPLETED','C2BA94FF','qrcodes\\qr_C2BA94FF.png','2025-03-14 06:13:00','2025-03-14 06:13:00'),(9,'Parth Pravin Deshmukh','partheshmukh34@gmail.com','9021456378','Arjun Nagar','aadhar','789546213456','car','MH46PD8976','WA45UGT8936','Maruti Suzuki','Swift','uploads\\1741933373593_pd sign2.jpg',800.00,'credit','9875462845987854','Parth','09/34','895','COMPLETED','B9121C1E','qrcodes\\qr_B9121C1E.png','2025-03-14 06:22:54','2025-03-14 06:22:54'),(10,'Harsh Damodhar','harshdeep239@gmai.com','9022017433','Gadge Nagar','aadhar','985624137546','car','MP09HS3454','HS23JKL9032','Maruti Suzuki ','Ertiga','uploads\\1741941941534_abpythonnsdc certificate.pdf',800.00,'credit','7895745678541236','Harsh','02/36','024','COMPLETED','0AF5DEE4','qrcodes\\qr_0AF5DEE4.png','2025-03-14 08:45:49','2025-03-14 08:45:49'),(11,'Sarvesh Sagane ','sarvesh34@gmail.com','9856421235','Pathan Chouk','aadhar','785496213548','car','MH34PS2893','HG23UJP0987','TATA','Tiago','uploads\\1741942524751_Exam Form Report.pdf',800.00,'credit','789554627851236','RAJ','09/29','026','COMPLETED','29FBDB43','qrcodes\\qr_29FBDB43.png','2025-03-14 08:55:26','2025-03-14 08:55:26'),(12,'Ajay Chendke ','ajaychendke93@gmail.com','8956452178','Ravi Nagar','aadhar','985647851245','suv','MH27AC1111','AC84BNC3963','Toyota ','Fortuner','uploads\\1741956502561_abst.jpeg',800.00,'credit','8954623178451236','Ajay','08/27','056','COMPLETED','56371465','qrcodes\\qr_56371465.png','2025-03-14 12:48:28','2025-03-14 12:48:28'),(13,'Parth Deshmukh','parthd45@gmail.com','7210452165','Shegaon Naka ','aadhar','985784516204','car','MH04AP3485','AP34APD3490','TATA','ZEST','uploads\\1741958956338_ArpitBavankule_InternshalaResume.pdf',800.00,'credit','7854962135487895','parthd','07/28','045','COMPLETED','CFD3226D','qrcodes\\qr_CFD3226D.png','2025-03-14 13:29:23','2025-03-14 13:29:23'),(14,'Ayush Dongare','dongareayush16@gmail.com','8767963305','Dastur Nagar','aadhar','895621347856','suv','MH27TN3456','CV23BHJ4567','Toyota','Fortuner','uploads\\1742266120738_abphoto.png',800.00,'credit','8956236457897895','AyushD','06/28','023','COMPLETED','76E6E969','qrcodes\\qr_76E6E969.png','2025-03-18 02:48:42','2025-03-18 02:48:42'),(16,'Parth Deshmukh ','parth23@gmail.com','7020563305','Pavan Nagar','aadhar','895678451236','car','MH27AD8956','AS23HJO9600','Tata','Nexon','uploads\\1742303027308_abst.jpeg',800.00,'credit','7859456985462153','Parth','02/29','021','COMPLETED','48E72FBD','qrcodes\\qr_48E72FBD.png','2025-03-18 13:03:47','2025-03-18 13:03:47');
/*!40000 ALTER TABLE `user_vehicle_payment` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-03-19 18:02:58
