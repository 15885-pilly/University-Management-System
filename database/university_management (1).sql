-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 06, 2026 at 12:10 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `university_management`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_enroll_student` (IN `p_student_id` INT, IN `p_course_id` INT, IN `p_semester_id` INT)   BEGIN
    DECLARE v_count INT;
    
    SELECT COUNT(*) INTO v_count 
    FROM enrollment 
    WHERE student_id = p_student_id 
      AND course_id = p_course_id 
      AND semester_id = p_semester_id;
    
    IF v_count = 0 THEN
        INSERT INTO enrollment (student_id, course_id, semester_id)
        VALUES (p_student_id, p_course_id, p_semester_id);
        
        SELECT 'Enrollment successful' AS message;
    ELSE
        SELECT 'Student already enrolled in this course for this semester' AS message;
    END IF;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_record_result` (IN `p_enrollment_id` INT, IN `p_marks` DECIMAL(5,2))   BEGIN
    DECLARE v_grade CHAR(2);
    DECLARE v_gp DECIMAL(3,2);
    
    -- Calculate grade and grade point (you can adjust thresholds)
    CASE
        WHEN p_marks >= 80 THEN SET v_grade = 'A', v_gp = 4.00;
        WHEN p_marks >= 75 THEN SET v_grade = 'A-', v_gp = 3.70;
        WHEN p_marks >= 70 THEN SET v_grade = 'B+', v_gp = 3.50;
        WHEN p_marks >= 65 THEN SET v_grade = 'B', v_gp = 3.00;
        WHEN p_marks >= 60 THEN SET v_grade = 'B-', v_gp = 2.70;
        WHEN p_marks >= 50 THEN SET v_grade = 'C+', v_gp = 2.30;
        WHEN p_marks >= 45 THEN SET v_grade = 'C', v_gp = 2.00;
        WHEN p_marks >= 40 THEN SET v_grade = 'D', v_gp = 1.00;
        ELSE SET v_grade = 'F', v_gp = 0.00;
    END CASE;

    INSERT INTO result (enrollment_id, marks, grade, grade_point)
    VALUES (p_enrollment_id, p_marks, v_grade, v_gp)
    ON DUPLICATE KEY UPDATE 
        marks = p_marks,
        grade = v_grade,
        grade_point = v_gp;
        
    SELECT 'Result recorded successfully' AS message;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_register_student` (IN `p_reg_no` VARCHAR(50), IN `p_fname` VARCHAR(50), IN `p_lname` VARCHAR(50), IN `p_gender` ENUM('Male','Female','Other'), IN `p_email` VARCHAR(100), IN `p_phone` VARCHAR(20), IN `p_program_id` INT, IN `p_dob` DATE, IN `p_admission_year` INT)   BEGIN
    INSERT INTO student (registration_number, first_name, last_name, gender, email, 
                        phone, program_id, date_of_birth, admission_year)
    VALUES (p_reg_no, p_fname, p_lname, p_gender, p_email, p_phone, 
            p_program_id, p_dob, p_admission_year);
    
    SELECT LAST_INSERT_ID() AS new_student_id;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `course`
--

CREATE TABLE `course` (
  `course_id` int(11) NOT NULL,
  `course_code` varchar(20) NOT NULL,
  `course_name` varchar(150) NOT NULL,
  `credits` int(11) NOT NULL CHECK (`credits` > 0),
  `department_id` int(11) NOT NULL,
  `lecturer_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `course`
--

INSERT INTO `course` (`course_id`, `course_code`, `course_name`, `credits`, `department_id`, `lecturer_id`, `created_at`, `updated_at`) VALUES
(1, 'CS101', 'Introduction to Programming', 4, 1, 1, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(2, 'CS201', 'Data Structures and Algorithms', 4, 1, 2, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(3, 'PHY101', 'Classical Mechanics', 3, 2, 3, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(4, 'MATH101', 'Calculus I', 4, 3, 7, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(5, 'MECH201', 'Thermodynamics', 4, 4, 4, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(6, 'ACCT101', 'Financial Accounting', 3, 6, 5, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(7, 'HIST201', 'Modern African History', 3, 8, 6, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(8, 'ENG101', 'English Composition', 3, 9, NULL, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(9, 'EDU101', 'Foundations of Education', 3, 10, 10, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(10, 'CS301', 'Database Systems', 4, 1, 1, '2026-06-05 17:34:09', '2026-06-05 17:34:09');

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

CREATE TABLE `department` (
  `department_id` int(11) NOT NULL,
  `department_name` varchar(100) NOT NULL,
  `faculty_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `department`
--

INSERT INTO `department` (`department_id`, `department_name`, `faculty_id`, `created_at`, `updated_at`) VALUES
(1, 'Computer Science', 1, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(2, 'Physics', 1, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(3, 'Mathematics', 1, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(4, 'Mechanical Engineering', 2, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(5, 'Civil Engineering', 2, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(6, 'Accounting', 3, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(7, 'Finance', 3, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(8, 'History', 4, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(9, 'English Literature', 4, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(10, 'Education Management', 5, '2026-06-05 17:34:09', '2026-06-05 17:34:09');

-- --------------------------------------------------------

--
-- Table structure for table `enrollment`
--

CREATE TABLE `enrollment` (
  `enrollment_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `semester_id` int(11) NOT NULL,
  `enrollment_date` date DEFAULT curdate(),
  `status` enum('Active','Dropped','Completed') DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `enrollment`
--

INSERT INTO `enrollment` (`enrollment_id`, `student_id`, `course_id`, `semester_id`, `enrollment_date`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, '2023-09-05', 'Completed', '2026-06-05 17:34:10', '2026-06-05 17:34:10'),
(2, 1, 2, 3, '2024-09-05', 'Active', '2026-06-05 17:34:10', '2026-06-05 17:34:10'),
(3, 2, 1, 1, '2023-09-06', 'Completed', '2026-06-05 17:34:10', '2026-06-05 17:34:10'),
(4, 3, 3, 2, '2024-01-20', 'Completed', '2026-06-05 17:34:10', '2026-06-05 17:34:10'),
(5, 4, 4, 1, '2023-09-10', 'Completed', '2026-06-05 17:34:10', '2026-06-05 17:34:10'),
(6, 5, 5, 4, '2025-01-20', 'Active', '2026-06-05 17:34:10', '2026-06-05 17:34:10'),
(7, 6, 6, 5, '2025-09-10', 'Active', '2026-06-05 17:34:10', '2026-06-05 17:34:10'),
(8, 7, 7, 3, '2024-09-08', 'Completed', '2026-06-05 17:34:10', '2026-06-05 17:34:10'),
(9, 8, 8, 2, '2024-01-25', 'Completed', '2026-06-05 17:34:10', '2026-06-05 17:34:10'),
(10, 9, 9, 1, '2023-09-12', 'Completed', '2026-06-05 17:34:10', '2026-06-05 17:34:10');

--
-- Triggers `enrollment`
--
DELIMITER $$
CREATE TRIGGER `after_enrollment_update` AFTER UPDATE ON `enrollment` FOR EACH ROW BEGIN
    IF OLD.status != NEW.status AND NEW.status = 'Dropped' THEN
        INSERT INTO `enrollment_log` 
            (`enrollment_id`, `student_id`, `course_id`, `semester_id`, `action`)
        VALUES 
            (NEW.enrollment_id, NEW.student_id, NEW.course_id, NEW.semester_id, 'DROPPED');
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `before_enrollment_insert` BEFORE INSERT ON `enrollment` FOR EACH ROW BEGIN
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
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `before_enrollment_update` BEFORE UPDATE ON `enrollment` FOR EACH ROW SET NEW.updated_at = CURRENT_TIMESTAMP
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_before_enrollment_insert` BEFORE INSERT ON `enrollment` FOR EACH ROW BEGIN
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
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `enrollment_log`
--

CREATE TABLE `enrollment_log` (
  `log_id` int(11) NOT NULL,
  `enrollment_id` int(11) DEFAULT NULL,
  `student_id` int(11) DEFAULT NULL,
  `course_id` int(11) DEFAULT NULL,
  `semester_id` int(11) DEFAULT NULL,
  `action` varchar(50) DEFAULT NULL,
  `action_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faculty`
--

CREATE TABLE `faculty` (
  `faculty_id` int(11) NOT NULL,
  `faculty_name` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `faculty`
--

INSERT INTO `faculty` (`faculty_id`, `faculty_name`, `created_at`, `updated_at`) VALUES
(1, 'Faculty of Science', '2026-06-05 17:34:08', '2026-06-05 17:34:08'),
(2, 'Faculty of Engineering', '2026-06-05 17:34:08', '2026-06-05 17:34:08'),
(3, 'Faculty of Business and Economics', '2026-06-05 17:34:08', '2026-06-05 17:34:08'),
(4, 'Faculty of Humanities and Social Sciences', '2026-06-05 17:34:08', '2026-06-05 17:34:08'),
(5, 'Faculty of Education', '2026-06-05 17:34:08', '2026-06-05 17:34:08'),
(6, 'Faculty of Law', '2026-06-05 17:34:08', '2026-06-05 17:34:08'),
(7, 'Faculty of Medicine and Health Sciences', '2026-06-05 17:34:08', '2026-06-05 17:34:08'),
(8, 'Faculty of Agriculture and Environmental Sciences', '2026-06-05 17:34:08', '2026-06-05 17:34:08'),
(9, 'Faculty of Arts and Design', '2026-06-05 17:34:08', '2026-06-05 17:34:08'),
(10, 'Faculty of Computing and Information Technology', '2026-06-05 17:34:08', '2026-06-05 17:34:08');

-- --------------------------------------------------------

--
-- Table structure for table `grade_scale`
--

CREATE TABLE `grade_scale` (
  `grade` char(2) NOT NULL,
  `min_marks` decimal(5,2) DEFAULT NULL,
  `max_marks` decimal(5,2) DEFAULT NULL,
  `grade_point` decimal(3,2) DEFAULT NULL,
  `description` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `grade_scale`
--

INSERT INTO `grade_scale` (`grade`, `min_marks`, `max_marks`, `grade_point`, `description`) VALUES
('A', 85.00, 100.00, 4.00, 'Excellent'),
('A-', 80.00, 84.99, 3.70, 'Very Good'),
('B', 70.00, 74.99, 3.00, 'Fairly Good'),
('B+', 75.00, 79.99, 3.50, 'Good'),
('B-', 65.00, 69.99, 2.70, 'Satisfactory'),
('C', 55.00, 59.99, 2.00, 'Pass'),
('C+', 60.00, 64.99, 2.50, 'Average'),
('C-', 50.00, 54.99, 1.70, 'Marginal Pass'),
('D', 45.00, 49.99, 1.00, 'Weak Pass'),
('F', 0.00, 44.99, 0.00, 'Fail');

-- --------------------------------------------------------

--
-- Table structure for table `lecturer`
--

CREATE TABLE `lecturer` (
  `lecturer_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `department_id` int(11) NOT NULL,
  `title` varchar(50) DEFAULT NULL COMMENT 'e.g., Professor, Senior Lecturer, Assistant Lecturer',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lecturer`
--

INSERT INTO `lecturer` (`lecturer_id`, `first_name`, `last_name`, `email`, `phone`, `department_id`, `title`, `created_at`, `updated_at`) VALUES
(1, 'Dr. Alice', 'Thompson', 'alice.thompson@university.edu', '0711111111', 1, 'Professor', '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(2, 'Prof. Bob', 'Richardson', 'bob.richardson@university.edu', '0722222222', 1, 'Senior Lecturer', '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(3, 'Dr. Carol', 'Davis', 'carol.davis@university.edu', '0733333333', 2, 'Associate Professor', '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(4, 'Dr. Daniel', 'Evans', 'daniel.evans@university.edu', '0744444444', 4, 'Senior Lecturer', '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(5, 'Prof. Emma', 'Wilson', 'emma.wilson@university.edu', '0755555555', 6, 'Professor', '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(6, 'Dr. Frank', 'Moore', 'frank.moore@university.edu', '0766666666', 8, 'Lecturer', '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(7, 'Dr. Grace', 'Lee', 'grace.lee@university.edu', '0777777777', 3, 'Assistant Lecturer', '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(8, 'Prof. Henry', 'Clark', 'henry.clark@university.edu', '0788888888', 5, 'Professor', '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(9, 'Dr. Ivy', 'Walker', 'ivy.walker@university.edu', '0799999999', 7, 'Senior Lecturer', '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(10, 'Dr. Jack', 'Hall', 'jack.hall@university.edu', '0700000000', 10, 'Lecturer', '2026-06-05 17:34:09', '2026-06-05 17:34:09');

-- --------------------------------------------------------

--
-- Table structure for table `program`
--

CREATE TABLE `program` (
  `program_id` int(11) NOT NULL,
  `program_name` varchar(150) NOT NULL,
  `department_id` int(11) NOT NULL,
  `duration` int(11) NOT NULL COMMENT 'Duration in years',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `program`
--

INSERT INTO `program` (`program_id`, `program_name`, `department_id`, `duration`, `created_at`, `updated_at`) VALUES
(1, 'BSc Computer Science', 1, 4, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(2, 'BSc Physics', 2, 4, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(3, 'BSc Mathematics', 3, 4, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(4, 'BEng Mechanical Engineering', 4, 5, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(5, 'BEng Civil Engineering', 5, 5, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(6, 'BCom Accounting', 6, 4, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(7, 'BCom Finance', 7, 4, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(8, 'BA History', 8, 4, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(9, 'BA English Literature', 9, 4, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(10, 'BEd Education Management', 10, 4, '2026-06-05 17:34:09', '2026-06-05 17:34:09');

-- --------------------------------------------------------

--
-- Table structure for table `result`
--

CREATE TABLE `result` (
  `result_id` int(11) NOT NULL,
  `enrollment_id` int(11) NOT NULL,
  `marks` decimal(5,2) NOT NULL CHECK (`marks` >= 0 and `marks` <= 100),
  `grade` char(2) DEFAULT NULL COMMENT 'e.g., A, B+, C, D, F',
  `grade_point` decimal(3,2) DEFAULT NULL,
  `remarks` varchar(100) DEFAULT NULL,
  `issued_date` date DEFAULT curdate(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `result`
--

INSERT INTO `result` (`result_id`, `enrollment_id`, `marks`, `grade`, `grade_point`, `remarks`, `issued_date`, `created_at`) VALUES
(1, 1, 85.50, 'A', 4.00, 'Excellent performance', '2026-06-05', '2026-06-05 17:34:10'),
(2, 2, 78.00, 'B+', 3.50, 'Good', '2026-06-05', '2026-06-05 17:34:10'),
(3, 3, 92.00, 'A', 4.00, 'Outstanding', '2026-06-05', '2026-06-05 17:34:10'),
(4, 4, 65.00, 'C+', 2.50, 'Satisfactory', '2026-06-05', '2026-06-05 17:34:10'),
(5, 5, 88.75, 'A', 4.00, 'Very Good', '2026-06-05', '2026-06-05 17:34:10'),
(6, 6, 72.50, 'B', 3.00, 'Fair', '2026-06-05', '2026-06-05 17:34:10'),
(7, 7, 81.00, 'A-', 3.70, 'Good', '2026-06-05', '2026-06-05 17:34:10'),
(8, 8, 95.00, 'A', 4.00, 'Excellent', '2026-06-05', '2026-06-05 17:34:10'),
(9, 9, 68.00, 'B-', 2.70, 'Pass', '2026-06-05', '2026-06-05 17:34:10'),
(10, 10, 90.25, 'A', 4.00, 'Outstanding', '2026-06-05', '2026-06-05 17:34:10');

--
-- Triggers `result`
--
DELIMITER $$
CREATE TRIGGER `before_result_insert` BEFORE INSERT ON `result` FOR EACH ROW BEGIN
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
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `before_result_update` BEFORE UPDATE ON `result` FOR EACH ROW BEGIN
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
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_after_result_insert` AFTER INSERT ON `result` FOR EACH ROW BEGIN
    UPDATE `enrollment`
    SET `status` = 'Completed'
    WHERE `enrollment_id` = NEW.enrollment_id
      AND `status` = 'Active';
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_before_result_insert` BEFORE INSERT ON `result` FOR EACH ROW BEGIN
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
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `semester`
--

CREATE TABLE `semester` (
  `semester_id` int(11) NOT NULL,
  `semester_name` varchar(50) NOT NULL,
  `academic_year` varchar(20) NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `semester`
--

INSERT INTO `semester` (`semester_id`, `semester_name`, `academic_year`, `start_date`, `end_date`, `created_at`) VALUES
(1, 'Semester I', '2023/2024', '2023-09-01', '2023-12-20', '2026-06-05 17:34:09'),
(2, 'Semester II', '2023/2024', '2024-01-15', '2024-04-30', '2026-06-05 17:34:09'),
(3, 'Semester I', '2024/2025', '2024-09-01', '2024-12-20', '2026-06-05 17:34:09'),
(4, 'Semester II', '2024/2025', '2025-01-15', '2025-04-30', '2026-06-05 17:34:09'),
(5, 'Semester I', '2025/2026', '2025-09-01', '2025-12-20', '2026-06-05 17:34:09'),
(6, 'Semester II', '2025/2026', '2026-01-15', '2026-04-30', '2026-06-05 17:34:09'),
(7, 'Semester I', '2026/2027', '2026-09-01', '2026-12-20', '2026-06-05 17:34:09'),
(8, 'Semester II', '2026/2027', '2027-01-15', '2027-04-30', '2026-06-05 17:34:09'),
(9, 'Semester I', '2022/2023', '2022-09-01', '2022-12-20', '2026-06-05 17:34:09'),
(10, 'Semester II', '2022/2023', '2023-01-15', '2023-04-30', '2026-06-05 17:34:09');

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `student_id` int(11) NOT NULL,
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
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`student_id`, `registration_number`, `first_name`, `last_name`, `gender`, `email`, `phone`, `program_id`, `date_of_birth`, `admission_year`, `created_at`, `updated_at`) VALUES
(1, 'U20230001', 'John', 'Doe', 'Male', 'john.doe@university.edu', '0711111111', 1, '2002-05-15', 2023, '2026-06-05 17:34:09', '2026-06-06 09:15:24'),
(2, 'U20230002', 'Jane', 'Smith', 'Female', 'jane.smith@university.edu', '0723456789', 1, '2003-01-20', 2023, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(3, 'U20230003', 'Michael', 'Johnson', 'Male', 'michael.j@university.edu', '0734567890', 2, '2002-11-10', 2023, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(4, 'U20230004', 'Emily', 'Williams', 'Female', 'emily.w@university.edu', '0745678901', 3, '2003-03-05', 2023, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(5, 'U20230005', 'David', 'Brown', 'Male', 'david.b@university.edu', '0756789012', 4, '2001-08-25', 2023, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(6, 'U20230006', 'Sophia', 'Garcia', 'Female', 'sophia.g@university.edu', '0767890123', 5, '2002-07-12', 2023, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(7, 'U20230007', 'James', 'Wilson', 'Male', 'james.w@university.edu', '0778901234', 6, '2003-02-18', 2023, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(8, 'U20230008', 'Olivia', 'Martinez', 'Female', 'olivia.m@university.edu', '0789012345', 7, '2002-09-30', 2023, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(9, 'U20230009', 'Robert', 'Anderson', 'Male', 'robert.a@university.edu', '0790123456', 8, '2001-12-05', 2023, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(10, 'U20230010', 'Isabella', 'Taylor', 'Female', 'isabella.t@university.edu', '0701234567', 9, '2003-06-22', 2023, '2026-06-05 17:34:09', '2026-06-05 17:34:09'),
(11, 'U20260011', 'Grace', 'Nyambura', 'Female', 'grace.nyambura@university.edu', '0723456789', 1, '2004-08-12', 2026, '2026-06-06 09:54:13', '2026-06-06 09:54:13');

--
-- Triggers `student`
--
DELIMITER $$
CREATE TRIGGER `before_student_update` BEFORE UPDATE ON `student` FOR EACH ROW SET NEW.updated_at = CURRENT_TIMESTAMP
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_active_enrollments`
-- (See below for the actual view)
--
CREATE TABLE `vw_active_enrollments` (
`enrollment_id` int(11)
,`registration_number` varchar(50)
,`student_name` varchar(101)
,`course_code` varchar(20)
,`course_name` varchar(150)
,`semester_name` varchar(50)
,`academic_year` varchar(20)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_course_details`
-- (See below for the actual view)
--
CREATE TABLE `vw_course_details` (
`course_id` int(11)
,`course_code` varchar(20)
,`course_name` varchar(150)
,`credits` int(11)
,`department_name` varchar(100)
,`faculty_name` varchar(100)
,`lecturer_name` varchar(101)
,`lecturer_title` varchar(50)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_course_enrollment_stats`
-- (See below for the actual view)
--
CREATE TABLE `vw_course_enrollment_stats` (
`course_code` varchar(20)
,`course_name` varchar(150)
,`department_name` varchar(100)
,`total_enrollments` bigint(21)
,`results_recorded` bigint(21)
,`average_score` decimal(6,2)
,`highest_score` decimal(5,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_department_summary`
-- (See below for the actual view)
--
CREATE TABLE `vw_department_summary` (
`department_id` int(11)
,`department_name` varchar(100)
,`faculty_name` varchar(100)
,`total_programs` bigint(21)
,`total_students` bigint(21)
,`total_lecturers` bigint(21)
,`total_courses` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_enrollment_details`
-- (See below for the actual view)
--
CREATE TABLE `vw_enrollment_details` (
`enrollment_id` int(11)
,`registration_number` varchar(50)
,`student_name` varchar(101)
,`course_code` varchar(20)
,`course_name` varchar(150)
,`semester_name` varchar(50)
,`academic_year` varchar(20)
,`enrollment_date` date
,`status` enum('Active','Dropped','Completed')
,`marks` decimal(5,2)
,`grade` char(2)
,`grade_point` decimal(3,2)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_lecturer_teaching_load`
-- (See below for the actual view)
--
CREATE TABLE `vw_lecturer_teaching_load` (
`lecturer_id` int(11)
,`lecturer_name` varchar(101)
,`title` varchar(50)
,`department_name` varchar(100)
,`courses_taught` bigint(21)
,`total_students` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_semester_performance`
-- (See below for the actual view)
--
CREATE TABLE `vw_semester_performance` (
`semester_name` varchar(50)
,`academic_year` varchar(20)
,`total_enrollments` bigint(21)
,`results_issued` bigint(21)
,`average_marks` decimal(6,2)
,`distinctions` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_student_details`
-- (See below for the actual view)
--
CREATE TABLE `vw_student_details` (
`student_id` int(11)
,`registration_number` varchar(50)
,`full_name` varchar(101)
,`gender` enum('Male','Female','Other')
,`email` varchar(100)
,`phone` varchar(20)
,`program_name` varchar(150)
,`department_name` varchar(100)
,`faculty_name` varchar(100)
,`admission_year` int(11)
,`date_of_birth` date
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_student_performance_ranking`
-- (See below for the actual view)
--
CREATE TABLE `vw_student_performance_ranking` (
`registration_number` varchar(50)
,`student_name` varchar(101)
,`program_name` varchar(150)
,`cgpa` decimal(4,2)
,`overall_rank` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_student_transcript`
-- (See below for the actual view)
--
CREATE TABLE `vw_student_transcript` (
`registration_number` varchar(50)
,`student_name` varchar(101)
,`program_name` varchar(150)
,`course_code` varchar(20)
,`course_name` varchar(150)
,`credits` int(11)
,`academic_year` varchar(20)
,`semester_name` varchar(50)
,`marks` decimal(5,2)
,`grade` char(2)
,`grade_point` decimal(3,2)
,`cgpa` decimal(4,2)
);

-- --------------------------------------------------------

--
-- Structure for view `vw_active_enrollments`
--
DROP TABLE IF EXISTS `vw_active_enrollments`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_active_enrollments`  AS SELECT `e`.`enrollment_id` AS `enrollment_id`, `s`.`registration_number` AS `registration_number`, concat(`s`.`first_name`,' ',`s`.`last_name`) AS `student_name`, `c`.`course_code` AS `course_code`, `c`.`course_name` AS `course_name`, `sem`.`semester_name` AS `semester_name`, `sem`.`academic_year` AS `academic_year` FROM (((`enrollment` `e` join `student` `s` on(`e`.`student_id` = `s`.`student_id`)) join `course` `c` on(`e`.`course_id` = `c`.`course_id`)) join `semester` `sem` on(`e`.`semester_id` = `sem`.`semester_id`)) WHERE `e`.`status` = 'Active' ;

-- --------------------------------------------------------

--
-- Structure for view `vw_course_details`
--
DROP TABLE IF EXISTS `vw_course_details`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_course_details`  AS SELECT `c`.`course_id` AS `course_id`, `c`.`course_code` AS `course_code`, `c`.`course_name` AS `course_name`, `c`.`credits` AS `credits`, `d`.`department_name` AS `department_name`, `f`.`faculty_name` AS `faculty_name`, concat(`l`.`first_name`,' ',`l`.`last_name`) AS `lecturer_name`, `l`.`title` AS `lecturer_title` FROM (((`course` `c` join `department` `d` on(`c`.`department_id` = `d`.`department_id`)) join `faculty` `f` on(`d`.`faculty_id` = `f`.`faculty_id`)) left join `lecturer` `l` on(`c`.`lecturer_id` = `l`.`lecturer_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `vw_course_enrollment_stats`
--
DROP TABLE IF EXISTS `vw_course_enrollment_stats`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_course_enrollment_stats`  AS SELECT `c`.`course_code` AS `course_code`, `c`.`course_name` AS `course_name`, `d`.`department_name` AS `department_name`, count(`e`.`enrollment_id`) AS `total_enrollments`, count(`r`.`result_id`) AS `results_recorded`, round(avg(`r`.`marks`),2) AS `average_score`, max(`r`.`marks`) AS `highest_score` FROM (((`course` `c` join `department` `d` on(`c`.`department_id` = `d`.`department_id`)) left join `enrollment` `e` on(`c`.`course_id` = `e`.`course_id`)) left join `result` `r` on(`e`.`enrollment_id` = `r`.`enrollment_id`)) GROUP BY `c`.`course_id`, `c`.`course_code`, `c`.`course_name`, `d`.`department_name` ;

-- --------------------------------------------------------

--
-- Structure for view `vw_department_summary`
--
DROP TABLE IF EXISTS `vw_department_summary`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_department_summary`  AS SELECT `d`.`department_id` AS `department_id`, `d`.`department_name` AS `department_name`, `f`.`faculty_name` AS `faculty_name`, count(distinct `p`.`program_id`) AS `total_programs`, count(distinct `s`.`student_id`) AS `total_students`, count(distinct `l`.`lecturer_id`) AS `total_lecturers`, count(distinct `c`.`course_id`) AS `total_courses` FROM (((((`department` `d` join `faculty` `f` on(`d`.`faculty_id` = `f`.`faculty_id`)) left join `program` `p` on(`d`.`department_id` = `p`.`department_id`)) left join `student` `s` on(`p`.`program_id` = `s`.`program_id`)) left join `lecturer` `l` on(`d`.`department_id` = `l`.`department_id`)) left join `course` `c` on(`d`.`department_id` = `c`.`department_id`)) GROUP BY `d`.`department_id`, `d`.`department_name`, `f`.`faculty_name` ;

-- --------------------------------------------------------

--
-- Structure for view `vw_enrollment_details`
--
DROP TABLE IF EXISTS `vw_enrollment_details`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_enrollment_details`  AS SELECT `e`.`enrollment_id` AS `enrollment_id`, `s`.`registration_number` AS `registration_number`, concat(`s`.`first_name`,' ',`s`.`last_name`) AS `student_name`, `c`.`course_code` AS `course_code`, `c`.`course_name` AS `course_name`, `sem`.`semester_name` AS `semester_name`, `sem`.`academic_year` AS `academic_year`, `e`.`enrollment_date` AS `enrollment_date`, `e`.`status` AS `status`, `r`.`marks` AS `marks`, `r`.`grade` AS `grade`, `r`.`grade_point` AS `grade_point` FROM ((((`enrollment` `e` join `student` `s` on(`e`.`student_id` = `s`.`student_id`)) join `course` `c` on(`e`.`course_id` = `c`.`course_id`)) join `semester` `sem` on(`e`.`semester_id` = `sem`.`semester_id`)) left join `result` `r` on(`e`.`enrollment_id` = `r`.`enrollment_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `vw_lecturer_teaching_load`
--
DROP TABLE IF EXISTS `vw_lecturer_teaching_load`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_lecturer_teaching_load`  AS SELECT `l`.`lecturer_id` AS `lecturer_id`, concat(`l`.`first_name`,' ',`l`.`last_name`) AS `lecturer_name`, `l`.`title` AS `title`, `d`.`department_name` AS `department_name`, count(distinct `c`.`course_id`) AS `courses_taught`, count(distinct `e`.`enrollment_id`) AS `total_students` FROM (((`lecturer` `l` join `department` `d` on(`l`.`department_id` = `d`.`department_id`)) left join `course` `c` on(`l`.`lecturer_id` = `c`.`lecturer_id`)) left join `enrollment` `e` on(`c`.`course_id` = `e`.`course_id`)) GROUP BY `l`.`lecturer_id`, `l`.`first_name`, `l`.`last_name`, `l`.`title`, `d`.`department_name` ;

-- --------------------------------------------------------

--
-- Structure for view `vw_semester_performance`
--
DROP TABLE IF EXISTS `vw_semester_performance`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_semester_performance`  AS SELECT `sem`.`semester_name` AS `semester_name`, `sem`.`academic_year` AS `academic_year`, count(`e`.`enrollment_id`) AS `total_enrollments`, count(`r`.`result_id`) AS `results_issued`, round(avg(`r`.`marks`),2) AS `average_marks`, count(case when `r`.`grade` in ('A','A-') then 1 end) AS `distinctions` FROM ((`semester` `sem` left join `enrollment` `e` on(`sem`.`semester_id` = `e`.`semester_id`)) left join `result` `r` on(`e`.`enrollment_id` = `r`.`enrollment_id`)) GROUP BY `sem`.`semester_id`, `sem`.`semester_name`, `sem`.`academic_year` ;

-- --------------------------------------------------------

--
-- Structure for view `vw_student_details`
--
DROP TABLE IF EXISTS `vw_student_details`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_student_details`  AS SELECT `s`.`student_id` AS `student_id`, `s`.`registration_number` AS `registration_number`, concat(`s`.`first_name`,' ',`s`.`last_name`) AS `full_name`, `s`.`gender` AS `gender`, `s`.`email` AS `email`, `s`.`phone` AS `phone`, `p`.`program_name` AS `program_name`, `d`.`department_name` AS `department_name`, `f`.`faculty_name` AS `faculty_name`, `s`.`admission_year` AS `admission_year`, `s`.`date_of_birth` AS `date_of_birth` FROM (((`student` `s` join `program` `p` on(`s`.`program_id` = `p`.`program_id`)) join `department` `d` on(`p`.`department_id` = `d`.`department_id`)) join `faculty` `f` on(`d`.`faculty_id` = `f`.`faculty_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `vw_student_performance_ranking`
--
DROP TABLE IF EXISTS `vw_student_performance_ranking`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_student_performance_ranking`  AS SELECT `s`.`registration_number` AS `registration_number`, concat(`s`.`first_name`,' ',`s`.`last_name`) AS `student_name`, `p`.`program_name` AS `program_name`, round(avg(`r`.`grade_point`),2) AS `cgpa`, rank() over ( order by avg(`r`.`grade_point`) desc) AS `overall_rank` FROM (((`student` `s` join `program` `p` on(`s`.`program_id` = `p`.`program_id`)) join `enrollment` `e` on(`s`.`student_id` = `e`.`student_id`)) join `result` `r` on(`e`.`enrollment_id` = `r`.`enrollment_id`)) GROUP BY `s`.`student_id`, `s`.`registration_number`, `s`.`first_name`, `s`.`last_name`, `p`.`program_name` ;

-- --------------------------------------------------------

--
-- Structure for view `vw_student_transcript`
--
DROP TABLE IF EXISTS `vw_student_transcript`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vw_student_transcript`  AS SELECT `s`.`registration_number` AS `registration_number`, concat(`s`.`first_name`,' ',`s`.`last_name`) AS `student_name`, `p`.`program_name` AS `program_name`, `c`.`course_code` AS `course_code`, `c`.`course_name` AS `course_name`, `c`.`credits` AS `credits`, `sem`.`academic_year` AS `academic_year`, `sem`.`semester_name` AS `semester_name`, `r`.`marks` AS `marks`, `r`.`grade` AS `grade`, `r`.`grade_point` AS `grade_point`, round(avg(`r`.`grade_point`) over ( partition by `s`.`student_id`),2) AS `cgpa` FROM (((((`student` `s` join `program` `p` on(`s`.`program_id` = `p`.`program_id`)) join `enrollment` `e` on(`s`.`student_id` = `e`.`student_id`)) join `course` `c` on(`e`.`course_id` = `c`.`course_id`)) join `semester` `sem` on(`e`.`semester_id` = `sem`.`semester_id`)) left join `result` `r` on(`e`.`enrollment_id` = `r`.`enrollment_id`)) ORDER BY `s`.`registration_number` ASC, `sem`.`academic_year` ASC, `sem`.`semester_name` ASC ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `course`
--
ALTER TABLE `course`
  ADD PRIMARY KEY (`course_id`),
  ADD UNIQUE KEY `course_code` (`course_code`),
  ADD KEY `lecturer_id` (`lecturer_id`),
  ADD KEY `idx_course_dept_lecturer` (`department_id`,`lecturer_id`),
  ADD KEY `idx_course_name` (`course_name`);

--
-- Indexes for table `department`
--
ALTER TABLE `department`
  ADD PRIMARY KEY (`department_id`),
  ADD UNIQUE KEY `uk_department_faculty` (`department_name`,`faculty_id`),
  ADD KEY `idx_dept_faculty` (`faculty_id`,`department_name`);

--
-- Indexes for table `enrollment`
--
ALTER TABLE `enrollment`
  ADD PRIMARY KEY (`enrollment_id`),
  ADD UNIQUE KEY `uk_student_course_semester` (`student_id`,`course_id`,`semester_id`),
  ADD KEY `semester_id` (`semester_id`),
  ADD KEY `idx_enrollment_student_semester` (`student_id`,`semester_id`,`status`),
  ADD KEY `idx_enrollment_course_status` (`course_id`,`status`);

--
-- Indexes for table `enrollment_log`
--
ALTER TABLE `enrollment_log`
  ADD PRIMARY KEY (`log_id`);

--
-- Indexes for table `faculty`
--
ALTER TABLE `faculty`
  ADD PRIMARY KEY (`faculty_id`),
  ADD UNIQUE KEY `faculty_name` (`faculty_name`);

--
-- Indexes for table `grade_scale`
--
ALTER TABLE `grade_scale`
  ADD PRIMARY KEY (`grade`);

--
-- Indexes for table `lecturer`
--
ALTER TABLE `lecturer`
  ADD PRIMARY KEY (`lecturer_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_lecturer_name` (`last_name`,`first_name`),
  ADD KEY `idx_lecturer_dept_title` (`department_id`,`title`);

--
-- Indexes for table `program`
--
ALTER TABLE `program`
  ADD PRIMARY KEY (`program_id`),
  ADD KEY `idx_program_dept_duration` (`department_id`,`duration`);

--
-- Indexes for table `result`
--
ALTER TABLE `result`
  ADD PRIMARY KEY (`result_id`),
  ADD UNIQUE KEY `enrollment_id` (`enrollment_id`),
  ADD KEY `idx_result_marks_grade` (`marks`,`grade`),
  ADD KEY `idx_result_enrollment_marks` (`enrollment_id`,`marks`);

--
-- Indexes for table `semester`
--
ALTER TABLE `semester`
  ADD PRIMARY KEY (`semester_id`),
  ADD UNIQUE KEY `uk_semester` (`semester_name`,`academic_year`),
  ADD KEY `idx_semester_year` (`academic_year`,`semester_name`);

--
-- Indexes for table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`student_id`),
  ADD UNIQUE KEY `registration_number` (`registration_number`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `program_id` (`program_id`),
  ADD KEY `idx_student_name` (`last_name`,`first_name`),
  ADD KEY `idx_student_admission_program` (`admission_year`,`program_id`),
  ADD KEY `idx_student_gender_dob` (`gender`,`date_of_birth`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `course`
--
ALTER TABLE `course`
  MODIFY `course_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `department`
--
ALTER TABLE `department`
  MODIFY `department_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `enrollment`
--
ALTER TABLE `enrollment`
  MODIFY `enrollment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `enrollment_log`
--
ALTER TABLE `enrollment_log`
  MODIFY `log_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faculty`
--
ALTER TABLE `faculty`
  MODIFY `faculty_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `lecturer`
--
ALTER TABLE `lecturer`
  MODIFY `lecturer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `program`
--
ALTER TABLE `program`
  MODIFY `program_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `result`
--
ALTER TABLE `result`
  MODIFY `result_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `semester`
--
ALTER TABLE `semester`
  MODIFY `semester_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `student`
--
ALTER TABLE `student`
  MODIFY `student_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `course`
--
ALTER TABLE `course`
  ADD CONSTRAINT `course_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `course_ibfk_2` FOREIGN KEY (`lecturer_id`) REFERENCES `lecturer` (`lecturer_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `department`
--
ALTER TABLE `department`
  ADD CONSTRAINT `department_ibfk_1` FOREIGN KEY (`faculty_id`) REFERENCES `faculty` (`faculty_id`) ON UPDATE CASCADE;

--
-- Constraints for table `enrollment`
--
ALTER TABLE `enrollment`
  ADD CONSTRAINT `enrollment_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `student` (`student_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `enrollment_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `course` (`course_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `enrollment_ibfk_3` FOREIGN KEY (`semester_id`) REFERENCES `semester` (`semester_id`) ON UPDATE CASCADE;

--
-- Constraints for table `lecturer`
--
ALTER TABLE `lecturer`
  ADD CONSTRAINT `lecturer_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`) ON UPDATE CASCADE;

--
-- Constraints for table `program`
--
ALTER TABLE `program`
  ADD CONSTRAINT `program_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`) ON UPDATE CASCADE;

--
-- Constraints for table `result`
--
ALTER TABLE `result`
  ADD CONSTRAINT `result_ibfk_1` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollment` (`enrollment_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `student`
--
ALTER TABLE `student`
  ADD CONSTRAINT `student_ibfk_1` FOREIGN KEY (`program_id`) REFERENCES `program` (`program_id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
