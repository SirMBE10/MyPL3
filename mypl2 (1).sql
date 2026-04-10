-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Apr 07, 2026 at 12:38 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `mypl2`
--

-- --------------------------------------------------------

--
-- Table structure for table `comment`
--

CREATE TABLE `comment` (
  `id` int NOT NULL,
  `content` longtext NOT NULL,
  `created_at` datetime NOT NULL,
  `author_id` int NOT NULL,
  `video_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `comment`
--

INSERT INTO `comment` (`id`, `content`, `created_at`, `author_id`, `video_id`) VALUES
(1, 'Le meilleur club du monde !', '2026-04-06 23:54:46', 15, 8),
(2, 'COME ON YOU SEAGULLS\r\n', '2026-04-06 23:57:03', 16, 5);

-- --------------------------------------------------------

--
-- Table structure for table `doctrine_migration_versions`
--

CREATE TABLE `doctrine_migration_versions` (
  `version` varchar(191) NOT NULL,
  `executed_at` datetime DEFAULT NULL,
  `execution_time` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `doctrine_migration_versions`
--

INSERT INTO `doctrine_migration_versions` (`version`, `executed_at`, `execution_time`) VALUES
('DoctrineMigrations\\Version20260404231503', '2026-04-04 23:15:11', 127),
('DoctrineMigrations\\Version20260405232813', '2026-04-05 23:28:48', 31),
('DoctrineMigrations\\Version20260405233914', '2026-04-05 23:39:52', 20),
('DoctrineMigrations\\Version20260406000513', '2026-04-06 00:05:26', 71),
('DoctrineMigrations\\Version20260406232404', '2026-04-06 23:24:19', 168),
('DoctrineMigrations\\Version20260406234528', '2026-04-06 23:45:38', 59),
('DoctrineMigrations\\Version20260407000221', '2026-04-07 00:02:31', 22),
('DoctrineMigrations\\Version20260407001707', '2026-04-07 00:17:18', 27);

-- --------------------------------------------------------

--
-- Table structure for table `match_video`
--

CREATE TABLE `match_video` (
  `id` int NOT NULL,
  `title` varchar(255) NOT NULL,
  `youtube_id` varchar(255) NOT NULL,
  `description` longtext
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `match_video`
--

INSERT INTO `match_video` (`id`, `title`, `youtube_id`, `description`) VALUES
(1, 'Spurs 0-3 Nottingham Forest | Premier League | Extended Highlights ', 'zJ57lt2etsk', NULL),
(2, 'Aston Villa 2-0 West Ham | Premier League Extended Highlights', '_fQw7NVcZw8', NULL),
(3, 'Everton 3-0 Chelsea | HIGHLIGHTS - Extended | Premier League 2025/26', '5S4u1Fw7tqc', NULL),
(4, 'Extended Premier League Highlights | Newcastle United 1 - 2 Sunderland AFC', '150L08BrBIk', NULL),
(5, 'EXTENDED HIGHLIGHTS | Brighton v Liverpool | Premier League', 'b-WAlGsPTqg', NULL),
(6, 'Aston Villa 1-4 Chelsea | HIGHLIGHTS - Extended | Premier League 2025/26', 'YOXWBdore0Y', NULL),
(7, 'Manchester City vs Nottingham Forest | Premier League | Extended Highlights ', 'YYoibPfS-fg', NULL),
(8, ' Bournemouth v Man Utd | Extended Highlights', 'uURijQs2UrE', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `messenger_messages`
--

CREATE TABLE `messenger_messages` (
  `id` bigint NOT NULL,
  `body` longtext NOT NULL,
  `headers` longtext NOT NULL,
  `queue_name` varchar(190) NOT NULL,
  `created_at` datetime NOT NULL,
  `available_at` datetime NOT NULL,
  `delivered_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `player`
--

CREATE TABLE `player` (
  `id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `club` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int NOT NULL,
  `email` varchar(180) NOT NULL,
  `roles` json NOT NULL,
  `password` varchar(255) NOT NULL,
  `pseudo` varchar(255) NOT NULL,
  `pays` varchar(255) NOT NULL,
  `club_favori` varchar(255) DEFAULT NULL,
  `preferred_player` varchar(255) DEFAULT NULL,
  `profile_picture` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user`
--
CREATE TABLE `joueurs` (
  `id` int NOT NULL,
  `fpl_id` int NOT NULL,
  `nom` varchar(100) NOT NULL,
  `prenom` varchar(50) DEFAULT NULL,
  `nom_famille` varchar(50) DEFAULT NULL,
  `club` varchar(50) NOT NULL,
  `poste` varchar(10) DEFAULT NULL,
  `buts` int DEFAULT '0',
  `passes` int DEFAULT '0',
  `cleansheets` int DEFAULT '0',
  `minutes` int DEFAULT '0',
  `jaunes` int DEFAULT '0',
  `rouges` int DEFAULT '0',
  `photo` varchar(255) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `joueurs`
--

INSERT INTO `joueurs` (`id`, `fpl_id`, `nom`, `prenom`, `nom_famille`, `club`, `poste`, `buts`, `passes`, `cleansheets`, `minutes`, `jaunes`, `rouges`, `photo`, `updated_at`) VALUES
(1, 1, 'David Raya Martín', 'David', 'Raya Martín', 'Arsenal', 'GK', 0, 0, 8, 1350, 1, 0, '154561.jpg', '2025-12-06 15:39:11'),
(2, 2, 'Kepa Arrizabalaga Revuelta', 'Kepa', 'Arrizabalaga Revuelta', 'Arsenal', 'GK', 0, 0, 0, 0, 0, 0, '109745.jpg', '2025-12-06 15:39:11'),
(3, 3, 'Karl Hein', 'Karl', 'Hein', 'Arsenal', 'GK', 0, 0, 0, 0, 0, 0, '463748.jpg', '2025-12-06 15:39:11'),
(4, 4, 'Tommy Setford', 'Tommy', 'Setford', 'Arsenal', 'GK', 0, 0, 0, 0, 0, 0, '551221.jpg', '2025-12-06 15:39:11'),
(5, 5, 'Gabriel dos Santos Magalhães', 'Gabriel', 'dos Santos Magalhães', 'Arsenal', 'DEF', 1, 2, 7, 990, 1, 0, '226597.jpg', '2025-12-06 15:39:11'),
(6, 6, 'William Saliba', 'William', 'Saliba', 'Arsenal', 'DEF', 0, 0, 5, 814, 0, 0, '462424.jpg', '2025-12-06 15:39:11'),
(7, 7, 'Riccardo Calafiori', 'Riccardo', 'Calafiori', 'Arsenal', 'DEF', 1, 2, 8, 1166, 5, 0, '466075.jpg', '2025-12-06 15:39:11'),
(8, 8, 'Jurriën Timber', 'Jurriën', 'Timber', 'Arsenal', 'DEF', 2, 3, 6, 1197, 2, 0, '445122.jpg', '2025-12-06 15:39:11'),
(9, 9, 'Jakub Kiwior', 'Jakub', 'Kiwior', 'Arsenal', 'DEF', 0, 0, 0, 0, 0, 0, '440854.jpg', '2025-12-06 15:39:11'),
(10, 10, 'Myles Lewis-Skelly', 'Myles', 'Lewis-Skelly', 'Arsenal', 'DEF', 0, 0, 0, 136, 2, 0, '499169.jpg', '2025-12-06 15:39:11'),
(11, 11, 'Benjamin White', 'Benjamin', 'White', 'Arsenal', 'DEF', 0, 1, 2, 250, 0, 0, '198869.jpg', '2025-12-06 15:39:11'),
(12, 13, 'Brayden Clarke', 'Brayden', 'Clarke', 'Arsenal', 'DEF', 0, 0, 0, 0, 0, 0, '563324.jpg', '2025-12-06 15:39:11'),
(13, 14, 'Maldini Kacurri', 'Maldini', 'Kacurri', 'Arsenal', 'DEF', 0, 0, 0, 0, 0, 0, '588793.jpg', '2025-12-06 15:39:11'),
(14, 15, 'Josh Nichols', 'Josh', 'Nichols', 'Arsenal', 'DEF', 0, 0, 0, 0, 0, 0, '499167.jpg', '2025-12-06 15:39:11'),
(15, 16, 'Bukayo Saka', 'Bukayo', 'Saka', 'Arsenal', 'MID', 4, 2, 5, 968, 1, 0, '223340.jpg', '2025-12-06 15:39:11'),
(16, 17, 'Martin Ødegaard', 'Martin', 'Ødegaard', 'Arsenal', 'MID', 0, 1, 2, 414, 0, 0, '184029.jpg', '2025-12-06 15:39:11'),
(17, 18, 'Noni Madueke', 'Noni', 'Madueke', 'Arsenal', 'MID', 0, 0, 3, 420, 0, 0, '248857.jpg', '2025-12-06 15:39:11'),
(18, 19, 'Gabriel Martinelli Silva', 'Gabriel', 'Martinelli Silva', 'Arsenal', 'MID', 1, 0, 2, 334, 0, 0, '444145.jpg', '2025-12-06 15:39:11'),
(19, 20, 'Leandro Trossard', 'Leandro', 'Trossard', 'Arsenal', 'MID', 4, 3, 4, 759, 0, 0, '116216.jpg', '2025-12-06 15:39:11'),
(20, 21, 'Declan Rice', 'Declan', 'Rice', 'Arsenal', 'MID', 2, 5, 7, 1245, 1, 0, '204480.jpg', '2025-12-06 15:39:11'),
(21, 22, 'Mikel Merino Zazón', 'Mikel', 'Merino Zazón', 'Arsenal', 'MID', 3, 3, 3, 725, 0, 0, '195384.jpg', '2025-12-06 15:39:11'),
(22, 23, 'Fábio Ferreira Vieira', 'Fábio', 'Ferreira Vieira', 'Arsenal', 'MID', 0, 0, 0, 0, 0, 0, '438098.jpg', '2025-12-06 15:39:11'),
(23, 24, 'Christian Nørgaard', 'Christian', 'Nørgaard', 'Arsenal', 'MID', 0, 0, 0, 14, 0, 0, '128295.jpg', '2025-12-06 15:39:11'),
(24, 25, 'Ethan Nwaneri', 'Ethan', 'Nwaneri', 'Arsenal', 'MID', 0, 0, 1, 165, 0, 0, '499175.jpg', '2025-12-06 15:39:11'),
(25, 26, 'Martín Zubimendi Ibáñez', 'Martín', 'Zubimendi Ibáñez', 'Arsenal', 'MID', 2, 1, 8, 1263, 3, 0, '481655.jpg', '2025-12-06 15:39:11'),
(26, 28, 'Ismeal Kabia', 'Ismeal', 'Kabia', 'Arsenal', 'MID', 0, 0, 0, 0, 0, 0, '588796.jpg', '2025-12-06 15:39:11'),
(27, 29, 'Albert Sambi Lokonga', 'Albert', 'Sambi Lokonga', 'Arsenal', 'MID', 0, 0, 0, 0, 0, 0, '437742.jpg', '2025-12-06 15:39:11'),
(28, 30, 'Kai Havertz', 'Kai', 'Havertz', 'Arsenal', 'FWD', 0, 0, 0, 30, 0, 0, '219847.jpg', '2025-12-06 15:39:11'),
(29, 31, 'Gabriel Fernando de Jesus', 'Gabriel', 'Fernando de Jesus', 'Arsenal', 'FWD', 0, 0, 0, 0, 0, 0, '205651.jpg', '2025-12-06 15:39:11'),
(30, 266, 'Eberechi Eze', 'Eberechi', 'Eze', 'Arsenal', 'MID', 4, 3, 6, 935, 0, 0, '232413.jpg', '2025-12-06 15:39:11'),
(31, 662, 'Cristhian Mosquera', 'Cristhian', 'Mosquera', 'Arsenal', 'DEF', 0, 0, 1, 429, 1, 0, '500040.jpg', '2025-12-06 15:39:11'),
(32, 666, 'Viktor Gyökeres', 'Viktor', 'Gyökeres', 'Arsenal', 'FWD', 4, 0, 5, 871, 2, 0, '224117.jpg', '2025-12-06 15:39:11'),
(33, 700, 'Max Dowman', 'Max', 'Dowman', 'Arsenal', 'MID', 0, 1, 0, 27, 0, 0, '616077.jpg', '2025-12-06 15:39:11'),
(34, 711, 'Andre Harriman-Annous', 'Andre', 'Harriman-Annous', 'Arsenal', 'MID', 0, 0, 0, 0, 0, 0, '646243.jpg', '2025-12-06 15:39:11'),
(35, 725, 'Piero Hincapié', 'Piero', 'Hincapié', 'Arsenal', 'DEF', 0, 0, 1, 383, 1, 0, '448104.jpg', '2025-12-06 15:39:11'),
(36, 32, 'Emiliano Martínez Romero', 'Emiliano', 'Martínez Romero', 'Aston Villa', 'GK', 0, 0, 4, 1080, 1, 0, '98980.jpg', '2025-12-06 15:39:11'),
(37, 33, 'Marco Bizot', 'Marco', 'Bizot', 'Aston Villa', 'GK', 0, 0, 1, 270, 2, 0, '72147.jpg', '2025-12-06 15:39:11'),
(38, 34, 'Joe Gauci', 'Joe', 'Gauci', 'Aston Villa', 'GK', 0, 0, 0, 0, 0, 0, '462492.jpg', '2025-12-06 15:39:11'),
(39, 35, 'Filip Marschall', 'Filip', 'Marschall', 'Aston Villa', 'GK', 0, 0, 0, 0, 0, 0, '462381.jpg', '2025-12-06 15:39:11'),
(40, 36, 'Matty Cash', 'Matty', 'Cash', 'Aston Villa', 'DEF', 3, 1, 5, 1322, 3, 0, '199796.jpg', '2025-12-06 15:39:11'),
(41, 37, 'Lucas Digne', 'Lucas', 'Digne', 'Aston Villa', 'DEF', 0, 3, 5, 972, 2, 0, '101188.jpg', '2025-12-06 15:39:11'),
(42, 38, 'Ezri Konsa Ngoyo', 'Ezri', 'Konsa Ngoyo', 'Aston Villa', 'DEF', 0, 0, 5, 1235, 0, 1, '199798.jpg', '2025-12-06 15:39:11'),
(43, 39, 'Ian Maatsen', 'Ian', 'Maatsen', 'Aston Villa', 'DEF', 0, 0, 0, 373, 1, 0, '441302.jpg', '2025-12-06 15:39:11'),
(44, 40, 'Tyrone Mings', 'Tyrone', 'Mings', 'Aston Villa', 'DEF', 0, 0, 2, 497, 0, 0, '149484.jpg', '2025-12-06 15:39:11'),
(45, 41, 'Pau Torres', 'Pau', 'Torres', 'Aston Villa', 'DEF', 0, 1, 3, 952, 0, 0, '244954.jpg', '2025-12-06 15:39:11'),
(46, 42, 'Andrés García', 'Andrés', 'García', 'Aston Villa', 'DEF', 0, 0, 0, 0, 0, 0, '606798.jpg', '2025-12-06 15:39:11'),
(47, 43, 'Álex Moreno Lopera', 'Álex', 'Moreno Lopera', 'Aston Villa', 'DEF', 0, 0, 0, 0, 0, 0, '106468.jpg', '2025-12-06 15:39:11'),
(48, 44, 'Lamare Bogarde', 'Lamare', 'Bogarde', 'Aston Villa', 'DEF', 0, 0, 1, 318, 1, 0, '515597.jpg', '2025-12-06 15:39:11'),
(49, 45, 'Lino da Cruz Sousa', 'Lino', 'da Cruz Sousa', 'Aston Villa', 'DEF', 0, 0, 0, 0, 0, 0, '514315.jpg', '2025-12-06 15:39:11'),
(50, 46, 'Yasin Özcan', 'Yasin', 'Özcan', 'Aston Villa', 'DEF', 0, 0, 0, 0, 0, 0, '587178.jpg', '2025-12-06 15:39:11'),
(51, 47, 'Morgan Rogers', 'Morgan', 'Rogers', 'Aston Villa', 'MID', 3, 3, 5, 1336, 2, 0, '244850.jpg', '2025-12-06 15:39:11'),
(52, 48, 'Youri Tielemans', 'Youri', 'Tielemans', 'Aston Villa', 'MID', 0, 1, 2, 601, 0, 0, '166989.jpg', '2025-12-06 15:39:11'),
(53, 49, 'Leon Bailey', 'Leon', 'Bailey', 'Aston Villa', 'MID', 0, 0, 0, 0, 0, 0, '215711.jpg', '2025-12-06 15:39:11'),
(54, 50, 'Emiliano Buendía Stati', 'Emiliano', 'Buendía Stati', 'Aston Villa', 'MID', 4, 2, 2, 540, 2, 0, '195546.jpg', '2025-12-06 15:39:11'),
(55, 51, 'Samuel Iling-Junior', 'Samuel', 'Iling-Junior', 'Aston Villa', 'MID', 0, 0, 0, 0, 0, 0, '469247.jpg', '2025-12-06 15:39:11'),
(56, 53, 'Donyell Malen', 'Donyell', 'Malen', 'Aston Villa', 'MID', 4, 1, 1, 488, 0, 0, '204646.jpg', '2025-12-06 15:39:11'),
(57, 54, 'John McGinn', 'John', 'McGinn', 'Aston Villa', 'MID', 1, 1, 6, 1144, 3, 0, '122806.jpg', '2025-12-06 15:39:11'),
(58, 55, 'Ross Barkley', 'Ross', 'Barkley', 'Aston Villa', 'MID', 1, 1, 0, 114, 0, 0, '88894.jpg', '2025-12-06 15:39:11'),
(59, 56, 'Enzo Barrenechea', 'Enzo', 'Barrenechea', 'Aston Villa', 'MID', 0, 0, 0, 0, 0, 0, '491287.jpg', '2025-12-06 15:39:11'),
(60, 57, 'Lewis Dobbin', 'Lewis', 'Dobbin', 'Aston Villa', 'MID', 0, 0, 0, 0, 0, 0, '461421.jpg', '2025-12-06 15:39:11'),
(61, 58, 'Boubacar Kamara', 'Boubacar', 'Kamara', 'Aston Villa', 'MID', 1, 3, 4, 980, 3, 0, '226944.jpg', '2025-12-06 15:39:11'),
(62, 59, 'Amadou Onana', 'Amadou', 'Onana', 'Aston Villa', 'MID', 2, 0, 3, 664, 2, 0, '449871.jpg', '2025-12-06 15:39:11'),
(63, 60, 'Ben Broggio', 'Ben', 'Broggio', 'Aston Villa', 'MID', 0, 0, 0, 0, 0, 0, '577731.jpg', '2025-12-06 15:39:11'),
(64, 61, 'Leander Dendoncker', 'Leander', 'Dendoncker', 'Aston Villa', 'MID', 0, 0, 0, 0, 0, 0, '151589.jpg', '2025-12-06 15:39:11'),
(65, 62, 'Jamaldeen Jimoh-Aloba', 'Jamaldeen', 'Jimoh-Aloba', 'Aston Villa', 'MID', 0, 0, 0, 0, 0, 0, '559962.jpg', '2025-12-06 15:39:11'),
(66, 63, 'Kadan Young', 'Kadan', 'Young', 'Aston Villa', 'MID', 0, 0, 0, 0, 0, 0, '537403.jpg', '2025-12-06 15:39:11'),
(67, 64, 'Ollie Watkins', 'Ollie', 'Watkins', 'Aston Villa', 'FWD', 3, 0, 5, 1119, 0, 0, '178301.jpg', '2025-12-06 15:39:11'),
(68, 65, 'Zépiqueno Redmond', 'Zépiqueno', 'Redmond', 'Aston Villa', 'FWD', 0, 0, 0, 0, 0, 0, '576756.jpg', '2025-12-06 15:39:11'),
(69, 389, 'Harvey Elliott', 'Harvey', 'Elliott', 'Aston Villa', 'MID', 0, 0, 0, 97, 0, 0, '444884.jpg', '2025-12-06 15:39:11'),
(70, 456, 'Jadon Sancho', 'Jadon', 'Sancho', 'Aston Villa', 'MID', 0, 0, 0, 126, 0, 0, '209243.jpg', '2025-12-06 15:39:11'),
(71, 677, 'Evann Guessand', 'Evann', 'Guessand', 'Aston Villa', 'MID', 0, 2, 1, 505, 0, 0, '485337.jpg', '2025-12-06 15:39:11'),
(72, 688, 'James Wright', 'James', 'Wright', 'Aston Villa', 'GK', 0, 0, 0, 0, 0, 0, '481283.jpg', '2025-12-06 15:39:11'),
(73, 701, 'Triston Rowe', 'Triston', 'Rowe', 'Aston Villa', 'DEF', 0, 0, 0, 0, 0, 0, '569577.jpg', '2025-12-06 15:39:11'),
(74, 702, 'Bradley Burrowes', 'Bradley', 'Burrowes', 'Aston Villa', 'MID', 0, 0, 0, 16, 0, 0, '645618.jpg', '2025-12-06 15:39:11'),
(75, 703, 'Sam Proctor', 'Sam', 'Proctor', 'Aston Villa', 'GK', 0, 0, 0, 0, 0, 0, '564505.jpg', '2025-12-06 15:39:11'),
(76, 710, 'Travis Patterson', 'Travis', 'Patterson', 'Aston Villa', 'DEF', 0, 0, 0, 0, 0, 0, '534836.jpg', '2025-12-06 15:39:11'),
(77, 719, 'Victor Lindelöf', 'Victor', 'Lindelöf', 'Aston Villa', 'DEF', 0, 0, 0, 25, 0, 0, '184667.jpg', '2025-12-06 15:39:11'),
(78, 754, 'George Hemmings', 'George', 'Hemmings', 'Aston Villa', 'MID', 0, 0, 0, 0, 0, 0, '577285.jpg', '2025-12-06 15:39:11'),
(79, 757, 'Ronnie Hollingshead', 'Ronnie', 'Hollingshead', 'Aston Villa', 'GK', 0, 0, 0, 0, 0, 0, '516875.jpg', '2025-12-06 15:39:11'),
(80, 183, 'Max Weiß', 'Max', 'Weiß', 'Burnley', 'GK', 0, 0, 0, 0, 0, 0, '518030.jpg', '2025-12-06 15:39:11'),
(81, 184, 'Etienne Green', 'Etienne', 'Green', 'Burnley', 'GK', 0, 0, 0, 0, 0, 0, '489571.jpg', '2025-12-06 15:39:11'),
(82, 185, 'Václav Hladký', 'Václav', 'Hladký', 'Burnley', 'GK', 0, 0, 0, 0, 0, 0, '51943.jpg', '2025-12-06 15:39:11'),
(83, 186, 'Connor Roberts', 'Connor', 'Roberts', 'Burnley', 'DEF', 0, 0, 0, 0, 0, 0, '192290.jpg', '2025-12-06 15:39:11'),
(84, 187, 'Kyle Walker', 'Kyle', 'Walker', 'Burnley', 'DEF', 0, 1, 2, 1289, 4, 0, '58621.jpg', '2025-12-06 15:39:11'),
(85, 188, 'Hannes Delcroix', 'Hannes', 'Delcroix', 'Burnley', 'DEF', 0, 0, 0, 0, 0, 0, '247245.jpg', '2025-12-06 15:39:11'),
(86, 189, 'Owen Dodgson', 'Owen', 'Dodgson', 'Burnley', 'DEF', 0, 0, 0, 0, 0, 0, '461567.jpg', '2025-12-06 15:39:11'),
(87, 190, 'Hjalmar Ekdal', 'Hjalmar', 'Ekdal', 'Burnley', 'DEF', 0, 0, 1, 652, 0, 0, '478969.jpg', '2025-12-06 15:39:11'),
(88, 191, 'Maxime Estève', 'Maxime', 'Estève', 'Burnley', 'DEF', 0, 0, 2, 1281, 0, 0, '477717.jpg', '2025-12-06 15:39:11'),
(89, 192, 'Quilindschy Hartman', 'Quilindschy', 'Hartman', 'Burnley', 'DEF', 0, 4, 2, 1247, 1, 0, '494960.jpg', '2025-12-06 15:39:11'),
(90, 193, 'Bashir Humphreys', 'Bashir', 'Humphreys', 'Burnley', 'DEF', 0, 0, 0, 2, 0, 0, '461188.jpg', '2025-12-06 15:39:11'),
(91, 194, 'Jordan Beyer', 'Jordan', 'Beyer', 'Burnley', 'DEF', 0, 0, 0, 0, 0, 0, '241231.jpg', '2025-12-06 15:39:11'),
(92, 195, 'Lucas Pires Silva', 'Lucas', 'Pires Silva', 'Burnley', 'DEF', 0, 0, 0, 38, 0, 0, '549329.jpg', '2025-12-06 15:39:11'),
(93, 196, 'Shurandy Sambo', 'Shurandy', 'Sambo', 'Burnley', 'DEF', 0, 0, 0, 0, 0, 0, '450072.jpg', '2025-12-06 15:39:11'),
(94, 197, 'Oliver Sonne', 'Oliver', 'Sonne', 'Burnley', 'DEF', 0, 0, 0, 102, 0, 0, '519895.jpg', '2025-12-06 15:39:11'),
(95, 198, 'Axel Tuanzebe', 'Axel', 'Tuanzebe', 'Burnley', 'DEF', 0, 0, 1, 630, 1, 0, '180804.jpg', '2025-12-06 15:39:11'),
(96, 199, 'Joe Worrall', 'Joe', 'Worrall', 'Burnley', 'DEF', 0, 0, 0, 19, 0, 0, '208912.jpg', '2025-12-06 15:39:11'),
(97, 200, 'Jaidon Anthony', 'Jaidon', 'Anthony', 'Burnley', 'MID', 4, 2, 3, 1029, 3, 0, '444180.jpg', '2025-12-06 15:39:11'),
(98, 201, 'Manuel Benson Hedilazio', 'Manuel', 'Benson Hedilazio', 'Burnley', 'MID', 0, 0, 0, 0, 0, 0, '183751.jpg', '2025-12-06 15:39:11'),
(99, 202, 'Jacob Bruun Larsen', 'Jacob', 'Bruun Larsen', 'Burnley', 'MID', 0, 1, 1, 514, 0, 0, '179458.jpg', '2025-12-06 15:39:11'),
(100, 203, 'Enock Agyei', 'Enock', 'Agyei', 'Burnley', 'MID', 0, 0, 0, 0, 0, 0, '578614.jpg', '2025-12-06 15:39:11'),
(101, 204, 'Darko Churlinov', 'Darko', 'Churlinov', 'Burnley', 'MID', 0, 0, 0, 0, 0, 0, '250735.jpg', '2025-12-06 15:39:11'),
(102, 205, 'Josh Cullen', 'Josh', 'Cullen', 'Burnley', 'MID', 2, 1, 3, 1220, 1, 0, '172567.jpg', '2025-12-06 15:39:11'),
(103, 206, 'Marcus Edwards', 'Marcus', 'Edwards', 'Burnley', 'MID', 0, 0, 0, 54, 0, 0, '174592.jpg', '2025-12-06 15:39:11'),
(104, 207, 'Hannibal Mejbri', 'Hannibal', 'Mejbri', 'Burnley', 'MID', 0, 2, 1, 395, 3, 0, '465527.jpg', '2025-12-06 15:39:11'),
(105, 208, 'Luca Koleosho', 'Luca', 'Koleosho', 'Burnley', 'MID', 0, 0, 0, 0, 0, 0, '487702.jpg', '2025-12-06 15:39:11'),
(106, 209, 'Josh Laurent', 'Josh', 'Laurent', 'Burnley', 'MID', 0, 0, 0, 578, 1, 0, '167887.jpg', '2025-12-06 15:39:11'),
(107, 210, 'Loum Tchaouna', 'Loum', 'Tchaouna', 'Burnley', 'MID', 1, 1, 2, 629, 1, 0, '469272.jpg', '2025-12-06 15:39:11'),
(108, 211, 'Aaron Ramsey', 'Aaron', 'Ramsey', 'Burnley', 'MID', 0, 0, 0, 0, 0, 0, '447715.jpg', '2025-12-06 15:39:11'),
(109, 212, 'Oluwaseun Adewumi', 'Oluwaseun', 'Adewumi', 'Burnley', 'MID', 0, 0, 0, 0, 0, 0, '576323.jpg', '2025-12-06 15:39:11'),
(110, 213, 'Jaydon Banel', 'Jaydon', 'Banel', 'Burnley', 'MID', 0, 0, 0, 0, 0, 0, '551206.jpg', '2025-12-06 15:39:11'),
(111, 214, 'Mike Trésor Ndayishimiye', 'Mike', 'Trésor Ndayishimiye', 'Burnley', 'MID', 0, 0, 0, 0, 0, 0, '437748.jpg', '2025-12-06 15:39:11'),
(112, 215, 'Zian Flemming', 'Zian', 'Flemming', 'Burnley', 'FWD', 4, 0, 1, 562, 2, 0, '431639.jpg', '2025-12-06 15:39:11'),
(113, 216, 'Zeki Amdouni', 'Zeki', 'Amdouni', 'Burnley', 'FWD', 0, 0, 0, 0, 0, 0, '492831.jpg', '2025-12-06 15:39:11'),
(114, 217, 'Lyle Foster', 'Lyle', 'Foster', 'Burnley', 'FWD', 2, 1, 3, 789, 2, 0, '435973.jpg', '2025-12-06 15:39:11'),
(115, 218, 'Ashley Barnes', 'Ashley', 'Barnes', 'Burnley', 'FWD', 0, 0, 0, 7, 0, 0, '44699.jpg', '2025-12-06 15:39:11'),
(116, 219, 'Michael Obafemi', 'Michael', 'Obafemi', 'Burnley', 'FWD', 0, 0, 0, 0, 0, 0, '220598.jpg', '2025-12-06 15:39:11'),
(117, 470, 'Martin Dúbravka', 'Martin', 'Dúbravka', 'Burnley', 'GK', 0, 0, 2, 1289, 0, 0, '67089.jpg', '2025-12-06 15:39:11'),
(118, 676, 'Lesley Ugochukwu', 'Lesley', 'Ugochukwu', 'Burnley', 'MID', 2, 1, 2, 737, 0, 1, '503714.jpg', '2025-12-06 15:39:11'),
(119, 680, 'Armando Broja', 'Armando', 'Broja', 'Burnley', 'FWD', 0, 0, 0, 140, 0, 0, '440323.jpg', '2025-12-06 15:39:11'),
(120, 722, 'Florentino Ibrain Morris Luís', 'Florentino Ibrain', 'Morris Luís', 'Burnley', 'MID', 0, 1, 2, 913, 1, 0, '216055.jpg', '2025-12-06 15:39:11'),
(121, 66, 'Norberto Murara Neto', 'Norberto', 'Murara Neto', 'Bournemouth', 'GK', 0, 0, 0, 0, 0, 0, '69752.jpg', '2025-12-06 15:39:11'),
(122, 67, 'Đorđe Petrović', 'Đorđe', 'Petrović', 'Bournemouth', 'GK', 0, 0, 4, 1289, 1, 0, '457569.jpg', '2025-12-06 15:39:11'),
(123, 68, 'Will Dennis', 'Will', 'Dennis', 'Bournemouth', 'GK', 0, 0, 0, 0, 0, 0, '444172.jpg', '2025-12-06 15:39:11'),
(124, 69, 'Callan McKenna', 'Callan', 'McKenna', 'Bournemouth', 'GK', 0, 0, 0, 0, 0, 0, '568791.jpg', '2025-12-06 15:39:11'),
(125, 70, 'Alex Paulsen', 'Alex', 'Paulsen', 'Bournemouth', 'GK', 0, 0, 0, 0, 0, 0, '495145.jpg', '2025-12-06 15:39:11'),
(126, 71, 'Illia Zabarnyi', 'Illia', 'Zabarnyi', 'Bournemouth', 'DEF', 0, 0, 0, 0, 0, 0, '477580.jpg', '2025-12-06 15:39:11'),
(127, 72, 'Marcos Senesi Barón', 'Marcos', 'Senesi Barón', 'Bournemouth', 'DEF', 0, 3, 4, 1186, 5, 0, '221466.jpg', '2025-12-06 15:39:11'),
(128, 73, 'Adam Smith', 'Adam', 'Smith', 'Bournemouth', 'DEF', 0, 0, 1, 325, 0, 0, '54469.jpg', '2025-12-06 15:39:11'),
(129, 74, 'Adrien Truffert', 'Adrien', 'Truffert', 'Bournemouth', 'DEF', 0, 1, 4, 1261, 3, 0, '494521.jpg', '2025-12-06 15:39:11'),
(130, 75, 'Matai Akinmboni', 'Matai', 'Akinmboni', 'Bournemouth', 'DEF', 0, 0, 0, 0, 0, 0, '541462.jpg', '2025-12-06 15:39:11'),
(131, 76, 'Owen Bevan', 'Owen', 'Bevan', 'Bournemouth', 'DEF', 0, 0, 0, 0, 0, 0, '518906.jpg', '2025-12-06 15:39:11'),
(132, 77, 'James Hill', 'James', 'Hill', 'Bournemouth', 'DEF', 0, 0, 2, 273, 1, 0, '463981.jpg', '2025-12-06 15:39:11'),
(133, 78, 'Julián Araujo Zúñiga', 'Julián', 'Araujo Zúñiga', 'Bournemouth', 'DEF', 0, 0, 0, 0, 0, 0, '436893.jpg', '2025-12-06 15:39:11'),
(134, 79, 'Chris Mepham', 'Chris', 'Mepham', 'Bournemouth', 'DEF', 0, 0, 0, 0, 0, 0, '223911.jpg', '2025-12-06 15:39:11'),
(135, 80, 'Julio Soler Barreto', 'Julio', 'Soler Barreto', 'Bournemouth', 'DEF', 0, 0, 0, 21, 0, 0, '575901.jpg', '2025-12-06 15:39:11'),
(136, 81, 'Justin Kluivert', 'Justin', 'Kluivert', 'Bournemouth', 'MID', 1, 0, 2, 509, 3, 0, '222683.jpg', '2025-12-06 15:39:11'),
(137, 82, 'Antoine Semenyo', 'Antoine', 'Semenyo', 'Bournemouth', 'MID', 6, 4, 4, 1199, 3, 0, '437730.jpg', '2025-12-06 15:39:11'),
(138, 84, 'Marcus Tavernier', 'Marcus', 'Tavernier', 'Bournemouth', 'MID', 3, 1, 5, 1095, 1, 0, '201658.jpg', '2025-12-06 15:39:11'),
(139, 85, 'Tyler Adams', 'Tyler', 'Adams', 'Bournemouth', 'MID', 2, 1, 4, 1192, 5, 0, '200785.jpg', '2025-12-06 15:39:11'),
(140, 86, 'David Brooks', 'David', 'Brooks', 'Bournemouth', 'MID', 0, 1, 3, 628, 5, 0, '111317.jpg', '2025-12-06 15:39:11'),
(141, 87, 'Ryan Christie', 'Ryan', 'Christie', 'Bournemouth', 'MID', 1, 1, 0, 271, 1, 0, '158499.jpg', '2025-12-06 15:39:11'),
(142, 88, 'Lewis Cook', 'Lewis', 'Cook', 'Bournemouth', 'MID', 0, 0, 0, 214, 0, 1, '155408.jpg', '2025-12-06 15:39:11'),
(143, 89, 'Philip Billing', 'Philip', 'Billing', 'Bournemouth', 'MID', 0, 0, 0, 0, 0, 0, '168991.jpg', '2025-12-06 15:39:11'),
(144, 90, 'Alex Scott', 'Alex', 'Scott', 'Bournemouth', 'MID', 1, 1, 4, 925, 2, 0, '503139.jpg', '2025-12-06 15:39:11'),
(145, 91, 'Luis Sinisterra Lucumí', 'Luis', 'Sinisterra Lucumí', 'Bournemouth', 'MID', 0, 0, 0, 0, 0, 0, '224995.jpg', '2025-12-06 15:39:11'),
(146, 92, 'Romain Faivre', 'Romain', 'Faivre', 'Bournemouth', 'MID', 0, 0, 0, 0, 0, 0, '441240.jpg', '2025-12-06 15:39:11'),
(147, 93, 'Hamed Traorè', 'Hamed', 'Traorè', 'Bournemouth', 'MID', 0, 1, 0, 16, 0, 0, '424044.jpg', '2025-12-06 15:39:11'),
(148, 94, 'Dominic Sadi', 'Dominic', 'Sadi', 'Bournemouth', 'MID', 0, 0, 0, 0, 0, 0, '550596.jpg', '2025-12-06 15:39:11'),
(149, 95, 'Zain Silcott-Duberry', 'Zain', 'Silcott-Duberry', 'Bournemouth', 'MID', 0, 0, 0, 0, 0, 0, '530121.jpg', '2025-12-06 15:39:11'),
(150, 96, 'Ben Winterburn', 'Ben', 'Winterburn', 'Bournemouth', 'MID', 0, 0, 0, 6, 0, 0, '606775.jpg', '2025-12-06 15:39:11'),
(151, 97, 'Francisco Evanilson de Lima Barbosa', 'Francisco Evanilson', 'de Lima Barbosa', 'Bournemouth', 'FWD', 1, 3, 3, 948, 1, 0, '444102.jpg', '2025-12-06 15:39:11'),
(152, 98, 'Enes Ünal', 'Enes', 'Ünal', 'Bournemouth', 'FWD', 1, 0, 0, 31, 1, 0, '168636.jpg', '2025-12-06 15:39:11'),
(153, 99, 'Daniel Adu-Adjei', 'Daniel', 'Adu-Adjei', 'Bournemouth', 'FWD', 0, 0, 0, 0, 0, 0, '590760.jpg', '2025-12-06 15:39:11'),
(154, 100, 'Junior Kroupi', 'Junior', 'Kroupi', 'Bournemouth', 'FWD', 4, 0, 2, 406, 1, 0, '560262.jpg', '2025-12-06 15:39:11'),
(155, 391, 'Ben Gannon-Doak', 'Ben', 'Gannon-Doak', 'Bournemouth', 'MID', 0, 1, 0, 53, 0, 0, '496208.jpg', '2025-12-06 15:39:11'),
(156, 685, 'Bafodé Diakité', 'Bafodé', 'Diakité', 'Bournemouth', 'DEF', 0, 0, 3, 974, 1, 0, '242882.jpg', '2025-12-06 15:39:11'),
(157, 687, 'Remy Rees-Dottin', 'Remy', 'Rees-Dottin', 'Bournemouth', 'MID', 0, 0, 0, 0, 0, 0, '606774.jpg', '2025-12-06 15:39:11'),
(158, 697, 'Amine Adli', 'Amine', 'Adli', 'Bournemouth', 'MID', 1, 0, 0, 368, 0, 0, '489888.jpg', '2025-12-06 15:39:11'),
(159, 713, 'Álex Jiménez Sánchez', 'Álex', 'Jiménez Sánchez', 'Bournemouth', 'DEF', 0, 0, 1, 573, 4, 0, '551483.jpg', '2025-12-06 15:39:11'),
(160, 721, 'Veljko Milosavljevic', 'Veljko', 'Milosavljevic', 'Bournemouth', 'DEF', 0, 0, 1, 365, 0, 0, '620487.jpg', '2025-12-06 15:39:11'),
(161, 756, 'Malcom DaCosta', 'Malcom', 'DaCosta', 'Bournemouth', 'MID', 0, 0, 0, 0, 0, 0, '678552.jpg', '2025-12-06 15:39:11'),
(162, 27, 'Reiss Nelson', 'Reiss', 'Nelson', 'Brentford', 'MID', 0, 0, 0, 31, 0, 0, '200641.jpg', '2025-12-06 15:39:11'),
(163, 83, 'Dango Ouattara', 'Dango', 'Ouattara', 'Brentford', 'MID', 3, 4, 3, 912, 3, 0, '533463.jpg', '2025-12-06 15:39:11'),
(164, 101, 'Caoimhín Kelleher', 'Caoimhín', 'Kelleher', 'Brentford', 'GK', 0, 0, 2, 1288, 1, 0, '200720.jpg', '2025-12-06 15:39:11'),
(165, 102, 'Ellery Balcombe', 'Ellery', 'Balcombe', 'Brentford', 'GK', 0, 0, 0, 0, 0, 0, '235448.jpg', '2025-12-06 15:39:11'),
(166, 103, 'Matthew Cox', 'Matthew', 'Cox', 'Brentford', 'GK', 0, 0, 0, 0, 0, 0, '503300.jpg', '2025-12-06 15:39:11'),
(167, 104, 'Julian Eyestone', 'Julian', 'Eyestone', 'Brentford', 'GK', 0, 0, 0, 0, 0, 0, '535017.jpg', '2025-12-06 15:39:11'),
(168, 105, 'Hákon Rafn Valdimarsson', 'Hákon Rafn', 'Valdimarsson', 'Brentford', 'GK', 0, 0, 0, 0, 0, 0, '507433.jpg', '2025-12-06 15:39:11'),
(169, 106, 'Nathan Collins', 'Nathan', 'Collins', 'Brentford', 'DEF', 0, 0, 2, 1214, 4, 0, '432830.jpg', '2025-12-06 15:39:11'),
(170, 107, 'Keane Lewis-Potter', 'Keane', 'Lewis-Potter', 'Brentford', 'DEF', 0, 1, 2, 488, 1, 0, '249231.jpg', '2025-12-06 15:39:11'),
(171, 108, 'Kristoffer Ajer', 'Kristoffer', 'Ajer', 'Brentford', 'DEF', 0, 2, 1, 585, 0, 0, '191866.jpg', '2025-12-06 15:39:11'),
(172, 109, 'Rico Henry', 'Rico', 'Henry', 'Brentford', 'DEF', 0, 0, 0, 278, 1, 0, '194010.jpg', '2025-12-06 15:39:11'),
(173, 110, 'Michael Kayode', 'Michael', 'Kayode', 'Brentford', 'DEF', 0, 1, 2, 1250, 1, 0, '607464.jpg', '2025-12-06 15:39:11'),
(174, 111, 'Ethan Pinnock', 'Ethan', 'Pinnock', 'Brentford', 'DEF', 0, 0, 0, 228, 1, 0, '231065.jpg', '2025-12-06 15:39:11'),
(175, 112, 'Mads Roerslev Rasmussen', 'Mads', 'Roerslev Rasmussen', 'Brentford', 'DEF', 0, 0, 0, 0, 0, 0, '226956.jpg', '2025-12-06 15:39:11'),
(176, 113, 'Sepp van den Berg', 'Sepp', 'van den Berg', 'Brentford', 'DEF', 0, 0, 2, 1288, 0, 0, '444765.jpg', '2025-12-06 15:39:11'),
(177, 114, 'Benjamin Arthur', 'Benjamin', 'Arthur', 'Brentford', 'DEF', 0, 0, 0, 0, 0, 0, '622536.jpg', '2025-12-06 15:39:11'),
(178, 115, 'Benjamin Fredrick', 'Benjamin', 'Fredrick', 'Brentford', 'DEF', 0, 0, 0, 0, 0, 0, '612534.jpg', '2025-12-06 15:39:11'),
(179, 116, 'Aaron Hickey', 'Aaron', 'Hickey', 'Brentford', 'DEF', 0, 0, 1, 336, 1, 0, '472713.jpg', '2025-12-06 15:39:11'),
(180, 117, 'Kim Ji-soo', 'Kim', 'Ji-soo', 'Brentford', 'DEF', 0, 0, 0, 0, 0, 0, '570241.jpg', '2025-12-06 15:39:11'),
(181, 118, 'Jayden Meghoma', 'Jayden', 'Meghoma', 'Brentford', 'DEF', 0, 0, 0, 0, 0, 0, '499717.jpg', '2025-12-06 15:39:11'),
(182, 120, 'Kevin Schade', 'Kevin', 'Schade', 'Brentford', 'MID', 3, 2, 3, 1171, 4, 0, '513418.jpg', '2025-12-06 15:39:11'),
(183, 121, 'Mikkel Damsgaard', 'Mikkel', 'Damsgaard', 'Brentford', 'MID', 1, 1, 2, 941, 0, 0, '440089.jpg', '2025-12-06 15:39:11'),
(184, 122, 'Antoni Milambo', 'Antoni', 'Milambo', 'Brentford', 'MID', 0, 0, 0, 45, 0, 0, '543295.jpg', '2025-12-06 15:39:12'),
(185, 123, 'Fábio Freitas Gouveia Carvalho', 'Fábio', 'Freitas Gouveia Carvalho', 'Brentford', 'MID', 1, 0, 0, 100, 0, 0, '244858.jpg', '2025-12-06 15:39:12'),
(186, 124, 'Jordan Henderson', 'Jordan', 'Henderson', 'Brentford', 'MID', 0, 3, 3, 1066, 3, 0, '56979.jpg', '2025-12-06 15:39:12'),
(187, 125, 'Vitaly Janelt', 'Vitaly', 'Janelt', 'Brentford', 'MID', 0, 0, 0, 215, 1, 0, '204580.jpg', '2025-12-06 15:39:12'),
(188, 126, 'Mathias Jensen', 'Mathias', 'Jensen', 'Brentford', 'MID', 2, 0, 0, 368, 0, 0, '207283.jpg', '2025-12-06 15:39:12'),
(189, 127, 'Gustavo Nunes Fernandes Gomes', 'Gustavo', 'Nunes Fernandes Gomes', 'Brentford', 'MID', 0, 0, 0, 0, 0, 0, '626464.jpg', '2025-12-06 15:39:12'),
(190, 128, 'Frank Onyeka', 'Frank', 'Onyeka', 'Brentford', 'MID', 0, 2, 0, 88, 0, 0, '428580.jpg', '2025-12-06 15:39:12'),
(191, 129, 'Yehor Yarmoliuk', 'Yehor', 'Yarmoliuk', 'Brentford', 'MID', 0, 1, 2, 1070, 2, 0, '508395.jpg', '2025-12-06 15:39:12'),
(192, 130, 'Romelle Donovan', 'Romelle', 'Donovan', 'Brentford', 'MID', 0, 0, 0, 0, 0, 0, '606689.jpg', '2025-12-06 15:39:12'),
(193, 131, 'Yunus Emre Konak', 'Yunus Emre', 'Konak', 'Brentford', 'MID', 0, 0, 0, 0, 0, 0, '628204.jpg', '2025-12-06 15:39:12'),
(194, 132, 'Paris Maghoma', 'Paris', 'Maghoma', 'Brentford', 'MID', 0, 0, 0, 0, 0, 0, '220695.jpg', '2025-12-06 15:39:12'),
(195, 133, 'Myles Peart-Harris', 'Myles', 'Peart-Harris', 'Brentford', 'MID', 0, 0, 0, 0, 0, 0, '450539.jpg', '2025-12-06 15:39:12'),
(196, 134, 'Ryan Trevitt', 'Ryan', 'Trevitt', 'Brentford', 'MID', 0, 0, 0, 0, 0, 0, '591357.jpg', '2025-12-06 15:39:12'),
(197, 136, 'Igor Thiago Nascimento Rodrigues', 'Igor Thiago', 'Nascimento Rodrigues', 'Brentford', 'FWD', 11, 0, 2, 1159, 3, 0, '502500.jpg', '2025-12-06 15:39:12'),
(198, 137, 'Iwan Morgan', 'Iwan', 'Morgan', 'Brentford', 'FWD', 0, 0, 0, 0, 0, 0, '533710.jpg', '2025-12-06 15:39:12'),
(199, 748, 'Josh Dasilva', 'Josh', 'Dasilva', 'Brentford', 'MID', 0, 0, 0, 0, 0, 0, '183656.jpg', '2025-12-06 15:39:12'),
(200, 138, 'Jason Steele', 'Jason', 'Steele', 'Brighton', 'GK', 0, 0, 0, 0, 0, 0, '49262.jpg', '2025-12-06 15:39:12'),
(201, 139, 'Bart Verbruggen', 'Bart', 'Verbruggen', 'Brighton', 'GK', 0, 0, 3, 1260, 2, 0, '489639.jpg', '2025-12-06 15:39:12'),
(202, 140, 'Tom McGill', 'Tom', 'McGill', 'Brighton', 'GK', 0, 0, 0, 0, 0, 0, '209288.jpg', '2025-12-06 15:39:12'),
(203, 141, 'Carl Rushworth', 'Carl', 'Rushworth', 'Brighton', 'GK', 0, 0, 0, 0, 0, 0, '472739.jpg', '2025-12-06 15:39:12'),
(204, 142, 'Kjell Scherpen', 'Kjell', 'Scherpen', 'Brighton', 'GK', 0, 0, 0, 0, 0, 0, '240514.jpg', '2025-12-06 15:39:12'),
(205, 143, 'Olivier Boscagli', 'Olivier', 'Boscagli', 'Brighton', 'DEF', 0, 0, 0, 45, 1, 0, '204120.jpg', '2025-12-06 15:39:12'),
(206, 144, 'Diego Coppola', 'Diego', 'Coppola', 'Brighton', 'DEF', 0, 0, 0, 17, 0, 0, '550090.jpg', '2025-12-06 15:39:12'),
(207, 145, 'Maxim De Cuyper', 'Maxim', 'De Cuyper', 'Brighton', 'DEF', 2, 0, 1, 629, 1, 0, '465730.jpg', '2025-12-06 15:39:12'),
(208, 146, 'Lewis Dunk', 'Lewis', 'Dunk', 'Brighton', 'DEF', 0, 1, 3, 1215, 3, 0, '83299.jpg', '2025-12-06 15:39:12'),
(209, 147, 'Pervis Estupiñán Tenorio', 'Pervis', 'Estupiñán Tenorio', 'Brighton', 'DEF', 0, 0, 0, 0, 0, 0, '204214.jpg', '2025-12-06 15:39:12'),
(210, 148, 'Ferdi Kadıoğlu', 'Ferdi', 'Kadıoğlu', 'Brighton', 'DEF', 0, 0, 3, 980, 3, 0, '231416.jpg', '2025-12-06 15:39:12'),
(211, 150, 'Tariq Lamptey', 'Tariq', 'Lamptey', 'Brighton', 'DEF', 0, 0, 0, 0, 0, 0, '232792.jpg', '2025-12-06 15:39:12'),
(212, 151, 'Jan Paul van Hecke', 'Jan Paul', 'van Hecke', 'Brighton', 'DEF', 3, 0, 3, 1260, 3, 0, '469142.jpg', '2025-12-06 15:39:12'),
(213, 152, 'Joël Veltman', 'Joël', 'Veltman', 'Brighton', 'DEF', 0, 0, 0, 358, 3, 0, '111478.jpg', '2025-12-06 15:39:12'),
(214, 153, 'Adam Webster', 'Adam', 'Webster', 'Brighton', 'DEF', 0, 0, 0, 0, 0, 0, '110735.jpg', '2025-12-06 15:39:12'),
(215, 154, 'Eiran Cashin', 'Eiran', 'Cashin', 'Brighton', 'DEF', 0, 0, 0, 0, 0, 0, '439135.jpg', '2025-12-06 15:39:12'),
(216, 155, 'Jacob Slater', 'Jacob', 'Slater', 'Brighton', 'DEF', 0, 0, 0, 0, 0, 0, '589100.jpg', '2025-12-06 15:39:12'),
(217, 156, 'Charlie Tasker', 'Charlie', 'Tasker', 'Brighton', 'DEF', 0, 0, 0, 0, 0, 0, '547720.jpg', '2025-12-06 15:39:12'),
(218, 157, 'Mitoma Kaoru', 'Mitoma', 'Kaoru', 'Brighton', 'MID', 1, 1, 1, 508, 1, 0, '451340.jpg', '2025-12-06 15:39:12'),
(219, 158, 'Georginio Rutter', 'Georginio', 'Rutter', 'Brighton', 'MID', 0, 4, 4, 821, 2, 0, '463067.jpg', '2025-12-06 15:39:12'),
(220, 159, 'Solly March', 'Solly', 'March', 'Brighton', 'MID', 0, 0, 0, 0, 0, 0, '109345.jpg', '2025-12-06 15:39:12'),
(221, 160, 'Yankuba Minteh', 'Yankuba', 'Minteh', 'Brighton', 'MID', 1, 7, 4, 1210, 0, 0, '592031.jpg', '2025-12-06 15:39:12'),
(222, 161, 'Julio Enciso Espínola', 'Julio', 'Enciso Espínola', 'Brighton', 'MID', 0, 0, 0, 0, 0, 0, '474120.jpg', '2025-12-06 15:39:12'),
(223, 162, 'Brajan Gruda', 'Brajan', 'Gruda', 'Brighton', 'MID', 1, 1, 0, 301, 1, 0, '513433.jpg', '2025-12-06 15:39:12'),
(224, 163, 'Jack Hinshelwood', 'Jack', 'Hinshelwood', 'Brighton', 'MID', 1, 2, 0, 227, 0, 0, '532529.jpg', '2025-12-06 15:39:12'),
(225, 164, 'Matt O\'Riley', 'Matt', 'O\'Riley', 'Brighton', 'MID', 1, 0, 1, 177, 0, 0, '219249.jpg', '2025-12-06 15:39:12'),
(226, 165, 'Abdallah Sima', 'Abdallah', 'Sima', 'Brighton', 'MID', 0, 0, 0, 0, 0, 0, '516211.jpg', '2025-12-06 15:39:12'),
(227, 166, 'Yasin Ayari', 'Yasin', 'Ayari', 'Brighton', 'MID', 1, 0, 3, 1051, 0, 0, '509416.jpg', '2025-12-06 15:39:12'),
(228, 167, 'Carlos Baleba', 'Carlos', 'Baleba', 'Brighton', 'MID', 0, 0, 4, 772, 4, 0, '535301.jpg', '2025-12-06 15:39:12'),
(229, 169, 'Diego Gómez Amarilla', 'Diego', 'Gómez Amarilla', 'Brighton', 'MID', 2, 0, 3, 780, 4, 0, '514254.jpg', '2025-12-06 15:39:12'),
(230, 170, 'James Milner', 'James', 'Milner', 'Brighton', 'MID', 1, 1, 0, 187, 1, 0, '15157.jpg', '2025-12-06 15:39:12'),
(231, 171, 'Jeremy Sarmiento Morante', 'Jeremy', 'Sarmiento Morante', 'Brighton', 'MID', 0, 0, 0, 0, 0, 0, '441192.jpg', '2025-12-06 15:39:12'),
(232, 172, 'Tom Watson', 'Tom', 'Watson', 'Brighton', 'MID', 0, 0, 0, 40, 0, 0, '549074.jpg', '2025-12-06 15:39:12'),
(233, 173, 'Mats Wieffer', 'Mats', 'Wieffer', 'Brighton', 'MID', 0, 4, 3, 909, 4, 0, '467779.jpg', '2025-12-06 15:39:12'),
(234, 174, 'Malick Yalcouyé', 'Malick', 'Yalcouyé', 'Brighton', 'MID', 0, 0, 0, 0, 0, 0, '611695.jpg', '2025-12-06 15:39:12'),
(235, 175, 'Joe Knight', 'Joe', 'Knight', 'Brighton', 'MID', 0, 0, 0, 1, 0, 0, '567121.jpg', '2025-12-06 15:39:12'),
(236, 176, 'Adrian Mazilu', 'Adrian', 'Mazilu', 'Brighton', 'MID', 0, 0, 0, 0, 0, 0, '550141.jpg', '2025-12-06 15:39:12'),
(237, 177, 'Andrew Moran', 'Andrew', 'Moran', 'Brighton', 'MID', 0, 0, 0, 0, 0, 0, '513834.jpg', '2025-12-06 15:39:12'),
(238, 178, 'Danny Welbeck', 'Danny', 'Welbeck', 'Brighton', 'FWD', 7, 0, 3, 886, 2, 0, '50175.jpg', '2025-12-06 15:39:12'),
(239, 179, 'Evan Ferguson', 'Evan', 'Ferguson', 'Brighton', 'FWD', 0, 0, 0, 0, 0, 0, '487117.jpg', '2025-12-06 15:39:12'),
(240, 180, 'Stefanos Tzimas', 'Stefanos', 'Tzimas', 'Brighton', 'FWD', 1, 1, 0, 132, 0, 0, '608181.jpg', '2025-12-06 15:39:12'),
(241, 181, 'Charalampos Kostoulas', 'Charalampos', 'Kostoulas', 'Brighton', 'FWD', 1, 0, 0, 42, 0, 0, '647850.jpg', '2025-12-06 15:39:12'),
(242, 744, 'Nehemiah Oriola', 'Nehemiah', 'Oriola', 'Brighton', 'MID', 0, 0, 0, 1, 0, 0, '556637.jpg', '2025-12-06 15:39:12'),
(243, 168, 'Facundo Buonanotte', 'Facundo', 'Buonanotte', 'Chelsea', 'MID', 0, 0, 0, 45, 0, 0, '536916.jpg', '2025-12-06 15:39:12'),
(244, 220, 'Robert Lynch Sánchez', 'Robert', 'Lynch Sánchez', 'Chelsea', 'GK', 0, 0, 6, 1203, 1, 1, '215059.jpg', '2025-12-06 15:39:12'),
(245, 221, 'Filip Jörgensen', 'Filip', 'Jörgensen', 'Chelsea', 'GK', 0, 0, 0, 84, 0, 0, '508479.jpg', '2025-12-06 15:39:12'),
(246, 222, 'Mike Penders', 'Mike', 'Penders', 'Chelsea', 'GK', 0, 0, 0, 0, 0, 0, '549939.jpg', '2025-12-06 15:39:12'),
(247, 223, 'Gabriel Słonina', 'Gabriel', 'Słonina', 'Chelsea', 'GK', 0, 0, 0, 0, 0, 0, '471798.jpg', '2025-12-06 15:39:12'),
(248, 224, 'Marc Cucurella Saseta', 'Marc', 'Cucurella Saseta', 'Chelsea', 'DEF', 0, 2, 6, 1195, 3, 0, '179268.jpg', '2025-12-06 15:39:12'),
(249, 225, 'Reece James', 'Reece', 'James', 'Chelsea', 'DEF', 1, 4, 3, 870, 2, 0, '225796.jpg', '2025-12-06 15:39:12'),
(250, 226, 'Trevoh Chalobah', 'Trevoh', 'Chalobah', 'Chelsea', 'DEF', 3, 1, 6, 1139, 2, 1, '180736.jpg', '2025-12-06 15:39:12'),
(251, 227, 'Levi Samuels Colwill', 'Levi', 'Samuels Colwill', 'Chelsea', 'DEF', 0, 0, 0, 0, 0, 0, '460028.jpg', '2025-12-06 15:39:12'),
(252, 228, 'Malo Gusto', 'Malo', 'Gusto', 'Chelsea', 'DEF', 1, 1, 4, 736, 0, 1, '482609.jpg', '2025-12-06 15:39:12'),
(253, 229, 'Benoît Badiashile Mukinayi', 'Benoît', 'Badiashile Mukinayi', 'Chelsea', 'DEF', 0, 0, 0, 155, 2, 0, '242880.jpg', '2025-12-06 15:39:12'),
(254, 230, 'Wesley Fofana', 'Wesley', 'Fofana', 'Chelsea', 'DEF', 0, 0, 2, 426, 0, 0, '444463.jpg', '2025-12-06 15:39:12'),
(255, 231, 'Mamadou Sarr', 'Mamadou', 'Sarr', 'Chelsea', 'DEF', 0, 0, 0, 0, 0, 0, '574458.jpg', '2025-12-06 15:39:12'),
(256, 232, 'Tosin Adarabioyo', 'Tosin', 'Adarabioyo', 'Chelsea', 'DEF', 0, 0, 2, 557, 1, 0, '109646.jpg', '2025-12-06 15:39:12'),
(257, 233, 'Josh Acheampong', 'Josh', 'Acheampong', 'Chelsea', 'DEF', 1, 0, 2, 348, 0, 0, '577016.jpg', '2025-12-06 15:39:12'),
(258, 234, 'Aarón Anselmino', 'Aarón', 'Anselmino', 'Chelsea', 'DEF', 0, 0, 0, 0, 0, 0, '622758.jpg', '2025-12-06 15:39:12'),
(259, 235, 'Cole Palmer', 'Cole', 'Palmer', 'Chelsea', 'MID', 1, 0, 1, 202, 0, 0, '244851.jpg', '2025-12-06 15:39:12'),
(260, 236, 'Pedro Lomba Neto', 'Pedro', 'Lomba Neto', 'Chelsea', 'MID', 5, 2, 6, 1083, 1, 0, '247632.jpg', '2025-12-06 15:39:12'),
(261, 237, 'Enzo Fernández', 'Enzo', 'Fernández', 'Chelsea', 'MID', 4, 2, 5, 1179, 2, 0, '448047.jpg', '2025-12-06 15:39:12'),
(262, 238, 'Estêvão Almeida de Oliveira Gonçalves', 'Estêvão', 'Almeida de Oliveira Gonçalves', 'Chelsea', 'MID', 1, 3, 2, 427, 3, 0, '624773.jpg', '2025-12-06 15:39:12'),
(263, 239, 'Jamie Bynoe-Gittens', 'Jamie', 'Bynoe-Gittens', 'Chelsea', 'MID', 0, 2, 1, 398, 0, 0, '463936.jpg', '2025-12-06 15:39:12'),
(264, 240, 'Christopher Nkunku', 'Christopher', 'Nkunku', 'Chelsea', 'MID', 0, 0, 0, 0, 0, 0, '213198.jpg', '2025-12-06 15:39:12'),
(265, 241, 'Moisés Caicedo Corozo', 'Moisés', 'Caicedo Corozo', 'Chelsea', 'MID', 3, 1, 4, 982, 2, 1, '486672.jpg', '2025-12-06 15:39:12'),
(266, 243, 'Tyrique George', 'Tyrique', 'George', 'Chelsea', 'MID', 0, 0, 1, 142, 2, 0, '550615.jpg', '2025-12-06 15:39:12'),
(267, 244, 'Roméo Lavia', 'Roméo', 'Lavia', 'Chelsea', 'MID', 0, 0, 0, 105, 0, 0, '514356.jpg', '2025-12-06 15:39:12'),
(268, 245, 'Mykhailo Mudryk', 'Mykhailo', 'Mudryk', 'Chelsea', 'MID', 0, 0, 0, 0, 0, 0, '465920.jpg', '2025-12-06 15:39:12'),
(269, 246, 'Andrey Nascimento dos Santos', 'Andrey', 'Nascimento dos Santos', 'Chelsea', 'MID', 0, 0, 1, 393, 2, 0, '532605.jpg', '2025-12-06 15:39:12'),
(270, 247, 'Dário Luís Essugo', 'Dário', 'Luís Essugo', 'Chelsea', 'MID', 0, 0, 0, 0, 0, 0, '491007.jpg', '2025-12-06 15:39:12'),
(271, 248, 'Kendry Páez Andrade', 'Kendry', 'Páez Andrade', 'Chelsea', 'MID', 0, 0, 0, 0, 0, 0, '611134.jpg', '2025-12-06 15:39:12'),
(272, 249, 'João Pedro Junqueira de Jesus', 'João Pedro', 'Junqueira de Jesus', 'Chelsea', 'FWD', 4, 3, 6, 1148, 1, 0, '475168.jpg', '2025-12-06 15:39:12'),
(273, 250, 'Liam Delap', 'Liam', 'Delap', 'Chelsea', 'FWD', 0, 0, 2, 344, 0, 0, '463034.jpg', '2025-12-06 15:39:12'),
(274, 251, 'Nicolas Jackson', 'Nicolas', 'Jackson', 'Chelsea', 'FWD', 0, 0, 0, 0, 0, 0, '517052.jpg', '2025-12-06 15:39:12'),
(275, 252, 'Marc Guiu Paz', 'Marc', 'Guiu Paz', 'Chelsea', 'FWD', 0, 1, 0, 189, 0, 0, '499309.jpg', '2025-12-06 15:39:12'),
(276, 453, 'Alejandro Garnacho Ferreyra', 'Alejandro', 'Garnacho Ferreyra', 'Chelsea', 'MID', 1, 2, 2, 445, 0, 0, '493105.jpg', '2025-12-06 15:39:12'),
(277, 672, 'Jorrel Hato', 'Jorrel', 'Hato', 'Chelsea', 'DEF', 0, 0, 0, 166, 2, 0, '551210.jpg', '2025-12-06 15:39:12'),
(278, 743, 'Landon Emenalo', 'Landon', 'Emenalo', 'Chelsea', 'MID', 0, 0, 0, 0, 0, 0, '611912.jpg', '2025-12-06 15:39:12'),
(279, 253, 'Dean Henderson', 'Dean', 'Henderson', 'Crystal Palace', 'GK', 0, 0, 7, 1260, 1, 0, '172649.jpg', '2025-12-06 15:39:12'),
(280, 254, 'Walter Benítez', 'Walter', 'Benítez', 'Crystal Palace', 'GK', 0, 0, 0, 0, 0, 0, '121709.jpg', '2025-12-06 15:39:12'),
(281, 255, 'Remi Matthews', 'Remi', 'Matthews', 'Crystal Palace', 'GK', 0, 0, 0, 0, 0, 0, '169593.jpg', '2025-12-06 15:39:12'),
(282, 256, 'Daniel Muñoz Mejía', 'Daniel', 'Muñoz Mejía', 'Crystal Palace', 'DEF', 3, 3, 7, 1260, 4, 0, '247348.jpg', '2025-12-06 15:39:12'),
(283, 257, 'Maxence Lacroix', 'Maxence', 'Lacroix', 'Crystal Palace', 'DEF', 0, 2, 7, 1260, 1, 0, '437499.jpg', '2025-12-06 15:39:12'),
(284, 258, 'Tyrick Mitchell', 'Tyrick', 'Mitchell', 'Crystal Palace', 'DEF', 1, 0, 7, 1254, 2, 0, '244723.jpg', '2025-12-06 15:39:12'),
(285, 259, 'Borna Sosa', 'Borna', 'Sosa', 'Crystal Palace', 'DEF', 0, 0, 0, 1, 0, 0, '218364.jpg', '2025-12-06 15:39:12'),
(286, 260, 'Marc Guéhi', 'Marc', 'Guéhi', 'Crystal Palace', 'DEF', 1, 4, 6, 1170, 2, 0, '209036.jpg', '2025-12-06 15:39:12'),
(287, 261, 'Chris Richards', 'Chris', 'Richards', 'Crystal Palace', 'DEF', 0, 0, 7, 1252, 0, 0, '427623.jpg', '2025-12-06 15:39:12'),
(288, 262, 'Chadi Riad Dnanou', 'Chadi', 'Riad Dnanou', 'Crystal Palace', 'DEF', 0, 0, 0, 0, 0, 0, '515621.jpg', '2025-12-06 15:39:12'),
(289, 263, 'Nathaniel Clyne', 'Nathaniel', 'Clyne', 'Crystal Palace', 'DEF', 0, 0, 0, 4, 0, 0, '57328.jpg', '2025-12-06 15:39:12'),
(290, 264, 'Rob Holding', 'Rob', 'Holding', 'Crystal Palace', 'DEF', 0, 0, 0, 0, 0, 0, '156074.jpg', '2025-12-06 15:39:12'),
(291, 265, 'Caleb Kporha', 'Caleb', 'Kporha', 'Crystal Palace', 'DEF', 0, 0, 0, 0, 0, 0, '590012.jpg', '2025-12-06 15:39:12'),
(292, 267, 'Ismaïla Sarr', 'Ismaïla', 'Sarr', 'Crystal Palace', 'MID', 3, 1, 6, 919, 1, 0, '232185.jpg', '2025-12-06 15:39:12'),
(293, 268, 'Cheick Doucouré', 'Cheick', 'Doucouré', 'Crystal Palace', 'MID', 0, 0, 0, 0, 0, 0, '438464.jpg', '2025-12-06 15:39:12'),
(294, 269, 'Romain Esse', 'Romain', 'Esse', 'Crystal Palace', 'MID', 0, 0, 0, 24, 0, 0, '606921.jpg', '2025-12-06 15:39:12'),
(295, 270, 'Will Hughes', 'Will', 'Hughes', 'Crystal Palace', 'MID', 0, 0, 3, 473, 3, 0, '108413.jpg', '2025-12-06 15:39:12'),
(296, 271, 'Daichi Kamada', 'Daichi', 'Kamada', 'Crystal Palace', 'MID', 0, 2, 6, 1010, 0, 0, '209400.jpg', '2025-12-06 15:39:12'),
(297, 272, 'Jefferson Lerma Solís', 'Jefferson', 'Lerma Solís', 'Crystal Palace', 'MID', 0, 2, 4, 464, 3, 0, '152551.jpg', '2025-12-06 15:39:12'),
(298, 273, 'Adam Wharton', 'Adam', 'Wharton', 'Crystal Palace', 'MID', 0, 2, 5, 938, 1, 0, '496221.jpg', '2025-12-06 15:39:12'),
(299, 274, 'Asher Agbinone', 'Asher', 'Agbinone', 'Crystal Palace', 'MID', 0, 0, 0, 0, 0, 0, '579075.jpg', '2025-12-06 15:39:12'),
(300, 275, 'Naouirou Ahamada', 'Naouirou', 'Ahamada', 'Crystal Palace', 'MID', 0, 0, 0, 0, 0, 0, '466117.jpg', '2025-12-06 15:39:12'),
(301, 276, 'Justin Devenny', 'Justin', 'Devenny', 'Crystal Palace', 'MID', 0, 0, 0, 197, 0, 0, '489706.jpg', '2025-12-06 15:39:12'),
(302, 277, 'Malcolm Ebiowei', 'Malcolm', 'Ebiowei', 'Crystal Palace', 'MID', 0, 0, 0, 0, 0, 0, '450535.jpg', '2025-12-06 15:39:12'),
(303, 278, 'Jesurun Rak-Sakyi', 'Jesurun', 'Rak-Sakyi', 'Crystal Palace', 'MID', 0, 0, 0, 0, 0, 0, '450542.jpg', '2025-12-06 15:39:12'),
(304, 279, 'Matheus França de Oliveira', 'Matheus', 'França de Oliveira', 'Crystal Palace', 'MID', 0, 0, 0, 0, 0, 0, '536694.jpg', '2025-12-06 15:39:12'),
(305, 280, 'David Ozoh', 'David', 'Ozoh', 'Crystal Palace', 'MID', 0, 0, 0, 0, 0, 0, '531989.jpg', '2025-12-06 15:39:12'),
(306, 281, 'Kaden Rodney', 'Kaden', 'Rodney', 'Crystal Palace', 'MID', 0, 0, 0, 0, 0, 0, '530318.jpg', '2025-12-06 15:39:12'),
(307, 282, 'Franco Umeh-Chibueze', 'Franco', 'Umeh-Chibueze', 'Crystal Palace', 'MID', 0, 0, 0, 0, 0, 0, '574398.jpg', '2025-12-06 15:39:12'),
(308, 283, 'Jean-Philippe Mateta', 'Jean-Philippe', 'Mateta', 'Crystal Palace', 'FWD', 7, 0, 7, 1171, 2, 0, '231747.jpg', '2025-12-06 15:39:12'),
(309, 284, 'Eddie Nketiah', 'Eddie', 'Nketiah', 'Crystal Palace', 'FWD', 1, 0, 0, 215, 2, 0, '205533.jpg', '2025-12-06 15:39:12'),
(310, 285, 'Odsonne Édouard', 'Odsonne', 'Édouard', 'Crystal Palace', 'FWD', 0, 0, 0, 2, 0, 0, '199670.jpg', '2025-12-06 15:39:12'),
(311, 286, 'Zach Marsh', 'Zach', 'Marsh', 'Crystal Palace', 'FWD', 0, 0, 0, 0, 0, 0, '576980.jpg', '2025-12-06 15:39:12'),
(312, 690, 'Rio Cardines', 'Rio', 'Cardines', 'Crystal Palace', 'MID', 0, 0, 0, 0, 0, 0, '590014.jpg', '2025-12-06 15:39:12'),
(313, 712, 'Yéremy Pino Santos', 'Yéremy', 'Pino Santos', 'Crystal Palace', 'MID', 1, 0, 5, 749, 3, 0, '488024.jpg', '2025-12-06 15:39:12'),
(314, 723, 'Jaydee Canvot', 'Jaydee', 'Canvot', 'Crystal Palace', 'DEF', 0, 0, 1, 100, 0, 0, '651426.jpg', '2025-12-06 15:39:12'),
(315, 732, 'Christantus Uche', 'Christantus', 'Uche', 'Crystal Palace', 'FWD', 0, 0, 0, 20, 0, 0, '660392.jpg', '2025-12-06 15:39:12'),
(316, 242, 'Kiernan Dewsbury-Hall', 'Kiernan', 'Dewsbury-Hall', 'Everton', 'MID', 3, 3, 5, 1181, 5, 0, '215413.jpg', '2025-12-06 15:39:12'),
(317, 287, 'Jordan Pickford', 'Jordan', 'Pickford', 'Everton', 'GK', 0, 0, 5, 1289, 0, 0, '111234.jpg', '2025-12-06 15:39:12'),
(318, 288, 'Mark Travers', 'Mark', 'Travers', 'Everton', 'GK', 0, 0, 0, 0, 0, 0, '229600.jpg', '2025-12-06 15:39:12'),
(319, 289, 'Harry Tyrer', 'Harry', 'Tyrer', 'Everton', 'GK', 0, 0, 0, 0, 0, 0, '447325.jpg', '2025-12-06 15:39:12'),
(320, 290, 'Jarrad Branthwaite', 'Jarrad', 'Branthwaite', 'Everton', 'DEF', 0, 0, 0, 0, 0, 0, '480455.jpg', '2025-12-06 15:39:12'),
(321, 291, 'James Tarkowski', 'James', 'Tarkowski', 'Everton', 'DEF', 0, 1, 5, 1289, 2, 0, '17761.jpg', '2025-12-06 15:39:12'),
(322, 292, 'Vitalii Mykolenko', 'Vitalii', 'Mykolenko', 'Everton', 'DEF', 0, 0, 3, 1014, 2, 0, '224967.jpg', '2025-12-06 15:39:12'),
(323, 293, 'Jake O\'Brien', 'Jake', 'O\'Brien', 'Everton', 'DEF', 0, 0, 4, 1157, 0, 0, '512462.jpg', '2025-12-06 15:39:12'),
(324, 294, 'Séamus Coleman', 'Séamus', 'Coleman', 'Everton', 'DEF', 0, 0, 0, 11, 0, 0, '59949.jpg', '2025-12-06 15:39:12'),
(325, 295, 'Michael Keane', 'Michael', 'Keane', 'Everton', 'DEF', 2, 0, 4, 1173, 0, 0, '106611.jpg', '2025-12-06 15:39:12'),
(326, 296, 'Nathan Patterson', 'Nathan', 'Patterson', 'Everton', 'DEF', 0, 0, 0, 0, 0, 0, '243571.jpg', '2025-12-06 15:39:12'),
(327, 297, 'Roman Dixon', 'Roman', 'Dixon', 'Everton', 'DEF', 0, 0, 0, 0, 0, 0, '496178.jpg', '2025-12-06 15:39:12'),
(328, 298, 'Reece Welch', 'Reece', 'Welch', 'Everton', 'DEF', 0, 0, 0, 0, 0, 0, '474907.jpg', '2025-12-06 15:39:12'),
(329, 299, 'Iliman Ndiaye', 'Iliman', 'Ndiaye', 'Everton', 'MID', 4, 1, 5, 1192, 2, 0, '440993.jpg', '2025-12-06 15:39:12'),
(330, 300, 'Dwight McNeil', 'Dwight', 'McNeil', 'Everton', 'MID', 0, 0, 0, 74, 0, 0, '433154.jpg', '2025-12-06 15:39:12'),
(331, 301, 'Carlos Alcaraz Durán', 'Carlos', 'Alcaraz Durán', 'Everton', 'MID', 0, 1, 1, 397, 3, 0, '502697.jpg', '2025-12-06 15:39:12'),
(332, 302, 'Idrissa Gana Gueye', 'Idrissa Gana', 'Gueye', 'Everton', 'MID', 2, 0, 3, 961, 0, 1, '80801.jpg', '2025-12-06 15:39:12'),
(333, 303, 'James Garner', 'James', 'Garner', 'Everton', 'MID', 1, 2, 5, 1289, 4, 0, '232928.jpg', '2025-12-06 15:39:12'),
(334, 304, 'Tim Iroegbunam', 'Tim', 'Iroegbunam', 'Everton', 'MID', 0, 2, 5, 481, 5, 0, '490094.jpg', '2025-12-06 15:39:12'),
(335, 305, 'Harrison Armstrong', 'Harrison', 'Armstrong', 'Everton', 'MID', 0, 0, 0, 1, 0, 0, '609873.jpg', '2025-12-06 15:39:12'),
(336, 306, 'Callum Bates', 'Callum', 'Bates', 'Everton', 'MID', 0, 0, 0, 0, 0, 0, '547801.jpg', '2025-12-06 15:39:12'),
(337, 307, 'Coby Ebere', 'Coby', 'Ebere', 'Everton', 'MID', 0, 0, 0, 0, 0, 0, '504296.jpg', '2025-12-06 15:39:12'),
(338, 308, 'Isaac Heath', 'Isaac', 'Heath', 'Everton', 'MID', 0, 0, 0, 0, 0, 0, '496279.jpg', '2025-12-06 15:39:12'),
(339, 309, 'Jenson Metcalfe', 'Jenson', 'Metcalfe', 'Everton', 'MID', 0, 0, 0, 0, 0, 0, '491557.jpg', '2025-12-06 15:39:12'),
(340, 310, 'Thierno Barry', 'Thierno', 'Barry', 'Everton', 'FWD', 0, 0, 4, 654, 1, 0, '586309.jpg', '2025-12-06 15:39:12'),
(341, 311, 'Norberto Bercique Gomes Betuncal', 'Norberto Bercique', 'Gomes Betuncal', 'Everton', 'FWD', 1, 0, 1, 628, 1, 0, '486385.jpg', '2025-12-06 15:39:12'),
(342, 312, 'Youssef Ramalho Chermiti', 'Youssef', 'Ramalho Chermiti', 'Everton', 'FWD', 0, 0, 0, 0, 0, 0, '491012.jpg', '2025-12-06 15:39:12'),
(343, 313, 'Martin Sherif', 'Martin', 'Sherif', 'Everton', 'FWD', 0, 0, 0, 0, 0, 0, '536241.jpg', '2025-12-06 15:39:12'),
(344, 419, 'Jack Grealish', 'Jack', 'Grealish', 'Everton', 'MID', 2, 4, 5, 1111, 3, 0, '114283.jpg', '2025-12-06 15:39:12'),
(345, 630, 'Tom King', 'Tom', 'King', 'Everton', 'GK', 0, 0, 0, 0, 0, 0, '138001.jpg', '2025-12-06 15:39:12'),
(346, 667, 'Adam Aznou', 'Adam', 'Aznou', 'Everton', 'DEF', 0, 0, 0, 0, 0, 0, '499300.jpg', '2025-12-06 15:39:12'),
(347, 704, 'Tyler Onyango', 'Tyler', 'Onyango', 'Everton', 'MID', 0, 0, 0, 0, 0, 0, '461446.jpg', '2025-12-06 15:39:12'),
(348, 705, 'Elijah Campbell', 'Elijah', 'Campbell', 'Everton', 'DEF', 0, 0, 0, 0, 0, 0, '491745.jpg', '2025-12-06 15:39:12'),
(349, 707, 'Tyler Dibling', 'Tyler', 'Dibling', 'Everton', 'MID', 0, 0, 0, 72, 1, 0, '496661.jpg', '2025-12-06 15:39:12'),
(350, 728, 'Merlin Röhl', 'Merlin', 'Röhl', 'Everton', 'MID', 0, 0, 0, 91, 0, 0, '513466.jpg', '2025-12-06 15:39:12'),
(351, 314, 'Bernd Leno', 'Bernd', 'Leno', 'Fulham', 'GK', 0, 0, 3, 1260, 3, 0, '80201.jpg', '2025-12-06 15:39:12'),
(352, 315, 'Steven Benda', 'Steven', 'Benda', 'Fulham', 'GK', 0, 0, 0, 0, 0, 0, '428971.jpg', '2025-12-06 15:39:12'),
(353, 316, 'Antonee Robinson', 'Antonee', 'Robinson', 'Fulham', 'DEF', 0, 0, 0, 61, 0, 0, '169528.jpg', '2025-12-06 15:39:12'),
(354, 317, 'Joachim Andersen', 'Joachim', 'Andersen', 'Fulham', 'DEF', 0, 0, 3, 1121, 0, 0, '174874.jpg', '2025-12-06 15:39:12'),
(355, 318, 'Calvin Bassey', 'Calvin', 'Bassey', 'Fulham', 'DEF', 0, 0, 3, 1178, 3, 0, '232892.jpg', '2025-12-06 15:39:12'),
(356, 319, 'Timothy Castagne', 'Timothy', 'Castagne', 'Fulham', 'DEF', 0, 1, 0, 446, 0, 0, '166477.jpg', '2025-12-06 15:39:12'),
(357, 320, 'Issa Diop', 'Issa', 'Diop', 'Fulham', 'DEF', 0, 0, 0, 223, 1, 0, '219924.jpg', '2025-12-06 15:39:12'),
(358, 321, 'Jorge Cuenca Barreno', 'Jorge', 'Cuenca Barreno', 'Fulham', 'DEF', 0, 0, 0, 168, 0, 0, '246301.jpg', '2025-12-06 15:39:12'),
(359, 322, 'Kenny Tete', 'Kenny', 'Tete', 'Fulham', 'DEF', 1, 0, 3, 945, 1, 0, '167074.jpg', '2025-12-06 15:39:12'),
(360, 323, 'Samuel Amissah', 'Samuel', 'Amissah', 'Fulham', 'DEF', 0, 0, 0, 0, 0, 0, '591385.jpg', '2025-12-06 15:39:12'),
(361, 324, 'Alex Iwobi', 'Alex', 'Iwobi', 'Fulham', 'MID', 2, 2, 3, 1163, 2, 0, '153133.jpg', '2025-12-06 15:39:12'),
(362, 325, 'Emile Smith Rowe', 'Emile', 'Smith Rowe', 'Fulham', 'MID', 2, 0, 0, 337, 0, 0, '209289.jpg', '2025-12-06 15:39:12'),
(363, 326, 'Adama Traoré Diarra', 'Adama', 'Traoré Diarra', 'Fulham', 'MID', 0, 0, 0, 242, 0, 0, '159533.jpg', '2025-12-06 15:39:12'),
(364, 327, 'Andreas Hoelgebaum Pereira', 'Andreas', 'Hoelgebaum Pereira', 'Fulham', 'MID', 0, 0, 0, 0, 0, 0, '156689.jpg', '2025-12-06 15:39:12'),
(365, 328, 'Ryan Sessegnon', 'Ryan', 'Sessegnon', 'Fulham', 'MID', 2, 2, 3, 1106, 0, 0, '184349.jpg', '2025-12-06 15:39:12'),
(366, 329, 'Harry Wilson', 'Harry', 'Wilson', 'Fulham', 'MID', 3, 3, 3, 890, 2, 0, '153682.jpg', '2025-12-06 15:39:12'),
(367, 330, 'Sander Berge', 'Sander', 'Berge', 'Fulham', 'MID', 0, 1, 3, 1228, 2, 0, '207189.jpg', '2025-12-06 15:39:12'),
(368, 331, 'Tom Cairney', 'Tom', 'Cairney', 'Fulham', 'MID', 0, 0, 0, 196, 1, 0, '76357.jpg', '2025-12-06 15:39:12'),
(369, 332, 'Saša Lukić', 'Saša', 'Lukić', 'Fulham', 'MID', 1, 2, 1, 744, 5, 0, '212314.jpg', '2025-12-06 15:39:12'),
(370, 333, 'Martial Godo', 'Martial', 'Godo', 'Fulham', 'MID', 0, 0, 0, 0, 0, 0, '573062.jpg', '2025-12-06 15:39:12'),
(371, 334, 'Luke Harris', 'Luke', 'Harris', 'Fulham', 'MID', 0, 0, 0, 0, 0, 0, '515024.jpg', '2025-12-06 15:39:12'),
(372, 335, 'Josh King', 'Josh', 'King', 'Fulham', 'MID', 0, 1, 3, 805, 2, 0, '577725.jpg', '2025-12-06 15:39:12'),
(373, 336, 'Harrison Reed', 'Harrison', 'Reed', 'Fulham', 'MID', 0, 0, 0, 1, 0, 0, '153366.jpg', '2025-12-06 15:39:12'),
(374, 337, 'Raúl Jiménez Rodríguez', 'Raúl', 'Jiménez Rodríguez', 'Fulham', 'FWD', 2, 2, 2, 702, 2, 0, '102057.jpg', '2025-12-06 15:39:12'),
(375, 338, 'Rodrigo Muniz Carvalho', 'Rodrigo', 'Muniz Carvalho', 'Fulham', 'FWD', 1, 1, 1, 348, 1, 0, '244042.jpg', '2025-12-06 15:39:12'),
(376, 664, 'Benjamin Lecomte', 'Benjamin', 'Lecomte', 'Fulham', 'GK', 0, 0, 0, 0, 0, 0, '86873.jpg', '2025-12-06 15:39:12'),
(377, 727, 'Samuel Chukwueze', 'Samuel', 'Chukwueze', 'Fulham', 'MID', 2, 3, 0, 228, 0, 0, '218328.jpg', '2025-12-06 15:39:12'),
(378, 731, 'Kevin Santos Lopes de Macedo', 'Kevin', 'Santos Lopes de Macedo', 'Fulham', 'MID', 0, 0, 2, 394, 1, 0, '560552.jpg', '2025-12-06 15:39:12'),
(379, 737, 'Jonah Kusi-Asare', 'Jonah', 'Kusi-Asare', 'Fulham', 'FWD', 0, 0, 0, 18, 0, 0, '631786.jpg', '2025-12-06 15:39:12'),
(380, 339, 'Illan Meslier', 'Illan', 'Meslier', 'Leeds', 'GK', 0, 0, 0, 0, 0, 0, '437495.jpg', '2025-12-06 15:39:12'),
(381, 340, 'Alex Cairns', 'Alex', 'Cairns', 'Leeds', 'GK', 0, 0, 0, 0, 0, 0, '97846.jpg', '2025-12-06 15:39:12'),
(382, 341, 'Karl Darlow', 'Karl', 'Darlow', 'Leeds', 'GK', 0, 0, 0, 450, 0, 0, '59735.jpg', '2025-12-06 15:39:12'),
(383, 342, 'Jayden Bogle', 'Jayden', 'Bogle', 'Leeds', 'DEF', 0, 2, 2, 1224, 3, 0, '226182.jpg', '2025-12-06 15:39:12'),
(384, 343, 'Pascal Struijk', 'Pascal', 'Struijk', 'Leeds', 'DEF', 0, 0, 2, 998, 2, 0, '222694.jpg', '2025-12-06 15:39:12'),
(385, 344, 'Jaka Bijol', 'Jaka', 'Bijol', 'Leeds', 'DEF', 1, 0, 0, 396, 0, 0, '434752.jpg', '2025-12-06 15:39:12'),
(386, 345, 'Sebastiaan Bornauw', 'Sebastiaan', 'Bornauw', 'Leeds', 'DEF', 0, 0, 0, 1, 0, 0, '437738.jpg', '2025-12-06 15:39:12'),
(387, 346, 'Sam Byram', 'Sam', 'Byram', 'Leeds', 'DEF', 0, 0, 0, 7, 0, 0, '113564.jpg', '2025-12-06 15:39:12'),
(388, 347, 'Gabriel Gudmundsson', 'Gabriel', 'Gudmundsson', 'Leeds', 'DEF', 0, 0, 2, 1112, 1, 0, '243526.jpg', '2025-12-06 15:39:12'),
(389, 348, 'Joe Rodon', 'Joe', 'Rodon', 'Leeds', 'DEF', 2, 0, 2, 1260, 1, 0, '214225.jpg', '2025-12-06 15:39:12'),
(390, 349, 'Isaac Schmidt', 'Isaac', 'Schmidt', 'Leeds', 'DEF', 0, 0, 0, 0, 0, 0, '492368.jpg', '2025-12-06 15:39:12'),
(391, 350, 'Brenden Aaronson', 'Brenden', 'Aaronson', 'Leeds', 'MID', 1, 3, 2, 789, 1, 0, '427637.jpg', '2025-12-06 15:39:12'),
(392, 351, 'Wilfried Gnonto', 'Wilfried', 'Gnonto', 'Leeds', 'MID', 0, 0, 1, 246, 2, 0, '492859.jpg', '2025-12-06 15:39:12'),
(393, 352, 'Jack Harrison', 'Jack', 'Harrison', 'Leeds', 'MID', 0, 0, 0, 261, 0, 0, '221399.jpg', '2025-12-06 15:39:12'),
(394, 353, 'Daniel James', 'Daniel', 'James', 'Leeds', 'MID', 0, 0, 1, 348, 0, 0, '200617.jpg', '2025-12-06 15:39:12'),
(395, 354, 'Ethan Ampadu', 'Ethan', 'Ampadu', 'Leeds', 'MID', 0, 0, 1, 1057, 4, 0, '199598.jpg', '2025-12-06 15:39:12');
INSERT INTO `joueurs` (`id`, `fpl_id`, `nom`, `prenom`, `nom_famille`, `club`, `poste`, `buts`, `passes`, `cleansheets`, `minutes`, `jaunes`, `rouges`, `photo`, `updated_at`) VALUES
(396, 355, 'Sam Greenwood', 'Sam', 'Greenwood', 'Leeds', 'MID', 0, 0, 0, 0, 0, 0, '248937.jpg', '2025-12-06 15:39:12'),
(397, 356, 'Ilia Gruev', 'Ilia', 'Gruev', 'Leeds', 'MID', 0, 0, 1, 324, 1, 0, '486520.jpg', '2025-12-06 15:39:12'),
(398, 357, 'Largie Ramazani', 'Largie', 'Ramazani', 'Leeds', 'MID', 0, 0, 0, 0, 0, 0, '433952.jpg', '2025-12-06 15:39:12'),
(399, 358, 'Tanaka Ao', 'Tanaka', 'Ao', 'Leeds', 'MID', 1, 0, 2, 523, 1, 0, '248056.jpg', '2025-12-06 15:39:12'),
(400, 359, 'Charlie Crew', 'Charlie', 'Crew', 'Leeds', 'MID', 0, 0, 0, 0, 0, 0, '536119.jpg', '2025-12-06 15:39:12'),
(401, 360, 'Joe Gelhardt', 'Joe', 'Gelhardt', 'Leeds', 'MID', 0, 0, 0, 0, 0, 0, '462635.jpg', '2025-12-06 15:39:12'),
(402, 361, 'Darko Gyabi', 'Darko', 'Gyabi', 'Leeds', 'MID', 0, 0, 0, 0, 0, 0, '470294.jpg', '2025-12-06 15:39:12'),
(403, 362, 'Joël Piroe', 'Joël', 'Piroe', 'Leeds', 'FWD', 0, 0, 1, 192, 0, 0, '235826.jpg', '2025-12-06 15:39:12'),
(404, 363, 'Patrick Bamford', 'Patrick', 'Bamford', 'Leeds', 'FWD', 0, 0, 0, 0, 0, 0, '106617.jpg', '2025-12-06 15:39:12'),
(405, 364, 'Mateo Joseph Fernández-Regatillo', 'Mateo', 'Joseph Fernández-Regatillo', 'Leeds', 'FWD', 0, 0, 0, 0, 0, 0, '565297.jpg', '2025-12-06 15:39:12'),
(406, 365, 'Lukas Nmecha', 'Lukas', 'Nmecha', 'Leeds', 'FWD', 4, 0, 1, 489, 0, 0, '174594.jpg', '2025-12-06 15:39:12'),
(407, 493, 'Sean Longstaff', 'Sean', 'Longstaff', 'Leeds', 'MID', 1, 2, 1, 877, 1, 0, '180135.jpg', '2025-12-06 15:39:12'),
(408, 660, 'Anton Stach', 'Anton', 'Stach', 'Leeds', 'MID', 1, 4, 2, 910, 2, 0, '466525.jpg', '2025-12-06 15:39:12'),
(409, 665, 'Lucas Estella Perri', 'Lucas Estella', 'Perri', 'Leeds', 'GK', 0, 0, 2, 810, 1, 0, '201595.jpg', '2025-12-06 15:39:12'),
(410, 691, 'Dominic Calvert-Lewin', 'Dominic', 'Calvert-Lewin', 'Leeds', 'FWD', 3, 1, 2, 763, 0, 0, '177815.jpg', '2025-12-06 15:39:12'),
(411, 698, 'Noah Okafor', 'Noah', 'Okafor', 'Leeds', 'MID', 2, 2, 1, 625, 2, 0, '435997.jpg', '2025-12-06 15:39:12'),
(412, 706, 'James Justin', 'James', 'Justin', 'Leeds', 'DEF', 0, 0, 0, 148, 1, 0, '220627.jpg', '2025-12-06 15:39:12'),
(413, 741, 'Harry Gray', 'Harry', 'Gray', 'Leeds', 'FWD', 0, 0, 0, 0, 0, 0, '600882.jpg', '2025-12-06 15:39:12'),
(414, 366, 'Alisson Becker', 'Alisson', 'Becker', 'Liverpool', 'GK', 0, 0, 3, 810, 0, 0, '116535.jpg', '2025-12-06 15:39:12'),
(415, 367, 'Giorgi Mamardashvili', 'Giorgi', 'Mamardashvili', 'Liverpool', 'GK', 0, 0, 1, 450, 0, 0, '449027.jpg', '2025-12-06 15:39:12'),
(416, 368, 'Ármin Pécsi', 'Ármin', 'Pécsi', 'Liverpool', 'GK', 0, 0, 0, 0, 0, 0, '586268.jpg', '2025-12-06 15:39:12'),
(417, 369, 'Freddie Woodman', 'Freddie', 'Woodman', 'Liverpool', 'GK', 0, 0, 0, 0, 0, 0, '155503.jpg', '2025-12-06 15:39:12'),
(418, 370, 'Jeremie Frimpong', 'Jeremie', 'Frimpong', 'Liverpool', 'DEF', 0, 1, 0, 83, 0, 0, '216094.jpg', '2025-12-06 15:39:12'),
(419, 371, 'Milos Kerkez', 'Milos', 'Kerkez', 'Liverpool', 'DEF', 1, 0, 2, 849, 3, 0, '544877.jpg', '2025-12-06 15:39:12'),
(420, 372, 'Andrew Robertson', 'Andrew', 'Robertson', 'Liverpool', 'DEF', 0, 0, 1, 403, 0, 0, '122798.jpg', '2025-12-06 15:39:12'),
(421, 373, 'Virgil van Dijk', 'Virgil', 'van Dijk', 'Liverpool', 'DEF', 0, 0, 4, 1260, 2, 0, '97032.jpg', '2025-12-06 15:39:12'),
(422, 374, 'Ibrahima Konaté', 'Ibrahima', 'Konaté', 'Liverpool', 'DEF', 0, 0, 4, 1156, 2, 0, '204716.jpg', '2025-12-06 15:39:12'),
(423, 375, 'Conor Bradley', 'Conor', 'Bradley', 'Liverpool', 'DEF', 0, 1, 1, 529, 4, 0, '492777.jpg', '2025-12-06 15:39:12'),
(424, 376, 'Joe Gomez', 'Joe', 'Gomez', 'Liverpool', 'DEF', 0, 1, 2, 197, 1, 0, '171287.jpg', '2025-12-06 15:39:12'),
(425, 377, 'Konstantinos Tsimikas', 'Konstantinos', 'Tsimikas', 'Liverpool', 'DEF', 0, 0, 0, 0, 0, 0, '214285.jpg', '2025-12-06 15:39:12'),
(426, 378, 'Amara Nallo', 'Amara', 'Nallo', 'Liverpool', 'DEF', 0, 0, 0, 0, 0, 0, '611926.jpg', '2025-12-06 15:39:12'),
(427, 379, 'Rhys Williams', 'Rhys', 'Williams', 'Liverpool', 'DEF', 0, 0, 0, 0, 0, 0, '219937.jpg', '2025-12-06 15:39:12'),
(428, 380, 'Calvin Ramsay', 'Calvin', 'Ramsay', 'Liverpool', 'DEF', 0, 0, 0, 0, 0, 0, '489580.jpg', '2025-12-06 15:39:12'),
(429, 381, 'Mohamed Salah', 'Mohamed', 'Salah', 'Liverpool', 'MID', 4, 2, 3, 1119, 1, 0, '118748.jpg', '2025-12-06 15:39:12'),
(430, 382, 'Florian Wirtz', 'Florian', 'Wirtz', 'Liverpool', 'MID', 0, 1, 3, 850, 1, 0, '494595.jpg', '2025-12-06 15:39:12'),
(431, 383, 'Luis Díaz Marulanda', 'Luis', 'Díaz Marulanda', 'Liverpool', 'MID', 0, 0, 0, 0, 0, 0, '244731.jpg', '2025-12-06 15:39:12'),
(432, 384, 'Cody Gakpo', 'Cody', 'Gakpo', 'Liverpool', 'MID', 4, 3, 4, 1054, 0, 0, '243298.jpg', '2025-12-06 15:39:12'),
(433, 385, 'Federico Chiesa', 'Federico', 'Chiesa', 'Liverpool', 'MID', 2, 1, 0, 143, 2, 0, '223541.jpg', '2025-12-06 15:39:12'),
(434, 386, 'Alexis Mac Allister', 'Alexis', 'Mac Allister', 'Liverpool', 'MID', 0, 2, 3, 890, 1, 0, '243016.jpg', '2025-12-06 15:39:12'),
(435, 387, 'Dominik Szoboszlai', 'Dominik', 'Szoboszlai', 'Liverpool', 'MID', 1, 1, 4, 1260, 4, 0, '424876.jpg', '2025-12-06 15:39:12'),
(436, 388, 'Curtis Jones', 'Curtis', 'Jones', 'Liverpool', 'MID', 0, 1, 0, 455, 1, 0, '206915.jpg', '2025-12-06 15:39:12'),
(437, 390, 'Ryan Gravenberch', 'Ryan', 'Gravenberch', 'Liverpool', 'MID', 3, 2, 4, 1051, 3, 0, '441266.jpg', '2025-12-06 15:39:12'),
(438, 392, 'Endo Wataru', 'Endo', 'Wataru', 'Liverpool', 'MID', 0, 1, 0, 36, 1, 0, '158983.jpg', '2025-12-06 15:39:12'),
(439, 393, 'Stefan Bajčetić Maquieira', 'Stefan', 'Bajčetić Maquieira', 'Liverpool', 'MID', 0, 0, 0, 0, 0, 0, '535928.jpg', '2025-12-06 15:39:12'),
(440, 394, 'James McConnell', 'James', 'McConnell', 'Liverpool', 'MID', 0, 0, 0, 0, 0, 0, '491501.jpg', '2025-12-06 15:39:12'),
(441, 395, 'Tyler Morton', 'Tyler', 'Morton', 'Liverpool', 'MID', 0, 0, 0, 0, 0, 0, '440148.jpg', '2025-12-06 15:39:12'),
(442, 396, 'Trey Nyoni', 'Trey', 'Nyoni', 'Liverpool', 'MID', 0, 0, 0, 0, 0, 0, '591386.jpg', '2025-12-06 15:39:12'),
(443, 397, 'Darwin Núñez Ribeiro', 'Darwin', 'Núñez Ribeiro', 'Liverpool', 'FWD', 0, 0, 0, 0, 0, 0, '447203.jpg', '2025-12-06 15:39:12'),
(444, 398, 'Jayden Danns', 'Jayden', 'Danns', 'Liverpool', 'FWD', 0, 0, 0, 0, 0, 0, '500058.jpg', '2025-12-06 15:39:12'),
(445, 499, 'Alexander Isak', 'Alexander', 'Isak', 'Liverpool', 'FWD', 1, 1, 1, 469, 0, 0, '219168.jpg', '2025-12-06 15:39:12'),
(446, 661, 'Hugo Ekitiké', 'Hugo', 'Ekitiké', 'Liverpool', 'FWD', 3, 1, 3, 703, 0, 0, '510663.jpg', '2025-12-06 15:39:12'),
(447, 686, 'Rio Ngumoha', 'Rio', 'Ngumoha', 'Liverpool', 'MID', 1, 0, 0, 42, 0, 0, '611922.jpg', '2025-12-06 15:39:12'),
(448, 692, 'Giovanni Leoni', 'Giovanni', 'Leoni', 'Liverpool', 'DEF', 0, 0, 0, 0, 0, 0, '647681.jpg', '2025-12-06 15:39:12'),
(449, 746, 'Kieran Morrison', 'Kieran', 'Morrison', 'Liverpool', 'MID', 0, 0, 0, 0, 0, 0, '596042.jpg', '2025-12-06 15:39:12'),
(450, 182, 'James Trafford', 'James', 'Trafford', 'Man City', 'GK', 0, 0, 1, 270, 0, 0, '432720.jpg', '2025-12-06 15:39:12'),
(451, 399, 'Ederson Santana de Moraes', 'Ederson', 'Santana de Moraes', 'Man City', 'GK', 0, 0, 0, 0, 0, 0, '121160.jpg', '2025-12-06 15:39:12'),
(452, 400, 'Stefan Ortega Moreno', 'Stefan', 'Ortega Moreno', 'Man City', 'GK', 0, 0, 0, 0, 0, 0, '88248.jpg', '2025-12-06 15:39:12'),
(453, 401, 'Marcus Bettinelli', 'Marcus', 'Bettinelli', 'Man City', 'GK', 0, 0, 0, 0, 0, 0, '122074.jpg', '2025-12-06 15:39:12'),
(454, 402, 'Rayan Aït-Nouri', 'Rayan', 'Aït-Nouri', 'Man City', 'DEF', 0, 0, 1, 203, 1, 0, '448514.jpg', '2025-12-06 15:39:12'),
(455, 403, 'Joško Gvardiol', 'Joško', 'Gvardiol', 'Man City', 'DEF', 1, 1, 3, 909, 1, 0, '477424.jpg', '2025-12-06 15:39:12'),
(456, 404, 'Manuel Akanji', 'Manuel', 'Akanji', 'Man City', 'DEF', 0, 0, 0, 0, 0, 0, '211975.jpg', '2025-12-06 15:39:12'),
(457, 405, 'Nathan Aké', 'Nathan', 'Aké', 'Man City', 'DEF', 0, 0, 1, 202, 0, 0, '126184.jpg', '2025-12-06 15:39:12'),
(458, 406, 'Abdukodir Khusanov', 'Abdukodir', 'Khusanov', 'Man City', 'DEF', 0, 0, 1, 227, 1, 0, '578153.jpg', '2025-12-06 15:39:12'),
(459, 407, 'Matheus Nunes', 'Matheus', 'Nunes', 'Man City', 'DEF', 1, 3, 3, 993, 2, 0, '465351.jpg', '2025-12-06 15:39:12'),
(460, 408, 'Rúben dos Santos Gato Alves Dias', 'Rúben', 'dos Santos Gato Alves Dias', 'Man City', 'DEF', 1, 0, 5, 1205, 0, 0, '171314.jpg', '2025-12-06 15:39:12'),
(461, 409, 'John Stones', 'John', 'Stones', 'Man City', 'DEF', 0, 0, 1, 351, 0, 0, '97299.jpg', '2025-12-06 15:39:12'),
(462, 410, 'Rico Lewis', 'Rico', 'Lewis', 'Man City', 'DEF', 0, 1, 1, 172, 0, 0, '477064.jpg', '2025-12-06 15:39:12'),
(463, 411, 'Nico O\'Reilly', 'Nico', 'O\'Reilly', 'Man City', 'DEF', 1, 3, 5, 983, 2, 0, '472769.jpg', '2025-12-06 15:39:12'),
(464, 412, 'Vitor de Oliveira Nunes dos Reis', 'Vitor', 'de Oliveira Nunes dos Reis', 'Man City', 'DEF', 0, 0, 0, 0, 0, 0, '616222.jpg', '2025-12-06 15:39:12'),
(465, 413, 'Omar Marmoush', 'Omar', 'Marmoush', 'Man City', 'MID', 0, 1, 0, 182, 0, 0, '438234.jpg', '2025-12-06 15:39:12'),
(466, 414, 'Phil Foden', 'Phil', 'Foden', 'Man City', 'MID', 5, 1, 5, 1007, 3, 0, '209244.jpg', '2025-12-06 15:39:12'),
(467, 415, 'Sávio Moreira de Oliveira', 'Sávio', 'Moreira de Oliveira', 'Man City', 'MID', 0, 1, 2, 428, 1, 0, '510281.jpg', '2025-12-06 15:39:12'),
(468, 416, 'Bernardo Mota Veiga de Carvalho e Silva', 'Bernardo', 'Mota Veiga de Carvalho e Silva', 'Man City', 'MID', 0, 2, 3, 924, 4, 0, '165809.jpg', '2025-12-06 15:39:12'),
(469, 417, 'Rayan Cherki', 'Rayan', 'Cherki', 'Man City', 'MID', 1, 4, 0, 342, 1, 0, '466052.jpg', '2025-12-06 15:39:12'),
(470, 418, 'Jérémy Doku', 'Jérémy', 'Doku', 'Man City', 'MID', 1, 6, 4, 875, 0, 0, '248875.jpg', '2025-12-06 15:39:12'),
(471, 420, 'İlkay Gündoğan', 'İlkay', 'Gündoğan', 'Man City', 'MID', 0, 0, 0, 0, 0, 0, '59859.jpg', '2025-12-06 15:39:12'),
(472, 421, 'Rodrigo \'Rodri\' Hernandez Cascante', 'Rodrigo \'Rodri\'', 'Hernandez Cascante', 'Man City', 'MID', 0, 0, 1, 292, 0, 0, '220566.jpg', '2025-12-06 15:39:12'),
(473, 422, 'Mateo Kovačić', 'Mateo', 'Kovačić', 'Man City', 'MID', 0, 0, 0, 4, 0, 0, '91651.jpg', '2025-12-06 15:39:12'),
(474, 423, 'Nico González Iglesias', 'Nico', 'González Iglesias', 'Man City', 'MID', 1, 0, 4, 917, 3, 0, '465694.jpg', '2025-12-06 15:39:12'),
(475, 424, 'Oscar Bobb', 'Oscar', 'Bobb', 'Man City', 'MID', 0, 1, 2, 464, 1, 0, '477555.jpg', '2025-12-06 15:39:12'),
(476, 425, 'Claudio Echeverri', 'Claudio', 'Echeverri', 'Man City', 'MID', 0, 0, 0, 0, 0, 0, '575204.jpg', '2025-12-06 15:39:12'),
(477, 427, 'Tijjani Reijnders', 'Tijjani', 'Reijnders', 'Man City', 'MID', 2, 2, 3, 925, 2, 0, '433036.jpg', '2025-12-06 15:39:12'),
(478, 428, 'Sverre Nypan', 'Sverre', 'Nypan', 'Man City', 'MID', 0, 0, 0, 0, 0, 0, '566164.jpg', '2025-12-06 15:39:12'),
(479, 429, 'Kalvin Phillips', 'Kalvin', 'Phillips', 'Man City', 'MID', 0, 0, 0, 0, 0, 0, '155405.jpg', '2025-12-06 15:39:12'),
(480, 430, 'Erling Haaland', 'Erling', 'Haaland', 'Man City', 'FWD', 15, 3, 6, 1244, 0, 0, '223094.jpg', '2025-12-06 15:39:12'),
(481, 736, 'Gianluigi Donnarumma', 'Gianluigi', 'Donnarumma', 'Man City', 'GK', 0, 0, 4, 1020, 4, 0, '204936.jpg', '2025-12-06 15:39:12'),
(482, 739, 'Divine Mukasa', 'Divine', 'Mukasa', 'Man City', 'MID', 0, 0, 0, 0, 0, 0, '590039.jpg', '2025-12-06 15:39:12'),
(483, 740, 'Stephen Mfuni', 'Stephen', 'Mfuni', 'Man City', 'DEF', 0, 0, 0, 0, 0, 0, '566213.jpg', '2025-12-06 15:39:12'),
(484, 742, 'Ryan McAidoo', 'Ryan', 'McAidoo', 'Man City', 'MID', 0, 0, 0, 0, 0, 0, '616288.jpg', '2025-12-06 15:39:12'),
(485, 119, 'Bryan Mbeumo', 'Bryan', 'Mbeumo', 'Man Utd', 'MID', 5, 1, 2, 1225, 2, 0, '446008.jpg', '2025-12-06 15:39:12'),
(486, 431, 'Altay Bayındır', 'Altay', 'Bayındır', 'Man Utd', 'GK', 0, 0, 0, 540, 0, 0, '451302.jpg', '2025-12-06 15:39:12'),
(487, 432, 'André Onana', 'André', 'Onana', 'Man Utd', 'GK', 0, 0, 0, 0, 0, 0, '202641.jpg', '2025-12-06 15:39:12'),
(488, 433, 'Elyh Harrison', 'Elyh', 'Harrison', 'Man Utd', 'GK', 0, 0, 0, 0, 0, 0, '588555.jpg', '2025-12-06 15:39:12'),
(489, 434, 'Tom Heaton', 'Tom', 'Heaton', 'Man Utd', 'GK', 0, 0, 0, 0, 0, 0, '21205.jpg', '2025-12-06 15:39:12'),
(490, 435, 'Dermot Mee', 'Dermot', 'Mee', 'Man Utd', 'GK', 0, 0, 0, 0, 0, 0, '461537.jpg', '2025-12-06 15:39:12'),
(491, 436, 'Matthijs de Ligt', 'Matthijs', 'de Ligt', 'Man Utd', 'DEF', 1, 0, 1, 1170, 0, 0, '209365.jpg', '2025-12-06 15:39:12'),
(492, 437, 'Lisandro Martínez', 'Lisandro', 'Martínez', 'Man Utd', 'DEF', 0, 0, 0, 10, 0, 0, '221820.jpg', '2025-12-06 15:39:12'),
(493, 438, 'Noussair Mazraoui', 'Noussair', 'Mazraoui', 'Man Utd', 'DEF', 0, 0, 1, 371, 1, 0, '230001.jpg', '2025-12-06 15:39:12'),
(494, 439, 'Diego León Blanco', 'Diego', 'León Blanco', 'Man Utd', 'DEF', 0, 0, 0, 0, 0, 0, '661712.jpg', '2025-12-06 15:39:12'),
(495, 440, 'Diogo Dalot Teixeira', 'Diogo', 'Dalot Teixeira', 'Man Utd', 'DEF', 1, 2, 2, 781, 0, 0, '216051.jpg', '2025-12-06 15:39:12'),
(496, 441, 'Patrick Dorgu', 'Patrick', 'Dorgu', 'Man Utd', 'DEF', 0, 1, 1, 702, 4, 0, '596777.jpg', '2025-12-06 15:39:12'),
(497, 442, 'Harry Maguire', 'Harry', 'Maguire', 'Man Utd', 'DEF', 1, 1, 2, 341, 0, 0, '95658.jpg', '2025-12-06 15:39:12'),
(498, 443, 'Luke Shaw', 'Luke', 'Shaw', 'Man Utd', 'DEF', 0, 1, 2, 1191, 2, 0, '106760.jpg', '2025-12-06 15:39:12'),
(499, 444, 'Leny Yoro', 'Leny', 'Yoro', 'Man Utd', 'DEF', 0, 1, 1, 826, 0, 0, '550864.jpg', '2025-12-06 15:39:12'),
(500, 445, 'Harry Amass', 'Harry', 'Amass', 'Man Utd', 'DEF', 0, 0, 0, 0, 0, 0, '577974.jpg', '2025-12-06 15:39:12'),
(501, 446, 'Tyler Fredricson', 'Tyler', 'Fredricson', 'Man Utd', 'DEF', 0, 0, 0, 0, 0, 0, '547676.jpg', '2025-12-06 15:39:12'),
(502, 447, 'Ayden Heaven', 'Ayden', 'Heaven', 'Man Utd', 'DEF', 0, 1, 0, 73, 1, 0, '606745.jpg', '2025-12-06 15:39:12'),
(503, 448, 'Tyrell Malacia', 'Tyrell', 'Malacia', 'Man Utd', 'DEF', 0, 0, 0, 0, 0, 0, '222690.jpg', '2025-12-06 15:39:12'),
(504, 449, 'Bruno Borges Fernandes', 'Bruno', 'Borges Fernandes', 'Man Utd', 'MID', 2, 5, 1, 1250, 2, 0, '141746.jpg', '2025-12-06 15:39:12'),
(505, 450, 'Matheus Santos Carneiro da Cunha', 'Matheus', 'Santos Carneiro da Cunha', 'Man Utd', 'MID', 1, 0, 2, 759, 0, 0, '430871.jpg', '2025-12-06 15:39:12'),
(506, 451, 'Marcus Rashford', 'Marcus', 'Rashford', 'Man Utd', 'MID', 0, 0, 0, 0, 0, 0, '176297.jpg', '2025-12-06 15:39:12'),
(507, 452, 'Amad Diallo', 'Amad', 'Diallo', 'Man Utd', 'MID', 1, 3, 2, 1023, 1, 0, '493250.jpg', '2025-12-06 15:39:12'),
(508, 454, 'Antony dos Santos', 'Antony', 'dos Santos', 'Man Utd', 'MID', 0, 0, 0, 0, 0, 0, '467169.jpg', '2025-12-06 15:39:12'),
(509, 455, 'Mason Mount', 'Mason', 'Mount', 'Man Utd', 'MID', 2, 0, 3, 496, 0, 0, '184341.jpg', '2025-12-06 15:39:12'),
(510, 457, 'Carlos Henrique Casimiro', 'Carlos Henrique', 'Casimiro', 'Man Utd', 'MID', 3, 3, 3, 854, 4, 1, '61256.jpg', '2025-12-06 15:39:12'),
(511, 458, 'Kobbie Mainoo', 'Kobbie', 'Mainoo', 'Man Utd', 'MID', 0, 0, 0, 171, 0, 0, '516895.jpg', '2025-12-06 15:39:12'),
(512, 459, 'Manuel Ugarte Ribeiro', 'Manuel', 'Ugarte Ribeiro', 'Man Utd', 'MID', 0, 0, 0, 312, 0, 0, '232112.jpg', '2025-12-06 15:39:12'),
(513, 460, 'Toby Collyer', 'Toby', 'Collyer', 'Man Utd', 'MID', 0, 0, 0, 0, 0, 0, '490881.jpg', '2025-12-06 15:39:12'),
(514, 461, 'Jayce Fitzgerald', 'Jayce', 'Fitzgerald', 'Man Utd', 'MID', 0, 0, 0, 0, 0, 0, '556639.jpg', '2025-12-06 15:39:12'),
(515, 462, 'Jack Fletcher', 'Jack', 'Fletcher', 'Man Utd', 'MID', 0, 0, 0, 0, 0, 0, '547037.jpg', '2025-12-06 15:39:12'),
(516, 463, 'Sékou Koné', 'Sékou', 'Koné', 'Man Utd', 'MID', 0, 0, 0, 0, 0, 0, '618873.jpg', '2025-12-06 15:39:12'),
(517, 464, 'Jack Moorhouse', 'Jack', 'Moorhouse', 'Man Utd', 'MID', 0, 0, 0, 0, 0, 0, '559684.jpg', '2025-12-06 15:39:12'),
(518, 465, 'Rasmus Højlund', 'Rasmus', 'Højlund', 'Man Utd', 'FWD', 0, 0, 0, 0, 0, 0, '497894.jpg', '2025-12-06 15:39:12'),
(519, 466, 'Joshua Zirkzee', 'Joshua', 'Zirkzee', 'Man Utd', 'FWD', 1, 0, 1, 339, 0, 0, '458249.jpg', '2025-12-06 15:39:12'),
(520, 467, 'Chido Obi', 'Chido', 'Obi', 'Man Utd', 'FWD', 0, 0, 0, 0, 0, 0, '596047.jpg', '2025-12-06 15:39:12'),
(521, 468, 'Ethan Wheatley', 'Ethan', 'Wheatley', 'Man Utd', 'FWD', 0, 0, 0, 0, 0, 0, '575034.jpg', '2025-12-06 15:39:12'),
(522, 681, 'Benjamin Sesko', 'Benjamin', 'Sesko', 'Man Utd', 'FWD', 2, 1, 1, 616, 1, 0, '485711.jpg', '2025-12-06 15:39:12'),
(523, 733, 'Senne Lammens', 'Senne', 'Lammens', 'Man Utd', 'GK', 0, 0, 1, 720, 0, 0, '465247.jpg', '2025-12-06 15:39:12'),
(524, 755, 'Shea Lacey', 'Shea', 'Lacey', 'Man Utd', 'MID', 0, 0, 0, 0, 0, 0, '576628.jpg', '2025-12-06 15:39:12'),
(525, 52, 'Jacob Ramsey', 'Jacob', 'Ramsey', 'Newcastle', 'MID', 0, 0, 0, 238, 1, 0, '232653.jpg', '2025-12-06 15:39:12'),
(526, 135, 'Yoane Wissa', 'Yoane', 'Wissa', 'Newcastle', 'FWD', 0, 0, 0, 0, 0, 0, '216646.jpg', '2025-12-06 15:39:12'),
(527, 469, 'Nick Pope', 'Nick', 'Pope', 'Newcastle', 'GK', 0, 1, 5, 1066, 1, 0, '98747.jpg', '2025-12-06 15:39:12'),
(528, 471, 'Mark Gillespie', 'Mark', 'Gillespie', 'Newcastle', 'GK', 0, 0, 0, 0, 0, 0, '81441.jpg', '2025-12-06 15:39:12'),
(529, 472, 'Odysseas Vlachodimos', 'Odysseas', 'Vlachodimos', 'Newcastle', 'GK', 0, 0, 0, 0, 0, 0, '111452.jpg', '2025-12-06 15:39:12'),
(530, 473, 'Lewis Hall', 'Lewis', 'Hall', 'Newcastle', 'DEF', 0, 1, 1, 401, 0, 0, '487838.jpg', '2025-12-06 15:39:12'),
(531, 474, 'Fabian Schär', 'Fabian', 'Schär', 'Newcastle', 'DEF', 0, 0, 3, 545, 0, 0, '119471.jpg', '2025-12-06 15:39:12'),
(532, 475, 'Sven Botman', 'Sven', 'Botman', 'Newcastle', 'DEF', 0, 0, 3, 655, 0, 0, '220237.jpg', '2025-12-06 15:39:12'),
(533, 476, 'Dan Burn', 'Dan', 'Burn', 'Newcastle', 'DEF', 0, 3, 5, 1181, 3, 1, '78916.jpg', '2025-12-06 15:39:12'),
(534, 477, 'Tino Livramento', 'Tino', 'Livramento', 'Newcastle', 'DEF', 0, 1, 5, 825, 0, 0, '441191.jpg', '2025-12-06 15:39:12'),
(535, 478, 'Kieran Trippier', 'Kieran', 'Trippier', 'Newcastle', 'DEF', 0, 0, 4, 699, 1, 0, '77794.jpg', '2025-12-06 15:39:12'),
(536, 479, 'Emil Krafth', 'Emil', 'Krafth', 'Newcastle', 'DEF', 0, 0, 0, 45, 0, 0, '111773.jpg', '2025-12-06 15:39:12'),
(537, 480, 'Jamaal Lascelles', 'Jamaal', 'Lascelles', 'Newcastle', 'DEF', 0, 0, 0, 19, 0, 0, '101148.jpg', '2025-12-06 15:39:12'),
(538, 481, 'Alex Murphy', 'Alex', 'Murphy', 'Newcastle', 'DEF', 0, 0, 0, 0, 0, 0, '545477.jpg', '2025-12-06 15:39:12'),
(539, 482, 'Harrison Ashby', 'Harrison', 'Ashby', 'Newcastle', 'DEF', 0, 0, 0, 0, 0, 0, '441024.jpg', '2025-12-06 15:39:12'),
(540, 483, 'Miodrag Pivaš', 'Miodrag', 'Pivaš', 'Newcastle', 'DEF', 0, 0, 0, 0, 0, 0, '578512.jpg', '2025-12-06 15:39:12'),
(541, 484, 'Matt Targett', 'Matt', 'Targett', 'Newcastle', 'DEF', 0, 0, 0, 0, 0, 0, '169359.jpg', '2025-12-06 15:39:12'),
(542, 485, 'Anthony Gordon', 'Anthony', 'Gordon', 'Newcastle', 'MID', 1, 0, 3, 515, 0, 1, '232826.jpg', '2025-12-06 15:39:12'),
(543, 486, 'Anthony Elanga', 'Anthony', 'Elanga', 'Newcastle', 'MID', 0, 1, 2, 539, 0, 0, '449434.jpg', '2025-12-06 15:39:12'),
(544, 487, 'Harvey Barnes', 'Harvey', 'Barnes', 'Newcastle', 'MID', 3, 0, 3, 683, 0, 0, '201666.jpg', '2025-12-06 15:39:12'),
(545, 488, 'Bruno Guimarães Rodriguez Moura', 'Bruno', 'Guimarães Rodriguez Moura', 'Newcastle', 'MID', 4, 4, 4, 1148, 3, 0, '208706.jpg', '2025-12-06 15:39:12'),
(546, 489, 'Jacob Murphy', 'Jacob', 'Murphy', 'Newcastle', 'MID', 2, 1, 5, 721, 0, 0, '114243.jpg', '2025-12-06 15:39:12'),
(547, 490, 'Joelinton Cássio Apolinário de Lira', 'Joelinton Cássio', 'Apolinário de Lira', 'Newcastle', 'MID', 0, 0, 3, 919, 3, 0, '180974.jpg', '2025-12-06 15:39:12'),
(548, 491, 'Sandro Tonali', 'Sandro', 'Tonali', 'Newcastle', 'MID', 0, 1, 5, 1005, 0, 0, '432422.jpg', '2025-12-06 15:39:12'),
(549, 492, 'Antoñito Cordero Campillo', 'Antoñito', 'Cordero Campillo', 'Newcastle', 'MID', 0, 0, 0, 0, 0, 0, '640108.jpg', '2025-12-06 15:39:12'),
(550, 494, 'Joe Willock', 'Joe', 'Willock', 'Newcastle', 'MID', 0, 0, 1, 152, 0, 0, '200089.jpg', '2025-12-06 15:39:12'),
(551, 495, 'Isaac Hayden', 'Isaac', 'Hayden', 'Newcastle', 'MID', 0, 0, 0, 0, 0, 0, '153127.jpg', '2025-12-06 15:39:12'),
(552, 496, 'Garang Kuol', 'Garang', 'Kuol', 'Newcastle', 'MID', 0, 0, 0, 0, 0, 0, '564510.jpg', '2025-12-06 15:39:12'),
(553, 497, 'Lewis Miley', 'Lewis', 'Miley', 'Newcastle', 'MID', 1, 2, 1, 453, 0, 0, '547719.jpg', '2025-12-06 15:39:12'),
(554, 498, 'Joe White', 'Joe', 'White', 'Newcastle', 'MID', 0, 0, 0, 0, 0, 0, '461484.jpg', '2025-12-06 15:39:12'),
(555, 500, 'William Osula', 'William', 'Osula', 'Newcastle', 'FWD', 1, 1, 1, 213, 0, 0, '538207.jpg', '2025-12-06 15:39:12'),
(556, 501, 'Sean Neave', 'Sean', 'Neave', 'Newcastle', 'FWD', 0, 0, 0, 0, 0, 0, '599303.jpg', '2025-12-06 15:39:12'),
(557, 674, 'Aaron Ramsdale', 'Aaron', 'Ramsdale', 'Newcastle', 'GK', 0, 0, 0, 222, 0, 0, '225321.jpg', '2025-12-06 15:39:12'),
(558, 684, 'Malick Thiaw', 'Malick', 'Thiaw', 'Newcastle', 'DEF', 2, 0, 2, 931, 1, 0, '465642.jpg', '2025-12-06 15:39:12'),
(559, 689, 'Seung-Soo Park', 'Seung-Soo', 'Park', 'Newcastle', 'MID', 0, 0, 0, 0, 0, 0, '623110.jpg', '2025-12-06 15:39:12'),
(560, 714, 'Nick Woltemade', 'Nick', 'Woltemade', 'Newcastle', 'FWD', 5, 2, 4, 905, 0, 0, '470313.jpg', '2025-12-06 15:39:12'),
(561, 753, 'John Ruddy', 'John', 'Ruddy', 'Newcastle', 'GK', 0, 0, 0, 0, 0, 0, '19236.jpg', '2025-12-06 15:39:12'),
(562, 12, 'Oleksandr Zinchenko', 'Oleksandr', 'Zinchenko', 'Nott\'m Forest', 'DEF', 0, 0, 0, 253, 0, 0, '206325.jpg', '2025-12-06 15:39:12'),
(563, 426, 'James McAtee', 'James', 'McAtee', 'Nott\'m Forest', 'MID', 0, 0, 0, 131, 0, 0, '432714.jpg', '2025-12-06 15:39:12'),
(564, 502, 'Matz Sels', 'Matz', 'Sels', 'Nott\'m Forest', 'GK', 0, 0, 2, 1289, 1, 0, '85633.jpg', '2025-12-06 15:39:12'),
(565, 503, 'Carlos Miguel dos Santos Pereira', 'Carlos Miguel', 'dos Santos Pereira', 'Nott\'m Forest', 'GK', 0, 0, 0, 0, 0, 0, '475123.jpg', '2025-12-06 15:39:12'),
(566, 504, 'Matt Turner', 'Matt', 'Turner', 'Nott\'m Forest', 'GK', 0, 0, 0, 0, 0, 0, '224068.jpg', '2025-12-06 15:39:12'),
(567, 505, 'Nikola Milenković', 'Nikola', 'Milenković', 'Nott\'m Forest', 'DEF', 0, 0, 2, 1289, 2, 0, '227444.jpg', '2025-12-06 15:39:12'),
(568, 506, 'Murillo Costa dos Santos', 'Murillo', 'Costa dos Santos', 'Nott\'m Forest', 'DEF', 1, 0, 1, 739, 2, 0, '575476.jpg', '2025-12-06 15:39:12'),
(569, 507, 'Ola Aina', 'Ola', 'Aina', 'Nott\'m Forest', 'DEF', 0, 0, 0, 270, 1, 0, '159506.jpg', '2025-12-06 15:39:12'),
(570, 508, 'Neco Williams', 'Neco', 'Williams', 'Nott\'m Forest', 'DEF', 1, 1, 2, 1289, 4, 0, '215136.jpg', '2025-12-06 15:39:12'),
(571, 509, 'David Mota Veiga Teixeira do Carmo', 'David', 'Mota Veiga Teixeira do Carmo', 'Nott\'m Forest', 'DEF', 0, 0, 0, 0, 0, 0, '451432.jpg', '2025-12-06 15:39:12'),
(572, 510, 'Jair Paula da Cunha Filho', 'Jair', 'Paula da Cunha Filho', 'Nott\'m Forest', 'DEF', 0, 0, 0, 90, 0, 0, '575458.jpg', '2025-12-06 15:39:12'),
(573, 511, 'Felipe Rodrigues da Silva', 'Felipe', 'Rodrigues da Silva', 'Nott\'m Forest', 'DEF', 0, 0, 1, 647, 3, 0, '485047.jpg', '2025-12-06 15:39:12'),
(574, 512, 'Omar Richards', 'Omar', 'Richards', 'Nott\'m Forest', 'DEF', 0, 0, 0, 0, 0, 0, '204822.jpg', '2025-12-06 15:39:12'),
(575, 513, 'Zach Abbott', 'Zach', 'Abbott', 'Nott\'m Forest', 'DEF', 0, 0, 0, 0, 0, 0, '549067.jpg', '2025-12-06 15:39:13'),
(576, 514, 'Willy Boly', 'Willy', 'Boly', 'Nott\'m Forest', 'DEF', 0, 0, 0, 0, 0, 0, '90585.jpg', '2025-12-06 15:39:13'),
(577, 515, 'Morgan Gibbs-White', 'Morgan', 'Gibbs-White', 'Nott\'m Forest', 'MID', 3, 1, 2, 1199, 0, 0, '222531.jpg', '2025-12-06 15:39:13'),
(578, 516, 'Callum Hudson-Odoi', 'Callum', 'Hudson-Odoi', 'Nott\'m Forest', 'MID', 1, 0, 0, 639, 0, 0, '209046.jpg', '2025-12-06 15:39:13'),
(579, 517, 'Elliot Anderson', 'Elliot', 'Anderson', 'Nott\'m Forest', 'MID', 1, 2, 2, 1289, 3, 0, '215379.jpg', '2025-12-06 15:39:13'),
(580, 518, 'João Pedro Ferreira da Silva', 'João Pedro', 'Ferreira da Silva', 'Nott\'m Forest', 'MID', 0, 0, 0, 11, 0, 0, '510500.jpg', '2025-12-06 15:39:13'),
(581, 519, 'Nicolás Domínguez', 'Nicolás', 'Domínguez', 'Nott\'m Forest', 'MID', 0, 0, 1, 216, 1, 0, '250199.jpg', '2025-12-06 15:39:13'),
(582, 520, 'Lewis O\'Brien', 'Lewis', 'O\'Brien', 'Nott\'m Forest', 'MID', 0, 0, 0, 0, 0, 0, '243345.jpg', '2025-12-06 15:39:13'),
(583, 521, 'Ibrahim Sangaré', 'Ibrahim', 'Sangaré', 'Nott\'m Forest', 'MID', 1, 0, 2, 758, 2, 0, '210462.jpg', '2025-12-06 15:39:13'),
(584, 522, 'Ryan Yates', 'Ryan', 'Yates', 'Nott\'m Forest', 'MID', 0, 1, 0, 283, 1, 0, '204968.jpg', '2025-12-06 15:39:13'),
(585, 523, 'Eric da Silva Moreira', 'Eric', 'da Silva Moreira', 'Nott\'m Forest', 'MID', 0, 0, 0, 0, 0, 0, '569014.jpg', '2025-12-06 15:39:13'),
(586, 524, 'Marko Stamenić', 'Marko', 'Stamenić', 'Nott\'m Forest', 'MID', 0, 0, 0, 0, 0, 0, '495161.jpg', '2025-12-06 15:39:13'),
(587, 525, 'Chris Wood', 'Chris', 'Wood', 'Nott\'m Forest', 'FWD', 2, 0, 1, 538, 0, 0, '60689.jpg', '2025-12-06 15:39:13'),
(588, 526, 'Igor Jesus Maciel da Cruz', 'Igor Jesus', 'Maciel da Cruz', 'Nott\'m Forest', 'FWD', 1, 1, 2, 604, 0, 0, '482973.jpg', '2025-12-06 15:39:13'),
(589, 527, 'Taiwo Awoniyi', 'Taiwo', 'Awoniyi', 'Nott\'m Forest', 'FWD', 0, 0, 0, 133, 0, 0, '210156.jpg', '2025-12-06 15:39:13'),
(590, 669, 'Dan Ndoye', 'Dan', 'Ndoye', 'Nott\'m Forest', 'MID', 1, 2, 2, 980, 1, 0, '456512.jpg', '2025-12-06 15:39:13'),
(591, 675, 'Angus Gunn', 'Angus', 'Gunn', 'Nott\'m Forest', 'GK', 0, 0, 0, 0, 0, 0, '107265.jpg', '2025-12-06 15:39:13'),
(592, 693, 'Omari Hutchinson', 'Omari', 'Hutchinson', 'Nott\'m Forest', 'MID', 0, 4, 1, 321, 0, 0, '503301.jpg', '2025-12-06 15:39:13'),
(593, 696, 'Arnaud Kalimuendo', 'Arnaud', 'Kalimuendo', 'Nott\'m Forest', 'FWD', 0, 0, 0, 81, 0, 0, '465680.jpg', '2025-12-06 15:39:13'),
(594, 699, 'Douglas Luiz Soares de Paulo', 'Douglas Luiz', 'Soares de Paulo', 'Nott\'m Forest', 'MID', 0, 1, 0, 185, 1, 0, '230046.jpg', '2025-12-06 15:39:13'),
(595, 715, 'John Victor Maciel Furtado', 'John Victor', 'Maciel Furtado', 'Nott\'m Forest', 'GK', 0, 0, 0, 0, 0, 0, '221389.jpg', '2025-12-06 15:39:13'),
(596, 716, 'Nicolò Savona', 'Nicolò', 'Savona', 'Nott\'m Forest', 'DEF', 2, 0, 2, 728, 1, 0, '500151.jpg', '2025-12-06 15:39:13'),
(597, 729, 'Luis Eduardo Soares da Silva', 'Luis Eduardo', 'Soares da Silva', 'Nott\'m Forest', 'DEF', 0, 0, 0, 0, 0, 0, '560441.jpg', '2025-12-06 15:39:13'),
(598, 734, 'Dilane Bakwa', 'Dilane', 'Bakwa', 'Nott\'m Forest', 'MID', 0, 0, 0, 172, 0, 0, '476887.jpg', '2025-12-06 15:39:13'),
(599, 528, 'Anthony Patterson', 'Anthony', 'Patterson', 'Sunderland', 'GK', 0, 0, 0, 0, 0, 0, '232571.jpg', '2025-12-06 15:39:13'),
(600, 529, 'Simon Moore', 'Simon', 'Moore', 'Sunderland', 'GK', 0, 0, 0, 0, 0, 0, '74854.jpg', '2025-12-06 15:39:13'),
(601, 530, 'Blondy Nna Noukeu', 'Blondy', 'Nna Noukeu', 'Sunderland', 'GK', 0, 0, 0, 0, 0, 0, '490000.jpg', '2025-12-06 15:39:13'),
(602, 531, 'Daniel Ballard', 'Daniel', 'Ballard', 'Sunderland', 'DEF', 2, 1, 2, 879, 1, 0, '223827.jpg', '2025-12-06 15:39:13'),
(603, 532, 'Trai Hume', 'Trai', 'Hume', 'Sunderland', 'DEF', 0, 1, 4, 1214, 3, 0, '487676.jpg', '2025-12-06 15:39:13'),
(604, 533, 'Aji Alese', 'Aji', 'Alese', 'Sunderland', 'DEF', 0, 0, 0, 0, 0, 0, '220684.jpg', '2025-12-06 15:39:13'),
(605, 534, 'Joe Anderson', 'Joe', 'Anderson', 'Sunderland', 'DEF', 0, 0, 0, 0, 0, 0, '232820.jpg', '2025-12-06 15:39:13'),
(606, 535, 'Dennis Cirkin', 'Dennis', 'Cirkin', 'Sunderland', 'DEF', 0, 0, 0, 0, 0, 0, '461195.jpg', '2025-12-06 15:39:13'),
(607, 536, 'Leo Fuhr Hjelde', 'Leo Fuhr', 'Hjelde', 'Sunderland', 'DEF', 0, 0, 0, 0, 0, 0, '477547.jpg', '2025-12-06 15:39:13'),
(608, 537, 'Niall Huggins', 'Niall', 'Huggins', 'Sunderland', 'DEF', 0, 0, 0, 0, 0, 0, '492066.jpg', '2025-12-06 15:39:13'),
(609, 538, 'Zak Johnson', 'Zak', 'Johnson', 'Sunderland', 'DEF', 0, 0, 0, 0, 0, 0, '514613.jpg', '2025-12-06 15:39:13'),
(610, 539, 'Luke O\'Nien', 'Luke', 'O\'Nien', 'Sunderland', 'DEF', 0, 0, 0, 1, 0, 0, '167512.jpg', '2025-12-06 15:39:13'),
(611, 540, 'Timothée Pembélé', 'Timothée', 'Pembélé', 'Sunderland', 'DEF', 0, 0, 0, 0, 0, 0, '465702.jpg', '2025-12-06 15:39:13'),
(612, 541, 'Reinildo Mandava', 'Reinildo', 'Mandava', 'Sunderland', 'DEF', 0, 1, 2, 932, 3, 1, '434399.jpg', '2025-12-06 15:39:13'),
(613, 542, 'Jenson Seelt', 'Jenson', 'Seelt', 'Sunderland', 'DEF', 0, 0, 0, 133, 0, 0, '519634.jpg', '2025-12-06 15:39:13'),
(614, 543, 'Simon Adingra', 'Simon', 'Adingra', 'Sunderland', 'MID', 0, 1, 2, 298, 1, 0, '535818.jpg', '2025-12-06 15:39:13'),
(615, 544, 'Habib Diarra', 'Habib', 'Diarra', 'Sunderland', 'MID', 0, 1, 2, 345, 1, 0, '547027.jpg', '2025-12-06 15:39:13'),
(616, 545, 'Patrick Roberts', 'Patrick', 'Roberts', 'Sunderland', 'MID', 0, 0, 0, 27, 0, 0, '124165.jpg', '2025-12-06 15:39:13'),
(617, 546, 'Milan Aleksić', 'Milan', 'Aleksić', 'Sunderland', 'MID', 0, 0, 0, 0, 0, 0, '626844.jpg', '2025-12-06 15:39:13'),
(618, 547, 'Enzo Le Fée', 'Enzo', 'Le Fée', 'Sunderland', 'MID', 2, 3, 3, 975, 2, 0, '484420.jpg', '2025-12-06 15:39:13'),
(619, 548, 'Romaine Mundle', 'Romaine', 'Mundle', 'Sunderland', 'MID', 0, 0, 0, 27, 1, 0, '461199.jpg', '2025-12-06 15:39:13'),
(620, 549, 'Dan Neil', 'Dan', 'Neil', 'Sunderland', 'MID', 0, 0, 0, 2, 0, 0, '223336.jpg', '2025-12-06 15:39:13'),
(621, 550, 'Ian Poveda-Ocampo', 'Ian', 'Poveda-Ocampo', 'Sunderland', 'MID', 0, 0, 0, 0, 0, 0, '215460.jpg', '2025-12-06 15:39:13'),
(622, 551, 'Chris Rigg', 'Chris', 'Rigg', 'Sunderland', 'MID', 0, 0, 1, 186, 0, 0, '554197.jpg', '2025-12-06 15:39:13'),
(623, 552, 'Noah Sadiki', 'Noah', 'Sadiki', 'Sunderland', 'MID', 0, 0, 4, 1283, 4, 0, '577669.jpg', '2025-12-06 15:39:13'),
(624, 553, 'Chemsdine Talbi', 'Chemsdine', 'Talbi', 'Sunderland', 'MID', 2, 2, 4, 765, 0, 0, '549912.jpg', '2025-12-06 15:39:13'),
(625, 554, 'Abdoullah Ba', 'Abdoullah', 'Ba', 'Sunderland', 'MID', 0, 0, 0, 0, 0, 0, '477851.jpg', '2025-12-06 15:39:13'),
(626, 555, 'Alan Browne', 'Alan', 'Browne', 'Sunderland', 'MID', 0, 0, 0, 0, 0, 0, '171422.jpg', '2025-12-06 15:39:13'),
(627, 556, 'Pierre Ekwah Elimby', 'Pierre', 'Ekwah Elimby', 'Sunderland', 'MID', 0, 0, 0, 0, 0, 0, '458297.jpg', '2025-12-06 15:39:13'),
(628, 557, 'Harrison Jones', 'Harrison', 'Jones', 'Sunderland', 'MID', 0, 0, 0, 0, 0, 0, '547410.jpg', '2025-12-06 15:39:13'),
(629, 558, 'Jay Matete', 'Jay', 'Matete', 'Sunderland', 'MID', 0, 0, 0, 0, 0, 0, '493837.jpg', '2025-12-06 15:39:13'),
(630, 559, 'Nectarios Triantis', 'Nectarios', 'Triantis', 'Sunderland', 'MID', 0, 0, 0, 0, 0, 0, '500696.jpg', '2025-12-06 15:39:13'),
(631, 560, 'Wilson Isidor', 'Wilson', 'Isidor', 'Sunderland', 'FWD', 4, 0, 4, 853, 0, 0, '437505.jpg', '2025-12-06 15:39:13'),
(632, 561, 'Eliezer Mayenda Dossou', 'Eliezer', 'Mayenda Dossou', 'Sunderland', 'FWD', 1, 0, 2, 261, 0, 0, '564406.jpg', '2025-12-06 15:39:13'),
(633, 562, 'Ahmed Abdullahi', 'Ahmed', 'Abdullahi', 'Sunderland', 'FWD', 0, 0, 0, 0, 0, 0, '611975.jpg', '2025-12-06 15:39:13'),
(634, 563, 'Luís Hemir Silva Semedo', 'Luís Hemir', 'Silva Semedo', 'Sunderland', 'FWD', 0, 0, 0, 0, 0, 0, '551153.jpg', '2025-12-06 15:39:13'),
(635, 564, 'Nazarii Rusyn', 'Nazarii', 'Rusyn', 'Sunderland', 'FWD', 0, 0, 0, 0, 0, 0, '440955.jpg', '2025-12-06 15:39:13'),
(636, 668, 'Granit Xhaka', 'Granit', 'Xhaka', 'Sunderland', 'MID', 1, 4, 4, 1290, 4, 0, '84450.jpg', '2025-12-06 15:39:13'),
(637, 670, 'Robin Roefs', 'Robin', 'Roefs', 'Sunderland', 'GK', 0, 0, 4, 1290, 2, 0, '498016.jpg', '2025-12-06 15:39:13'),
(638, 678, 'Arthur Masuaku', 'Arthur', 'Masuaku', 'Sunderland', 'DEF', 0, 0, 0, 125, 1, 0, '105717.jpg', '2025-12-06 15:39:13'),
(639, 683, 'Omar Alderete', 'Omar', 'Alderete', 'Sunderland', 'DEF', 1, 1, 3, 877, 2, 0, '201895.jpg', '2025-12-06 15:39:13'),
(640, 694, 'Nordi Mukiele', 'Nordi', 'Mukiele', 'Sunderland', 'DEF', 1, 1, 3, 1110, 2, 0, '200834.jpg', '2025-12-06 15:39:13'),
(641, 724, 'Lutsharel Geertruida', 'Lutsharel', 'Geertruida', 'Sunderland', 'DEF', 0, 0, 0, 472, 0, 0, '247955.jpg', '2025-12-06 15:39:13'),
(642, 730, 'Brian Brobbey', 'Brian', 'Brobbey', 'Sunderland', 'FWD', 2, 1, 1, 220, 0, 0, '441264.jpg', '2025-12-06 15:39:13'),
(643, 735, 'Bertrand Traoré', 'Bertrand', 'Traoré', 'Sunderland', 'MID', 1, 1, 2, 513, 1, 0, '110504.jpg', '2025-12-06 15:39:13'),
(644, 565, 'Guglielmo Vicario', 'Guglielmo', 'Vicario', 'Spurs', 'GK', 0, 0, 4, 1288, 0, 0, '184254.jpg', '2025-12-06 15:39:13'),
(645, 566, 'Brandon Austin', 'Brandon', 'Austin', 'Spurs', 'GK', 0, 0, 0, 0, 0, 0, '214572.jpg', '2025-12-06 15:39:13'),
(646, 567, 'Antonín Kinský', 'Antonín', 'Kinský', 'Spurs', 'GK', 0, 0, 0, 0, 0, 0, '485055.jpg', '2025-12-06 15:39:13'),
(647, 568, 'Pedro Porro Sauceda', 'Pedro', 'Porro Sauceda', 'Spurs', 'DEF', 0, 2, 4, 1083, 2, 0, '441164.jpg', '2025-12-06 15:39:13'),
(648, 569, 'Cristian Romero', 'Cristian', 'Romero', 'Spurs', 'DEF', 2, 1, 3, 955, 6, 0, '221632.jpg', '2025-12-06 15:39:13'),
(649, 570, 'Kevin Danso', 'Kevin', 'Danso', 'Spurs', 'DEF', 0, 0, 1, 482, 3, 0, '135720.jpg', '2025-12-06 15:39:13'),
(650, 571, 'Ben Davies', 'Ben', 'Davies', 'Spurs', 'DEF', 0, 0, 0, 0, 0, 0, '115556.jpg', '2025-12-06 15:39:13'),
(651, 572, 'Radu Drăgușin', 'Radu', 'Drăgușin', 'Spurs', 'DEF', 0, 0, 0, 0, 0, 0, '493125.jpg', '2025-12-06 15:39:13'),
(652, 573, 'Djed Spence', 'Djed', 'Spence', 'Spurs', 'DEF', 0, 0, 4, 863, 2, 0, '232859.jpg', '2025-12-06 15:39:13'),
(653, 574, 'Destiny Udogie', 'Destiny', 'Udogie', 'Spurs', 'DEF', 0, 1, 0, 605, 1, 0, '487053.jpg', '2025-12-06 15:39:13'),
(654, 575, 'Micky van de Ven', 'Micky', 'van de Ven', 'Spurs', 'DEF', 3, 0, 4, 1187, 3, 0, '491279.jpg', '2025-12-06 15:39:13'),
(655, 576, 'Ashley Phillips', 'Ashley', 'Phillips', 'Spurs', 'DEF', 0, 0, 0, 0, 0, 0, '548308.jpg', '2025-12-06 15:39:13'),
(656, 577, 'Takai Kōta', 'Takai', 'Kōta', 'Spurs', 'DEF', 0, 0, 0, 0, 0, 0, '553299.jpg', '2025-12-06 15:39:13'),
(657, 578, 'Luka Vušković', 'Luka', 'Vušković', 'Spurs', 'DEF', 0, 0, 0, 0, 0, 0, '610799.jpg', '2025-12-06 15:39:13'),
(658, 579, 'Son Heung-min', 'Son', 'Heung-min', 'Spurs', 'MID', 0, 0, 0, 0, 0, 0, '85971.jpg', '2025-12-06 15:39:13'),
(659, 580, 'Brennan Johnson', 'Brennan', 'Johnson', 'Spurs', 'MID', 2, 0, 3, 555, 2, 0, '242898.jpg', '2025-12-06 15:39:13'),
(660, 581, 'James Maddison', 'James', 'Maddison', 'Spurs', 'MID', 0, 0, 0, 0, 0, 0, '172780.jpg', '2025-12-06 15:39:13'),
(661, 582, 'Mohammed Kudus', 'Mohammed', 'Kudus', 'Spurs', 'MID', 2, 6, 4, 1156, 3, 0, '460842.jpg', '2025-12-06 15:39:13'),
(662, 583, 'Dejan Kulusevski', 'Dejan', 'Kulusevski', 'Spurs', 'MID', 0, 0, 0, 0, 0, 0, '445044.jpg', '2025-12-06 15:39:13'),
(663, 584, 'Mathys Tel', 'Mathys', 'Tel', 'Spurs', 'MID', 2, 1, 1, 264, 0, 0, '511499.jpg', '2025-12-06 15:39:13'),
(664, 585, 'Rodrigo Bentancur', 'Rodrigo', 'Bentancur', 'Spurs', 'MID', 1, 1, 2, 868, 3, 0, '202993.jpg', '2025-12-06 15:39:13'),
(665, 586, 'Lucas Bergvall', 'Lucas', 'Bergvall', 'Spurs', 'MID', 1, 2, 2, 561, 1, 0, '570526.jpg', '2025-12-06 15:39:13'),
(666, 587, 'Yves Bissouma', 'Yves', 'Bissouma', 'Spurs', 'MID', 0, 0, 0, 0, 0, 0, '227127.jpg', '2025-12-06 15:39:13'),
(667, 588, 'Wilson Odobert', 'Wilson', 'Odobert', 'Spurs', 'MID', 0, 1, 0, 474, 0, 0, '550839.jpg', '2025-12-06 15:39:13'),
(668, 589, 'Manor Solomon', 'Manor', 'Solomon', 'Spurs', 'MID', 0, 0, 0, 0, 0, 0, '235674.jpg', '2025-12-06 15:39:13'),
(669, 590, 'Bryan Gil Salvatierra', 'Bryan', 'Gil Salvatierra', 'Spurs', 'MID', 0, 0, 0, 0, 0, 0, '436234.jpg', '2025-12-06 15:39:13'),
(670, 591, 'Archie Gray', 'Archie', 'Gray', 'Spurs', 'MID', 0, 0, 1, 161, 0, 0, '547701.jpg', '2025-12-06 15:39:13'),
(671, 592, 'Mikey Moore', 'Mikey', 'Moore', 'Spurs', 'MID', 0, 0, 0, 0, 0, 0, '499721.jpg', '2025-12-06 15:39:13'),
(672, 593, 'Pape Matar Sarr', 'Pape Matar', 'Sarr', 'Spurs', 'MID', 2, 2, 3, 693, 0, 0, '482442.jpg', '2025-12-06 15:39:13'),
(673, 594, 'Yang Min-hyeok', 'Yang', 'Min-hyeok', 'Spurs', 'MID', 0, 0, 0, 0, 0, 0, '623095.jpg', '2025-12-06 15:39:13'),
(674, 595, 'Callum Olusesi', 'Callum', 'Olusesi', 'Spurs', 'MID', 0, 0, 0, 0, 0, 0, '499726.jpg', '2025-12-06 15:39:13'),
(675, 596, 'Dominic Solanke-Mitchell', 'Dominic', 'Solanke-Mitchell', 'Spurs', 'FWD', 0, 0, 0, 31, 0, 0, '154566.jpg', '2025-12-06 15:39:13'),
(676, 597, 'Richarlison de Andrade', 'Richarlison', 'de Andrade', 'Spurs', 'FWD', 6, 2, 2, 821, 3, 0, '212319.jpg', '2025-12-06 15:39:13'),
(677, 598, 'Will Lankshear', 'Will', 'Lankshear', 'Spurs', 'FWD', 0, 0, 0, 0, 0, 0, '552427.jpg', '2025-12-06 15:39:13'),
(678, 599, 'Dane Scarlett', 'Dane', 'Scarlett', 'Spurs', 'FWD', 0, 0, 0, 0, 0, 0, '490145.jpg', '2025-12-06 15:39:13'),
(679, 673, 'João Maria Lobo Alves Palhares Costa Palhinha Gonçalves', 'João Maria', 'Lobo Alves Palhares Costa Palhinha Gonçalves', 'Spurs', 'MID', 2, 2, 3, 1010, 3, 0, '154296.jpg', '2025-12-06 15:39:13'),
(680, 717, 'Xavi Simons', 'Xavi', 'Simons', 'Spurs', 'MID', 0, 2, 2, 646, 2, 0, '493362.jpg', '2025-12-06 15:39:13'),
(681, 726, 'Randal Kolo Muani', 'Randal', 'Kolo Muani', 'Spurs', 'FWD', 0, 0, 1, 407, 1, 0, '247693.jpg', '2025-12-06 15:39:13'),
(682, 745, 'Jun\'ai Byfield', 'Jun\'ai', 'Byfield', 'Spurs', 'DEF', 0, 0, 0, 0, 0, 0, '640419.jpg', '2025-12-06 15:39:13'),
(683, 750, 'James Rowswell', 'James', 'Rowswell', 'Spurs', 'DEF', 0, 0, 0, 0, 0, 0, '499716.jpg', '2025-12-06 15:39:13'),
(684, 751, 'Yusuf Akhamrich', 'Yusuf', 'Akhamrich', 'Spurs', 'MID', 0, 0, 0, 0, 0, 0, '590035.jpg', '2025-12-06 15:39:13'),
(685, 149, 'Igor Julio dos Santos de Paulo', 'Igor Julio', 'dos Santos de Paulo', 'West Ham', 'DEF', 0, 0, 0, 103, 0, 0, '223434.jpg', '2025-12-06 15:39:13'),
(686, 600, 'Alphonse Areola', 'Alphonse', 'Areola', 'West Ham', 'GK', 0, 1, 0, 900, 0, 0, '84182.jpg', '2025-12-06 15:39:13'),
(687, 601, 'Wes Foderingham', 'Wes', 'Foderingham', 'West Ham', 'GK', 0, 0, 0, 0, 0, 0, '82143.jpg', '2025-12-06 15:39:13'),
(688, 602, 'Krisztián Hegyi', 'Krisztián', 'Hegyi', 'West Ham', 'GK', 0, 0, 0, 0, 0, 0, '483364.jpg', '2025-12-06 15:39:13'),
(689, 603, 'El Hadji Malick Diouf', 'El Hadji Malick', 'Diouf', 'West Ham', 'DEF', 0, 4, 1, 1215, 2, 0, '613804.jpg', '2025-12-06 15:39:13'),
(690, 604, 'Emerson Palmieri dos Santos', 'Emerson', 'Palmieri dos Santos', 'West Ham', 'DEF', 0, 0, 0, 0, 0, 0, '109533.jpg', '2025-12-06 15:39:13'),
(691, 605, 'Maximilian Kilman', 'Maximilian', 'Kilman', 'West Ham', 'DEF', 0, 0, 1, 1083, 3, 0, '214048.jpg', '2025-12-06 15:39:13'),
(692, 606, 'Konstantinos Mavropanos', 'Konstantinos', 'Mavropanos', 'West Ham', 'DEF', 0, 0, 1, 675, 1, 0, '233963.jpg', '2025-12-06 15:39:13'),
(693, 607, 'Nayef Aguerd', 'Nayef', 'Aguerd', 'West Ham', 'DEF', 0, 0, 0, 180, 0, 0, '210494.jpg', '2025-12-06 15:39:13'),
(694, 608, 'Ollie Scarles', 'Ollie', 'Scarles', 'West Ham', 'DEF', 0, 0, 0, 69, 0, 0, '536109.jpg', '2025-12-06 15:39:13'),
(695, 609, 'Jean-Clair Todibo', 'Jean-Clair', 'Todibo', 'West Ham', 'DEF', 0, 1, 0, 756, 2, 0, '462116.jpg', '2025-12-06 15:39:13'),
(696, 610, 'Aaron Wan-Bissaka', 'Aaron', 'Wan-Bissaka', 'West Ham', 'DEF', 0, 1, 0, 831, 2, 0, '214590.jpg', '2025-12-06 15:39:13'),
(697, 611, 'Kaelan Casey', 'Kaelan', 'Casey', 'West Ham', 'DEF', 0, 0, 0, 0, 0, 0, '518438.jpg', '2025-12-06 15:39:13'),
(698, 612, 'Lucas Tolentino Coelho de Lima', 'Lucas', 'Tolentino Coelho de Lima', 'West Ham', 'MID', 3, 1, 1, 1042, 5, 1, '224024.jpg', '2025-12-06 15:39:13'),
(699, 613, 'Tomáš Souček', 'Tomáš', 'Souček', 'West Ham', 'MID', 2, 1, 1, 544, 0, 1, '215439.jpg', '2025-12-06 15:39:13'),
(700, 614, 'James Ward-Prowse', 'James', 'Ward-Prowse', 'West Ham', 'MID', 0, 0, 1, 414, 0, 0, '101178.jpg', '2025-12-06 15:39:13'),
(701, 615, 'Crysencio Summerville', 'Crysencio', 'Summerville', 'West Ham', 'MID', 0, 3, 0, 639, 3, 0, '450070.jpg', '2025-12-06 15:39:13'),
(702, 616, 'Edson Álvarez Velázquez', 'Edson', 'Álvarez Velázquez', 'West Ham', 'MID', 0, 0, 0, 0, 0, 0, '213999.jpg', '2025-12-06 15:39:13'),
(703, 617, 'Maxwel Cornet', 'Maxwel', 'Cornet', 'West Ham', 'MID', 0, 0, 0, 0, 0, 0, '149519.jpg', '2025-12-06 15:39:13'),
(704, 618, 'Guido Rodríguez', 'Guido', 'Rodríguez', 'West Ham', 'MID', 0, 0, 0, 89, 0, 0, '197024.jpg', '2025-12-06 15:39:13'),
(705, 619, 'Luis Guilherme Lira dos Santos', 'Luis Guilherme', 'Lira dos Santos', 'West Ham', 'MID', 0, 0, 0, 121, 0, 0, '577114.jpg', '2025-12-06 15:39:13'),
(706, 620, 'George Earthy', 'George', 'Earthy', 'West Ham', 'MID', 0, 0, 0, 0, 0, 0, '490885.jpg', '2025-12-06 15:39:13'),
(707, 621, 'Andy Irving', 'Andy', 'Irving', 'West Ham', 'MID', 0, 0, 0, 156, 0, 0, '229384.jpg', '2025-12-06 15:39:13'),
(708, 622, 'Lewis Orford', 'Lewis', 'Orford', 'West Ham', 'MID', 0, 0, 0, 0, 0, 0, '518442.jpg', '2025-12-06 15:39:13'),
(709, 623, 'Freddie Potts', 'Freddie', 'Potts', 'West Ham', 'MID', 0, 0, 0, 541, 0, 0, '490142.jpg', '2025-12-06 15:39:13'),
(710, 624, 'Jarrod Bowen', 'Jarrod', 'Bowen', 'West Ham', 'FWD', 3, 2, 1, 1260, 0, 0, '178186.jpg', '2025-12-06 15:39:13'),
(711, 625, 'Niclas Füllkrug', 'Niclas', 'Füllkrug', 'West Ham', 'FWD', 0, 0, 1, 407, 0, 0, '91889.jpg', '2025-12-06 15:39:13'),
(712, 626, 'Callum Marshall', 'Callum', 'Marshall', 'West Ham', 'FWD', 0, 0, 0, 58, 0, 0, '565431.jpg', '2025-12-06 15:39:13'),
(713, 659, 'Kyle Walker-Peters', 'Kyle', 'Walker-Peters', 'West Ham', 'DEF', 1, 0, 1, 510, 1, 0, '158534.jpg', '2025-12-06 15:39:13'),
(714, 671, 'Callum Wilson', 'Callum', 'Wilson', 'West Ham', 'FWD', 4, 0, 1, 579, 0, 0, '75115.jpg', '2025-12-06 15:39:13'),
(715, 679, 'Mads Hermansen', 'Mads', 'Hermansen', 'West Ham', 'GK', 0, 0, 1, 360, 0, 0, '467189.jpg', '2025-12-06 15:39:13'),
(716, 708, 'Mateus Gonçalo Espanha Fernandes', 'Mateus Gonçalo', 'Espanha Fernandes', 'West Ham', 'MID', 1, 1, 1, 895, 1, 0, '551226.jpg', '2025-12-06 15:39:13'),
(717, 718, 'Soungoutou Magassa', 'Soungoutou', 'Magassa', 'West Ham', 'MID', 1, 0, 0, 346, 2, 0, '564940.jpg', '2025-12-06 15:39:13'),
(718, 738, 'Lukasz Fabianski', 'Lukasz', 'Fabianski', 'West Ham', 'GK', 0, 0, 0, 0, 0, 0, '37096.jpg', '2025-12-06 15:39:13'),
(719, 747, 'Ezra Mayers', 'Ezra', 'Mayers', 'West Ham', 'DEF', 0, 0, 0, 0, 0, 0, '602903.jpg', '2025-12-06 15:39:13'),
(720, 752, 'Airidas Golambeckis', 'Airidas', 'Golambeckis', 'West Ham', 'DEF', 0, 0, 0, 0, 0, 0, '643473.jpg', '2025-12-06 15:39:13'),
(721, 758, 'Mohamadou Kanté', 'Mohamadou', 'Kanté', 'West Ham', 'MID', 0, 0, 0, 7, 0, 0, '630699.jpg', '2025-12-06 15:39:13'),
(722, 627, 'Sam Johnstone', 'Sam', 'Johnstone', 'Wolves', 'GK', 0, 0, 0, 900, 0, 0, '101982.jpg', '2025-12-06 15:39:13'),
(723, 628, 'José Malheiro de Sá', 'José', 'Malheiro de Sá', 'Wolves', 'GK', 0, 0, 0, 360, 0, 0, '149065.jpg', '2025-12-06 15:39:13'),
(724, 629, 'Daniel Bentley', 'Daniel', 'Bentley', 'Wolves', 'GK', 0, 0, 0, 0, 0, 0, '79602.jpg', '2025-12-06 15:39:13'),
(725, 631, 'Emmanuel Agbadou', 'Emmanuel', 'Agbadou', 'Wolves', 'DEF', 0, 0, 0, 830, 0, 1, '516939.jpg', '2025-12-06 15:39:13'),
(726, 632, 'Matt Doherty', 'Matt', 'Doherty', 'Wolves', 'DEF', 0, 0, 0, 291, 3, 0, '87835.jpg', '2025-12-06 15:39:13'),
(727, 633, 'Hugo Bueno López', 'Hugo', 'Bueno López', 'Wolves', 'DEF', 0, 0, 1, 807, 1, 0, '490721.jpg', '2025-12-06 15:39:13'),
(728, 634, 'Yerson Mosquera Valdelamar', 'Yerson', 'Mosquera Valdelamar', 'Wolves', 'DEF', 0, 0, 0, 338, 3, 0, '501837.jpg', '2025-12-06 15:39:13'),
(729, 635, 'Rodrigo Martins Gomes', 'Rodrigo', 'Martins Gomes', 'Wolves', 'DEF', 1, 0, 0, 331, 0, 0, '483081.jpg', '2025-12-06 15:39:13'),
(730, 636, 'Santiago Ignacio Bueno', 'Santiago', 'Ignacio Bueno', 'Wolves', 'DEF', 1, 1, 0, 664, 2, 0, '231480.jpg', '2025-12-06 15:39:13'),
(731, 637, 'Toti Gomes', 'Toti', 'Gomes', 'Wolves', 'DEF', 0, 0, 0, 795, 1, 1, '510362.jpg', '2025-12-06 15:39:13'),
(732, 638, 'Ki-Jana Hoever', 'Ki-Jana', 'Hoever', 'Wolves', 'DEF', 0, 0, 0, 258, 0, 0, '441271.jpg', '2025-12-06 15:39:13'),
(733, 639, 'Bastien Meupiyou Menadjou', 'Bastien', 'Meupiyou Menadjou', 'Wolves', 'DEF', 0, 0, 0, 0, 0, 0, '560248.jpg', '2025-12-06 15:39:13'),
(734, 640, 'Pedro Cardoso de Lima', 'Pedro', 'Cardoso de Lima', 'Wolves', 'DEF', 0, 0, 0, 0, 0, 0, '641221.jpg', '2025-12-06 15:39:13'),
(735, 641, 'Alfie Pond', 'Alfie', 'Pond', 'Wolves', 'DEF', 0, 0, 0, 0, 0, 0, '517179.jpg', '2025-12-06 15:39:13'),
(736, 642, 'Hwang Hee-chan', 'Hwang', 'Hee-chan', 'Wolves', 'MID', 1, 0, 0, 413, 0, 0, '184754.jpg', '2025-12-06 15:39:13'),
(737, 643, 'André Trindade da Costa Neto', 'André', 'Trindade da Costa Neto', 'Wolves', 'MID', 0, 0, 0, 973, 4, 0, '509291.jpg', '2025-12-06 15:39:13'),
(738, 644, 'Jean-Ricner Bellegarde', 'Jean-Ricner', 'Bellegarde', 'Wolves', 'MID', 0, 0, 1, 632, 1, 0, '231057.jpg', '2025-12-06 15:39:13'),
(739, 645, 'Fer López González', 'Fer', 'López González', 'Wolves', 'MID', 0, 1, 0, 116, 1, 0, '643135.jpg', '2025-12-06 15:39:13'),
(740, 646, 'João Victor Gomes da Silva', 'João Victor', 'Gomes da Silva', 'Wolves', 'MID', 0, 0, 1, 1099, 5, 0, '448089.jpg', '2025-12-06 15:39:13'),
(741, 647, 'Gonçalo Manuel Ganchinho Guedes', 'Gonçalo Manuel', 'Ganchinho Guedes', 'Wolves', 'MID', 0, 0, 0, 0, 0, 0, '181284.jpg', '2025-12-06 15:39:13'),
(742, 648, 'Marshall Munetsi', 'Marshall', 'Munetsi', 'Wolves', 'MID', 1, 2, 0, 872, 2, 0, '433312.jpg', '2025-12-06 15:39:13'),
(743, 649, 'Boubacar Traoré', 'Boubacar', 'Traoré', 'Wolves', 'MID', 0, 0, 0, 0, 0, 0, '476502.jpg', '2025-12-06 15:39:13'),
(744, 650, 'Tawanda Chirewa', 'Tawanda', 'Chirewa', 'Wolves', 'MID', 0, 0, 0, 21, 0, 0, '497606.jpg', '2025-12-06 15:39:13'),
(745, 651, 'Tom Edozie', 'Tom', 'Edozie', 'Wolves', 'MID', 0, 0, 0, 0, 0, 0, '596054.jpg', '2025-12-06 15:39:13'),
(746, 652, 'Enso González Medina', 'Enso', 'González Medina', 'Wolves', 'MID', 0, 0, 0, 0, 0, 0, '593001.jpg', '2025-12-06 15:39:13'),
(747, 653, 'Joe Hodge', 'Joe', 'Hodge', 'Wolves', 'MID', 0, 0, 0, 0, 0, 0, '240299.jpg', '2025-12-06 15:39:13'),
(748, 654, 'Jørgen Strand Larsen', 'Jørgen', 'Strand Larsen', 'Wolves', 'FWD', 1, 0, 2, 977, 0, 0, '247412.jpg', '2025-12-06 15:39:13'),
(749, 655, 'Fábio Soares Silva', 'Fábio', 'Soares Silva', 'Wolves', 'FWD', 0, 0, 0, 0, 0, 0, '449988.jpg', '2025-12-06 15:39:13'),
(750, 656, 'Saša Kalajdžić', 'Saša', 'Kalajdžić', 'Wolves', 'FWD', 0, 0, 0, 14, 0, 0, '429414.jpg', '2025-12-06 15:39:13'),
(751, 657, 'Leon Chiwome', 'Leon', 'Chiwome', 'Wolves', 'FWD', 0, 0, 0, 0, 0, 0, '589507.jpg', '2025-12-06 15:39:13'),
(752, 658, 'Nathan Fraser', 'Nathan', 'Fraser', 'Wolves', 'FWD', 0, 0, 0, 0, 0, 0, '531363.jpg', '2025-12-06 15:39:13'),
(753, 663, 'Jhon Arias', 'Jhon', 'Arias', 'Wolves', 'MID', 0, 0, 1, 727, 1, 0, '230376.jpg', '2025-12-06 15:39:13'),
(754, 682, 'David Møller Wolfe', 'David', 'Møller Wolfe', 'Wolves', 'DEF', 0, 1, 0, 402, 1, 0, '497949.jpg', '2025-12-06 15:39:13'),
(755, 695, 'Jackson Tchatchoua', 'Jackson', 'Tchatchoua', 'Wolves', 'DEF', 0, 0, 0, 777, 0, 0, '523705.jpg', '2025-12-06 15:39:13'),
(756, 709, 'Ladislav Krejcí', 'Ladislav', 'Krejcí', 'Wolves', 'DEF', 1, 1, 0, 794, 1, 0, '431248.jpg', '2025-12-06 15:39:13'),
(757, 720, 'Tolu Arokodare', 'Tolu', 'Arokodare', 'Wolves', 'FWD', 0, 0, 0, 284, 1, 0, '488213.jpg', '2025-12-06 15:39:13'),
(758, 749, 'Mateus Mané', 'Mateus', 'Mané', 'Wolves', 'FWD', 0, 0, 0, 42, 0, 0, '647671.jpg', '2025-12-06 15:39:13');

INSERT INTO `user` (`id`, `email`, `roles`, `password`, `pseudo`, `pays`, `club_favori`, `preferred_player`, `profile_picture`) VALUES
(1, 'register@zak.fr', '[]', '$2y$13$68y5fK3HcvobHvuyqYs0y.4/auMaGf1KAHehGLurx5A3j0s.iyYwC', '', '', '', NULL, NULL),
(2, 'register@ilyes.fr', '[]', '$2y$13$AQzs.uIOdx1J6yZ2wbuaOOxvITdhsfSZh0aYaGPiBwg5pbJAAhI5i', 'IlyesMBE', 'France', 'Manchester United', NULL, NULL),
(3, 'register@zakaria.fr', '[]', '$2y$13$cor/Q0.eHDINrqoG1UJFXuLYJDNLq.bxDMqwvUcyu5ypzE4NHX2M2', 'Zakmbe', 'FR', NULL, NULL, NULL),
(4, 'adel@icloud.com', '[]', '$2y$13$nuIo.jYbvOX/kWHnAuGcbuWq/0HyHIaAsSMbbbQbD4F03Sjt7crAy', 'rodrigoat', 'BE', NULL, NULL, NULL),
(5, 'adel1@icloud.com', '[]', '$2y$13$b6Gj8hMaMIruPrRODGdRbuQ2SXxbW54MugfmGDZvugejNaA2orTrK', 'adel1', 'BE', NULL, NULL, NULL),
(6, 'register@zakaka.fr', '[]', '$2y$13$UChUEH6McIGm4q/xuK8FaeuoYwGspxKOcJtnpGMx8L/ks9qmUpepm', 'Zakmbee', 'CH', NULL, NULL, NULL),
(7, 'salut@sava.fr', '[]', '$2y$13$A17QeERRJ/46Zs5hiVixeuYEVp.yMB1JGi..pjDPhhgmEdQNPGHP6', 'lunella', 'IT', NULL, NULL, NULL),
(8, 'yassine@lol.fr', '[]', '$2y$13$yUhwPv3SNdwOrq7ADuRfP.Ge2Z2x9VbJ/8d.eST7fQDIjovlfq/mG', 'gemini', 'DZ', NULL, NULL, NULL),
(9, 'yassine@lille.fr', '[]', '$2y$13$kJwEqyNPBMMZ/KFwixK1TezWScdhryigEPI8oOEHnHirk.8Um7q12', 'yass', 'CH', NULL, NULL, NULL),
(10, 'adel12@icloud.com', '[]', '$2y$13$TvgAT0lHdGZUNkDr74EXnOzjg4J0D/oH27I8NZNmKT2WJ70d/8FAG', 'IlyesMBEee', 'BE', NULL, NULL, NULL),
(11, 'dsçpsbf@live.fe', '[]', '$2y$13$WB9g02xxSkvhSxvAJdyEh.SXmQEHABsTzL1VUEntAECpIHOwILPHa', 'spolqla', 'GB', 'Arsenal', NULL, NULL),
(12, 'register@ilyzzes.fr', '[]', '$2y$13$EyeYOhzjWWxaudWjkA0dfe/9ZItf76KJsYFRlsUliS0/Xb491hij6', 'rodrigoattt', 'BE', NULL, NULL, NULL),
(13, 'adelzza1@icloud.com', '[]', '$2y$13$HPImquV81YPqAILK4EMxGekaOwjgyMSAwl2UAE0qOmW82IdRvRSre', 'Oluizpqs12', 'CH', NULL, NULL, NULL),
(14, 'registe88r@ilyes.fr', '[]', '$2y$13$m2kKVmfRM9I3xX/VoaTpUOKhsWQyX73PcU8YApmA8UoEd30.z8lCW', 'Ilyes59BE', 'GB', 'Man Utd', NULL, NULL),
(15, 'test1@live.fr', '[\"ROLE_ADMIN\"]', '$2y$13$riodRXUpagS1FqqPpyivdO0Evab1Fu252IVIDlc.qd3wOrVu81ai2', 'test1', 'FR', 'Newcastle', NULL, NULL),
(16, 'test2@gmail.com', '[]', '$2y$13$Yf2iRuPLBDP7G/NUDMjLTeALS5z/W68usXtdxTJ939zfYMxTwFmEW', 'test2', 'FR', 'Man Utd', '', 'bruno-fernandes-69cfabb79027d-69d44ae3185de.webp');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `comment`
--
ALTER TABLE `comment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_9474526CF675F31B` (`author_id`),
  ADD KEY `IDX_9474526C29C1004E` (`video_id`);

--
-- Indexes for table `doctrine_migration_versions`
--
ALTER TABLE `doctrine_migration_versions`
  ADD PRIMARY KEY (`version`);

--
-- Indexes for table `match_video`
--
ALTER TABLE `match_video`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `messenger_messages`
--
ALTER TABLE `messenger_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_75EA56E0FB7336F0E3BD61CE16BA31DBBF396750` (`queue_name`,`available_at`,`delivered_at`,`id`);

--
-- Indexes for table `player`
--
ALTER TABLE `player`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UNIQ_IDENTIFIER_EMAIL` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `comment`
--
ALTER TABLE `comment`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `match_video`
--
ALTER TABLE `match_video`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `messenger_messages`
--
ALTER TABLE `messenger_messages`
  MODIFY `id` bigint NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `player`
--
ALTER TABLE `player`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `comment`
--
ALTER TABLE `comment`
  ADD CONSTRAINT `FK_9474526C29C1004E` FOREIGN KEY (`video_id`) REFERENCES `match_video` (`id`),
  ADD CONSTRAINT `FK_9474526CF675F31B` FOREIGN KEY (`author_id`) REFERENCES `user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
