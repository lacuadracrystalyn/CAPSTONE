-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 07, 2025 at 03:53 AM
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
-- Database: `ehiremoko`
--

-- --------------------------------------------------------

--
-- Table structure for table `cl_user`
--

CREATE TABLE `cl_user` (
  `cl_id` int(11) NOT NULL,
  `userid` int(11) DEFAULT NULL,
  `cl_name` varchar(100) DEFAULT NULL,
  `cl_email` varchar(100) DEFAULT NULL,
  `no_posting` int(11) DEFAULT NULL,
  `status` enum('pending','active') DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cl_user`
--

INSERT INTO `cl_user` (`cl_id`, `userid`, `cl_name`, `cl_email`, `no_posting`, `status`) VALUES
(10, NULL, 'Dave Aldave', 'Dave@gmail.com', NULL, 'pending');

-- --------------------------------------------------------

--
-- Table structure for table `credential`
--

CREATE TABLE `credential` (
  `c_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `position` varchar(100) NOT NULL,
  `date` varchar(100) NOT NULL,
  `ref` varchar(255) NOT NULL,
  `c_desc` varchar(255) NOT NULL,
  `fl_name` varchar(255) NOT NULL,
  `status` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `credential`
--

INSERT INTO `credential` (`c_id`, `title`, `position`, `date`, `ref`, `c_desc`, `fl_name`, `status`) VALUES
(1, 'Smart Medication App', 'Backend Developer', 'Apr 10, 2025 to Apr 11, 2025', 'MediMind.com', 'A simple tracking and reminder app for medication.', '3', 'pending'),
(2, 'e-Commerce', 'UI/UX Designer', 'Apr 10, 2025 to May 01, 2025', 'Lindelog.com', 'A e-commerce website for a travel agency.', '3', 'approved'),
(3, '1234', '1234', 'Apr 10, 2025 to Apr 10, 2025', '1234', '1234', 'Denzel ', 'pending'),
(4, 'Website', 'Project Manager', 'Jan 06, 2025 to Dec 18, 2025', 'Lindelog.com', 'A Travel Agency Website', 'Nyokers ', 'approved');

-- --------------------------------------------------------

--
-- Table structure for table `em_business`
--

CREATE TABLE `em_business` (
  `em_bid` int(11) NOT NULL,
  `userid` int(11) NOT NULL,
  `em_name` varchar(100) NOT NULL,
  `business_name` varchar(100) DEFAULT NULL,
  `business_permit` varchar(255) DEFAULT NULL,
  `no_posting` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `em_business`
--

INSERT INTO `em_business` (`em_bid`, `userid`, `em_name`, `business_name`, `business_permit`, `no_posting`) VALUES
(1, 13, 'Buena Massage Parlor', 'Buena Massage Parlor', NULL, 0),
(2, 25, 'Bernard Joseph', 'Bilatongs\' Barber Shop', NULL, 0),
(3, 26, 'Neuro Sama', 'Neurosama AI', NULL, 0),
(4, 23, 'Neuro AI', 'Neuro AI', NULL, 0),
(5, 31, 'Frankie Mercado', 'Frankie\'s Electronic Shop', NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `em_b_contact`
--

CREATE TABLE `em_b_contact` (
  `contact_id` int(11) NOT NULL,
  `em_bid` int(11) NOT NULL,
  `business_name` varchar(255) NOT NULL,
  `business_address` text NOT NULL,
  `business_contact` varchar(50) NOT NULL,
  `business_industry` varchar(100) NOT NULL,
  `business_yrs` varchar(50) NOT NULL,
  `business_about` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `lat` decimal(10,8) DEFAULT NULL,
  `lng` decimal(11,8) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `em_b_contact`
--

INSERT INTO `em_b_contact` (`contact_id`, `em_bid`, `business_name`, `business_address`, `business_contact`, `business_industry`, `business_yrs`, `business_about`, `created_at`, `updated_at`, `lat`, `lng`) VALUES
(1, 1, 'Buena Massage Parlor', 'Brgy. Sta. Cruz', '09208997312', 'Beauty & Personal Care', '8 years', '', '2025-09-18 14:58:03', '2025-11-04 18:20:30', 14.57909500, 121.17619500),
(2, 4, 'Neuro AI', 'Neuro UK', 'Neuro', 'Technology', '5', '', '2025-11-06 07:09:09', '2025-11-06 13:23:06', 14.62249700, 121.18302700);

-- --------------------------------------------------------

--
-- Table structure for table `em_user`
--

CREATE TABLE `em_user` (
  `em_id` int(11) NOT NULL,
  `userid` int(11) NOT NULL,
  `em_type` enum('individual','business') NOT NULL,
  `em_name` varchar(100) NOT NULL,
  `em_email` varchar(100) NOT NULL,
  `em_verify` enum('unverified','verified') DEFAULT 'unverified',
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `em_profile_pic` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `em_user`
--

INSERT INTO `em_user` (`em_id`, `userid`, `em_type`, `em_name`, `em_email`, `em_verify`, `status`, `em_profile_pic`) VALUES
(1, 13, 'business', 'Joshua Buena', 'JBuena@gmai.com', 'verified', 'pending', 'em_joshua__profile.jpg'),
(2, 14, 'individual', 'Glengpord Pastorfried', 'GlenPastor@gmail.com', 'unverified', 'pending', NULL),
(3, 20, 'individual', '', '', 'unverified', 'pending', 'em_yohan__profile.jpg'),
(4, 21, 'individual', '', '', 'unverified', 'pending', NULL),
(6, 23, 'individual', 'Charle Salilig', 'charle@gmail.com', 'unverified', '', 'em_charle__profile.png'),
(7, 24, 'individual', 'Hannah Grace', 'HGrace@gmail.com', 'unverified', 'pending', NULL),
(8, 25, 'business', 'Bernard Joseph', 'BBarberShop@gmail.com', 'unverified', 'pending', NULL),
(9, 26, 'business', 'Neuro Sama', 'neuro@gmail.com', 'unverified', 'pending', NULL),
(10, 29, 'individual', 'Chrisitan Bustos', 'bustos@gmail.com', 'unverified', 'approved', NULL),
(11, 31, 'business', 'Frankie Mercado', 'FEShop@gmail.com', 'unverified', 'approved', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `fl_skills`
--

CREATE TABLE `fl_skills` (
  `skill_id` int(11) NOT NULL,
  `userid` int(11) NOT NULL,
  `skill_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fl_skills`
--

INSERT INTO `fl_skills` (`skill_id`, `userid`, `skill_name`) VALUES
(2, 11, 'Graphic Designer'),
(1, 11, 'Web Developer'),
(3, 17, 'Manicurist'),
(12, 19, 'Aircon Technician'),
(14, 19, 'Laundry Service'),
(11, 19, 'Manicurist'),
(13, 19, 'Solar Panel Installer'),
(15, 32, 'Carpenter'),
(17, 32, 'Handyman'),
(16, 32, 'Mason'),
(18, 33, 'Barber'),
(19, 33, 'Electrician'),
(20, 33, 'Plumber');

-- --------------------------------------------------------

--
-- Table structure for table `fl_user`
--

CREATE TABLE `fl_user` (
  `fl_id` int(11) NOT NULL,
  `userid` int(11) DEFAULT NULL,
  `fl_name` varchar(100) DEFAULT NULL,
  `fl_email` varchar(100) DEFAULT NULL,
  `status` enum('pending','active') DEFAULT 'pending',
  `fl_cont_no` varchar(20) DEFAULT NULL,
  `fl_address` text DEFAULT NULL,
  `fl_about_me` text DEFAULT NULL,
  `fl_hourly_rate` varchar(20) DEFAULT NULL,
  `fl_category` varchar(50) NOT NULL,
  `fl_profile_pic` varchar(255) DEFAULT NULL,
  `fl_exp` varchar(255) NOT NULL,
  `fl_edu_att` varchar(255) NOT NULL,
  `lat` decimal(10,8) DEFAULT NULL,
  `lng` decimal(11,8) DEFAULT NULL,
  `fl_exp_years` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fl_user`
--

INSERT INTO `fl_user` (`fl_id`, `userid`, `fl_name`, `fl_email`, `status`, `fl_cont_no`, `fl_address`, `fl_about_me`, `fl_hourly_rate`, `fl_category`, `fl_profile_pic`, `fl_exp`, `fl_edu_att`, `lat`, `lng`, `fl_exp_years`) VALUES
(12, 11, 'Nyokers ', 'Nyokers52@gmail.com', 'active', '09208997276', 'Brgy. Bagong Nayon', 'nyokers__about_me.txt', '600', '', NULL, 'nyokers__exp.txt', 'nyokers__educ_att.txt', 14.61590400, 121.17074500, 0),
(18, 17, 'Adrian ', 'AAnguit@gmail.com', 'active', NULL, 'Brgy. Bagon Nayon', 'adrian__about_me.txt', '50', '', NULL, '', '', NULL, NULL, 0),
(19, 19, 'jem ', 'jemcal@gmail.com', 'active', NULL, 'Dela Paz', 'jem__about_me.txt', '1000', '', 'jem__profile.jpg', '', '', NULL, NULL, 0),
(28, 28, 'Chrisitan Bustos', 'lei@gmail.com', 'active', '09453959683', NULL, NULL, NULL, 'manicurist', NULL, 'entry', 'high_school', NULL, NULL, 0),
(30, 30, 'Checki Kiko', 'cheki@gmail.com', 'active', '09', '', NULL, '0', 'makeup_artist', NULL, 'entry', 'high_school', NULL, NULL, 0),
(32, 32, 'Vincent Camontoy', 'VCamontoy@gmail.com', 'active', '09356786767', NULL, NULL, NULL, 'Carpenter', NULL, 'entry', 'high_school', NULL, NULL, 0),
(33, 33, 'Enric Luiz', 'EnricL@gmail.com', 'active', '09691236767', NULL, NULL, NULL, 'Barber', NULL, 'entry', 'high_school', NULL, NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `id_verifications`
--

CREATE TABLE `id_verifications` (
  `id` int(11) NOT NULL,
  `userid` int(11) NOT NULL,
  `id_type` varchar(50) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `verification_status` enum('pending','approved','rejected') DEFAULT 'pending',
  `submitted_at` datetime NOT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `reviewer_notes` text DEFAULT NULL,
  `ocr_status` enum('pending','ocr_verified','manual_review','failed') DEFAULT 'pending',
  `ocr_confidence` int(11) DEFAULT 0,
  `scanned_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `id_verifications`
--

INSERT INTO `id_verifications` (`id`, `userid`, `id_type`, `file_path`, `verification_status`, `submitted_at`, `reviewed_at`, `reviewer_notes`, `ocr_status`, `ocr_confidence`, `scanned_at`) VALUES
(1, 13, '', '', 'approved', '2025-09-18 15:39:40', NULL, NULL, 'pending', 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `job_id` int(11) NOT NULL,
  `job_title` varchar(255) NOT NULL,
  `job_pos` varchar(100) NOT NULL,
  `place` varchar(100) NOT NULL,
  `salary` int(11) NOT NULL,
  `date_post` varchar(30) NOT NULL,
  `avail_until` varchar(30) NOT NULL,
  `cl_name` varchar(255) NOT NULL,
  `status` varchar(15) NOT NULL,
  `job_type` varchar(100) NOT NULL,
  `job_desc` varchar(255) NOT NULL,
  `job_mode` varchar(10) NOT NULL,
  `job_class` varchar(20) NOT NULL,
  `job_details` varchar(50) NOT NULL,
  `lat` decimal(10,8) DEFAULT NULL,
  `lng` decimal(11,8) DEFAULT NULL,
  `min_experience` int(11) DEFAULT 0,
  `max_freelancers` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jobs`
--

INSERT INTO `jobs` (`job_id`, `job_title`, `job_pos`, `place`, `salary`, `date_post`, `avail_until`, `cl_name`, `status`, `job_type`, `job_desc`, `job_mode`, `job_class`, `job_details`, `lat`, `lng`, `min_experience`, `max_freelancers`) VALUES
(1, 'eHireMoko', 'Frontend Developer', 'Brgy. Bagong Nayon', 20000, '2025-04-10', '2025-04-17', 'Dave', 'pending', 'Full-time', 'a simple job seeking platform', '', '', '', 14.58625700, 121.15734100, 0, 1),
(2, 'Sharing', 'Project Manager', 'Brgy. San Isidro', 25000, '2025-04-10', '2025-04-17', 'Dave', 'pending', 'Temporary', 'A e-commerce website for tutorials', '', '', '', NULL, NULL, 0, 1),
(6, 'LF: Kaholding hands', 'Tagahawak ng Kamay', 'Bagong Nayon', 10000, '2025-06-07', '2025-06-30', 'Joshua', 'approved', 'Contract', 'pls bigyan niyo na ako ng kaholding hands', 'On-site', 'Labor', 'LF__Kaholding_hands_details.txt', 14.57909500, 121.17619500, 0, 1),
(7, 'Pumapatay ng daga', 'Exterminator', 'Cupang', 4000, '2025-05-31', '2025-06-07', 'Joshua', 'approved', 'Temporary', 'Madaming daga', 'On-site', 'pest_control', '', 14.57645100, 121.18515000, 0, 1),
(8, 'Carpenter', 'General', 'Dela Paz', 1000, '2025-09-17', '2025-10-01', 'Charle', 'approved', 'Contract', 'Carpentry Carpprpr\r\n\r\n\r\nResponsibilities:\r\npenter car\r\n\r\n\r\nSkills:\r\n- Carpenter', 'On-site', 'Carpentry', '', NULL, NULL, 0, 1),
(9, 'Manicurist', 'General', 'Dela Paz', 500, '2025-09-17', '2025-10-01', 'Charle', 'approved', 'One-time', 'Manicuristaerszx\r\n\r\n\r\nResponsibilities:\r\nMagmamanicure lang naman\r\n\r\n\r\nSkills:\r\n- Manicurist', 'On-site', 'Cleaning', '', NULL, NULL, 0, 1),
(10, 'Solar Panel installer', 'General', 'Dela Paz', 25000, '2025-09-17', '2025-10-01', 'Charle', 'approved', 'One-time', 'Nag-iinstall ng solar panel\r\n\r\n\r\nResponsibilities:\r\nJust installing the solar panel\r\n\r\n\r\nSkills:\r\n- Solar Panel Installer', 'On-site', 'Electrical', '', NULL, NULL, 0, 1),
(11, 'Skilled Barber', 'Skilled Worker', 'Bagong Nayon', 500, '2025-11-10', '2026-01-30', 'Joshua', 'approved', 'Full-time', 'I&#39;m looking for an experienced barber for my family-owned barber shop.\r\n\r\n\r\nResponsibilities:\r\nHead barber\r\n\r\n\r\nSkills:\r\n- Barber', 'On-site', 'Skilled Trades', '', NULL, NULL, 0, 1);

-- --------------------------------------------------------

--
-- Table structure for table `job_app`
--

CREATE TABLE `job_app` (
  `app_id` int(11) NOT NULL,
  `job_id` int(11) NOT NULL,
  `freelancer_id` int(11) NOT NULL,
  `employer_id` int(11) NOT NULL,
  `app_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `job_status` enum('available','unavailable','completed') DEFAULT 'available',
  `employer_approved` tinyint(1) DEFAULT 0,
  `job_completed` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `job_app`
--

INSERT INTO `job_app` (`app_id`, `job_id`, `freelancer_id`, `employer_id`, `app_date`, `job_status`, `employer_approved`, `job_completed`) VALUES
(1, 6, 11, 13, '2025-09-17 09:10:56', 'completed', 1, 1),
(2, 8, 19, 23, '2025-09-17 14:11:20', 'completed', 1, 1),
(4, 7, 11, 13, '2025-09-18 14:23:36', 'available', 1, 0),
(5, 9, 28, 23, '2025-11-06 10:03:34', 'available', 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `job_skills`
--

CREATE TABLE `job_skills` (
  `id` int(11) NOT NULL,
  `job_id` int(11) NOT NULL,
  `skill_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `job_skills`
--

INSERT INTO `job_skills` (`id`, `job_id`, `skill_name`) VALUES
(1, 1, 'Frontend Development'),
(2, 1, 'Web Development'),
(3, 1, 'JavaScript'),
(4, 6, 'Customer Service'),
(5, 7, 'Pest Control'),
(6, 8, 'Carpentry'),
(7, 8, 'Woodworking'),
(8, 9, 'Manicure'),
(9, 9, 'Nail Care'),
(10, 10, 'Solar Installation'),
(11, 10, 'Electrical'),
(12, 11, 'Barber'),
(13, 11, 'Hair Styling');

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `receiver_id` int(11) NOT NULL,
  `job_id` int(11) DEFAULT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `timestamp` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `sender_id`, `receiver_id`, `job_id`, `message`, `is_read`, `timestamp`) VALUES
(1, 11, 13, 7, 'Hello, I\'m interested in your job posting: Pumapatay ng daga', 1, '2025-09-15 16:36:42'),
(2, 11, 13, 7, 'asdawadaw', 1, '2025-09-15 16:36:48'),
(7, 11, 13, NULL, 'asdawa', 1, '2025-09-15 16:42:41'),
(8, 11, 13, NULL, 'pano pag nag chat ako', 1, '2025-09-15 16:42:49'),
(9, 13, 11, NULL, 'ok po', 1, '2025-09-15 16:42:52'),
(10, 11, 13, NULL, 'per', 1, '2025-09-15 16:43:33'),
(11, 13, 11, NULL, 'wag longlong ha?', 1, '2025-09-15 16:43:47'),
(12, 11, 13, NULL, 'ok po bawal po', 1, '2025-09-15 16:44:07'),
(13, 13, 11, NULL, 'wag', 1, '2025-09-15 16:44:15'),
(14, 11, 13, 7, 'pri gutu trabahu', 1, '2025-09-15 16:44:48'),
(15, 13, 11, NULL, 'oki pu', 1, '2025-09-15 16:44:59'),
(16, 13, 17, NULL, 'Hello, I\'m interested in your services', 0, '2025-09-16 21:43:24'),
(17, 13, 17, NULL, 'Hello, I\'m interested in your services', 0, '2025-09-16 21:43:27'),
(18, 13, 17, NULL, 'Hello, I\'m interested in your services', 0, '2025-09-16 21:43:30'),
(19, 13, 17, NULL, 'Hello, I\'m interested in your services', 0, '2025-09-16 21:43:31'),
(20, 13, 17, NULL, 'Hello, I\'m interested in your services', 0, '2025-09-16 21:43:36'),
(21, 13, 17, NULL, 'hello', 0, '2025-09-16 21:43:36'),
(22, 13, 17, NULL, 'Hello, I\'m interested in your services', 0, '2025-09-16 21:46:09'),
(23, 13, 17, NULL, 'Hello, I\'m interested in your services', 0, '2025-09-16 21:46:12'),
(24, 13, 17, NULL, 'asdaw', 0, '2025-09-16 22:09:53'),
(25, 13, 19, NULL, 'Hello, I\'m interested in your services', 1, '2025-09-16 22:36:29'),
(26, 13, 19, NULL, 'asdawa', 1, '2025-09-16 22:36:33'),
(27, 13, 19, NULL, 'asdaw', 1, '2025-09-16 22:49:21'),
(28, 24, 11, NULL, 'Hello, I\'m interested in your services', 0, '2025-09-16 22:49:42'),
(29, 24, 11, NULL, 'asdawa', 0, '2025-09-16 22:49:44'),
(30, 24, 17, NULL, 'Hello, I\'m interested in your services', 0, '2025-09-16 22:49:48'),
(31, 24, 19, NULL, 'Hello, I\'m interested in your services', 1, '2025-09-16 22:50:03'),
(32, 25, 19, NULL, 'Hello, I\'m interested in your services', 1, '2025-09-16 22:52:16'),
(33, 25, 17, NULL, 'Hello, I\'m interested in your services', 0, '2025-09-16 22:52:22'),
(34, 25, 19, NULL, 'awdaw', 1, '2025-09-16 23:02:24'),
(35, 25, 19, NULL, 'asdwada', 1, '2025-09-16 23:02:28'),
(36, 19, 13, NULL, 'hello', 1, '2025-09-17 19:33:19'),
(37, 19, 17, NULL, 'Hello, I\'m interested in your services', 0, '2025-09-17 19:36:12'),
(38, 26, 19, NULL, 'Hello, I\'m interested in your services', 1, '2025-09-17 20:03:53'),
(39, 26, 19, NULL, 'hello', 1, '2025-09-17 20:03:57'),
(40, 19, 23, 8, 'Hello, I\'m interested in your job posting: Carpenter', 1, '2025-09-17 21:33:55'),
(41, 19, 23, NULL, 'hello', 1, '2025-09-17 21:34:12'),
(42, 19, 23, 8, 'New application for your job: Carpenter from jem', 1, '2025-09-17 22:11:20'),
(43, 23, 19, 8, 'Your application for Carpenter has been approved.', 1, '2025-09-17 22:22:45'),
(44, 23, 17, NULL, 'Hello, I\'m interested in your services', 0, '2025-09-18 11:35:54'),
(45, 23, 17, NULL, 'nice', 0, '2025-09-18 11:35:57'),
(46, 23, 19, NULL, 'jnjnjn', 1, '2025-09-18 11:36:18'),
(47, 23, 19, 8, 'Your job Carpenter has been marked as completed.', 1, '2025-09-18 11:37:26'),
(48, 23, 19, NULL, 'ok', 1, '2025-09-18 11:51:23'),
(49, 23, 19, NULL, 'tnx', 1, '2025-09-18 11:51:27'),
(50, 11, 13, NULL, 'hello', 1, '2025-09-18 21:09:30'),
(51, 11, 13, 7, 'New application for your job: Pumapatay ng daga from Nyokers', 1, '2025-09-18 21:40:56'),
(52, 13, 11, NULL, 'Hello Nyokers Nyokers! Your application for \"Pumapatay ng daga\" has been approved. Your interview is scheduled for: September 20, 2025. Please be on time. Failure to attend may result in termination of your application.', 1, '2025-09-18 22:22:50'),
(53, 13, 11, NULL, 'Hello Nyokers Nyokers! Unfortunately, your application for \"Pumapatay ng daga\" has been terminated. This may be due to failure to attend the interview or not meeting our requirements.', 1, '2025-09-18 22:23:23'),
(54, 11, 13, 7, 'New application for your job: Pumapatay ng daga from Nyokers', 1, '2025-09-18 22:23:36'),
(55, 13, 11, NULL, 'Hello Nyokers Nyokers! Your application for \"Pumapatay ng daga\" has been approved. Your interview is scheduled for: September 27, 2025. Please be on time. Failure to attend may result in termination of your application.', 1, '2025-09-18 22:24:27'),
(56, 13, 13, 11, 'Your job was posted successfully: Skilled Barber', 0, '2025-11-04 23:18:37'),
(57, 23, 19, NULL, 'test', 0, '2025-11-06 15:07:37'),
(58, 28, 23, 9, 'New application for your job: Manicurist from Chrisitan', 1, '2025-11-06 18:03:34');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `notif_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `link` varchar(255) DEFAULT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`notif_id`, `user_id`, `message`, `link`, `is_read`, `created_at`) VALUES
(1, 11, 'Your application for  has been approved!', 'freelancer-dashboard.php', 1, '2025-09-17 09:13:52'),
(2, 11, 'Your job  has been marked as completed!', 'freelancer-dashboard.php', 1, '2025-09-17 09:17:18');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `userid` int(11) NOT NULL,
  `type` varchar(20) NOT NULL,
  `fname` varchar(50) NOT NULL,
  `lname` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(11) NOT NULL,
  `pass` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('pending','active','suspended') DEFAULT 'pending',
  `experience_level` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`userid`, `type`, `fname`, `lname`, `email`, `phone`, `pass`, `created_at`, `status`, `experience_level`) VALUES
(1, 'freelancer', 'John Denzel ', 'Aldave', 'Denzel@gmail.com', '09208997312', '$2y$10$9PO0TImBZwcemGgOP1XHJuaCcrghbXsimbKQUekWzZd23xORd8AWa', '2025-04-07 19:38:00', 'pending', 0),
(2, 'admin', 'admin', 'admin', 'admin@gmail.com', '09208997312', '$2y$10$RMicouFUeFh1p0YLw0gIPOPVkvJUSaJl00AXydfJJenqKGyOIQ0Ma', '2025-04-07 19:40:24', 'active', 0),
(3, 'freelancer', 'Denzel', 'Aldave', 'aldave@gmail.com', '09208997312', '$2y$10$MomzhwI1DjGAbAX8Bx1eeuBTTjJiAxi7jukE953KGuvyp0y8kOM.m', '2025-04-09 03:23:55', 'active', 0),
(9, 'freelancer', 'John Denzel', 'Aldave', 'honeybunch523420@gmail.com', '09208997312', '$2y$10$wSlNaClrdvjnJajGEDA.TOMXpNUY5aGqYfTDM/qz5GVt0dszhoo9S', '2025-04-09 16:01:03', 'active', 0),
(11, 'freelancer', 'Nyokers', 'Nyokers', 'Nyokers52@gmail.com', '09208997276', '$2y$10$CuhqwcvrmD0GRB6t1i5aEO8cvPG58xkJns1TMA560N3LwOzqsiGky', '2025-05-14 06:49:27', 'active', 0),
(13, 'employer', 'Joshua', 'Buena', 'JBuena@gmai.com', '09208997312', '$2y$10$prpgXzLprU/OaAPknE8QO.FspuwFNw6fu0NfmFWYpFYrs4SlKxr0y', '2025-05-29 16:17:24', 'active', 0),
(14, 'employer', 'Glengpord', 'Pastorfried', 'GlenPastor@gmail.com', '09208997312', '$2y$10$oXW9K0pU8hVkxKSfcAJ2Xuj6L4mF4bIvmqWmYIGKG3zgw7soZQzwG', '2025-05-30 07:37:28', 'active', 0),
(17, 'freelancer', 'Adrian', 'Anguit', 'AAnguit@gmail.com', '09897654321', '$2y$10$qBiKjoLyG4xfJmx7j7eHgOsmN516mPe3gwxQJvJIwcA3txC0xDxfO', '2025-05-30 11:32:45', 'active', 0),
(19, 'freelancer', 'jem', 'cal', 'jemcal@gmail.com', '09605168367', '$2y$10$kfy511SfXTgpm5H/asFXUuwCnixkBDyEW20XfTu2k.riI/YxnANH.', '2025-05-30 12:48:24', 'active', 0),
(20, 'employer', 'yohan', 'talas', 'yohan@gmail.com', '1234696969', '$2y$10$Ga.XxTE1qTibkpjwcdh8DuZJtsEKkgPy0WJGhZq5nP7ccRcp0p4IK', '2025-05-30 13:16:49', 'active', 0),
(21, 'employer', 'migel', 'gavino', 'migel@gmail.com', '09765438091', '$2y$10$PGsdCHfNspOVji9vvZ57uekDcetE/j9uJ5XdPLpnpDz/GlHlypCjS', '2025-05-30 14:53:53', 'active', 0),
(23, 'employer', 'Charle', 'Salilig', 'charle@gmail.com', '09273426346', '$2y$10$fjkWFS7cjoz6KOCXcTeNl.1hbJhaDg0kvcovX6i6W/W60C5KIi2Q2', '2025-05-30 15:03:57', 'active', 0),
(24, 'employer', 'Hannah', 'Grace', 'HGrace@gmail.com', '09208997276', '$2y$10$vRr6Rc5FoqUoh2VZ8YD2gOS/qL2Hw54yec6vqbNCzVHLsMgYltmCy', '2025-09-11 12:50:40', 'active', 0),
(25, 'employer', 'Bernard', 'Joseph', 'BBarberShop@gmail.com', '09192847372', '$2y$10$Vx3CnIKBWTdmZTX1QrDTNOPBRSfhtM3oEkkakBRS9F6p3rdC7Khh6', '2025-09-11 12:53:20', 'active', 0),
(26, 'employer', 'Neuro', 'Sama', 'neuro@gmail.com', '09090900909', '$2y$10$hf15uCUFsl9oiNufWAW3KO9098UQZ51wLHmDD83RYlDLz3Mt2ru8O', '2025-09-12 15:00:07', 'active', 0),
(27, 'freelancer', 'Sam', 'Caleb', 'SCaleb@gmail.com', '09298997276', '$2y$10$i/zkPf7YvDojcOcRcF3rAethj442Z0/s295uxdhENx6TCJenqwqRe', '2025-10-26 05:30:07', 'active', 0),
(28, 'freelancer', 'Chrisitan', 'Bustos', 'lei@gmail.com', '09453959683', '$2y$10$7bH02kUnReSuID5HuoMzoONIc54JFzaFvP3/zZ1sLW8GV.z6gMRqG', '2025-11-06 10:00:43', 'active', 0),
(29, 'employer', 'Chrisitan', 'Bustos', 'bustos@gmail.com', '09453959683', '$2y$10$mYRUtvv.g4AX0d.6eaJPMOf.KGSfgTlyqzMa4VPYUyiq7YPTtBAjK', '2025-11-06 10:05:41', 'active', 0),
(30, 'freelancer', 'Checki', 'Kiko', 'cheki@gmail.com', '09', '$2y$10$i8Shv1gsHYa9BcgSfIY1Ae.CDeoQjooReBRvi8H25KoHtWGGJuT12', '2025-11-06 14:55:22', 'active', 0),
(31, 'employer', 'Frankie', 'Mercado', 'FEShop@gmail.com', '09193249878', '$2y$10$9fr1921NZ5ba53W.nQd1Ke4PSUR27qhcRkxVhpf0K43VnQHUck7y6', '2025-11-06 16:39:21', 'active', 0),
(32, 'freelancer', 'Vincent', 'Camontoy', 'VCamontoy@gmail.com', '09356786767', '$2y$10$XWxpOW5D1POycRpaPikoJ./5GmY5kI8IH7VnCEsiGD2Az.bZeyL/2', '2025-11-06 16:42:47', 'active', 0),
(33, 'freelancer', 'Enric', 'Luiz', 'EnricL@gmail.com', '09691236767', '$2y$10$T2S6sD4rgiu1UckN7qiBl.wFw6ImMhh.jmjWRpEBDC/eVFU.16ZNq', '2025-11-07 02:37:49', 'active', 0);

-- --------------------------------------------------------

--
-- Table structure for table `user_job_preferences`
--

CREATE TABLE `user_job_preferences` (
  `userid` bigint(20) NOT NULL,
  `job_type` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cl_user`
--
ALTER TABLE `cl_user`
  ADD PRIMARY KEY (`cl_id`),
  ADD KEY `userid` (`userid`);

--
-- Indexes for table `credential`
--
ALTER TABLE `credential`
  ADD PRIMARY KEY (`c_id`);

--
-- Indexes for table `em_business`
--
ALTER TABLE `em_business`
  ADD PRIMARY KEY (`em_bid`),
  ADD KEY `userid` (`userid`);

--
-- Indexes for table `em_b_contact`
--
ALTER TABLE `em_b_contact`
  ADD PRIMARY KEY (`contact_id`),
  ADD KEY `em_bid` (`em_bid`);

--
-- Indexes for table `em_user`
--
ALTER TABLE `em_user`
  ADD PRIMARY KEY (`em_id`),
  ADD KEY `userid` (`userid`);

--
-- Indexes for table `fl_skills`
--
ALTER TABLE `fl_skills`
  ADD PRIMARY KEY (`skill_id`),
  ADD UNIQUE KEY `userid` (`userid`,`skill_name`);

--
-- Indexes for table `fl_user`
--
ALTER TABLE `fl_user`
  ADD PRIMARY KEY (`fl_id`),
  ADD UNIQUE KEY `unique_userid` (`userid`),
  ADD KEY `userid` (`userid`);

--
-- Indexes for table `id_verifications`
--
ALTER TABLE `id_verifications`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_user_verification` (`userid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`job_id`),
  ADD UNIQUE KEY `job_title` (`job_title`);

--
-- Indexes for table `job_app`
--
ALTER TABLE `job_app`
  ADD PRIMARY KEY (`app_id`),
  ADD KEY `job_id` (`job_id`),
  ADD KEY `freelancer_id` (`freelancer_id`),
  ADD KEY `employer_id` (`employer_id`);

--
-- Indexes for table `job_skills`
--
ALTER TABLE `job_skills`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_job_id` (`job_id`),
  ADD KEY `idx_skill_name` (`skill_name`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sender_id` (`sender_id`),
  ADD KEY `receiver_id` (`receiver_id`),
  ADD KEY `job_id` (`job_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`notif_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`userid`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_job_preferences`
--
ALTER TABLE `user_job_preferences`
  ADD PRIMARY KEY (`userid`,`job_type`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cl_user`
--
ALTER TABLE `cl_user`
  MODIFY `cl_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `credential`
--
ALTER TABLE `credential`
  MODIFY `c_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `em_business`
--
ALTER TABLE `em_business`
  MODIFY `em_bid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `em_b_contact`
--
ALTER TABLE `em_b_contact`
  MODIFY `contact_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `em_user`
--
ALTER TABLE `em_user`
  MODIFY `em_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `fl_skills`
--
ALTER TABLE `fl_skills`
  MODIFY `skill_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `fl_user`
--
ALTER TABLE `fl_user`
  MODIFY `fl_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `id_verifications`
--
ALTER TABLE `id_verifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `job_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `job_app`
--
ALTER TABLE `job_app`
  MODIFY `app_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `job_skills`
--
ALTER TABLE `job_skills`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `userid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cl_user`
--
ALTER TABLE `cl_user`
  ADD CONSTRAINT `cl_user_ibfk_1` FOREIGN KEY (`userid`) REFERENCES `users` (`userid`);

--
-- Constraints for table `em_business`
--
ALTER TABLE `em_business`
  ADD CONSTRAINT `em_business_ibfk_1` FOREIGN KEY (`userid`) REFERENCES `users` (`userid`) ON DELETE CASCADE;

--
-- Constraints for table `em_b_contact`
--
ALTER TABLE `em_b_contact`
  ADD CONSTRAINT `em_b_contact_ibfk_1` FOREIGN KEY (`em_bid`) REFERENCES `em_business` (`em_bid`) ON DELETE CASCADE;

--
-- Constraints for table `em_user`
--
ALTER TABLE `em_user`
  ADD CONSTRAINT `em_user_ibfk_1` FOREIGN KEY (`userid`) REFERENCES `users` (`userid`) ON DELETE CASCADE;

--
-- Constraints for table `fl_skills`
--
ALTER TABLE `fl_skills`
  ADD CONSTRAINT `fl_skills_ibfk_1` FOREIGN KEY (`userid`) REFERENCES `users` (`userid`) ON DELETE CASCADE;

--
-- Constraints for table `fl_user`
--
ALTER TABLE `fl_user`
  ADD CONSTRAINT `fl_user_ibfk_1` FOREIGN KEY (`userid`) REFERENCES `users` (`userid`);

--
-- Constraints for table `job_skills`
--
ALTER TABLE `job_skills`
  ADD CONSTRAINT `job_skills_ibfk_1` FOREIGN KEY (`job_id`) REFERENCES `jobs` (`job_id`) ON DELETE CASCADE;

--
-- Constraints for table `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `messages_ibfk_1` FOREIGN KEY (`sender_id`) REFERENCES `users` (`userid`),
  ADD CONSTRAINT `messages_ibfk_2` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`userid`),
  ADD CONSTRAINT `messages_ibfk_3` FOREIGN KEY (`job_id`) REFERENCES `jobs` (`job_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
