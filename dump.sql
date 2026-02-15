-- MySQL dump 10.13  Distrib 8.4.8, for Linux (x86_64)
--
-- Host: localhost    Database: shuttle_system
-- ------------------------------------------------------
-- Server version	8.4.8
USE shuttle_system;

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
-- Table structure for table `BOOKING`
--

DROP TABLE IF EXISTS `BOOKING`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BOOKING` (
  `BookingID` int NOT NULL AUTO_INCREMENT,
  `MemberID` int NOT NULL,
  `TripID` int NOT NULL,
  `BookedAt` datetime DEFAULT CURRENT_TIMESTAMP,
  `SeatNo` int NOT NULL,
  `Status` varchar(20) DEFAULT 'Confirmed',
  PRIMARY KEY (`BookingID`),
  KEY `MemberID` (`MemberID`),
  KEY `TripID` (`TripID`),
  CONSTRAINT `BOOKING_ibfk_1` FOREIGN KEY (`MemberID`) REFERENCES `MEMBER` (`MemberID`),
  CONSTRAINT `BOOKING_ibfk_2` FOREIGN KEY (`TripID`) REFERENCES `TRIP` (`TripID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `BOOKING`
--
INSERT INTO Booking (BookingID, MemberID, TripID, SeatNo, BookedAt, Status) VALUES
(1,1,1,5,NOW(),'Confirmed'),
(2,2,1,6,NOW(),'Confirmed'),
(3,3,2,10,NOW(),'Confirmed'),
(4,4,3,12,NOW(),'Cancelled'),
(5,5,4,8,NOW(),'Confirmed'),
(6,6,5,15,NOW(),'Confirmed'),
(7,7,6,3,NOW(),'Confirmed'),
(8,8,7,9,NOW(),'Confirmed'),
(9,9,8,4,NOW(),'Confirmed'),
(10,10,9,7,NOW(),'No-show');


LOCK TABLES `BOOKING` WRITE;
/*!40000 ALTER TABLE `BOOKING` DISABLE KEYS */;
/*!40000 ALTER TABLE `BOOKING` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `DRIVER`
--

DROP TABLE IF EXISTS `DRIVER`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `DRIVER` (
  `DriverID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) NOT NULL,
  `Phone` varchar(15) NOT NULL,
  `LicenseNo` varchar(50) NOT NULL,
  `ExperienceYears` int DEFAULT NULL,
  PRIMARY KEY (`DriverID`),
  UNIQUE KEY `LicenseNo` (`LicenseNo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `DRIVER`
--
INSERT INTO Driver (DriverID, Name, Phone, LicenseNo, ExperienceYears) VALUES
(1,'Ramesh Kumar','9123456780','DL1001',5),
(2,'Suresh Yadav','9234567890','DL1002',7),
(3,'Mahesh Patil','9345678901','DL1003',6),
(4,'Ganesh Rao','9456789012','DL1004',8),
(5,'Vijay Singh','9567890123','DL1005',4),
(6,'Ajay Verma','9678901234','DL1006',9),
(7,'Sunil Sharma','9789012345','DL1007',5),
(8,'Deepak Jha','9890123456','DL1008',6),
(9,'Ravi Chauhan','9901234567','DL1009',10),
(10,'Manoj Tiwari','9012345678','DL1010',3);

LOCK TABLES `DRIVER` WRITE;
/*!40000 ALTER TABLE `DRIVER` DISABLE KEYS */;
/*!40000 ALTER TABLE `DRIVER` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `MEMBER`
--

DROP TABLE IF EXISTS `MEMBER`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `MEMBER` (
  `MemberID` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) NOT NULL,
  `Age` int DEFAULT NULL,
  `Email` varchar(100) NOT NULL,
  `Phone` varchar(15) DEFAULT NULL,
  `Image` blob,
  `CreatedAt` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`MemberID`),
  UNIQUE KEY `Email` (`Email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `MEMBER`
--
INSERT INTO Member (MemberID, Name, Age, Email, Phone, CreatedAt) VALUES
(1,'Rahul Mehta',20,'rahul@gmail.com','9876543210',NOW()),
(2,'Ananya Shah',21,'ananya@gmail.com','9876501234',NOW()),
(3,'Karan Patel',22,'karan@gmail.com','9876512345',NOW()),
(4,'Sneha Joshi',19,'sneha@gmail.com','9876523456',NOW()),
(5,'Arjun Singh',23,'arjun@gmail.com','9876534567',NOW()),
(6,'Priya Nair',20,'priya@gmail.com','9876545678',NOW()),
(7,'Vivek Rao',21,'vivek@gmail.com','9876556789',NOW()),
(8,'Isha Desai',22,'isha@gmail.com','9876567890',NOW()),
(9,'Rohan Das',24,'rohan@gmail.com','9876578901',NOW()),
(10,'Meera Kapoor',20,'meera@gmail.com','9876589012',NOW());

LOCK TABLES `MEMBER` WRITE;
/*!40000 ALTER TABLE `MEMBER` DISABLE KEYS */;
/*!40000 ALTER TABLE `MEMBER` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PENALTY`
--

DROP TABLE IF EXISTS `PENALTY`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PENALTY` (
  `PenaltyID` int NOT NULL AUTO_INCREMENT,
  `BookingID` int NOT NULL,
  `Amount` decimal(10,2) NOT NULL,
  `Reason` varchar(255) DEFAULT NULL,
  `IssuedAt` datetime DEFAULT CURRENT_TIMESTAMP,
  `PaidStatus` varchar(20) DEFAULT 'Unpaid',
  PRIMARY KEY (`PenaltyID`),
  KEY `BookingID` (`BookingID`),
  CONSTRAINT `PENALTY_ibfk_1` FOREIGN KEY (`BookingID`) REFERENCES `BOOKING` (`BookingID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PENALTY`
--
INSERT INTO Penalty (PenaltyID, BookingID, Amount, Reason, IssuedAt, PaidStatus) VALUES
(1,4,100,'Late Cancellation',NOW(),'Paid'),
(2,10,150,'No-show',NOW(),'Unpaid'),
(3,3,50,'Seat Change Fee',NOW(),'Paid'),
(4,2,75,'Delay Fee',NOW(),'Paid'),
(5,5,100,'No-show',NOW(),'Unpaid'),
(6,6,120,'Late Cancellation',NOW(),'Paid'),
(7,7,80,'No-show',NOW(),'Unpaid'),
(8,8,60,'Seat Change Fee',NOW(),'Paid'),
(9,9,90,'No-show',NOW(),'Unpaid'),
(10,1,40,'Delay Fee',NOW(),'Paid');

LOCK TABLES `PENALTY` WRITE;
/*!40000 ALTER TABLE `PENALTY` DISABLE KEYS */;
/*!40000 ALTER TABLE `PENALTY` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ROUTE`
--

DROP TABLE IF EXISTS `ROUTE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ROUTE` (
  `RouteID` int NOT NULL AUTO_INCREMENT,
  `Source` varchar(100) NOT NULL,
  `Destination` varchar(100) NOT NULL,
  `DistanceKm` decimal(5,2) DEFAULT NULL,
  `EstimatedTime` int DEFAULT NULL,
  PRIMARY KEY (`RouteID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ROUTE`
--
INSERT INTO Route (RouteID, Source, Destination, DistanceKm, EstimatedTime) VALUES
(1,'Campus','City Center',12,30),
(2,'Campus','Railway Station',18,45),
(3,'Campus','Airport',25,60),
(4,'Campus','Mall',10,25),
(5,'Campus','Tech Park',15,35),
(6,'Campus','Bus Stand',14,30),
(7,'Campus','Hospital',8,20),
(8,'Campus','Metro Station',9,22),
(9,'Campus','Industrial Area',20,50),
(10,'Campus','Old Town',16,40);

LOCK TABLES `ROUTE` WRITE;
/*!40000 ALTER TABLE `ROUTE` DISABLE KEYS */;
/*!40000 ALTER TABLE `ROUTE` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ROUTE_STOP`
--

DROP TABLE IF EXISTS `ROUTE_STOP`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ROUTE_STOP` (
  `RouteID` int NOT NULL,
  `StopID` int NOT NULL,
  `StopOrder` int NOT NULL,
  PRIMARY KEY (`RouteID`,`StopID`),
  KEY `StopID` (`StopID`),
  CONSTRAINT `ROUTE_STOP_ibfk_1` FOREIGN KEY (`RouteID`) REFERENCES `ROUTE` (`RouteID`),
  CONSTRAINT `ROUTE_STOP_ibfk_2` FOREIGN KEY (`StopID`) REFERENCES `STOP` (`StopID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ROUTE_STOP`
--
INSERT INTO ROUTE_STOP (RouteID, StopID, StopOrder) VALUES
(1,1,1),(1,2,2),(1,4,3),
(2,1,1),(2,3,2),(2,5,3),
(3,1,1),(3,6,2),
(4,1,1),(4,7,2);


LOCK TABLES `ROUTE_STOP` WRITE;
/*!40000 ALTER TABLE `ROUTE_STOP` DISABLE KEYS */;
/*!40000 ALTER TABLE `ROUTE_STOP` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `SCHEDULE`
--

DROP TABLE IF EXISTS `SCHEDULE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `SCHEDULE` (
  `ScheduleID` int NOT NULL AUTO_INCREMENT,
  `RouteID` int NOT NULL,
  `ShuttleID` int NOT NULL,
  `DriverID` int NOT NULL,
  `StartTime` time NOT NULL,
  `EndTime` time NOT NULL,
  `DayOfWeek` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`ScheduleID`),
  KEY `RouteID` (`RouteID`),
  KEY `ShuttleID` (`ShuttleID`),
  KEY `DriverID` (`DriverID`),
  CONSTRAINT `SCHEDULE_ibfk_1` FOREIGN KEY (`RouteID`) REFERENCES `ROUTE` (`RouteID`),
  CONSTRAINT `SCHEDULE_ibfk_2` FOREIGN KEY (`ShuttleID`) REFERENCES `SHUTTLE` (`ShuttleID`),
  CONSTRAINT `SCHEDULE_ibfk_3` FOREIGN KEY (`DriverID`) REFERENCES `DRIVER` (`DriverID`),
  CONSTRAINT `check_time` CHECK ((`EndTime` > `StartTime`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `SCHEDULE`
--
INSERT INTO Schedule (ScheduleID, RouteID, ShuttleID, DriverID, StartTime, EndTime, DayOfWeek) VALUES
(1,1,1,1,'08:00:00','08:30:00','Monday'),
(2,2,2,2,'09:00:00','09:45:00','Monday'),
(3,3,3,3,'10:00:00','11:00:00','Tuesday'),
(4,4,4,4,'11:00:00','11:30:00','Tuesday'),
(5,5,5,5,'12:00:00','12:40:00','Wednesday'),
(6,6,6,6,'13:00:00','13:35:00','Wednesday'),
(7,7,7,7,'14:00:00','14:25:00','Thursday'),
(8,8,8,8,'15:00:00','15:30:00','Thursday'),
(9,9,9,9,'16:00:00','16:50:00','Friday'),
(10,10,10,10,'17:00:00','17:40:00','Friday');


LOCK TABLES `SCHEDULE` WRITE;
/*!40000 ALTER TABLE `SCHEDULE` DISABLE KEYS */;
/*!40000 ALTER TABLE `SCHEDULE` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `SHUTTLE`
--

DROP TABLE IF EXISTS `SHUTTLE`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `SHUTTLE` (
  `ShuttleID` int NOT NULL AUTO_INCREMENT,
  `PlateNo` varchar(20) NOT NULL,
  `Capacity` int NOT NULL,
  `Model` varchar(50) DEFAULT NULL,
  `Status` varchar(20) DEFAULT 'Active',
  PRIMARY KEY (`ShuttleID`),
  UNIQUE KEY `PlateNo` (`PlateNo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `SHUTTLE`
--
INSERT INTO Shuttle (ShuttleID, PlateNo, Capacity, Model, Status) VALUES
(1,'MH12AB1001',30,'Tata Starbus','Active'),
(2,'MH12AB1002',35,'Tata Starbus','Active'),
(3,'MH12AB1003',40,'Ashok Leyland','Active'),
(4,'MH12AB1004',30,'Eicher Bus','Active'),
(5,'MH12AB1005',32,'Tata Ultra','Active'),
(6,'MH12AB1006',28,'Mini Bus','Active'),
(7,'MH12AB1007',45,'Ashok Leyland','Active'),
(8,'MH12AB1008',38,'Tata Starbus','Maintenance'),
(9,'MH12AB1009',34,'Eicher Bus','Active'),
(10,'MH12AB1010',36,'Tata Ultra','Active');


LOCK TABLES `SHUTTLE` WRITE;
/*!40000 ALTER TABLE `SHUTTLE` DISABLE KEYS */;
/*!40000 ALTER TABLE `SHUTTLE` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `STOP`
--

DROP TABLE IF EXISTS `STOP`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `STOP` (
  `StopID` int NOT NULL AUTO_INCREMENT,
  `StopName` varchar(100) NOT NULL,
  `Latitude` decimal(10,8) NOT NULL,
  `Longitude` decimal(11,8) NOT NULL,
  PRIMARY KEY (`StopID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `STOP`

INSERT INTO Stop (StopID, StopName, Latitude, Longitude) VALUES
(1,'Main Gate',19.0760,72.8777),
(2,'Market',19.0770,72.8780),
(3,'Signal Point',19.0780,72.8790),
(4,'City Center',19.0790,72.8800),
(5,'Railway Station',19.0800,72.8810),
(6,'Airport',19.0810,72.8820),
(7,'Mall',19.0820,72.8830),
(8,'Tech Park',19.0830,72.8840),
(9,'Hospital',19.0840,72.8850),
(10,'Metro',19.0850,72.8860);


LOCK TABLES `STOP` WRITE;
/*!40000 ALTER TABLE `STOP` DISABLE KEYS */;
/*!40000 ALTER TABLE `STOP` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `TICKET`
--

DROP TABLE IF EXISTS `TICKET`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `TICKET` (
  `TicketID` int NOT NULL AUTO_INCREMENT,
  `BookingID` int NOT NULL,
  `QRCode` varchar(255) NOT NULL,
  `VerifiedAt` datetime DEFAULT NULL,
  `IsVerified` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`TicketID`),
  KEY `BookingID` (`BookingID`),
  CONSTRAINT `TICKET_ibfk_1` FOREIGN KEY (`BookingID`) REFERENCES `BOOKING` (`BookingID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `TICKET`
--
INSERT INTO Ticket (TicketID, BookingID, QRCode, VerifiedAt, IsVerified) VALUES
(1,1,'QR001',NOW(),1),
(2,2,'QR002',NOW(),1),
(3,3,'QR003',NOW(),1),
(4,4,'QR004',NULL,0),
(5,5,'QR005',NOW(),1),
(6,6,'QR006',NOW(),1),
(7,7,'QR007',NOW(),1),
(8,8,'QR008',NOW(),1),
(9,9,'QR009',NOW(),1),
(10,10,'QR010',NULL,0);


LOCK TABLES `TICKET` WRITE;
/*!40000 ALTER TABLE `TICKET` DISABLE KEYS */;
/*!40000 ALTER TABLE `TICKET` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `TRIP`
--

DROP TABLE IF EXISTS `TRIP`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `TRIP` (
  `TripID` int NOT NULL AUTO_INCREMENT,
  `ScheduleID` int NOT NULL,
  `Date` date NOT NULL,
  `ActualStart` datetime DEFAULT NULL,
  `ActualEnd` datetime DEFAULT NULL,
  `Status` varchar(20) DEFAULT 'Scheduled',
  PRIMARY KEY (`TripID`),
  KEY `ScheduleID` (`ScheduleID`),
  CONSTRAINT `TRIP_ibfk_1` FOREIGN KEY (`ScheduleID`) REFERENCES `SCHEDULE` (`ScheduleID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `TRIP`
--
INSERT INTO Trip (TripID, ScheduleID, Date, ActualStart, ActualEnd, Status) VALUES
(1,1,'2026-02-15','08:05:00','08:32:00','Completed'),
(2,2,'2026-02-15','09:02:00','09:50:00','Completed'),
(3,3,'2026-02-16','10:05:00','11:05:00','Completed'),
(4,4,'2026-02-16','11:02:00','11:33:00','Completed'),
(5,5,'2026-02-17','12:05:00','12:42:00','Completed'),
(6,6,'2026-02-17','13:03:00','13:38:00','Completed'),
(7,7,'2026-02-18','14:02:00','14:27:00','Completed'),
(8,8,'2026-02-18','15:04:00','15:32:00','Completed'),
(9,9,'2026-02-19','16:05:00','16:55:00','Completed'),
(10,10,'2026-02-19','17:02:00','17:45:00','Completed');

LOCK TABLES `TRIP` WRITE;
/*!40000 ALTER TABLE `TRIP` DISABLE KEYS */;
/*!40000 ALTER TABLE `TRIP` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'shuttle_system'
--

--
-- Dumping routines for database 'shuttle_system'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-15  2:04:09
