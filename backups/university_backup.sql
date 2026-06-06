-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: university_management
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `course`
--

DROP TABLE IF EXISTS `course`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `course` (
  `course_id` int(11) NOT NULL AUTO_INCREMENT,
  `course_code` varchar(20) NOT NULL,
  `course_name` varchar(150) NOT NULL,
  `credits` int(11) NOT NULL CHECK (`credits` > 0),
  `department_id` int(11) NOT NULL,
  `lecturer_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`course_id`),
  UNIQUE KEY `course_code` (`course_code`),
  KEY `lecturer_id` (`lecturer_id`),
  KEY `idx_course_dept_lecturer` (`department_id`,`lecturer_id`),
  KEY `idx_course_name` (`course_name`),
  CONSTRAINT `course_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`) ON UPDATE CASCADE,
  CONSTRAINT `course_ibfk_2` FOREIGN KEY (`lecturer_id`) REFERENCES `lecturer` (`lecturer_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course`
--

LOCK TABLES `course` WRITE;
/*!40000 ALTER TABLE `course` DISABLE KEYS */;
INSERT INTO `course` VALUES (1,'CS101','Introduction to Programming',4,1,1,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(2,'CS201','Data Structures and Algorithms',4,1,2,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(3,'PHY101','Classical Mechanics',3,2,3,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(4,'MATH101','Calculus I',4,3,7,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(5,'MECH201','Thermodynamics',4,4,4,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(6,'ACCT101','Financial Accounting',3,6,5,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(7,'HIST201','Modern African History',3,8,6,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(8,'ENG101','English Composition',3,9,NULL,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(9,'EDU101','Foundations of Education',3,10,10,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(10,'CS301','Database Systems',4,1,1,'2026-06-05 17:34:09','2026-06-05 17:34:09');
/*!40000 ALTER TABLE `course` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `department`
--

DROP TABLE IF EXISTS `department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `department` (
  `department_id` int(11) NOT NULL AUTO_INCREMENT,
  `department_name` varchar(100) NOT NULL,
  `faculty_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`department_id`),
  UNIQUE KEY `uk_department_faculty` (`department_name`,`faculty_id`),
  KEY `idx_dept_faculty` (`faculty_id`,`department_name`),
  CONSTRAINT `department_ibfk_1` FOREIGN KEY (`faculty_id`) REFERENCES `faculty` (`faculty_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `department`
--

LOCK TABLES `department` WRITE;
/*!40000 ALTER TABLE `department` DISABLE KEYS */;
INSERT INTO `department` VALUES (1,'Computer Science',1,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(2,'Physics',1,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(3,'Mathematics',1,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(4,'Mechanical Engineering',2,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(5,'Civil Engineering',2,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(6,'Accounting',3,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(7,'Finance',3,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(8,'History',4,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(9,'English Literature',4,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(10,'Education Management',5,'2026-06-05 17:34:09','2026-06-05 17:34:09');
/*!40000 ALTER TABLE `department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `enrollment`
--

DROP TABLE IF EXISTS `enrollment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `enrollment` (
  `enrollment_id` int(11) NOT NULL AUTO_INCREMENT,
  `student_id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `semester_id` int(11) NOT NULL,
  `enrollment_date` date DEFAULT curdate(),
  `status` enum('Active','Dropped','Completed') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`enrollment_id`),
  UNIQUE KEY `uk_student_course_semester` (`student_id`,`course_id`,`semester_id`),
  KEY `semester_id` (`semester_id`),
  KEY `idx_enrollment_student_semester` (`student_id`,`semester_id`,`status`),
  KEY `idx_enrollment_course_status` (`course_id`,`status`),
  CONSTRAINT `enrollment_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `enrollment_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `course` (`course_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `enrollment_ibfk_3` FOREIGN KEY (`semester_id`) REFERENCES `semester` (`semester_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `enrollment`
--

LOCK TABLES `enrollment` WRITE;
/*!40000 ALTER TABLE `enrollment` DISABLE KEYS */;
INSERT INTO `enrollment` VALUES (1,1,1,1,'2023-09-05','Completed','2026-06-05 17:34:10','2026-06-05 17:34:10'),(2,1,2,3,'2024-09-05','Active','2026-06-05 17:34:10','2026-06-05 17:34:10'),(3,2,1,1,'2023-09-06','Completed','2026-06-05 17:34:10','2026-06-05 17:34:10'),(4,3,3,2,'2024-01-20','Completed','2026-06-05 17:34:10','2026-06-05 17:34:10'),(5,4,4,1,'2023-09-10','Completed','2026-06-05 17:34:10','2026-06-05 17:34:10'),(6,5,5,4,'2025-01-20','Active','2026-06-05 17:34:10','2026-06-05 17:34:10'),(7,6,6,5,'2025-09-10','Active','2026-06-05 17:34:10','2026-06-05 17:34:10'),(8,7,7,3,'2024-09-08','Completed','2026-06-05 17:34:10','2026-06-05 17:34:10'),(9,8,8,2,'2024-01-25','Completed','2026-06-05 17:34:10','2026-06-05 17:34:10'),(10,9,9,1,'2023-09-12','Completed','2026-06-05 17:34:10','2026-06-05 17:34:10');
/*!40000 ALTER TABLE `enrollment` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_before_enrollment_insert` BEFORE INSERT ON `enrollment`
FOR EACH ROW
BEGIN
    DECLARE existing_count INT;

    SELECT COUNT(*) INTO existing_count
    FROM `enrollment`
    WHERE `student_id` = NEW.student_id
      AND `course_id` = NEW.course_id
      AND `semester_id` != NEW.semester_id;  -- Allow different semesters

    IF existing_count > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Student already enrolled in this course in another semester.';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `before_enrollment_insert`
BEFORE INSERT ON `enrollment`
FOR EACH ROW
BEGIN
    DECLARE existing INT;
    
    SELECT COUNT(*) INTO existing 
    FROM `enrollment` 
    WHERE `student_id` = NEW.student_id 
      AND `course_id` = NEW.course_id 
      AND `semester_id` = NEW.semester_id;
    
    IF existing > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Student is already enrolled in this course for the same semester.';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `before_enrollment_update`
BEFORE UPDATE ON `enrollment`
FOR EACH ROW
SET NEW.updated_at = CURRENT_TIMESTAMP */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_enrollment_update`
AFTER UPDATE ON `enrollment`
FOR EACH ROW
BEGIN
    IF OLD.status != NEW.status AND NEW.status = 'Dropped' THEN
        INSERT INTO `enrollment_log` 
            (`enrollment_id`, `student_id`, `course_id`, `semester_id`, `action`)
        VALUES 
            (NEW.enrollment_id, NEW.student_id, NEW.course_id, NEW.semester_id, 'DROPPED');
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `enrollment_log`
--

DROP TABLE IF EXISTS `enrollment_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `enrollment_log` (
  `log_id` int(11) NOT NULL AUTO_INCREMENT,
  `enrollment_id` int(11) DEFAULT NULL,
  `student_id` int(11) DEFAULT NULL,
  `course_id` int(11) DEFAULT NULL,
  `semester_id` int(11) DEFAULT NULL,
  `action` varchar(50) DEFAULT NULL,
  `action_date` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`log_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `enrollment_log`
--

LOCK TABLES `enrollment_log` WRITE;
/*!40000 ALTER TABLE `enrollment_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `enrollment_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `faculty`
--

DROP TABLE IF EXISTS `faculty`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `faculty` (
  `faculty_id` int(11) NOT NULL AUTO_INCREMENT,
  `faculty_name` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`faculty_id`),
  UNIQUE KEY `faculty_name` (`faculty_name`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `faculty`
--

LOCK TABLES `faculty` WRITE;
/*!40000 ALTER TABLE `faculty` DISABLE KEYS */;
INSERT INTO `faculty` VALUES (1,'Faculty of Science','2026-06-05 17:34:08','2026-06-05 17:34:08'),(2,'Faculty of Engineering','2026-06-05 17:34:08','2026-06-05 17:34:08'),(3,'Faculty of Business and Economics','2026-06-05 17:34:08','2026-06-05 17:34:08'),(4,'Faculty of Humanities and Social Sciences','2026-06-05 17:34:08','2026-06-05 17:34:08'),(5,'Faculty of Education','2026-06-05 17:34:08','2026-06-05 17:34:08'),(6,'Faculty of Law','2026-06-05 17:34:08','2026-06-05 17:34:08'),(7,'Faculty of Medicine and Health Sciences','2026-06-05 17:34:08','2026-06-05 17:34:08'),(8,'Faculty of Agriculture and Environmental Sciences','2026-06-05 17:34:08','2026-06-05 17:34:08'),(9,'Faculty of Arts and Design','2026-06-05 17:34:08','2026-06-05 17:34:08'),(10,'Faculty of Computing and Information Technology','2026-06-05 17:34:08','2026-06-05 17:34:08');
/*!40000 ALTER TABLE `faculty` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lecturer`
--

DROP TABLE IF EXISTS `lecturer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lecturer` (
  `lecturer_id` int(11) NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `department_id` int(11) NOT NULL,
  `title` varchar(50) DEFAULT NULL COMMENT 'e.g., Professor, Senior Lecturer, Assistant Lecturer',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`lecturer_id`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_lecturer_name` (`last_name`,`first_name`),
  KEY `idx_lecturer_dept_title` (`department_id`,`title`),
  CONSTRAINT `lecturer_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lecturer`
--

LOCK TABLES `lecturer` WRITE;
/*!40000 ALTER TABLE `lecturer` DISABLE KEYS */;
INSERT INTO `lecturer` VALUES (1,'Dr. Alice','Thompson','alice.thompson@university.edu','0711111111',1,'Professor','2026-06-05 17:34:09','2026-06-05 17:34:09'),(2,'Prof. Bob','Richardson','bob.richardson@university.edu','0722222222',1,'Senior Lecturer','2026-06-05 17:34:09','2026-06-05 17:34:09'),(3,'Dr. Carol','Davis','carol.davis@university.edu','0733333333',2,'Associate Professor','2026-06-05 17:34:09','2026-06-05 17:34:09'),(4,'Dr. Daniel','Evans','daniel.evans@university.edu','0744444444',4,'Senior Lecturer','2026-06-05 17:34:09','2026-06-05 17:34:09'),(5,'Prof. Emma','Wilson','emma.wilson@university.edu','0755555555',6,'Professor','2026-06-05 17:34:09','2026-06-05 17:34:09'),(6,'Dr. Frank','Moore','frank.moore@university.edu','0766666666',8,'Lecturer','2026-06-05 17:34:09','2026-06-05 17:34:09'),(7,'Dr. Grace','Lee','grace.lee@university.edu','0777777777',3,'Assistant Lecturer','2026-06-05 17:34:09','2026-06-05 17:34:09'),(8,'Prof. Henry','Clark','henry.clark@university.edu','0788888888',5,'Professor','2026-06-05 17:34:09','2026-06-05 17:34:09'),(9,'Dr. Ivy','Walker','ivy.walker@university.edu','0799999999',7,'Senior Lecturer','2026-06-05 17:34:09','2026-06-05 17:34:09'),(10,'Dr. Jack','Hall','jack.hall@university.edu','0700000000',10,'Lecturer','2026-06-05 17:34:09','2026-06-05 17:34:09');
/*!40000 ALTER TABLE `lecturer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `program`
--

DROP TABLE IF EXISTS `program`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `program` (
  `program_id` int(11) NOT NULL AUTO_INCREMENT,
  `program_name` varchar(150) NOT NULL,
  `department_id` int(11) NOT NULL,
  `duration` int(11) NOT NULL COMMENT 'Duration in years',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`program_id`),
  KEY `idx_program_dept_duration` (`department_id`,`duration`),
  CONSTRAINT `program_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `program`
--

LOCK TABLES `program` WRITE;
/*!40000 ALTER TABLE `program` DISABLE KEYS */;
INSERT INTO `program` VALUES (1,'BSc Computer Science',1,4,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(2,'BSc Physics',2,4,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(3,'BSc Mathematics',3,4,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(4,'BEng Mechanical Engineering',4,5,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(5,'BEng Civil Engineering',5,5,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(6,'BCom Accounting',6,4,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(7,'BCom Finance',7,4,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(8,'BA History',8,4,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(9,'BA English Literature',9,4,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(10,'BEd Education Management',10,4,'2026-06-05 17:34:09','2026-06-05 17:34:09');
/*!40000 ALTER TABLE `program` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `result`
--

DROP TABLE IF EXISTS `result`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `result` (
  `result_id` int(11) NOT NULL AUTO_INCREMENT,
  `enrollment_id` int(11) NOT NULL,
  `marks` decimal(5,2) NOT NULL CHECK (`marks` >= 0 and `marks` <= 100),
  `grade` char(2) DEFAULT NULL COMMENT 'e.g., A, B+, C, D, F',
  `grade_point` decimal(3,2) DEFAULT NULL,
  `remarks` varchar(100) DEFAULT NULL,
  `issued_date` date DEFAULT curdate(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`result_id`),
  UNIQUE KEY `enrollment_id` (`enrollment_id`),
  KEY `idx_result_marks_grade` (`marks`,`grade`),
  KEY `idx_result_enrollment_marks` (`enrollment_id`,`marks`),
  CONSTRAINT `result_ibfk_1` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollment` (`enrollment_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `result`
--

LOCK TABLES `result` WRITE;
/*!40000 ALTER TABLE `result` DISABLE KEYS */;
INSERT INTO `result` VALUES (1,1,85.50,'A',4.00,'Excellent performance','2026-06-05','2026-06-05 17:34:10'),(2,2,78.00,'B+',3.50,'Good','2026-06-05','2026-06-05 17:34:10'),(3,3,92.00,'A',4.00,'Outstanding','2026-06-05','2026-06-05 17:34:10'),(4,4,65.00,'C+',2.50,'Satisfactory','2026-06-05','2026-06-05 17:34:10'),(5,5,88.75,'A',4.00,'Very Good','2026-06-05','2026-06-05 17:34:10'),(6,6,72.50,'B',3.00,'Fair','2026-06-05','2026-06-05 17:34:10'),(7,7,81.00,'A-',3.70,'Good','2026-06-05','2026-06-05 17:34:10'),(8,8,95.00,'A',4.00,'Excellent','2026-06-05','2026-06-05 17:34:10'),(9,9,68.00,'B-',2.70,'Pass','2026-06-05','2026-06-05 17:34:10'),(10,10,90.25,'A',4.00,'Outstanding','2026-06-05','2026-06-05 17:34:10');
/*!40000 ALTER TABLE `result` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_before_result_insert` BEFORE INSERT ON `result`
FOR EACH ROW
BEGIN
    DECLARE v_grade CHAR(2);
    DECLARE v_gp DECIMAL(3,2);

    -- Calculate grade based on marks
    IF NEW.marks >= 85 THEN
        SET v_grade = 'A';
        SET v_gp = 4.00;
    ELSEIF NEW.marks >= 75 THEN
        SET v_grade = 'A-';
        SET v_gp = 3.70;
    ELSEIF NEW.marks >= 70 THEN
        SET v_grade = 'B+';
        SET v_gp = 3.50;
    ELSEIF NEW.marks >= 65 THEN
        SET v_grade = 'B';
        SET v_gp = 3.00;
    ELSEIF NEW.marks >= 60 THEN
        SET v_grade = 'B-';
        SET v_gp = 2.70;
    ELSEIF NEW.marks >= 55 THEN
        SET v_grade = 'C+';
        SET v_gp = 2.50;
    ELSEIF NEW.marks >= 50 THEN
        SET v_grade = 'C';
        SET v_gp = 2.00;
    ELSEIF NEW.marks >= 45 THEN
        SET v_grade = 'C-';
        SET v_gp = 1.70;
    ELSEIF NEW.marks >= 40 THEN
        SET v_grade = 'D';
        SET v_gp = 1.00;
    ELSE
        SET v_grade = 'F';
        SET v_gp = 0.00;
    END IF;

    SET NEW.grade = v_grade;
    SET NEW.grade_point = v_gp;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `before_result_insert`
BEFORE INSERT ON `result`
FOR EACH ROW
BEGIN
    IF NEW.marks >= 85 THEN
        SET NEW.grade = 'A', NEW.grade_point = 4.00;
    ELSEIF NEW.marks >= 80 THEN
        SET NEW.grade = 'A-', NEW.grade_point = 3.70;
    ELSEIF NEW.marks >= 75 THEN
        SET NEW.grade = 'B+', NEW.grade_point = 3.50;
    ELSEIF NEW.marks >= 70 THEN
        SET NEW.grade = 'B', NEW.grade_point = 3.00;
    ELSEIF NEW.marks >= 65 THEN
        SET NEW.grade = 'B-', NEW.grade_point = 2.70;
    ELSEIF NEW.marks >= 60 THEN
        SET NEW.grade = 'C+', NEW.grade_point = 2.50;
    ELSEIF NEW.marks >= 55 THEN
        SET NEW.grade = 'C', NEW.grade_point = 2.00;
    ELSEIF NEW.marks >= 50 THEN
        SET NEW.grade = 'C-', NEW.grade_point = 1.70;
    ELSEIF NEW.marks >= 45 THEN
        SET NEW.grade = 'D', NEW.grade_point = 1.00;
    ELSE
        SET NEW.grade = 'F', NEW.grade_point = 0.00;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_after_result_insert` AFTER INSERT ON `result`
FOR EACH ROW
BEGIN
    UPDATE `enrollment`
    SET `status` = 'Completed'
    WHERE `enrollment_id` = NEW.enrollment_id
      AND `status` = 'Active';
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `before_result_update`
BEFORE UPDATE ON `result`
FOR EACH ROW
BEGIN
    IF NEW.marks >= 85 THEN
        SET NEW.grade = 'A', NEW.grade_point = 4.00;
    ELSEIF NEW.marks >= 80 THEN
        SET NEW.grade = 'A-', NEW.grade_point = 3.70;
    ELSEIF NEW.marks >= 75 THEN
        SET NEW.grade = 'B+', NEW.grade_point = 3.50;
    ELSEIF NEW.marks >= 70 THEN
        SET NEW.grade = 'B', NEW.grade_point = 3.00;
    ELSEIF NEW.marks >= 65 THEN
        SET NEW.grade = 'B-', NEW.grade_point = 2.70;
    ELSEIF NEW.marks >= 60 THEN
        SET NEW.grade = 'C+', NEW.grade_point = 2.50;
    ELSEIF NEW.marks >= 55 THEN
        SET NEW.grade = 'C', NEW.grade_point = 2.00;
    ELSEIF NEW.marks >= 50 THEN
        SET NEW.grade = 'C-', NEW.grade_point = 1.70;
    ELSEIF NEW.marks >= 45 THEN
        SET NEW.grade = 'D', NEW.grade_point = 1.00;
    ELSE
        SET NEW.grade = 'F', NEW.grade_point = 0.00;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `semester`
--

DROP TABLE IF EXISTS `semester`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `semester` (
  `semester_id` int(11) NOT NULL AUTO_INCREMENT,
  `semester_name` varchar(50) NOT NULL,
  `academic_year` varchar(20) NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`semester_id`),
  UNIQUE KEY `uk_semester` (`semester_name`,`academic_year`),
  KEY `idx_semester_year` (`academic_year`,`semester_name`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `semester`
--

LOCK TABLES `semester` WRITE;
/*!40000 ALTER TABLE `semester` DISABLE KEYS */;
INSERT INTO `semester` VALUES (1,'Semester I','2023/2024','2023-09-01','2023-12-20','2026-06-05 17:34:09'),(2,'Semester II','2023/2024','2024-01-15','2024-04-30','2026-06-05 17:34:09'),(3,'Semester I','2024/2025','2024-09-01','2024-12-20','2026-06-05 17:34:09'),(4,'Semester II','2024/2025','2025-01-15','2025-04-30','2026-06-05 17:34:09'),(5,'Semester I','2025/2026','2025-09-01','2025-12-20','2026-06-05 17:34:09'),(6,'Semester II','2025/2026','2026-01-15','2026-04-30','2026-06-05 17:34:09'),(7,'Semester I','2026/2027','2026-09-01','2026-12-20','2026-06-05 17:34:09'),(8,'Semester II','2026/2027','2027-01-15','2027-04-30','2026-06-05 17:34:09'),(9,'Semester I','2022/2023','2022-09-01','2022-12-20','2026-06-05 17:34:09'),(10,'Semester II','2022/2023','2023-01-15','2023-04-30','2026-06-05 17:34:09');
/*!40000 ALTER TABLE `semester` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student`
--

DROP TABLE IF EXISTS `student`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `student` (
  `student_id` int(11) NOT NULL AUTO_INCREMENT,
  `registration_number` varchar(50) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `gender` enum('Male','Female','Other') NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `program_id` int(11) NOT NULL,
  `date_of_birth` date DEFAULT NULL,
  `admission_year` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`student_id`),
  UNIQUE KEY `registration_number` (`registration_number`),
  UNIQUE KEY `email` (`email`),
  KEY `program_id` (`program_id`),
  KEY `idx_student_name` (`last_name`,`first_name`),
  KEY `idx_student_admission_program` (`admission_year`,`program_id`),
  KEY `idx_student_gender_dob` (`gender`,`date_of_birth`),
  CONSTRAINT `student_ibfk_1` FOREIGN KEY (`program_id`) REFERENCES `program` (`program_id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student`
--

LOCK TABLES `student` WRITE;
/*!40000 ALTER TABLE `student` DISABLE KEYS */;
INSERT INTO `student` VALUES (1,'U20230001','John','Doe','Male','john.doe@university.edu','0711111111',1,'2002-05-15',2023,'2026-06-05 17:34:09','2026-06-06 09:15:24'),(2,'U20230002','Jane','Smith','Female','jane.smith@university.edu','0723456789',1,'2003-01-20',2023,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(3,'U20230003','Michael','Johnson','Male','michael.j@university.edu','0734567890',2,'2002-11-10',2023,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(4,'U20230004','Emily','Williams','Female','emily.w@university.edu','0745678901',3,'2003-03-05',2023,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(5,'U20230005','David','Brown','Male','david.b@university.edu','0756789012',4,'2001-08-25',2023,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(6,'U20230006','Sophia','Garcia','Female','sophia.g@university.edu','0767890123',5,'2002-07-12',2023,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(7,'U20230007','James','Wilson','Male','james.w@university.edu','0778901234',6,'2003-02-18',2023,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(8,'U20230008','Olivia','Martinez','Female','olivia.m@university.edu','0789012345',7,'2002-09-30',2023,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(9,'U20230009','Robert','Anderson','Male','robert.a@university.edu','0790123456',8,'2001-12-05',2023,'2026-06-05 17:34:09','2026-06-05 17:34:09'),(10,'U20230010','Isabella','Taylor','Female','isabella.t@university.edu','0701234567',9,'2003-06-22',2023,'2026-06-05 17:34:09','2026-06-05 17:34:09');
/*!40000 ALTER TABLE `student` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `before_student_update`
BEFORE UPDATE ON `student`
FOR EACH ROW
SET NEW.updated_at = CURRENT_TIMESTAMP */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Temporary table structure for view `vw_active_enrollments`
--

DROP TABLE IF EXISTS `vw_active_enrollments`;
/*!50001 DROP VIEW IF EXISTS `vw_active_enrollments`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `vw_active_enrollments` AS SELECT
 1 AS `enrollment_id`,
  1 AS `registration_number`,
  1 AS `student_name`,
  1 AS `course_code`,
  1 AS `course_name`,
  1 AS `semester_name`,
  1 AS `academic_year` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_course_details`
--

DROP TABLE IF EXISTS `vw_course_details`;
/*!50001 DROP VIEW IF EXISTS `vw_course_details`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `vw_course_details` AS SELECT
 1 AS `course_id`,
  1 AS `course_code`,
  1 AS `course_name`,
  1 AS `credits`,
  1 AS `department_name`,
  1 AS `faculty_name`,
  1 AS `lecturer_name`,
  1 AS `lecturer_title` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_course_enrollment_stats`
--

DROP TABLE IF EXISTS `vw_course_enrollment_stats`;
/*!50001 DROP VIEW IF EXISTS `vw_course_enrollment_stats`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `vw_course_enrollment_stats` AS SELECT
 1 AS `course_code`,
  1 AS `course_name`,
  1 AS `department_name`,
  1 AS `total_enrollments`,
  1 AS `results_recorded`,
  1 AS `average_score`,
  1 AS `highest_score` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_department_summary`
--

DROP TABLE IF EXISTS `vw_department_summary`;
/*!50001 DROP VIEW IF EXISTS `vw_department_summary`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `vw_department_summary` AS SELECT
 1 AS `department_id`,
  1 AS `department_name`,
  1 AS `faculty_name`,
  1 AS `total_programs`,
  1 AS `total_students`,
  1 AS `total_lecturers`,
  1 AS `total_courses` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_enrollment_details`
--

DROP TABLE IF EXISTS `vw_enrollment_details`;
/*!50001 DROP VIEW IF EXISTS `vw_enrollment_details`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `vw_enrollment_details` AS SELECT
 1 AS `enrollment_id`,
  1 AS `registration_number`,
  1 AS `student_name`,
  1 AS `course_code`,
  1 AS `course_name`,
  1 AS `semester_name`,
  1 AS `academic_year`,
  1 AS `enrollment_date`,
  1 AS `status`,
  1 AS `marks`,
  1 AS `grade`,
  1 AS `grade_point` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_lecturer_teaching_load`
--

DROP TABLE IF EXISTS `vw_lecturer_teaching_load`;
/*!50001 DROP VIEW IF EXISTS `vw_lecturer_teaching_load`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `vw_lecturer_teaching_load` AS SELECT
 1 AS `lecturer_id`,
  1 AS `lecturer_name`,
  1 AS `title`,
  1 AS `department_name`,
  1 AS `courses_taught`,
  1 AS `total_students` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_semester_performance`
--

DROP TABLE IF EXISTS `vw_semester_performance`;
/*!50001 DROP VIEW IF EXISTS `vw_semester_performance`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `vw_semester_performance` AS SELECT
 1 AS `semester_name`,
  1 AS `academic_year`,
  1 AS `total_enrollments`,
  1 AS `results_issued`,
  1 AS `average_marks`,
  1 AS `distinctions` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_student_details`
--

DROP TABLE IF EXISTS `vw_student_details`;
/*!50001 DROP VIEW IF EXISTS `vw_student_details`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `vw_student_details` AS SELECT
 1 AS `student_id`,
  1 AS `registration_number`,
  1 AS `full_name`,
  1 AS `gender`,
  1 AS `email`,
  1 AS `phone`,
  1 AS `program_name`,
  1 AS `department_name`,
  1 AS `faculty_name`,
  1 AS `admission_year`,
  1 AS `date_of_birth` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_student_performance_ranking`
--

DROP TABLE IF EXISTS `vw_student_performance_ranking`;
/*!50001 DROP VIEW IF EXISTS `vw_student_performance_ranking`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `vw_student_performance_ranking` AS SELECT
 1 AS `registration_number`,
  1 AS `student_name`,
  1 AS `program_name`,
  1 AS `cgpa`,
  1 AS `overall_rank` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_student_transcript`
--

DROP TABLE IF EXISTS `vw_student_transcript`;
/*!50001 DROP VIEW IF EXISTS `vw_student_transcript`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `vw_student_transcript` AS SELECT
 1 AS `registration_number`,
  1 AS `student_name`,
  1 AS `program_name`,
  1 AS `course_code`,
  1 AS `course_name`,
  1 AS `credits`,
  1 AS `academic_year`,
  1 AS `semester_name`,
  1 AS `marks`,
  1 AS `grade`,
  1 AS `grade_point`,
  1 AS `cgpa` */;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `vw_active_enrollments`
--

/*!50001 DROP VIEW IF EXISTS `vw_active_enrollments`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_active_enrollments` AS select `e`.`enrollment_id` AS `enrollment_id`,`s`.`registration_number` AS `registration_number`,concat(`s`.`first_name`,' ',`s`.`last_name`) AS `student_name`,`c`.`course_code` AS `course_code`,`c`.`course_name` AS `course_name`,`sem`.`semester_name` AS `semester_name`,`sem`.`academic_year` AS `academic_year` from (((`enrollment` `e` join `student` `s` on(`e`.`student_id` = `s`.`student_id`)) join `course` `c` on(`e`.`course_id` = `c`.`course_id`)) join `semester` `sem` on(`e`.`semester_id` = `sem`.`semester_id`)) where `e`.`status` = 'Active' */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_course_details`
--

/*!50001 DROP VIEW IF EXISTS `vw_course_details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_course_details` AS select `c`.`course_id` AS `course_id`,`c`.`course_code` AS `course_code`,`c`.`course_name` AS `course_name`,`c`.`credits` AS `credits`,`d`.`department_name` AS `department_name`,`f`.`faculty_name` AS `faculty_name`,concat(`l`.`first_name`,' ',`l`.`last_name`) AS `lecturer_name`,`l`.`title` AS `lecturer_title` from (((`course` `c` join `department` `d` on(`c`.`department_id` = `d`.`department_id`)) join `faculty` `f` on(`d`.`faculty_id` = `f`.`faculty_id`)) left join `lecturer` `l` on(`c`.`lecturer_id` = `l`.`lecturer_id`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_course_enrollment_stats`
--

/*!50001 DROP VIEW IF EXISTS `vw_course_enrollment_stats`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_course_enrollment_stats` AS select `c`.`course_code` AS `course_code`,`c`.`course_name` AS `course_name`,`d`.`department_name` AS `department_name`,count(`e`.`enrollment_id`) AS `total_enrollments`,count(`r`.`result_id`) AS `results_recorded`,round(avg(`r`.`marks`),2) AS `average_score`,max(`r`.`marks`) AS `highest_score` from (((`course` `c` join `department` `d` on(`c`.`department_id` = `d`.`department_id`)) left join `enrollment` `e` on(`c`.`course_id` = `e`.`course_id`)) left join `result` `r` on(`e`.`enrollment_id` = `r`.`enrollment_id`)) group by `c`.`course_id`,`c`.`course_code`,`c`.`course_name`,`d`.`department_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_department_summary`
--

/*!50001 DROP VIEW IF EXISTS `vw_department_summary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_department_summary` AS select `d`.`department_id` AS `department_id`,`d`.`department_name` AS `department_name`,`f`.`faculty_name` AS `faculty_name`,count(distinct `p`.`program_id`) AS `total_programs`,count(distinct `s`.`student_id`) AS `total_students`,count(distinct `l`.`lecturer_id`) AS `total_lecturers`,count(distinct `c`.`course_id`) AS `total_courses` from (((((`department` `d` join `faculty` `f` on(`d`.`faculty_id` = `f`.`faculty_id`)) left join `program` `p` on(`d`.`department_id` = `p`.`department_id`)) left join `student` `s` on(`p`.`program_id` = `s`.`program_id`)) left join `lecturer` `l` on(`d`.`department_id` = `l`.`department_id`)) left join `course` `c` on(`d`.`department_id` = `c`.`department_id`)) group by `d`.`department_id`,`d`.`department_name`,`f`.`faculty_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_enrollment_details`
--

/*!50001 DROP VIEW IF EXISTS `vw_enrollment_details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_enrollment_details` AS select `e`.`enrollment_id` AS `enrollment_id`,`s`.`registration_number` AS `registration_number`,concat(`s`.`first_name`,' ',`s`.`last_name`) AS `student_name`,`c`.`course_code` AS `course_code`,`c`.`course_name` AS `course_name`,`sem`.`semester_name` AS `semester_name`,`sem`.`academic_year` AS `academic_year`,`e`.`enrollment_date` AS `enrollment_date`,`e`.`status` AS `status`,`r`.`marks` AS `marks`,`r`.`grade` AS `grade`,`r`.`grade_point` AS `grade_point` from ((((`enrollment` `e` join `student` `s` on(`e`.`student_id` = `s`.`student_id`)) join `course` `c` on(`e`.`course_id` = `c`.`course_id`)) join `semester` `sem` on(`e`.`semester_id` = `sem`.`semester_id`)) left join `result` `r` on(`e`.`enrollment_id` = `r`.`enrollment_id`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_lecturer_teaching_load`
--

/*!50001 DROP VIEW IF EXISTS `vw_lecturer_teaching_load`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_lecturer_teaching_load` AS select `l`.`lecturer_id` AS `lecturer_id`,concat(`l`.`first_name`,' ',`l`.`last_name`) AS `lecturer_name`,`l`.`title` AS `title`,`d`.`department_name` AS `department_name`,count(distinct `c`.`course_id`) AS `courses_taught`,count(distinct `e`.`enrollment_id`) AS `total_students` from (((`lecturer` `l` join `department` `d` on(`l`.`department_id` = `d`.`department_id`)) left join `course` `c` on(`l`.`lecturer_id` = `c`.`lecturer_id`)) left join `enrollment` `e` on(`c`.`course_id` = `e`.`course_id`)) group by `l`.`lecturer_id`,`l`.`first_name`,`l`.`last_name`,`l`.`title`,`d`.`department_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_semester_performance`
--

/*!50001 DROP VIEW IF EXISTS `vw_semester_performance`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_semester_performance` AS select `sem`.`semester_name` AS `semester_name`,`sem`.`academic_year` AS `academic_year`,count(`e`.`enrollment_id`) AS `total_enrollments`,count(`r`.`result_id`) AS `results_issued`,round(avg(`r`.`marks`),2) AS `average_marks`,count(case when `r`.`grade` in ('A','A-') then 1 end) AS `distinctions` from ((`semester` `sem` left join `enrollment` `e` on(`sem`.`semester_id` = `e`.`semester_id`)) left join `result` `r` on(`e`.`enrollment_id` = `r`.`enrollment_id`)) group by `sem`.`semester_id`,`sem`.`semester_name`,`sem`.`academic_year` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_student_details`
--

/*!50001 DROP VIEW IF EXISTS `vw_student_details`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_student_details` AS select `s`.`student_id` AS `student_id`,`s`.`registration_number` AS `registration_number`,concat(`s`.`first_name`,' ',`s`.`last_name`) AS `full_name`,`s`.`gender` AS `gender`,`s`.`email` AS `email`,`s`.`phone` AS `phone`,`p`.`program_name` AS `program_name`,`d`.`department_name` AS `department_name`,`f`.`faculty_name` AS `faculty_name`,`s`.`admission_year` AS `admission_year`,`s`.`date_of_birth` AS `date_of_birth` from (((`student` `s` join `program` `p` on(`s`.`program_id` = `p`.`program_id`)) join `department` `d` on(`p`.`department_id` = `d`.`department_id`)) join `faculty` `f` on(`d`.`faculty_id` = `f`.`faculty_id`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_student_performance_ranking`
--

/*!50001 DROP VIEW IF EXISTS `vw_student_performance_ranking`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_student_performance_ranking` AS select `s`.`registration_number` AS `registration_number`,concat(`s`.`first_name`,' ',`s`.`last_name`) AS `student_name`,`p`.`program_name` AS `program_name`,round(avg(`r`.`grade_point`),2) AS `cgpa`,rank() over ( order by avg(`r`.`grade_point`) desc) AS `overall_rank` from (((`student` `s` join `program` `p` on(`s`.`program_id` = `p`.`program_id`)) join `enrollment` `e` on(`s`.`student_id` = `e`.`student_id`)) join `result` `r` on(`e`.`enrollment_id` = `r`.`enrollment_id`)) group by `s`.`student_id`,`s`.`registration_number`,`s`.`first_name`,`s`.`last_name`,`p`.`program_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_student_transcript`
--

/*!50001 DROP VIEW IF EXISTS `vw_student_transcript`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_student_transcript` AS select `s`.`registration_number` AS `registration_number`,concat(`s`.`first_name`,' ',`s`.`last_name`) AS `student_name`,`p`.`program_name` AS `program_name`,`c`.`course_code` AS `course_code`,`c`.`course_name` AS `course_name`,`c`.`credits` AS `credits`,`sem`.`academic_year` AS `academic_year`,`sem`.`semester_name` AS `semester_name`,`r`.`marks` AS `marks`,`r`.`grade` AS `grade`,`r`.`grade_point` AS `grade_point`,round(avg(`r`.`grade_point`) over ( partition by `s`.`student_id`),2) AS `cgpa` from (((((`student` `s` join `program` `p` on(`s`.`program_id` = `p`.`program_id`)) join `enrollment` `e` on(`s`.`student_id` = `e`.`student_id`)) join `course` `c` on(`e`.`course_id` = `c`.`course_id`)) join `semester` `sem` on(`e`.`semester_id` = `sem`.`semester_id`)) left join `result` `r` on(`e`.`enrollment_id` = `r`.`enrollment_id`)) order by `s`.`registration_number`,`sem`.`academic_year`,`sem`.`semester_name` */;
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

-- Dump completed on 2026-06-06 10:37:07
