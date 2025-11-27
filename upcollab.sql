-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Nov 27, 2025 at 11:38 AM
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
-- Database: `upcollab`
--

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `type` enum('announcement','alert','emergency','maintenance') DEFAULT 'announcement',
  `priority` enum('low','medium','high','urgent') DEFAULT 'medium',
  `status` enum('draft','published','archived') DEFAULT 'draft',
  `author_id` int(11) DEFAULT NULL,
  `published_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `announcements`
--

INSERT INTO `announcements` (`id`, `title`, `content`, `type`, `priority`, `status`, `author_id`, `published_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'Barangay Clean-up Drive', 'Join our clean-up event this Saturday...', 'announcement', 'medium', 'published', NULL, '2025-11-14 10:16:38', NULL, '2025-11-14 10:16:38', '2025-11-14 10:16:38'),
(2, 'Vaccination Drive', 'Free flu vaccination available for senior citizens...', 'announcement', 'medium', 'published', NULL, '2025-11-14 10:16:38', NULL, '2025-11-14 10:16:38', '2025-11-14 10:16:38'),
(3, 'Typhoon Warning', 'Expected landfall tomorrow morning...', 'emergency', 'urgent', 'published', NULL, '2025-11-14 10:16:38', NULL, '2025-11-14 10:16:38', '2025-11-14 10:16:38'),
(4, 'Water Interruption Notice', 'Scheduled maintenance in District 3...', 'maintenance', 'high', 'published', NULL, '2025-11-14 10:16:38', NULL, '2025-11-14 10:16:38', '2025-11-14 10:16:38'),
(5, 'Community Assembly Meeting', 'A general assembly will be held this Sunday to discuss upcoming barangay programs.', 'announcement', 'medium', 'published', NULL, '2025-11-15 00:00:00', NULL, '2025-11-15 00:00:00', '2025-11-15 00:00:00'),
(6, 'Streetlight Repair Schedule', 'Maintenance team will repair defective streetlights along Zone 2 this week.', 'maintenance', 'low', 'published', NULL, '2025-11-15 00:10:00', NULL, '2025-11-15 00:10:00', '2025-11-15 00:10:00'),
(7, 'Storm Surge Advisory', 'Residents in coastal areas are advised to prepare for possible storm surges due to incoming weather disturbance.', 'emergency', 'urgent', 'published', NULL, '2025-11-15 00:20:00', NULL, '2025-11-15 00:20:00', '2025-11-15 00:20:00'),
(8, 'Tree Planting Activity', 'Volunteers needed for the barangay tree planting event this weekend.', 'announcement', 'medium', 'published', NULL, '2025-11-15 00:30:00', NULL, '2025-11-15 00:30:00', '2025-11-15 00:30:00'),
(9, 'Fire Safety Seminar', 'Barangay fire department will conduct a fire safety orientation for households.', 'alert', 'high', 'published', NULL, '2025-11-15 00:40:00', NULL, '2025-11-15 00:40:00', '2025-11-15 00:40:00'),
(10, 'Road Closure Notice', 'Portion of Main Street will be temporarily closed due to drainage improvements.', 'maintenance', 'high', 'published', NULL, '2025-11-15 00:50:00', NULL, '2025-11-15 00:50:00', '2025-11-15 00:50:00'),
(11, 'Barangay Sports Festival', 'Registration for the annual sports festival is now open for all residents.', 'announcement', 'low', 'published', NULL, '2025-11-15 01:00:00', NULL, '2025-11-15 01:00:00', '2025-11-15 01:00:00'),
(12, 'Water Tank Cleaning', 'Water service may be temporarily interrupted during tank cleaning operations.', 'maintenance', 'medium', 'published', NULL, '2025-11-15 01:10:00', NULL, '2025-11-15 01:10:00', '2025-11-15 01:10:00'),
(13, 'Flood Warning', 'Low-lying areas expected to experience moderate flooding due to heavy rainfall.', 'emergency', 'urgent', 'published', NULL, '2025-11-15 01:20:00', NULL, '2025-11-15 01:20:00', '2025-11-15 01:20:00');

-- --------------------------------------------------------

--
-- Table structure for table `barangay_stats`
--

CREATE TABLE `barangay_stats` (
  `id` int(11) NOT NULL,
  `barangay_name` varchar(100) NOT NULL,
  `incident_count` int(11) DEFAULT 0,
  `resolved_count` int(11) DEFAULT 0,
  `pending_count` int(11) DEFAULT 0,
  `risk_level` enum('low','moderate','high') DEFAULT 'low',
  `last_updated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `barangay_stats`
--

INSERT INTO `barangay_stats` (`id`, `barangay_name`, `incident_count`, `resolved_count`, `pending_count`, `risk_level`, `last_updated`) VALUES
(1, 'Maricaban', 28, 20, 8, 'high', '2025-11-14 10:11:41'),
(2, 'Poblacion', 15, 12, 3, 'moderate', '2025-11-14 10:11:41'),
(3, 'San Jose', 22, 18, 4, 'high', '2025-11-14 10:11:41'),
(4, 'Mabolo', 12, 10, 2, 'moderate', '2025-11-14 10:11:41'),
(5, 'Cagam', 8, 7, 1, 'low', '2025-11-14 10:11:41'),
(6, 'Silot', 5, 4, 1, 'low', '2025-11-14 10:11:41'),
(7, 'Bagong Silang', 18, 14, 4, 'moderate', '2025-11-14 10:11:41'),
(8, 'Santa Cruz', 14, 11, 3, 'moderate', '2025-11-17 04:00:00'),
(9, 'San Roque', 19, 15, 4, 'moderate', '2025-11-17 04:00:00'),
(10, 'Santa Maria', 7, 6, 1, 'low', '2025-11-17 04:00:00'),
(11, 'Del Remedio', 23, 18, 5, 'high', '2025-11-17 04:00:00'),
(12, 'San Vicente', 9, 7, 2, 'low', '2025-11-17 04:00:00'),
(13, 'San Pedro', 16, 13, 3, 'moderate', '2025-11-17 04:00:00'),
(14, 'Malusak', 11, 9, 2, 'moderate', '2025-11-17 04:00:00'),
(15, 'San Juan', 20, 16, 4, 'moderate', '2025-11-17 04:00:00'),
(16, 'San Rafael', 6, 5, 1, 'low', '2025-11-17 04:00:00'),
(17, 'Santo Niño', 13, 10, 3, 'moderate', '2025-11-17 04:00:00'),
(18, 'San Antonio', 21, 16, 5, 'high', '2025-11-17 04:00:00'),
(19, 'Santa Ana', 10, 8, 2, 'moderate', '2025-11-17 04:00:00'),
(20, 'San Isidro', 17, 14, 3, 'moderate', '2025-11-17 04:00:00'),
(21, 'Dela Paz', 4, 3, 1, 'low', '2025-11-17 04:00:00'),
(22, 'Malanday', 12, 10, 2, 'moderate', '2025-11-17 04:00:00'),
(23, 'Tañong', 9, 7, 2, 'low', '2025-11-17 04:00:00'),
(24, 'Calumpang', 18, 14, 4, 'moderate', '2025-11-17 04:00:00'),
(25, 'Barangka', 22, 17, 5, 'high', '2025-11-17 04:00:00'),
(26, 'Concepcion Uno', 15, 12, 3, 'moderate', '2025-11-17 04:00:00'),
(27, 'Concepcion Dos', 14, 11, 3, 'moderate', '2025-11-17 04:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `danger_zones`
--

CREATE TABLE `danger_zones` (
  `id` int(11) NOT NULL,
  `location` varchar(255) NOT NULL,
  `issue` varchar(255) NOT NULL,
  `incidents` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `danger_zones`
--

INSERT INTO `danger_zones` (`id`, `location`, `issue`, `incidents`, `created_at`) VALUES
(1, 'J.P. Rizal St., Brgy. Poblacion', 'High pedestrian accidents', 35, '2025-11-16 00:07:41'),
(2, 'National Highway, Brgy. San Jose', 'Frequent vehicular collisions', 28, '2025-11-16 00:07:41'),
(3, 'Market Area, Brgy. Mabolo', 'Illegal vending & obstruction', 22, '2025-11-16 00:07:41'),
(4, 'Riverside Park, Brgy. Cogon', 'Poor lighting & safety concerns', 19, '2025-11-16 00:07:41'),
(5, 'Brgy. Sto. Niño West', 'Flood-prone area', 17, '2025-11-16 00:07:41'),
(6, 'Brgy. Santa Cruz Crossing', 'Slippery road during rain', 14, '2025-11-15 16:07:41'),
(7, 'Old Bridge, Brgy. San Roque', 'Weak structure & cracks', 26, '2025-11-15 16:07:41'),
(8, 'Brgy. San Pedro North', 'Petty theft hotspot', 18, '2025-11-15 16:07:41'),
(9, 'Purok 5, Brgy. Malusak', 'Flooding due to poor drainage', 21, '2025-11-15 16:07:41'),
(10, 'Coastal Road, Brgy. Santa Maria', 'Strong waves & erosion risk', 32, '2025-11-15 16:07:41'),
(11, 'Brgy. Del Remedio Central Area', 'Frequent robberies at night', 27, '2025-11-15 16:07:41'),
(12, 'Railway Zone, Brgy. San Vicente', 'Trespassing near railway', 16, '2025-11-15 16:07:41'),
(13, 'Brgy. San Rafael South', 'Open manholes reported', 12, '2025-11-15 16:07:41'),
(14, 'Brgy. Santo Niño North', 'Road with no lane markings', 10, '2025-11-15 16:07:41'),
(15, 'Barangay Hall Road, Brgy. San Juan', 'Heavy traffic & bottlenecks', 19, '2025-11-15 16:07:41'),
(16, 'Riverbank, Brgy. San Isidro', 'Soil erosion risk', 15, '2025-11-15 16:07:41'),
(17, 'Purok 3, Brgy. Dela Paz', 'Landslide-prone area', 11, '2025-11-15 16:07:41'),
(18, 'Old Market Lane, Brgy. Malanday', 'Overcrowding & obstruction', 23, '2025-11-15 16:07:41'),
(19, 'Main Street, Brgy. Tañong', 'Pedestrian jaywalking incidents', 17, '2025-11-15 16:07:41'),
(20, 'Barangay Road, Brgy. Calumpang', 'High motorcycle accidents', 24, '2025-11-15 16:07:41'),
(21, 'Brgy. Barangka Riverbank', 'High flood risk', 29, '2025-11-15 16:07:41'),
(22, 'Brgy. Concepcion Uno Proper', 'Narrow roads causing collisions', 13, '2025-11-15 16:07:41'),
(23, 'Brgy. Concepcion Dos Alley 4', 'Dark alley prone to theft', 22, '2025-11-15 16:07:41'),
(24, 'Brgy. Parang Highway Exit', 'Vehicular overspeeding zone', 31, '2025-11-15 16:07:41'),
(25, 'Brgy. Tumana Old Homes', 'Informal settlement fire risk', 34, '2025-11-15 16:07:41'),
(26, 'Brgy. Fortune South Road', 'Falling debris from old buildings', 16, '2025-11-15 16:07:41'),
(27, 'Brgy. Malanday Heights', 'Roadside cliff hazard', 20, '2025-11-15 16:07:41'),
(28, 'Brgy. Tinajeros Crossing', 'Heavy truck traffic', 28, '2025-11-15 16:07:41'),
(29, 'Brgy. Acacia Trail', 'Poor visibility at night', 15, '2025-11-15 16:07:41'),
(30, 'Brgy. Longos Park Area', 'Street gang activity', 17, '2025-11-15 16:07:41'),
(31, 'Brgy. Arkong Bato Bridge', 'Weak foundation risk', 19, '2025-11-15 16:07:41'),
(32, 'Brgy. Gen. T. de Leon Highway', 'Frequent hit-and-run reports', 26, '2025-11-15 16:07:41'),
(33, 'Brgy. Karuhatan North', 'High stray dog attacks', 14, '2025-11-15 16:07:41'),
(34, 'Brgy. Marulas Market Side', 'Obstruction & illegal parking', 20, '2025-11-15 16:07:41'),
(35, 'Brgy. Parada Exit', 'Intersection with no traffic lights', 18, '2025-11-15 16:07:41'),
(36, 'Brgy. Maysan Tall Road', 'Blind curve accidents', 23, '2025-11-15 16:07:41'),
(37, 'Brgy. Ugong Industrial Zone', 'Chemical spill risks', 17, '2025-11-15 16:07:41'),
(38, 'Brgy. Canumay West Junction', 'Road cracking & potholes', 21, '2025-11-15 16:07:41'),
(39, 'Brgy. Canumay East Creekside', 'Flooding during heavy rain', 25, '2025-11-15 16:07:41'),
(40, 'Brgy. Bagbaguin Roadside', 'High-speed motorcycle racing', 27, '2025-11-15 16:07:41'),
(41, 'Brgy. Bignay Creek', 'Overflowing sewage', 16, '2025-11-15 16:07:41'),
(42, 'Brgy. Lawang Bato Road', 'Frequent power line hazards', 12, '2025-11-15 16:07:41'),
(43, 'Brgy. Paso de Blas East', 'Truck lane accidents', 24, '2025-11-15 16:07:41'),
(44, 'Brgy. Rincon Riverside Homes', 'Water contamination risk', 18, '2025-11-15 16:07:41'),
(45, 'Brgy. Mabolo Heights Hilltop', 'Landslide danger', 22, '2025-11-15 16:07:41'),
(46, 'Brgy. Caingin Curve', 'Dangerous sharp curve', 20, '2025-11-15 16:07:41'),
(47, 'Brgy. Balangkas Road', 'No sidewalk for pedestrians', 15, '2025-11-15 16:07:41');

-- --------------------------------------------------------

--
-- Table structure for table `emergency_contacts`
--

CREATE TABLE `emergency_contacts` (
  `id` int(11) NOT NULL,
  `agency_name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `landline_number` varchar(20) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emergency_contacts`
--

INSERT INTO `emergency_contacts` (`id`, `agency_name`, `description`, `phone_number`, `landline_number`, `email`, `address`, `category`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'CDRRMO', 'City Disaster Risk Reduction and Management Office', '0998-574-7171', '(049) 800-0405', NULL, NULL, 'disaster', 1, '2025-11-14 10:11:41', '2025-11-14 10:11:41'),
(2, 'PHIVOLCS', 'Philippine Institute of Volcanology and Seismology', '0905-313-4677', '(02) 426-1468 to 79 ', NULL, NULL, 'disaster', 1, '2025-11-14 10:11:41', '2025-11-14 10:11:41'),
(3, 'Red Cross Tabuk', 'Philippine Red Cross Tabuk Chapter, Provincial Office', '0998-984-9871', '(049) 982-0318', NULL, NULL, 'medical', 1, '2025-11-14 10:11:41', '2025-11-14 10:11:41'),
(4, 'CIO', 'City Information Office', '0917-217-9815', '(049) 503-5783', NULL, NULL, 'government', 1, '2025-11-14 10:11:41', '2025-11-14 10:11:41'),
(5, 'General Hospital', 'San Pablo City General Hospital', '0916-651-2407', '(049) 503-1431', NULL, NULL, 'medical', 1, '2025-11-14 10:11:41', '2025-11-14 10:11:41'),
(6, 'SPC-CHO', 'City Health Office. Provides primary healthcare services', 'N/A', '(049) 562-8116 ', NULL, NULL, 'medical', 1, '2025-11-14 10:11:41', '2025-11-14 10:11:41'),
(7, 'BFP', 'San Pablo Fire Station, Regional Fire Station', '0999-578-4943', '(049) 562-7654', NULL, NULL, 'fire', 1, '2025-11-14 10:11:41', '2025-11-14 10:11:41'),
(8, 'SPC PNP', 'San Pablo Philippine National Police, Municipal Police Station', '0908-193-0819', '(049) 497-7672', NULL, NULL, 'police', 1, '2025-11-14 10:11:41', '2025-11-14 10:11:41'),
(9, 'DSWD', 'Department of Social Welfare and Development', '0908-193-0819', '(049) 562-1575', NULL, NULL, 'government', 1, '2025-11-14 10:11:41', '2025-11-14 10:11:41'),
(10, 'BRO', 'Barangay Radio Control', '0917-217-9815', '(049) 552-3086', NULL, NULL, 'government', 1, '2025-11-14 10:11:41', '2025-11-14 10:11:41'),
(11, 'CTMO', 'City Traffic Management Office', '0917-362-1655', '(049) 503-2200', NULL, NULL, 'government', 1, '2025-11-14 10:11:41', '2025-11-14 10:11:41');

-- --------------------------------------------------------

--
-- Table structure for table `hotlines`
--

CREATE TABLE `hotlines` (
  `id` int(11) NOT NULL,
  `agency_name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `phone_number` varchar(50) DEFAULT NULL,
  `landline_number` varchar(50) DEFAULT NULL,
  `logo_type` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hotlines`
--

INSERT INTO `hotlines` (`id`, `agency_name`, `description`, `phone_number`, `landline_number`, `logo_type`, `created_at`, `updated_at`) VALUES
(1, 'CDRRMO', 'City Disaster Risk Reduction and Management Office', '0998-574-7171', '(049) 800-0405', NULL, '2025-11-18 10:42:32', '2025-11-18 10:42:32'),
(2, 'PHIVOLCS', 'Philippine Institute of Volcanology and Seismology', '0905-313-4677', '(02) 426-1468 to 79', NULL, '2025-11-18 10:42:32', '2025-11-18 10:42:32'),
(3, 'Red Cross Tabuk', 'Philippine Red Cross Tabuk Chapter, Provincial Office', '0998-984-9871', '(049) 982-0318', NULL, '2025-11-18 10:42:32', '2025-11-18 10:42:32'),
(4, 'CIO', 'City Information Office', '0917-217-9815', '(049) 503-5783', NULL, '2025-11-18 10:42:32', '2025-11-18 10:42:32'),
(5, 'General Hospital', 'San Pablo City General Hospital', '0916-651-2407', '(049) 503-1431', NULL, '2025-11-18 10:42:32', '2025-11-18 10:42:32'),
(6, 'SPC-CHO', 'City Health Office. Provides primary healthcare services', 'N/A', '(049) 562-8116', NULL, '2025-11-18 10:42:32', '2025-11-18 10:42:32'),
(7, 'BFP', 'San Pablo Fire Station, Regional Fire Station', '0999-578-4943', '(049) 562-7654', NULL, '2025-11-18 10:42:32', '2025-11-18 10:42:32'),
(8, 'SPC PNP', 'San Pablo Philippine National Police, Municipal Police Station', '0908-193-0819', '(049) 497-7672', NULL, '2025-11-18 10:42:32', '2025-11-18 10:42:32'),
(9, 'DSWD', 'Department of Social Welfare and Development', '0908-193-0819', '(049) 562-1575', NULL, '2025-11-18 10:42:32', '2025-11-18 10:42:32'),
(10, 'BRO', 'Barangay Radio Control', '0917-217-9815', '(049) 552-3086', NULL, '2025-11-18 10:42:32', '2025-11-18 10:42:32'),
(11, 'CTMO', 'City Traffic Management Office', '0917-362-1655', '(049) 503-2200', NULL, '2025-11-18 10:42:32', '2025-11-18 10:42:32');

-- --------------------------------------------------------

--
-- Table structure for table `incidents`
--

CREATE TABLE `incidents` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `incident_type` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `barangay` varchar(255) DEFAULT NULL,
  `status` enum('pending','in-progress','resolved','rejected') DEFAULT 'pending',
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `resolved_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `incidents`
--

INSERT INTO `incidents` (`id`, `user_id`, `incident_type`, `description`, `location`, `barangay`, `status`, `submitted_at`, `resolved_at`) VALUES
(1, 101, 'fire', 'Minor fire at residential house', '123 Main St.', 'Poblacion', 'resolved', '2025-11-01 00:30:00', '2025-11-01 01:15:00'),
(2, 102, 'medical', 'Person fainted in market area', 'Market St.', 'San Jose', 'resolved', '2025-11-01 01:00:00', '2025-11-01 01:45:00'),
(3, 103, 'traffic', 'Vehicle collision at intersection', 'J.P. Rizal St.', 'Poblacion', 'in-progress', '2025-11-01 01:30:00', NULL),
(4, 104, 'flood', 'Flooding due to heavy rain', 'Riverside', 'Cogon', 'pending', '2025-11-01 02:00:00', NULL),
(5, 105, 'crime', 'Reported theft in barangay', 'San Jose Market', 'San Jose', 'pending', '2025-11-01 02:30:00', NULL),
(6, 106, 'fire', 'Kitchen fire in residential home', 'Brgy. Mabolo', 'Mabolo', 'resolved', '2025-11-01 03:00:00', '2025-11-01 03:40:00'),
(7, 107, 'medical', 'Road accident injury', 'National Highway', 'San Jose', 'in-progress', '2025-11-01 03:15:00', NULL),
(8, 108, 'traffic', 'Motorbike collision', 'Main St. Bridge', 'Poblacion', 'resolved', '2025-11-01 03:45:00', '2025-11-01 04:15:00'),
(9, 109, 'fire', 'Grass fire near park', 'Riverside Park', 'Cogon', 'resolved', '2025-11-01 04:00:00', '2025-11-01 04:50:00'),
(10, 110, 'medical', 'Heart attack reported', 'Barangay Hall', 'Poblacion', 'resolved', '2025-11-01 04:30:00', '2025-11-01 05:00:00'),
(11, 111, 'crime', 'Burglary reported', '123 Riverside Ave.', 'Cogon', 'pending', '2025-11-01 05:00:00', NULL),
(12, 112, 'traffic', 'Bus accident reported', 'National Highway', 'San Jose', 'in-progress', '2025-11-01 05:30:00', NULL),
(13, 113, 'flood', 'Water level rising in street', 'San Jose Riverside', 'San Jose', 'pending', '2025-11-01 06:00:00', NULL),
(14, 114, 'fire', 'Electrical short circuit fire', 'Brgy. Mabolo', 'Mabolo', 'resolved', '2025-11-01 06:30:00', '2025-11-01 07:10:00'),
(15, 115, 'medical', 'Dengue case reported', 'Health Center', 'Poblacion', 'in-progress', '2025-11-01 07:00:00', NULL),
(16, 116, 'traffic', 'Car skidded due to wet road', 'Riverside St.', 'Cogon', 'resolved', '2025-11-01 07:30:00', '2025-11-01 08:00:00'),
(17, 117, 'crime', 'Vandalism at school', 'San Jose Elementary', 'San Jose', 'pending', '2025-11-01 08:00:00', NULL),
(18, 118, 'flood', 'Street flooded', 'Poblacion Main St.', 'Poblacion', 'resolved', '2025-11-01 08:30:00', '2025-11-01 09:00:00'),
(19, 119, 'fire', 'Fire at storage shed', 'Barangay Mabolo', 'Mabolo', 'resolved', '2025-11-01 09:00:00', '2025-11-01 09:45:00'),
(20, 120, 'medical', 'Person injured in fall', 'Riverside Park', 'Cogon', 'resolved', '2025-11-01 09:30:00', '2025-11-01 10:00:00'),
(21, 121, 'traffic', 'Motorbike hit pothole', 'San Jose St.', 'San Jose', 'in-progress', '2025-11-02 00:00:00', NULL),
(22, 122, 'crime', 'Pickpocket reported', 'Market Area', 'Poblacion', 'pending', '2025-11-02 00:15:00', NULL),
(23, 123, 'fire', 'Small fire in residential area', 'Riverside St.', 'Cogon', 'resolved', '2025-11-02 00:30:00', '2025-11-02 01:00:00'),
(24, 124, 'medical', 'Child fainted at school', 'San Jose Elementary', 'San Jose', 'resolved', '2025-11-02 00:45:00', '2025-11-02 01:20:00'),
(25, 125, 'flood', 'Street flooding reported', 'Brgy. Mabolo', 'Mabolo', 'in-progress', '2025-11-02 01:00:00', NULL),
(26, 126, 'fire', 'Trash bin fire', 'Poblacion Main St.', 'Poblacion', 'resolved', '2025-11-02 01:15:00', '2025-11-02 01:45:00'),
(27, 127, 'traffic', 'Truck accident blocking road', 'National Highway', 'San Jose', 'in-progress', '2025-11-02 01:30:00', NULL),
(28, 128, 'crime', 'Vandalism at public park', 'Riverside Park', 'Cogon', 'pending', '2025-11-02 01:45:00', NULL),
(29, 129, 'medical', 'Elderly person fainted', 'Barangay Hall', 'Poblacion', 'resolved', '2025-11-02 02:00:00', '2025-11-02 02:30:00'),
(30, 130, 'fire', 'Electrical fire in shop', 'Market Area', 'San Jose', 'resolved', '2025-11-02 02:15:00', '2025-11-02 02:50:00'),
(31, 131, 'flood', 'Overflowing creek', 'San Jose Riverside', 'San Jose', 'in-progress', '2025-11-02 02:30:00', NULL),
(32, 132, 'traffic', 'Car collision at intersection', 'J.P. Rizal St.', 'Poblacion', 'pending', '2025-11-02 02:45:00', NULL),
(33, 133, 'crime', 'Shoplifting reported', 'Market St.', 'Mabolo', 'resolved', '2025-11-02 03:00:00', '2025-11-02 03:30:00'),
(34, 134, 'medical', 'Person slipped and injured', 'Riverside Park', 'Cogon', 'resolved', '2025-11-02 03:15:00', '2025-11-02 03:50:00'),
(35, 135, 'fire', 'Bush fire reported', 'San Jose outskirts', 'San Jose', 'resolved', '2025-11-02 03:30:00', '2025-11-02 04:00:00'),
(36, 136, 'traffic', 'Motorbike hit pedestrian', 'Brgy. Mabolo', 'Mabolo', 'in-progress', '2025-11-02 03:45:00', NULL),
(37, 137, 'crime', 'Burglary at residential home', 'Poblacion St. 5', 'Poblacion', 'pending', '2025-11-02 04:00:00', NULL),
(38, 138, 'medical', 'Heat stroke incident', 'Market Area', 'San Jose', 'resolved', '2025-11-02 04:15:00', '2025-11-02 04:45:00'),
(39, 139, 'flood', 'Flooding near creek', 'Riverside St.', 'Cogon', 'in-progress', '2025-11-02 04:30:00', NULL),
(40, 140, 'fire', 'Fire at restaurant kitchen', 'Brgy. Mabolo', 'Mabolo', 'resolved', '2025-11-02 04:45:00', '2025-11-02 05:30:00'),
(41, 141, 'traffic', 'Minor collision, no injuries', 'J.P. Rizal St.', 'Poblacion', 'resolved', '2025-11-02 05:00:00', '2025-11-02 05:25:00'),
(42, 142, 'crime', 'Street fight reported', 'San Jose Main St.', 'San Jose', 'in-progress', '2025-11-02 05:15:00', NULL),
(43, 143, 'medical', 'Person injured from fall', 'Riverside Park', 'Cogon', 'resolved', '2025-11-02 05:30:00', '2025-11-02 06:00:00'),
(44, 144, 'flood', 'Road partially submerged', 'Poblacion St.', 'Poblacion', 'in-progress', '2025-11-02 05:45:00', NULL),
(45, 145, 'fire', 'Electrical fire at school', 'San Jose Elementary', 'San Jose', 'resolved', '2025-11-02 06:00:00', '2025-11-02 06:40:00'),
(46, 146, 'traffic', 'Bus breakdown causing traffic', 'National Highway', 'San Jose', 'in-progress', '2025-11-02 06:15:00', NULL),
(47, 147, 'crime', 'Attempted theft', 'Market Area', 'Poblacion', 'pending', '2025-11-02 06:30:00', NULL),
(48, 148, 'medical', 'Person fainted in public', 'Barangay Hall', 'Cogon', 'resolved', '2025-11-02 06:45:00', '2025-11-02 07:15:00'),
(49, 149, 'flood', 'Waterlogging on main road', 'Brgy. Mabolo', 'Mabolo', 'in-progress', '2025-11-02 07:00:00', NULL),
(50, 150, 'fire', 'Small fire in storage area', 'San Jose St.', 'San Jose', 'resolved', '2025-11-02 07:15:00', '2025-11-02 07:50:00'),
(51, 151, 'traffic', 'Car skidded on wet road', 'Riverside St.', 'Cogon', 'resolved', '2025-11-02 07:30:00', '2025-11-02 08:00:00'),
(52, 152, 'crime', 'Vandalism on wall', 'Poblacion Main St.', 'Poblacion', 'pending', '2025-11-02 07:45:00', NULL),
(53, 153, 'medical', 'Child injury reported', 'San Jose School', 'San Jose', 'resolved', '2025-11-02 08:00:00', '2025-11-02 08:30:00'),
(54, 154, 'flood', 'Minor street flooding', 'Brgy. Mabolo', 'Mabolo', 'in-progress', '2025-11-02 08:15:00', NULL),
(55, 155, 'fire', 'Residential fire', 'Poblacion St. 6', 'Poblacion', 'resolved', '2025-11-02 08:30:00', '2025-11-02 09:10:00'),
(56, 156, 'traffic', 'Bike accident', 'National Highway', 'San Jose', 'in-progress', '2025-11-02 08:45:00', NULL),
(57, 157, 'crime', 'Theft at market', 'Market Area', 'San Jose', 'pending', '2025-11-02 09:00:00', NULL),
(58, 158, 'medical', 'Person injured in fall', 'Riverside Park', 'Cogon', 'resolved', '2025-11-02 09:15:00', '2025-11-02 09:50:00'),
(59, 159, 'fire', 'Bush fire near school', 'San Jose outskirts', 'San Jose', 'resolved', '2025-11-02 09:30:00', '2025-11-02 10:00:00'),
(60, 160, 'traffic', 'Car accident at corner', 'Poblacion St. 7', 'Poblacion', 'in-progress', '2025-11-02 09:45:00', NULL),
(61, 161, 'crime', 'Burglary in shop', 'Market St.', 'San Jose', 'pending', '2025-11-02 10:00:00', NULL),
(62, 162, 'medical', 'Heat exhaustion reported', 'Riverside Park', 'Cogon', 'resolved', '2025-11-02 10:15:00', '2025-11-02 10:45:00'),
(63, 163, 'fire', 'Electrical short circuit fire', 'Brgy. Mabolo', 'Mabolo', 'resolved', '2025-11-02 10:30:00', '2025-11-02 11:00:00'),
(64, 164, 'traffic', 'Motorbike collision', 'National Highway', 'San Jose', 'in-progress', '2025-11-02 10:45:00', NULL),
(65, 165, 'crime', 'Street fight', 'Poblacion Main St.', 'Poblacion', 'pending', '2025-11-02 11:00:00', NULL),
(66, 166, 'medical', 'Person fainted', 'San Jose School', 'San Jose', 'resolved', '2025-11-02 11:15:00', '2025-11-02 11:45:00'),
(67, 167, 'flood', 'Minor flooding', 'Brgy. Mabolo', 'Mabolo', 'in-progress', '2025-11-02 11:30:00', NULL),
(68, 168, 'fire', 'Small fire in alley', 'Poblacion St.', 'Poblacion', 'resolved', '2025-11-02 11:45:00', '2025-11-02 12:15:00'),
(69, 169, 'traffic', 'Bus collision', 'Riverside St.', 'Cogon', 'in-progress', '2025-11-02 12:00:00', NULL),
(70, 170, 'crime', 'Theft reported', 'Market Area', 'San Jose', 'pending', '2025-11-02 12:15:00', NULL),
(71, 171, 'medical', 'Person injured', 'Barangay Hall', 'Poblacion', 'resolved', '2025-11-02 12:30:00', '2025-11-02 13:00:00'),
(72, 172, 'flood', 'Street waterlogging', 'Brgy. Mabolo', 'Mabolo', 'in-progress', '2025-11-02 12:45:00', NULL),
(73, 173, 'fire', 'Fire at small shop', 'San Jose St.', 'San Jose', 'resolved', '2025-11-02 13:00:00', '2025-11-02 13:30:00'),
(74, 174, 'traffic', 'Minor traffic accident', 'J.P. Rizal St.', 'Poblacion', 'in-progress', '2025-11-02 13:15:00', NULL),
(75, 175, 'crime', 'Vandalism reported', 'Market Area', 'San Jose', 'pending', '2025-11-02 13:30:00', NULL),
(76, 176, 'medical', 'Person fainted', 'Riverside Park', 'Cogon', 'resolved', '2025-11-02 13:45:00', '2025-11-02 14:15:00'),
(77, 177, 'fire', 'Grass fire', 'Brgy. Mabolo', 'Mabolo', 'resolved', '2025-11-02 14:00:00', '2025-11-02 14:30:00'),
(78, 178, 'traffic', 'Car collision', 'National Highway', 'San Jose', 'in-progress', '2025-11-02 14:15:00', NULL),
(79, 179, 'crime', 'Theft reported', 'Poblacion Main St.', 'Poblacion', 'pending', '2025-11-02 14:30:00', NULL),
(80, 180, 'medical', 'Child injury at school', 'San Jose Elementary', 'San Jose', 'resolved', '2025-11-02 14:45:00', '2025-11-02 15:15:00'),
(81, 181, 'flood', 'Water level rising', 'Riverside St.', 'Cogon', 'in-progress', '2025-11-02 15:00:00', NULL),
(82, 182, 'fire', 'Residential house fire', 'Poblacion St. 5', 'Poblacion', 'resolved', '2025-11-02 15:15:00', '2025-11-02 15:50:00'),
(83, 183, 'traffic', 'Motorbike skidded', 'Brgy. Mabolo', 'Mabolo', 'in-progress', '2025-11-02 15:30:00', NULL),
(84, 184, 'crime', 'Burglary reported', 'Market Area', 'San Jose', 'pending', '2025-11-02 15:45:00', NULL),
(85, 185, 'medical', 'Person injured', 'Riverside Park', 'Cogon', 'resolved', '2025-11-02 16:00:00', '2025-11-02 16:30:00'),
(86, 186, 'fire', 'Small fire in storage', 'San Jose St.', 'San Jose', 'resolved', '2025-11-02 16:15:00', '2025-11-02 16:45:00'),
(87, 187, 'traffic', 'Car hit pothole', 'J.P. Rizal St.', 'Poblacion', 'in-progress', '2025-11-02 16:30:00', NULL),
(88, 188, 'crime', 'Pickpocket reported', 'Market Area', 'San Jose', 'pending', '2025-11-02 16:45:00', NULL),
(89, 189, 'medical', 'Heat stroke', 'Riverside Park', 'Cogon', 'resolved', '2025-11-02 17:00:00', '2025-11-02 17:30:00'),
(90, 190, 'flood', 'Minor flooding', 'Brgy. Mabolo', 'Mabolo', 'in-progress', '2025-11-02 17:15:00', NULL),
(91, 191, 'fire', 'Electrical fire at shop', 'Poblacion St.', 'Poblacion', 'resolved', '2025-11-02 17:30:00', '2025-11-02 18:00:00'),
(92, 192, 'traffic', 'Motorbike accident', 'National Highway', 'San Jose', 'in-progress', '2025-11-02 17:45:00', NULL),
(93, 193, 'crime', 'Vandalism reported', 'Market Area', 'San Jose', 'pending', '2025-11-02 18:00:00', NULL),
(94, 194, 'medical', 'Child fainted', 'San Jose Elementary', 'San Jose', 'resolved', '2025-11-02 18:15:00', '2025-11-02 18:45:00'),
(95, 195, 'flood', 'Street flooding', 'Riverside St.', 'Cogon', 'in-progress', '2025-11-02 18:30:00', NULL),
(96, 196, 'fire', 'Bush fire', 'Brgy. Mabolo', 'Mabolo', 'resolved', '2025-11-02 18:45:00', '2025-11-02 19:15:00'),
(97, 197, 'traffic', 'Minor car accident', 'J.P. Rizal St.', 'Poblacion', 'in-progress', '2025-11-02 19:00:00', NULL),
(98, 198, 'crime', 'Theft reported', 'Market Area', 'San Jose', 'pending', '2025-11-02 19:15:00', NULL),
(99, 199, 'medical', 'Person injured in fall', 'Riverside Park', 'Cogon', 'resolved', '2025-11-02 19:30:00', '2025-11-02 20:00:00'),
(100, 200, 'fire', 'Residential fire', 'Poblacion St. 6', 'Poblacion', 'resolved', '2025-11-02 19:45:00', '2025-11-02 20:15:00'),
(101, 6, 'waste-management', 'ff', '14.311200, 121.056500', 'Pinagdanlayan', 'pending', '2025-11-21 05:33:57', NULL),
(102, 6, 'waste-management', 'ff', '14.311200, 121.056500', 'Pinagdanlayan', 'pending', '2025-11-21 05:35:56', NULL),
(103, 7, 'road-hazard', 'hkksk ss ssbc cs', '14.384200, 120.884000', 'Soledad', 'pending', '2025-11-21 13:56:46', NULL),
(104, 8, 'waste-management', 'hjak sms dwks c', '14.384200, 120.884000', 'Soledad', 'pending', '2025-11-21 14:08:58', NULL),
(105, 9, '', '', '', '', 'pending', '2025-11-22 06:48:21', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `incident_files`
--

CREATE TABLE `incident_files` (
  `id` int(11) NOT NULL,
  `incident_id` int(11) DEFAULT NULL,
  `file_name` varchar(255) DEFAULT NULL,
  `file_path` varchar(500) DEFAULT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `incident_files`
--

INSERT INTO `incident_files` (`id`, `incident_id`, `file_name`, `file_path`, `uploaded_at`) VALUES
(1, 2, 'logo.png', 'uploads/incidents/6917021a75801_logo.png', '2025-11-14 10:19:06'),
(2, 3, 'logo.png', 'uploads/incidents/69171081bf846_logo.png', '2025-11-14 11:20:33'),
(3, 4, 'bas_Screenshot 2025-09-05 153854.png', 'uploads/incidents/6917f5f3d2cc1_bas_Screenshot 2025-09-05 153854.png', '2025-11-15 03:39:31'),
(4, 5, 'photo1.jpg', 'uploads/incidents/69180001_photo1.jpg', '2025-11-14 02:25:00'),
(5, 6, 'scene.png', 'uploads/incidents/69180002_scene.png', '2025-11-14 02:30:12'),
(6, 7, 'evidence1.jpg', 'uploads/incidents/69180003_evidence1.jpg', '2025-11-14 02:35:45'),
(7, 8, 'report.pdf', 'uploads/incidents/69180004_report.pdf', '2025-11-14 02:40:22'),
(8, 9, 'photo2.jpg', 'uploads/incidents/69180005_photo2.jpg', '2025-11-14 02:45:10'),
(9, 10, 'damage.png', 'uploads/incidents/69180006_damage.png', '2025-11-14 02:50:33'),
(10, 11, 'scene2.jpg', 'uploads/incidents/69180007_scene2.jpg', '2025-11-14 02:55:05'),
(11, 12, 'witness.mp4', 'uploads/incidents/69180008_witness.mp4', '2025-11-14 03:00:20'),
(12, 13, 'photo3.jpg', 'uploads/incidents/69180009_photo3.jpg', '2025-11-14 03:05:42'),
(13, 14, 'damage_report.pdf', 'uploads/incidents/69180010_damage_report.pdf', '2025-11-14 03:10:15'),
(14, 15, 'video1.mp4', 'uploads/incidents/69180011_video1.mp4', '2025-11-14 03:15:33'),
(15, 16, 'scene3.png', 'uploads/incidents/69180012_scene3.png', '2025-11-14 03:20:48'),
(16, 17, 'photo4.jpg', 'uploads/incidents/69180013_photo4.jpg', '2025-11-14 03:25:12'),
(17, 18, 'report2.pdf', 'uploads/incidents/69180014_report2.pdf', '2025-11-14 03:30:01'),
(18, 19, 'video2.mp4', 'uploads/incidents/69180015_video2.mp4', '2025-11-14 03:35:22'),
(19, 20, 'scene4.jpg', 'uploads/incidents/69180016_scene4.jpg', '2025-11-14 03:40:55'),
(20, 21, 'photo5.png', 'uploads/incidents/69180017_photo5.png', '2025-11-14 03:45:30'),
(21, 22, 'evidence2.jpg', 'uploads/incidents/69180018_evidence2.jpg', '2025-11-14 03:50:10'),
(22, 23, 'damage2.png', 'uploads/incidents/69180019_damage2.png', '2025-11-14 03:55:42'),
(23, 24, 'scene5.jpg', 'uploads/incidents/69180020_scene5.jpg', '2025-11-14 04:00:25'),
(24, 25, 'report3.pdf', 'uploads/incidents/69180021_report3.pdf', '2025-11-14 04:05:17'),
(25, 26, 'photo6.jpg', 'uploads/incidents/69180022_photo6.jpg', '2025-11-14 04:10:40'),
(26, 27, 'video3.mp4', 'uploads/incidents/69180023_video3.mp4', '2025-11-14 04:15:05'),
(27, 28, 'evidence3.jpg', 'uploads/incidents/69180024_evidence3.jpg', '2025-11-14 04:20:33'),
(28, 29, 'scene6.png', 'uploads/incidents/69180025_scene6.png', '2025-11-14 04:25:18'),
(29, 30, 'photo7.jpg', 'uploads/incidents/69180026_photo7.jpg', '2025-11-14 04:30:00'),
(30, 31, 'report4.pdf', 'uploads/incidents/69180027_report4.pdf', '2025-11-14 04:35:42'),
(31, 32, 'video4.mp4', 'uploads/incidents/69180028_video4.mp4', '2025-11-14 04:40:15'),
(32, 33, 'damage3.png', 'uploads/incidents/69180029_damage3.png', '2025-11-14 04:45:50'),
(33, 34, 'scene7.jpg', 'uploads/incidents/69180030_scene7.jpg', '2025-11-14 04:50:22'),
(34, 35, 'photo8.jpg', 'uploads/incidents/69180031_photo8.jpg', '2025-11-14 04:55:12'),
(35, 36, 'report5.pdf', 'uploads/incidents/69180032_report5.pdf', '2025-11-14 05:00:05'),
(36, 37, 'video5.mp4', 'uploads/incidents/69180033_video5.mp4', '2025-11-14 05:05:33'),
(37, 38, 'scene8.png', 'uploads/incidents/69180034_scene8.png', '2025-11-14 05:10:15'),
(38, 39, 'photo9.jpg', 'uploads/incidents/69180035_photo9.jpg', '2025-11-14 05:15:42'),
(39, 40, 'damage4.png', 'uploads/incidents/69180036_damage4.png', '2025-11-14 05:20:05'),
(40, 41, 'report6.pdf', 'uploads/incidents/69180037_report6.pdf', '2025-11-14 05:25:33'),
(41, 42, 'scene9.jpg', 'uploads/incidents/69180038_scene9.jpg', '2025-11-14 05:30:10'),
(42, 43, 'video6.mp4', 'uploads/incidents/69180039_video6.mp4', '2025-11-14 05:35:22'),
(43, 44, 'photo10.jpg', 'uploads/incidents/69180040_photo10.jpg', '2025-11-14 05:40:01'),
(44, 45, 'report7.pdf', 'uploads/incidents/69180041_report7.pdf', '2025-11-14 05:45:42'),
(45, 46, 'damage5.png', 'uploads/incidents/69180042_damage5.png', '2025-11-14 05:50:15'),
(46, 47, 'scene10.jpg', 'uploads/incidents/69180043_scene10.jpg', '2025-11-14 05:55:33'),
(47, 48, 'photo11.jpg', 'uploads/incidents/69180044_photo11.jpg', '2025-11-14 06:00:05'),
(48, 49, 'report8.pdf', 'uploads/incidents/69180045_report8.pdf', '2025-11-14 06:05:18'),
(49, 50, 'video7.mp4', 'uploads/incidents/69180046_video7.mp4', '2025-11-14 06:10:33'),
(50, 51, 'scene11.png', 'uploads/incidents/69180047_scene11.png', '2025-11-14 06:15:50'),
(51, 101, 'b897c4d7-6013-40fb-b179-dc23749cf313.jpg', 'uploads/incidents/691ff9c510634_b897c4d7-6013-40fb-b179-dc23749cf313.jpg', '2025-11-21 05:33:57'),
(52, 102, 'b897c4d7-6013-40fb-b179-dc23749cf313.jpg', 'uploads/incidents/691ffa3cc3a2f_b897c4d7-6013-40fb-b179-dc23749cf313.jpg', '2025-11-21 05:35:56'),
(53, 103, '1 Login.png', 'uploads/incidents/69206f9e4968e_1 Login.png', '2025-11-21 13:56:46'),
(54, 104, 'User Profile.png', 'uploads/incidents/6920727a24594_User Profile.png', '2025-11-21 14:08:58');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `token` varchar(255) NOT NULL,
  `expires_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `password_resets`
--

INSERT INTO `password_resets` (`id`, `user_id`, `token`, `expires_at`) VALUES
(1, 5, '50c55f22f7b3dd7cf7ed301e68dbb3763492390c4e627d9714f403ba7e725c0b', '2025-11-27 06:33:49'),
(2, 5, '90f9a91703832e51f0de8de30abf35f65275d6e5bb59357ac3efbd2004149fdb', '2025-11-27 06:34:08'),
(3, 5, '544a0a7a569e20f11517aa2e7f289823281b5a5bab1218fff961a4d9814b7115', '2025-11-27 06:34:20'),
(4, 2, '9ef816b1ea92f6e03fa98a84ece97f457096619713b49c3118ef7b9cd1ab26f3', '2025-11-27 06:39:09'),
(5, 5, 'b4459ce46fe810e9e8f78de81f7f7988551c0e6e5a49f98cff45efd9d7ce2c4e', '2025-11-27 06:39:48'),
(6, 5, 'ea3fa2f27c35d9830904b18b5507df1c84ce5c165af26f00e696e783884092ed', '2025-11-27 06:42:22'),
(7, 5, 'cf87aca0bf2f3612c29963e36d1216e29b6bd08306d67dc50db373737afe8f26', '2025-11-27 06:42:37'),
(8, 5, '883179', '2025-11-27 06:27:29');

-- --------------------------------------------------------

--
-- Table structure for table `system_logs`
--

CREATE TABLE `system_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `action` varchar(255) NOT NULL,
  `details` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `system_logs`
--

INSERT INTO `system_logs` (`id`, `user_id`, `action`, `details`, `ip_address`, `user_agent`, `created_at`) VALUES
(1, 1, 'Login', 'User logged in successfully', '192.168.1.2', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)', '2025-11-14 01:00:01'),
(2, 2, 'Login', 'User failed to login: wrong password', '192.168.1.3', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7)', '2025-11-14 01:05:22'),
(3, 3, 'Submit Incident', 'User submitted a new incident report', '192.168.1.4', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)', '2025-11-14 01:10:12'),
(4, 1, 'Update Profile', 'User updated profile picture', '192.168.1.2', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)', '2025-11-14 01:15:45'),
(5, 2, 'Logout', 'User logged out successfully', '192.168.1.3', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7)', '2025-11-14 01:20:01');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `barangay` varchar(50) DEFAULT NULL,
  `sex` enum('male','female','other') DEFAULT NULL,
  `age_group` varchar(10) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `id_photo` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `email`, `password`, `contact_number`, `barangay`, `sex`, `age_group`, `created_at`, `id_photo`) VALUES
(1, 'Manalo, Mary Jasmine Bolado', 'blancamaja825@gmail.com', '$2y$10$zPbKHmEddtj5/5R6L5FDeOjgzywoDVgXMq/7.yS8DtESYZILYIkz2', '09773071679', 'Pinagdanlayan', 'female', '18-25', '2025-10-18 05:29:07', NULL),
(2, 'Manalo, Mary Jasmine Bolado', 'maryjasmineboladomanalo7@gmail.com', '$2y$10$jfclSRXp1F8PjEvAOx303unNl1Itj0.foWO4ygJwD6CpuqFXv/GTC', '09773071679', 'Pinagdanlayan', 'male', '18-25', '2025-10-25 02:56:34', NULL),
(3, 'Ecal, Jomaica', 'natashasobelino@gmail.com', '$2y$10$Zjr/SDZ5zCIqCZJ6TP/fb.MEwMaALtsWMmcS8GBrS29Q54TRlXjZa', '09055171589', 'Soledad', 'female', '18-25', '2025-10-25 05:56:29', NULL),
(5, 'Manalo, Mary Jasmine Bolado', 'majayjay0123@gmail.com', '$2y$10$0K.NrLGtnBvGHKqEMgRT5egeu7wvhXLMFs2/pAeeUktQW4aGjhc8O', '09773071679', 'Pinagdanlayan', 'female', '18-25', '2025-11-14 23:46:20', NULL),
(7, 'Marrry Manalo', 'irmamanalo7@gmail.com', '$2y$10$ydcxo8GMD9IqoHeJDW1hRu07yzBNyLLZFdoOoT5BaOAqG1NgFqFce', '977307168', 'Soledad', 'female', '26-35', '2025-11-21 13:53:56', NULL),
(8, 'Marrry Manalo', 'emamanalo7@gmail.com', '$2y$10$YOqKIRF2dKYCV1WFocuGKexHvMM83QWcjNWb4oX0baz2rGhFINNxm', '0977307168', 'Soledad', 'female', '46-55', '2025-11-21 14:07:06', NULL),
(9, 'Jomaica Ecal', 'jomaicaeca@gmail.com', '$2y$10$RcfHU.P6bvz3IFUMo3k.QugZ2a6W9d4.rnEw.AuoUiKrVArHLPHGu', '095602935522', 'San Jose', 'female', '18-25', '2025-11-22 06:42:42', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `author_id` (`author_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_type` (`type`),
  ADD KEY `idx_published_at` (`published_at`);

--
-- Indexes for table `barangay_stats`
--
ALTER TABLE `barangay_stats`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_barangay` (`barangay_name`),
  ADD KEY `idx_risk_level` (`risk_level`);

--
-- Indexes for table `danger_zones`
--
ALTER TABLE `danger_zones`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `emergency_contacts`
--
ALTER TABLE `emergency_contacts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_category` (`category`),
  ADD KEY `idx_is_active` (`is_active`);

--
-- Indexes for table `hotlines`
--
ALTER TABLE `hotlines`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `incidents`
--
ALTER TABLE `incidents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `incident_files`
--
ALTER TABLE `incident_files`
  ADD PRIMARY KEY (`id`),
  ADD KEY `incident_id` (`incident_id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `system_logs`
--
ALTER TABLE `system_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_action` (`action`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `barangay_stats`
--
ALTER TABLE `barangay_stats`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `danger_zones`
--
ALTER TABLE `danger_zones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `emergency_contacts`
--
ALTER TABLE `emergency_contacts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `hotlines`
--
ALTER TABLE `hotlines`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `incidents`
--
ALTER TABLE `incidents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=106;

--
-- AUTO_INCREMENT for table `incident_files`
--
ALTER TABLE `incident_files`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT for table `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `system_logs`
--
ALTER TABLE `system_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `announcements`
--
ALTER TABLE `announcements`
  ADD CONSTRAINT `announcements_ibfk_1` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD CONSTRAINT `password_resets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `system_logs`
--
ALTER TABLE `system_logs`
  ADD CONSTRAINT `system_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
