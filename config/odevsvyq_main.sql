-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Hôte : localhost:3306
-- Généré le : ven. 04 avr. 2025 à 18:26
-- Version du serveur : 10.6.21-MariaDB-cll-lve-log
-- Version de PHP : 8.3.19

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `odevsvyq_main`
--

-- --------------------------------------------------------

--
-- Structure de la table `agent`
--

CREATE TABLE `agent` (
  `id` int(11) NOT NULL,
  `username` varchar(180) NOT NULL,
  `roles` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`roles`)),
  `password` varchar(255) NOT NULL,
  `firstname` varchar(100) NOT NULL,
  `lastname` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp() COMMENT '(DC2Type:datetime_immutable)',
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() COMMENT '(DC2Type:datetime_immutable)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `agent`
--

INSERT INTO `agent` (`id`, `username`, `roles`, `password`, `firstname`, `lastname`, `email`, `created_at`, `updated_at`) VALUES
(1, 'jtarik', '[]', '$2y$13$YcS.Cnmmd6Vm834NmHmZFepmtXcgClS6NdAW7X2sf5tt6CFAitIvW', 'Tarik', 'Jammaa', 'meskineyoussef13@gmail.com', '2023-06-04 01:04:21', '2023-06-04 01:04:21');

-- --------------------------------------------------------

--
-- Structure de la table `bl_head`
--

CREATE TABLE `bl_head` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `reference` varchar(60) NOT NULL,
  `date` datetime NOT NULL COMMENT '(DC2Type:datetime_immutable)',
  `status` varchar(70) NOT NULL,
  `commentaire` varchar(250) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `customers`
--

CREATE TABLE `customers` (
  `id` int(11) NOT NULL,
  `company` varchar(100) NOT NULL,
  `ice` varchar(50) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `adresse` varchar(300) DEFAULT NULL,
  `ville` varchar(50) DEFAULT NULL,
  `zipcode` varchar(10) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp() COMMENT '(DC2Type:datetime_immutable)',
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() COMMENT '(DC2Type:datetime_immutable)',
  `enabled` tinyint(1) NOT NULL DEFAULT 1,
  `deleted` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `customers`
--

INSERT INTO `customers` (`id`, `company`, `ice`, `phone`, `email`, `adresse`, `ville`, `zipcode`, `created_at`, `updated_at`, `enabled`, `deleted`) VALUES
(4, 'BRAHIM HANAT', '00000', '0662026348', NULL, 'sidi moumen', 'casablanca', '0000', '2023-06-25 11:08:07', '2023-06-25 11:08:07', 1, 0),
(10, 'clien de test 2', '', '', NULL, '', NULL, NULL, '2023-07-06 21:11:50', '2023-07-06 21:11:50', 1, 1),
(11, 'SPED STOR', '002599039000015', '0627273803', NULL, 'GR ATTAKADOUM GH2 17 ETGE2 SIDI BERNOUSSI 20400 CASABLANCA', NULL, NULL, '2023-07-06 21:27:21', '2023-09-16 13:21:17', 1, 0),
(12, 'Mohammed anbi', '0000', '+212622481927', NULL, '', NULL, NULL, '2023-07-10 11:20:51', '2023-07-10 11:20:51', 1, 0),
(13, 'Said kenitra', '0000', '0615852916', NULL, 'Kenitra', NULL, NULL, '2023-07-12 21:19:58', '2023-07-12 21:19:58', 1, 1),
(14, 'Karim idrissi', '00000', '0661089471', NULL, 'Mohamadiya ', NULL, NULL, '2023-07-23 22:00:50', '2023-07-23 22:00:50', 1, 0),
(15, 'MOROCCO HIGHT TECHNO-S', '001913498000082', NULL, NULL, NULL, 'TEMARA', NULL, '2023-09-16 12:51:11', '2023-09-16 12:51:11', 1, 0),
(16, 'ZAKARIA PNEU', '0000', '0602169664', NULL, NULL, 'TETOUANE', NULL, '2023-09-16 12:57:13', '2023-09-16 12:57:13', 1, 0),
(17, 'ABDELLATIF BECANE', '0000', '0663509718', NULL, NULL, 'CASA', NULL, '2023-09-16 12:59:44', '2023-09-16 13:58:33', 1, 0),
(18, 'KHALID CHALH', '0000', '0698134809', NULL, NULL, 'CASA', NULL, '2023-09-16 13:01:03', '2023-09-16 13:01:03', 1, 0),
(19, 'AHMED AWDID', '0000', '0666813479', NULL, NULL, 'CASA', NULL, '2023-09-16 13:02:46', '2023-09-16 13:02:46', 1, 0),
(20, 'OTHMANE DARWA', '0000', '0634593288', NULL, NULL, 'DARWA', NULL, '2023-09-16 13:03:52', '2023-09-16 13:03:52', 1, 0),
(21, 'MBARAK HANAT', '0000', '0662026348', NULL, NULL, 'CASA', NULL, '2023-09-16 13:05:00', '2023-09-16 13:05:00', 1, 1),
(22, 'BRAHIM WAHMAN', '0000', '0667154319', NULL, NULL, 'CASA', NULL, '2023-09-16 13:08:16', '2023-09-16 13:08:16', 1, 0),
(23, 'SAID ASTITOU', 'Z266707', '0615852916', NULL, NULL, 'KENITRA', NULL, '2023-09-16 13:16:32', '2023-09-16 13:22:25', 1, 0),
(24, 'BRAHIM HANAT', '0000', '0649695222', NULL, NULL, 'CASA', NULL, '2023-09-16 13:18:52', '2023-09-16 13:18:52', 1, 1),
(25, 'YOUSSEF ELAMRI', '0000', '0660842511', NULL, NULL, 'CASA', NULL, '2023-09-16 13:21:31', '2023-09-16 13:25:50', 1, 0),
(26, 'ABDELLATIF JETTA', '0000', '0777240967', NULL, NULL, 'BOUSAKOURA', NULL, '2023-09-16 13:27:33', '2023-09-16 13:27:33', 1, 0),
(27, 'HOUSSIN KONGO', '0000', '0658788017', NULL, NULL, 'CASA', NULL, '2023-09-16 13:30:15', '2023-09-16 13:30:15', 1, 0),
(28, 'BOUALAM', '0000', '0674902936', NULL, NULL, 'BERRECHID', NULL, '2023-09-16 13:32:39', '2023-09-16 13:32:39', 1, 0),
(29, 'ABDERRAHMANE NIYO', 'PB25428', '0649818276', NULL, NULL, 'CASA', NULL, '2023-09-16 13:34:42', '2023-09-16 13:52:48', 1, 0),
(30, 'ABDELAZIZ ESSABRE', '0000', '0668481556', NULL, NULL, 'CASA', NULL, '2023-09-16 13:36:46', '2023-09-16 13:36:46', 1, 0),
(31, 'SOUFYANE  TAIB', '0000', '0634226373', NULL, NULL, NULL, NULL, '2023-09-16 13:42:58', '2023-09-16 13:42:58', 1, 0),
(32, 'MOUNAIM DAAIF', '0000', '0633909010', NULL, NULL, 'MARRAKECH', NULL, '2023-09-16 13:46:49', '2023-09-16 13:46:49', 1, 0),
(33, 'ABDERRAHIM GANANI', '0000', '0699091707', NULL, NULL, 'RABAT', NULL, '2023-09-16 13:49:20', '2023-09-16 13:49:20', 1, 0),
(34, 'JAMAL ZAFIR', '0000', '0661362912', NULL, NULL, 'TANGER', NULL, '2023-09-16 13:54:49', '2023-09-16 13:54:49', 1, 0),
(35, 'BOUSSITTE', '0000', NULL, NULL, NULL, 'CASA', NULL, '2023-09-16 13:56:17', '2023-09-16 13:56:17', 1, 0),
(36, 'ABDELLAH LAHYA', '0000', '0678530111', NULL, NULL, 'CASA', NULL, '2023-09-16 13:57:30', '2023-09-16 13:57:30', 1, 0),
(37, 'SAMIR HANAT', '0000', '0660163988', NULL, NULL, 'CASA', NULL, '2023-09-16 14:00:09', '2023-09-16 14:00:09', 1, 0),
(38, 'AHMED GANANI', '0000', '0670061724', NULL, NULL, 'CASA', NULL, '2023-09-16 14:01:40', '2023-09-16 14:01:40', 1, 0),
(39, 'MBARAK A72', '0000', '0664805431', NULL, NULL, 'SEBT GZOULA', NULL, '2023-09-16 14:03:14', '2023-09-16 14:03:14', 1, 0),
(40, 'anass sabah', '0000', '0663779251', NULL, 'casa', NULL, NULL, '2023-10-27 22:15:40', '2023-10-27 22:15:40', 1, 0),
(41, 'CLIENTS DIVERS', '00000', '', NULL, '', NULL, NULL, '2024-01-06 13:47:25', '2024-01-06 13:47:25', 1, 0),
(42, 'BOUSSITTE ', '00000', '', NULL, '', NULL, NULL, '2024-01-06 14:16:09', '2024-01-06 14:16:09', 1, 0),
(43, 'SAMIR HANAT', '00000', '', NULL, '', NULL, NULL, '2024-01-06 14:26:25', '2024-01-06 14:26:25', 1, 0),
(44, 'SAID ET MOSTAPHA', '00000', '', NULL, '', NULL, NULL, '2024-01-06 15:02:59', '2024-01-06 15:02:59', 1, 0),
(45, 'YOUNESS  speed ', '00000', '', NULL, '', NULL, NULL, '2024-01-06 16:38:11', '2024-01-06 16:38:11', 1, 0),
(46, 'Taoufik   Tanger ', '00000', '0661903327', NULL, '', NULL, NULL, '2024-01-07 12:10:58', '2024-01-07 12:10:58', 1, 0),
(47, 'YOUSSEF EL KHATBI', 'JC345131', '0669280005', NULL, '', NULL, NULL, '2024-01-07 12:17:05', '2024-01-07 12:17:05', 1, 0),
(48, 'HAJJI ALLAL', 'M160118', '0663896776', NULL, 'EL JADIDA', NULL, NULL, '2024-01-07 12:30:01', '2024-01-07 12:30:01', 1, 0),
(49, 'AABOU HOUSSINE', 'G19809', '0655775087', NULL, 'KENITRA', NULL, NULL, '2024-01-07 18:39:36', '2024-01-07 18:39:36', 1, 0),
(50, 'STE :   MANUGOM', '002040863000071', '', NULL, '77 Zone Industrielle Hay Moulay Rachid - Casablanca.', NULL, NULL, '2024-01-07 20:25:02', '2024-01-07 20:25:02', 1, 0),
(51, 'GREEN INELBEMT LAS NAVAS', '002732100000054', '0666189229', NULL, NULL, 'CASABLANCA', NULL, '2024-01-29 20:04:21', '2024-01-29 20:04:21', 1, 0),
(52, 'STE :    SPHP', '001429209000091', '0522661075', NULL, '36, lot. El Mouahidine (hay Mohammadi) 20570 CASABLANCA', NULL, NULL, '2024-03-24 15:26:10', '2024-03-24 15:26:10', 1, 0),
(53, 'OPEN-DIS', '003438369000021', '0663450905', NULL, '46 BD ZERKTOUNI ETG 2 APT 6 C/O STOR CONSEIL CASABLANCA', 'Casablanca', NULL, '2024-04-17 09:04:37', '2024-04-17 09:04:37', 1, 0),
(54, 'MGM industries', '001535349000079', '0522543040', 'mgmi@menara.ma', '1, BD. Emile Zola Casablanca,', 'CASABLANCA', NULL, '2024-04-28 15:25:25', '2024-04-28 15:25:25', 1, 0),
(55, 'COFLAGA MAROC', '000217449000093', NULL, NULL, '16, bd Ba Hmad 20300 Casablanca', NULL, NULL, '2024-05-03 16:40:30', '2024-05-03 16:40:30', 1, 0),
(56, 'OUALIDI ABDELLAH', '', '', NULL, '', NULL, NULL, '2024-07-11 20:34:33', '2024-07-11 20:34:33', 1, 0),
(57, 'STE: EQUIPEMENT MULTI SERVICE CHAMAL', '002300272000010', '', NULL, 'RUE TAARUDANTE COMP ABRAJ TANJA BLOC 6 BUR N:13 BIS-TANGER', NULL, NULL, '2024-09-28 10:31:52', '2024-09-28 10:31:52', 1, 0),
(58, 'CAP FRI   SARL', '002345132000029', '', NULL, 'RESIDENCE RADIOUSSE 4 EME ETAGE APPT 32BD HASSAN 2. FQUIH BEN SALAH', NULL, NULL, '2024-10-02 16:20:50', '2024-10-02 16:20:50', 1, 0),
(59, 'DOUILI MULTI WORKS', '001826309000092', '0666436651', NULL, '', NULL, NULL, '2024-10-06 20:09:28', '2024-10-06 20:09:28', 1, 0),
(60, 'OTHMANE AIN ', '', '', NULL, '', NULL, NULL, '2024-10-06 20:35:47', '2024-10-06 20:35:47', 1, 0),
(61, 'CEMADISFI', '001540760000015', NULL, NULL, NULL, 'Berrechid', NULL, '2024-11-11 11:42:35', '2024-11-11 11:52:28', 1, 0),
(62, 'KH INDUSTRIE', '001964317000034', '05-22-71-67-69', 'kh.industrie.sarl@gmail.com', '17 Bd Lalla Asmaa Etg Rdc Sidi Moumen Jdid - Sidi Moumen', 'Casablanca', NULL, '2025-01-15 08:04:42', '2025-01-15 08:04:42', 1, 0),
(63, 'FESIGMA', '002049262000084', '0661440235', NULL, 'v 84 Ziri ben attia - La Villette Casablanca', 'CASABLANCA', NULL, '2025-02-03 12:01:45', '2025-02-03 12:01:45', 1, 0),
(64, 'MERAZE VIS', '001665299000016', '0522611961', NULL, '216, bd du Fouarat , Hay Mohammadi', 'CASABLANCA', '20570', '2025-02-16 23:33:44', '2025-02-16 23:33:44', 1, 0),
(65, 'SPACE PARTS INDUSTRY', '003153044000056', '0660030211', NULL, '96 BD. ANFA ETG 9 APPT 91 RES LE PRINTMPS D\'ANFA', 'CASABLANCA', NULL, '2025-02-17 11:11:27', '2025-02-17 11:11:27', 1, 0),
(66, 'SOLID TRUCKS PARTS', '002044867000021', '0661114611', NULL, '34 BIS RUE 8 ETG RD ANTARIA 3 H M- HAY MOHAMMADI', 'CASABLANCA', NULL, '2025-02-21 10:17:45', '2025-02-21 10:17:45', 1, 0),
(67, 'ICR GARAY', '003438369000021', NULL, NULL, '81 RESIDENCE SELMA BD BIR ANZARANE', 'EL JADIDA', NULL, '2025-03-03 14:17:19', '2025-03-03 14:17:19', 1, 0);

-- --------------------------------------------------------

--
-- Structure de la table `distributor`
--

CREATE TABLE `distributor` (
  `id` int(11) NOT NULL,
  `company` varchar(255) NOT NULL,
  `ice` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `adresse` varchar(255) DEFAULT NULL,
  `ville` varchar(255) DEFAULT NULL,
  `zipcode` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp() COMMENT '(DC2Type:datetime_immutable)',
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() COMMENT '(DC2Type:datetime_immutable)',
  `enabled` tinyint(1) NOT NULL DEFAULT 1,
  `deleted` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `distributor`
--

INSERT INTO `distributor` (`id`, `company`, `ice`, `email`, `phone`, `adresse`, `ville`, `zipcode`, `created_at`, `updated_at`, `enabled`, `deleted`) VALUES
(1, 'Distribution rechange', '230932538465543', 'meskineyoussef13@gmail.com', '0613263700', 'hay saada casablanca rue 16', 'Casablanca', '00150', '2023-06-07 18:56:58', '2023-06-07 18:56:58', 1, 0),
(2, 'Altenwerth Group', '230932538465543', 'altenwerth.group@gmail.com', '0613263700', 'perre de pais rue 15 casablanca 23846', 'casablanca', '00100', '2023-06-07 18:58:45', '2023-06-07 18:58:45', 1, 0),
(4, 'fournisseur de test', 'BB658524', NULL, '', '', NULL, NULL, '2023-07-06 17:57:26', '2023-07-06 17:57:26', 1, 0),
(6, 'New star', '', NULL, '', '', NULL, NULL, '2023-07-10 13:20:58', '2023-07-10 13:20:58', 1, 0),
(7, 'Hebei Century Auto Parts', '', NULL, '+8615633632668', '', NULL, NULL, '2023-07-10 13:29:31', '2023-07-10 13:29:31', 1, 0),
(8, 'Hamdi', '0000', NULL, '', '', NULL, NULL, '2023-10-07 12:39:48', '2023-10-07 12:39:48', 1, 0),
(9, 'FIMADIS', '000089004000067', NULL, '0522304130', '150 Rue D\'ifni-Casablanca', NULL, NULL, '2024-04-17 08:36:37', '2024-04-17 08:36:37', 1, 0),
(10, 'NEW MATERIEL EQUIPEMENT', '003040856000016', NULL, NULL, '1, rue de Salles , ang. rue Saint Savin, rdc 20310', 'CASABLANCA', NULL, '2024-04-28 15:13:57', '2024-04-28 15:13:57', 1, 0),
(11, 'Brother ', '', NULL, '', '', NULL, NULL, '2024-07-13 07:35:08', '2024-07-13 07:35:08', 1, 0),
(12, 'Tramcobel', '', NULL, '', '', NULL, NULL, '2024-10-02 16:22:18', '2024-10-02 16:22:18', 1, 0),
(13, 'SCAPIR', '003111969000080', NULL, '0522318556', '76 BIS. BD. KHOURIBGA', NULL, NULL, '2025-02-17 10:52:23', '2025-02-17 10:52:23', 1, 0),
(14, 'LEADER EQUIPEMENT DE GARAGE', '000036918000083', NULL, '+212 522722828', 'Lotissement Nasser Lot 18 Attacharok secteur 1 Sidi Moumen', NULL, NULL, '2025-02-17 21:30:20', '2025-02-17 21:30:20', 1, 0);

-- --------------------------------------------------------

--
-- Structure de la table `doctrine_migration_versions`
--

CREATE TABLE `doctrine_migration_versions` (
  `version` varchar(191) NOT NULL,
  `executed_at` datetime DEFAULT NULL,
  `execution_time` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;

--
-- Déchargement des données de la table `doctrine_migration_versions`
--

INSERT INTO `doctrine_migration_versions` (`version`, `executed_at`, `execution_time`) VALUES
('DoctrineMigrations\\Version20230604010347', '2023-06-04 01:04:11', 2036),
('DoctrineMigrations\\Version20230608223454', '2023-06-08 22:35:14', 220),
('DoctrineMigrations\\Version20230609201109', '2023-06-09 20:11:43', 207),
('DoctrineMigrations\\Version20230611102536', '2023-06-11 10:49:11', 324),
('DoctrineMigrations\\Version20230611161107', '2023-06-11 16:11:28', 170),
('DoctrineMigrations\\Version20230617210755', '2023-06-17 21:08:35', 208),
('DoctrineMigrations\\Version20230617213248', '2023-06-17 21:32:57', 193),
('DoctrineMigrations\\Version20230617213929', '2023-06-17 21:39:35', 109),
('DoctrineMigrations\\Version20230617223226', '2023-06-17 22:32:32', 113),
('DoctrineMigrations\\Version20230617234314', '2023-06-17 23:43:22', 115),
('DoctrineMigrations\\Version20230625093128', '2023-06-25 09:31:42', 449),
('DoctrineMigrations\\Version20230625093805', '2023-06-25 09:38:12', 232),
('DoctrineMigrations\\Version20230625210532', '2023-06-25 21:05:59', 266),
('DoctrineMigrations\\Version20230625222824', '2023-06-25 22:28:36', 193),
('DoctrineMigrations\\Version20230625223549', '2023-06-27 20:07:41', 347),
('DoctrineMigrations\\Version20230628212455', '2023-06-28 21:25:01', 157),
('DoctrineMigrations\\Version20230628213551', '2023-06-28 21:35:57', 117),
('DoctrineMigrations\\Version20230630212431', '2023-06-30 21:24:56', 210),
('DoctrineMigrations\\Version20230701203558', '2023-07-01 20:36:11', 260),
('DoctrineMigrations\\Version20230701203843', '2023-07-01 20:38:49', 130),
('DoctrineMigrations\\Version20230701205611', '2023-07-01 20:56:17', 116),
('DoctrineMigrations\\Version20230701214304', '2023-07-01 21:43:10', 100),
('DoctrineMigrations\\Version20230705233723', '2023-07-05 23:37:35', 244),
('DoctrineMigrations\\Version20230705234409', '2023-07-05 23:44:15', 127),
('DoctrineMigrations\\Version20230706173050', '2023-07-06 17:30:55', 312),
('DoctrineMigrations\\Version20230917135910', '2023-09-17 13:59:23', 654);

-- --------------------------------------------------------

--
-- Structure de la table `expenditure`
--

CREATE TABLE `expenditure` (
  `id` int(11) NOT NULL,
  `date` varchar(100) NOT NULL,
  `type` int(11) NOT NULL,
  `other_type` varchar(150) DEFAULT NULL,
  `price` double NOT NULL,
  `has_invoice` tinyint(1) NOT NULL,
  `invoice_number` varchar(255) DEFAULT NULL,
  `payment_mode` int(11) NOT NULL,
  `payment_reference` varchar(150) DEFAULT NULL,
  `description` varchar(255) NOT NULL,
  `commentaire` varchar(255) DEFAULT NULL,
  `invoice_reference` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `expenditure`
--

INSERT INTO `expenditure` (`id`, `date`, `type`, `other_type`, `price`, `has_invoice`, `invoice_number`, `payment_mode`, `payment_reference`, `description`, `commentaire`, `invoice_reference`) VALUES
(5, '2023-07-14', 9, NULL, 550, 0, NULL, 4, NULL, 'Rachid', 'test com', NULL),
(6, '2023-07-29', 3, NULL, 120, 0, NULL, 1, '00000001', 'description 4 tarik', 'test tarik', '24325');

-- --------------------------------------------------------

--
-- Structure de la table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `distributor_id` int(11) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `name_commerciale` varchar(255) NOT NULL,
  `price` double NOT NULL,
  `price_reduced` double NOT NULL,
  `quantity` int(11) NOT NULL,
  `brand` varchar(50) NOT NULL,
  `ref` varchar(100) NOT NULL,
  `picture` varchar(100) DEFAULT NULL,
  `enabled` tinyint(1) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `deleted` tinyint(1) DEFAULT NULL,
  `rate` double NOT NULL,
  `rate_type` varchar(255) NOT NULL,
  `price_ht` double NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp() COMMENT '(DC2Type:datetime_immutable)',
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() COMMENT '(DC2Type:datetime_immutable)',
  `price_revient` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `products`
--

INSERT INTO `products` (`id`, `distributor_id`, `name`, `name_commerciale`, `price`, `price_reduced`, `quantity`, `brand`, `ref`, `picture`, `enabled`, `description`, `deleted`, `rate`, `rate_type`, `price_ht`, `created_at`, `updated_at`, `price_revient`) VALUES
(9, 2, 'Masse d\'équilibrage', 'Masse d\'équilibrage', 160, 6.3, 473, '-', 'OD-1005', 's-l300-64a70036516c8366120344.jpg', 1, NULL, 0, 26.67, 'default_taxe', 133.33, '2025-01-15 11:51:21', '2025-01-15 11:51:21', 77.68),
(10, 1, 'Poigner Aiguille PVC', 'Poigner Aiguille PVC', 12, 0.52, 299, '-', 'OD-1006', 'poignee-pvc-aiguille-64ac1db74f0d1862127050.png', 1, NULL, 0, 2, 'default_taxe', 10, '2023-09-17 12:51:12', '2023-09-17 12:51:12', 6.98),
(11, 2, 'Ouvre valve stylo 1V', 'Ouvre valve stylo 1V', 3, 0.09, 1610, '-', 'OD-1007', 'r-64a7004d9fa6d144653136.jpg', 1, NULL, 0, 0.5, 'default_taxe', 2.5, '2023-09-17 12:50:16', '2023-09-17 12:50:16', 1.5),
(14, 6, 'Cle  croisée', 'Cle croisée', 55, 3, 1918, 'ODIVERS', 'OD-1012', 'cle-croisee-64ac067f50f06100922588.jpg', 1, NULL, 0, 9.17, 'default_taxe', 45.83, '2025-02-17 11:39:57', '2025-02-17 11:39:57', 37),
(15, 7, 'Valve noir 413', 'Valve noir 413', 0.7, 0.04, 37300, '-', 'OD-1015', 'valve-64ac0928775a6086535713.jpg', 1, NULL, 0, 0.12, 'default_taxe', 0.58, '2023-09-17 12:52:54', '2023-09-17 12:52:54', 0.5),
(16, 7, 'Valve noir 414', 'Valve noir 414', 0.8, 0.4, 46000, '-', 'OD-1016', 'valve-64ac0ab5e115d913322849.jpg', 1, NULL, 0, 0.13, 'default_taxe', 0.67, '2025-01-15 11:00:48', '2025-01-15 11:00:48', 0.5),
(17, 7, 'Valve Tracteur SP7', 'Valve Tracteur SP7', 18, 0.79, 370, '-', 'OD-1017', 'valve-sp7-64ac0be773acf518575126.jpeg', 1, NULL, 0, 3, 'default_taxe', 15, '2023-09-17 12:53:48', '2023-09-17 12:53:48', 10),
(18, 7, 'Valve Camion', 'Valve Camion V3-20-4', 12, 0.39, 400, '-', 'OD-1018', 'valve-camion-v3-20-4-64ac0de40cc17613393840.jpg', 1, NULL, 0, 2, 'default_taxe', 10, '2023-07-10 13:55:48', '2023-07-10 13:55:48', 6),
(19, 7, 'Tete Manomètre gonflage N:8', 'Tete Manomètre gonflage N:8', 9, 0.36, 526, '-', 'OD-1019', 'tete-manomettre-gonflage-64ac109cb844b825350681.jpg', 1, NULL, 0, 1.5, 'default_taxe', 7.5, '2025-02-17 11:40:19', '2025-02-17 11:40:19', 6),
(20, 7, 'Valve code 45%', 'Valve code 45%', 10, 0.36, 330, '-', 'OD-1020', 'valve-code-pt-d-extension-de-valve-camion-4pics-64ac125656bad855618073.jpg', 1, NULL, 0, 1.67, 'default_taxe', 8.33, '2023-08-08 20:51:38', '2023-08-08 20:51:38', 5),
(21, 7, 'Colliers Serrage Blanc Boite de 100 PCS', 'Colliers Serrage Blanc Boite de 100 PCS', 15, 0.72, 748, '-', 'OD-1021', 'colliers-serre-cables-blanc-100-pcs-64ac158e90bd4775617401.jpg', 1, NULL, 0, 2.5, 'default_taxe', 12.5, '2024-01-07 18:51:27', '2024-01-07 18:51:27', 8.66),
(22, 7, 'Meche Tubeless  paquet de 30 PCS', 'Meche Tubeless  paquet de 30 PCS', 30, 11.5, 827, '-', 'OD-1022', 'pacquet-de-30-meche-tubless-scaled-64ac1b04b0f58918278121.jpg', 1, NULL, 0, 5, 'default_taxe', 25, '2025-02-17 11:40:47', '2025-02-17 11:40:47', 15),
(23, 7, 'Mèche Tubeless  paquet de 30 PCS', 'Mèche Tubeless  paquet de 30 PCS', 30, 11.5, 1800, '-', 'OD-1022', 'pacquet-de-30-meche-tubless-scaled-64ac1b1607487087729337.jpg', 0, NULL, 0, 5, 'default_taxe', 25, '2023-07-10 14:52:06', '2023-07-10 14:52:06', 15),
(24, 2, 'Pressostat 220V', 'Pressostat 220V', 65, 50, 0, 'NORMAL', 'OD-1024', 'default.png', 1, NULL, 0, 10.83, 'default_taxe', 54.17, '2023-09-17 14:39:59', '2023-09-17 14:39:59', 50),
(25, 8, 'Douille noir 1\"   N* 30', 'Douille noir 1\"   N* 30', 130, 50, 1, 'King', 'OD-1025', 'default.png', 1, NULL, 0, 21.67, 'default_taxe', 108.33, '2023-10-07 12:40:25', '2023-10-07 12:40:25', 50),
(26, 8, 'Douille noir 1\"   N* 32', 'Douille noir 1\"   N* 32', 130, 50, 1, 'King', 'OD-1026', 'default.png', 1, NULL, 0, 21.67, 'default_taxe', 108.33, '2023-10-07 12:41:22', '2023-10-07 12:41:22', 50),
(27, 8, 'Douille noir 1\"   N* 36', 'Douille noir 1\"   N* 36', 130, 50, 1, 'King', 'OD-1027', 'default.png', 1, NULL, 0, 21.67, 'default_taxe', 108.33, '2023-10-07 12:42:17', '2023-10-07 12:42:17', 50),
(28, 8, 'Douille noir 1\"   N* 38', 'Douille noir 1\"   N* 38', 130, 50, 1, 'King', 'OD-1028', 'default.png', 1, NULL, 0, 21.67, 'default_taxe', 108.33, '2023-10-07 12:43:21', '2023-10-07 12:43:21', 50),
(29, 8, 'Douille noir 1\"   N* 41', 'Douille noir 1\"   N* 41', 130, 50, 1, 'King', 'OD-1029', 'default.png', 1, NULL, 0, 21.67, 'default_taxe', 108.33, '2023-10-07 12:45:09', '2023-10-07 12:45:09', 50),
(30, 7, 'Clapet anti retour compresseur 1/4', 'Clapet anti retour compresseur 1/4', 50, 0.8, 525, 'Cuivre', 'OD-1030', 'default.png', 1, NULL, 0, 8.33, 'default_taxe', 41.67, '2024-01-07 19:17:43', '2024-01-07 19:17:43', 9.86),
(31, 7, 'Moteur Électrique  220v 2.2kW 3000tr/min', 'Moteur Électrique  220v 2.2kW 3000tr/min', 1100, 54.5, 0, 'NORMAL', 'OD-1031', 'default.png', 1, NULL, 0, 183.33, 'default_taxe', 916.67, '2024-01-07 19:21:25', '2024-01-07 19:21:25', 673),
(32, 7, 'Patch OR 30', 'Patch OR 30    150 PCS', 50, 2.08, 119, 'Odivers', 'OD-1032', 'default.png', 1, NULL, 0, 8.33, 'default_taxe', 41.67, '2024-01-07 19:32:11', '2024-01-07 19:32:11', 33.86),
(33, 7, 'Patch OR 40      100 PCS', 'Patch OR 40    100 PCS', 50, 2.08, 146, 'Odivers', 'OD-1033', 'default.png', 1, NULL, 0, 8.33, 'default_taxe', 41.67, '2024-01-07 19:35:17', '2024-01-07 19:35:17', 33.86),
(34, 7, 'Patch OR 52    64 PCS', 'Patch OR 52    64 PCS', 50, 2.08, 170, 'Odivers', 'OD-1034', 'default.png', 1, NULL, 0, 8.33, 'default_taxe', 41.67, '2024-01-07 19:59:59', '2024-01-07 19:59:59', 33.86),
(35, 7, 'Patch OR 75    36 PCS', 'Patch OR 75    36 PCS', 50, 2.2, 174, 'Odivers', 'OD-1035', 'default.png', 1, NULL, 0, 8.33, 'default_taxe', 41.67, '2024-01-07 19:42:42', '2024-01-07 19:42:42', 35.75),
(36, 7, 'Patch JQ 65¤105', 'Patch JQ 65¤105', 135, 6.45, 33, 'Odivers', 'OD-1036', 'default.png', 1, NULL, 0, 22.5, 'default_taxe', 112.5, '2024-01-07 19:48:34', '2024-01-07 19:48:34', 104.75),
(37, 7, 'Patch  JQ 80¤125', 'Patch  JQ 80¤125', 100, 4.2, 74, 'Odivers', 'OD-1037', 'default.png', 1, NULL, 0, 16.67, 'default_taxe', 83.33, '2024-01-07 19:55:52', '2024-01-07 19:55:52', 68.31),
(38, 7, 'Patch  JQ 92¤135', 'Patch  JQ 92¤135', 110, 5.04, 50, 'Odivers', 'OD-1038', 'default.png', 1, NULL, 0, 18.33, 'default_taxe', 91.67, '2024-01-07 19:58:50', '2024-01-07 19:58:50', 81.98),
(39, 8, 'ENROULEUR A AIR-  1/4   15ML', 'ENROULEUR A AIR-  1/4     15ML', 1200, 1050, 0, 'XIEBO', 'OD-1039', 'default.png', 1, NULL, 0, 200, 'default_taxe', 1000, '2024-03-24 15:13:57', '2024-03-24 15:13:57', 1050),
(40, 9, 'Transpalette 2,5T', 'Transpalette 2,5T', 3360, 2340, 0, 'JUMBO', 'OD-1040', 'default.png', 1, NULL, 0, 560, 'default_taxe', 2800, '2024-04-17 08:38:18', '2024-04-17 08:38:18', 2340),
(41, 10, 'Disque 230 x 3,2', 'Disque 230 x 3,2', 16, 14, 0, 'NORTON', 'OD-1041', 'default.png', 1, NULL, 0, 2.67, 'default_taxe', 13.33, '2024-04-28 15:27:36', '2024-04-28 15:27:36', 14),
(42, 6, 'CLE CROISE 1/2', 'CLE CROISE 1/2', 50, 2.88, 354, 'Odivers', 'OD-1042', 'default.png', 1, NULL, 0, 8.33, 'default_taxe', 41.67, '2025-02-17 11:39:32', '2025-02-17 11:39:32', 37),
(43, 11, 'MOTEUR ASPIRATEUR', 'MOTEUR ASPIRATEUR', 450, 250, -8, 'Odivers', 'OD-1043', 'default.png', 1, NULL, 0, 75, 'default_taxe', 375, '2024-07-13 07:36:45', '2024-07-13 07:36:45', 250),
(44, 7, 'VULCANISATEUR DB18', 'VULCANISATEUR DB18', 1950, 110, 8, 'Odivers', 'OD-1044', 'default.png', 1, NULL, 0, 325, 'default_taxe', 1625, '2024-09-24 22:49:53', '2024-09-24 22:49:53', 1320.57),
(45, 7, 'MINI MEULEUSE', 'MINI MEULEUSE', 150, 5.56, 97, 'Odivers', 'OD-1045', 'default.png', 1, NULL, 0, 25, 'default_taxe', 125, '2024-09-24 22:53:20', '2024-09-24 22:53:20', 66.07),
(46, 7, 'POIGNEE PVC LIME', 'POIGNEE PVC LIME', 10, 0.28, 980, 'NORMAL', 'OD-1046', 'default.png', 1, NULL, 0, 1.67, 'default_taxe', 8.33, '2024-09-24 22:55:37', '2024-09-24 22:55:37', 3.41),
(47, 12, 'PINCE UNIVERSEL 7 \"', 'PINCE UNIVERSEL 7 \"', 205, 155, 0, 'TOPTUL', 'OD-1047', 'default.png', 1, NULL, 0, 34.17, 'default_taxe', 170.83, '2024-10-02 16:26:52', '2024-10-02 16:26:52', 175),
(48, 12, 'PINCE COUPENT 7\"', 'PINCE COUPENT 7\"', 220, 155, 0, 'TOPTUL', 'OD-1048', 'default.png', 1, NULL, 0, 36.67, 'default_taxe', 183.33, '2024-10-02 16:28:32', '2024-10-02 16:28:32', 175),
(49, 2, 'Baguette 2,5', 'Baguette 2,5', 60, 48, 2, 'Eagle', 'OD-1049', 'default.png', 1, NULL, 0, 10, 'default_taxe', 50, '2024-11-11 11:44:10', '2024-11-11 11:44:10', 48),
(50, 13, 'CRIC BOUTIELLE 32T', 'CRIC BOUTIELLE 32T', 550, 362.8, 4, 'FLOOR JACK', 'OD-1050', 'default.png', 1, NULL, 0, 91.67, 'default_taxe', 458.33, '2025-02-17 10:54:42', '2025-02-17 10:54:42', 362.8),
(51, 14, 'GRUE DE GARAGE 1500KG', 'GRUE DE GARAGE 1500KG', 13800, 9700, 0, 'MAZZOLA', 'OD-1051', 'default.png', 1, NULL, 0, 2300, 'default_taxe', 11500, '2025-02-17 21:32:25', '2025-02-17 21:32:25', 9700);

-- --------------------------------------------------------

--
-- Structure de la table `rate_type`
--

CREATE TABLE `rate_type` (
  `id` int(11) NOT NULL,
  `label` varchar(100) NOT NULL,
  `value` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `sales`
--

CREATE TABLE `sales` (
  `id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `bl_head_id` int(11) DEFAULT NULL,
  `reference` varchar(50) NOT NULL,
  `comment` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp() COMMENT '(DC2Type:datetime_immutable)',
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() COMMENT '(DC2Type:datetime_immutable)',
  `enabled` tinyint(1) NOT NULL DEFAULT 1,
  `deleted` tinyint(1) NOT NULL DEFAULT 0,
  `status_id` int(11) DEFAULT NULL,
  `amout_total_ht` double NOT NULL,
  `amount_total_taxe` double NOT NULL,
  `amount_total_ttc` double NOT NULL,
  `payment_mode` varchar(255) DEFAULT NULL,
  `payment_reference` varchar(255) DEFAULT NULL,
  `bon_commande` varchar(255) DEFAULT NULL,
  `echeance` varchar(255) DEFAULT NULL,
  `invoice_number` int(11) NOT NULL,
  `generated_invoice` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `sales`
--

INSERT INTO `sales` (`id`, `customer_id`, `bl_head_id`, `reference`, `comment`, `created_at`, `updated_at`, `enabled`, `deleted`, `status_id`, `amout_total_ht`, `amount_total_taxe`, `amount_total_ttc`, `payment_mode`, `payment_reference`, `bon_commande`, `echeance`, `invoice_number`, `generated_invoice`) VALUES
(19, 11, NULL, '1117250623', NULL, '2023-05-25 12:19:44', '2023-09-16 12:19:44', 1, 0, 2, 9250, 1850, 11100, '2', 'DA 1055317', NULL, NULL, 3, 1),
(24, 11, NULL, '0933060723', NULL, '2023-06-26 11:31:07', '2023-07-07 11:31:07', 1, 0, 2, 3600, 720, 4320, '3', NULL, NULL, NULL, 4, 1),
(25, 11, NULL, '1055060723', NULL, '2023-07-03 11:32:45', '2023-07-07 11:32:45', 1, 0, 2, 3600, 720, 4320, '3', NULL, NULL, NULL, 5, 1),
(27, 11, NULL, '1137070723', NULL, '2023-07-08 11:34:27', '2023-07-07 11:34:27', 1, 0, 2, 3600, 720, 4320, '3', NULL, NULL, NULL, 6, 1),
(28, 12, NULL, '1157100723', NULL, '2023-07-10 11:31:00', '2023-07-10 11:31:00', 1, 0, 2, 3400, 680, 4080, '3', NULL, NULL, NULL, 7, 1),
(29, 4, NULL, '1144100723', NULL, '2023-07-10 11:34:14', '2023-07-10 11:34:14', 1, 0, 2, 2375, 475, 2850, '3', NULL, NULL, NULL, 8, 1),
(30, 13, NULL, '0904140723', NULL, '2023-07-12 11:11:20', '2023-09-17 11:11:20', 1, 0, 2, 2750, 550, 3300, '3', NULL, NULL, NULL, 9, 1),
(31, 12, NULL, '0930140723', NULL, '2023-07-13 11:25:09', '2023-07-14 11:25:09', 1, 0, 2, 710, 140, 850, '3', NULL, NULL, NULL, 10, 1),
(34, 14, NULL, '1208170923', NULL, '2023-07-15 14:31:05', '2023-09-17 14:31:05', 1, 0, 2, 4983.33, 996.67, 5980, '3', NULL, NULL, '2023-07-15', 11, 1),
(35, 17, NULL, '0235170923', NULL, '2023-07-17 14:28:50', '2023-09-17 14:28:50', 1, 0, 2, 3395.83, 679.17, 4075, '3', NULL, NULL, '2023-07-17', 12, 1),
(36, 11, NULL, '0208170923', NULL, '2023-07-17 09:09:14', '2023-10-24 09:09:14', 1, 0, 2, 11270.83, 2254.17, 13525, '2', 'DA2651310', NULL, '2023-09-30', 13, 1),
(37, 18, NULL, '0258170923', NULL, '2023-07-19 15:12:54', '2023-09-17 15:12:54', 1, 0, 2, 929.17, 185.83, 1115, '3', NULL, NULL, '2023-07-19', 14, 1),
(38, 19, NULL, '0303170923', NULL, '2023-07-25 15:25:25', '2023-09-17 15:25:25', 1, 0, 2, 1065, 213, 1278, '3', NULL, NULL, '2023-07-25', 15, 1),
(39, 20, NULL, '0306170923', NULL, '2023-07-28 15:30:38', '2023-09-17 15:30:38', 1, 0, 2, 4000, 800, 4800, '3', NULL, NULL, '2023-07-28', 16, 1),
(40, 20, NULL, '0348170923', NULL, '2023-08-04 15:35:52', '2023-09-17 15:35:52', 1, 0, 2, 4800, 960, 5760, '3', NULL, NULL, '2023-08-04', 17, 1),
(41, 21, NULL, '0312170923', NULL, '2023-08-07 15:43:38', '2023-09-17 15:43:38', 1, 0, 2, 4326.67, 865.33, 5192, '3', NULL, NULL, '2023-08-07', 18, 1),
(42, 12, NULL, '0321170923', NULL, '2023-08-09 15:56:46', '2023-09-17 15:56:46', 1, 0, 2, 5612.5, 1122.5, 6735, '3', NULL, NULL, '2023-08-09', 19, 1),
(43, 22, NULL, '0415170923', NULL, '2023-08-14 16:04:49', '2023-09-17 16:04:49', 1, 0, 2, 3545, 709, 4254, '3', NULL, NULL, '2023-08-14', 20, 1),
(44, 4, NULL, '0507170923', NULL, '2023-08-17 17:45:25', '2023-09-17 17:45:25', 1, 0, 2, 6710, 1342, 8052, '3', NULL, NULL, '2023-08-17', 21, 1),
(45, 25, NULL, '0512170923', NULL, '2023-08-21 17:55:06', '2023-09-17 17:55:06', 1, 0, 2, 800, 160, 960, '3', NULL, NULL, '2023-08-21', 22, 1),
(46, 26, NULL, '0535170923', NULL, '2023-08-22 18:02:52', '2023-09-17 18:02:52', 1, 0, 2, 679.17, 135.83, 815, '3', NULL, NULL, '2023-08-22', 23, 1),
(47, 27, NULL, '0615170923', NULL, '2023-08-23 18:15:32', '2023-09-17 18:15:32', 1, 0, 2, 200, 40, 240, '3', NULL, NULL, '2023-08-23', 24, 1),
(48, 28, NULL, '0617170923', NULL, '2023-08-24 18:24:06', '2023-09-17 18:24:06', 1, 0, 2, 1183.33, 236.67, 1420, '3', NULL, NULL, '2023-08-24', 25, 1),
(49, 29, NULL, '0647170923', NULL, '2023-08-25 18:39:47', '2023-09-17 18:39:47', 1, 0, 2, 4190, 838, 5028, '3', NULL, NULL, '2023-08-25', 26, 1),
(50, 30, NULL, '0648170923', NULL, '2023-08-28 18:50:06', '2023-09-17 18:50:06', 1, 0, 2, 2623.33, 524.67, 3148, '3', NULL, NULL, '2023-08-28', 27, 1),
(51, 31, NULL, '0656170923', NULL, '2023-08-29 18:55:36', '2023-09-17 18:55:36', 1, 0, 2, 500, 100, 600, '3', NULL, NULL, '2023-08-29', 28, 1),
(52, 32, NULL, '0748170923', NULL, '2023-08-29 19:34:36', '2023-09-17 19:34:36', 1, 0, 2, 7600, 1520, 9120, '3', NULL, NULL, '2023-08-29', 29, 1),
(53, 30, NULL, '0741170923', NULL, '2023-08-29 14:36:09', '2024-01-06 14:36:09', 1, 0, 2, 6083.33, 1216.67, 7300, '3', NULL, NULL, '2023-08-29', 30, 1),
(54, 40, NULL, '1002271023', NULL, '2023-09-04 13:39:59', '2024-01-06 13:39:59', 1, 0, 2, 8691.67, 1738.33, 10430, '3', NULL, NULL, '2023-09-29', 31, 1),
(55, 41, NULL, '0130060124', NULL, '2023-09-08 14:35:30', '2024-01-06 14:35:30', 1, 0, 2, 7900, 1580, 9480, '3', NULL, NULL, '2023-09-08', 32, 1),
(56, 41, NULL, '0101060124', NULL, '2023-09-18 14:05:21', '2024-01-06 14:05:21', 1, 0, 2, 5550, 1110, 6660, '3', NULL, NULL, '2023-09-18', 33, 1),
(57, 42, NULL, '0235060124', NULL, '2023-09-18 14:18:36', '2024-01-06 14:18:36', 1, 0, 2, 358.33, 71.67, 430, '3', NULL, NULL, '2023-09-18', 34, 1),
(58, 41, NULL, '0230060124', NULL, '2023-09-18 14:22:45', '2024-01-06 14:22:45', 1, 0, 2, 712.5, 142.5, 855, '3', NULL, NULL, '2023-09-18', 35, 1),
(59, 43, NULL, '0201060124', NULL, '2023-09-20 14:30:24', '2024-01-06 14:30:24', 1, 0, 2, 4720, 944, 5664, '3', NULL, NULL, '2023-09-20', 36, 1),
(60, 41, NULL, '0202060124', NULL, '2023-09-21 14:44:05', '2024-01-06 14:44:05', 1, 0, 2, 4679.17, 935.83, 5615, '3', NULL, NULL, '2023-09-21', 37, 1),
(61, 41, NULL, '0247060124', NULL, '2023-09-21 14:49:28', '2024-01-06 14:49:28', 1, 0, 2, 616.67, 123.33, 740, '3', NULL, NULL, '2023-09-21', 38, 1),
(62, 41, NULL, '0225060124', NULL, '2023-09-25 15:00:40', '2024-01-06 15:00:40', 1, 0, 2, 5499.17, 1099.83, 6599, '3', NULL, NULL, '2023-09-25', 39, 1),
(63, 44, NULL, '0334060124', NULL, '2023-09-25 15:05:23', '2024-01-06 15:05:23', 1, 0, 2, 1291.67, 258.33, 1550, '3', NULL, NULL, '2023-09-25', 40, 1),
(64, 41, NULL, '0350060124', NULL, '2023-09-25 15:25:10', '2024-01-06 15:25:10', 1, 0, 2, 1166.67, 233.33, 1400, '3', NULL, NULL, '2023-09-25', 41, 1),
(65, 14, NULL, '0352060124', NULL, '2023-10-26 15:37:12', '2024-01-06 15:37:12', 1, 0, 2, 583.33, 116.67, 700, '3', NULL, NULL, '2023-10-26', 42, 1),
(66, 40, NULL, '0438060124', NULL, '2023-10-30 16:30:46', '2024-01-06 16:30:46', 1, 0, 2, 2333.33, 466.67, 2800, '3', NULL, NULL, '2023-10-30', 43, 1),
(67, 45, NULL, '0447060124', NULL, '2023-10-30 17:36:48', '2024-01-06 17:36:48', 1, 0, 1, 4966.67, 993.33, 5960, '3', NULL, NULL, NULL, 44, 1),
(68, 40, NULL, '0440060124', NULL, '2023-11-01 16:44:41', '2024-01-06 16:44:41', 1, 0, 2, 750, 150, 900, '3', NULL, NULL, '2023-11-01', 45, 1),
(69, 40, NULL, '0404060124', NULL, '2023-11-02 16:47:23', '2024-01-06 16:47:23', 1, 0, 2, 1833.33, 366.67, 2200, '3', NULL, NULL, '2023-11-02', 46, 1),
(70, 41, NULL, '0401060124', NULL, '2023-11-07 16:53:41', '2024-01-06 16:53:41', 1, 0, 2, 4000, 800, 4800, '3', NULL, NULL, '2023-11-07', 47, 1),
(71, 21, NULL, '0416060124', NULL, '2023-11-08 17:02:20', '2024-01-06 17:02:20', 1, 0, 2, 1471.67, 294.33, 1766, '3', NULL, NULL, '2023-11-08', 48, 1),
(72, 41, NULL, '0551060124', NULL, '2023-11-08 17:08:04', '2024-01-06 17:08:04', 1, 0, 2, 2441.67, 488.33, 2930, '3', NULL, NULL, '2023-11-08', 49, 1),
(73, 34, NULL, '0520060124', NULL, '2023-11-09 17:43:14', '2024-01-06 17:43:14', 1, 0, 2, 916.67, 183.33, 1100, '3', NULL, NULL, '2023-11-09', 50, 1),
(74, 41, NULL, '0526060124', NULL, '2023-11-13 17:54:17', '2024-01-06 17:54:17', 1, 0, 2, 5775, 1155, 6930, '3', NULL, NULL, '2023-11-13', 51, 1),
(75, 41, NULL, '0503060124', NULL, '2023-11-18 17:58:23', '2024-01-06 17:58:23', 1, 0, 2, 962.5, 192.5, 1155, '3', NULL, NULL, '2023-11-18', 52, 1),
(76, 23, NULL, '1024070124', NULL, '2023-11-18 10:58:29', '2024-01-07 10:58:29', 1, 0, 2, 3666.67, 733.33, 4400, '3', NULL, NULL, '2023-11-18', 53, 1),
(77, 41, NULL, '1141070124', NULL, '2023-11-18 11:02:41', '2024-01-07 11:02:41', 1, 0, 2, 3666.67, 733.33, 4400, '3', NULL, NULL, '2023-11-18', 54, 1),
(78, 46, NULL, '1231070124', NULL, '2023-11-18 12:11:51', '2024-01-07 12:11:51', 1, 0, 2, 916.67, 183.33, 1100, '3', NULL, NULL, '2023-11-18', 55, 1),
(79, 47, NULL, '1239070124', NULL, '2023-11-20 12:32:05', '2024-01-07 12:32:05', 1, 0, 2, 6975, 1395, 8370, '3', NULL, NULL, '2023-11-20', 56, 1),
(80, 48, NULL, '1222070124', NULL, '2023-11-20 12:40:14', '2024-01-07 12:40:14', 1, 0, 2, 850, 170, 1020, '3', NULL, NULL, '2023-11-20', 57, 1),
(81, 41, NULL, '1230070124', NULL, '2023-11-28 12:50:09', '2024-01-07 12:50:09', 1, 0, 2, 4350, 870, 5220, '3', NULL, NULL, '2023-11-28', 58, 1),
(82, 49, NULL, '0631070124', NULL, '2023-12-04 18:41:54', '2024-01-07 18:41:54', 1, 0, 2, 1750, 350, 2100, '3', NULL, NULL, '2023-12-04', 59, 1),
(83, 47, NULL, '0841070124', NULL, '2023-12-11 20:06:37', '2024-01-07 20:06:37', 1, 0, 2, 4075, 815, 4890, '3', NULL, NULL, '0223-12-11', 60, 1),
(84, 40, NULL, '0845070124', NULL, '2023-12-13 20:12:39', '2024-01-07 20:12:39', 1, 0, 2, 1583.33, 316.67, 1900, '3', NULL, NULL, '2023-12-13', 61, 1),
(85, 40, NULL, '0835070124', NULL, '2023-12-16 20:18:00', '2024-01-07 20:18:00', 1, 0, 2, 795.83, 159.17, 955, '3', NULL, NULL, '2023-12-16', 62, 1),
(86, 41, NULL, '0956110124', NULL, '2023-12-18 09:48:25', '2024-01-11 09:48:25', 1, 0, 2, 804.17, 160.83, 965, '3', NULL, NULL, '2023-12-18', 63, 1),
(87, 45, NULL, '0128130124', NULL, '2023-12-19 10:14:39', '2024-02-17 10:14:39', 1, 0, 2, 6791.67, 1358.33, 8150, '3', NULL, NULL, NULL, 64, 1),
(88, 45, NULL, '0143130124', NULL, '2023-12-19 13:52:49', '2024-01-13 13:52:49', 1, 0, 2, 1583.33, 316.67, 1900, '3', NULL, NULL, '2023-12-19', 65, 1),
(89, 34, NULL, '0123130124', NULL, '2023-12-19 13:56:40', '2024-01-13 13:56:40', 1, 0, 1, 2208.33, 441.67, 2650, '3', NULL, NULL, NULL, 66, 1),
(90, 48, NULL, '0105130124', NULL, '2023-12-19 14:02:20', '2024-01-13 14:02:20', 1, 0, 2, 1125, 225, 1350, '3', NULL, NULL, '2023-12-19', 67, 1),
(91, 41, NULL, '0251130124', NULL, '2023-12-19 14:05:05', '2024-01-13 14:05:05', 1, 0, 2, 1029.17, 205.83, 1235, '3', NULL, NULL, '2023-12-19', 68, 1),
(92, 49, NULL, '0252130124', NULL, '2023-12-19 14:10:46', '2024-01-13 14:10:46', 1, 0, 2, 3308.33, 661.67, 3970, '3', NULL, NULL, '2023-12-19', 69, 1),
(93, 41, NULL, '0226130124', NULL, '2023-12-26 14:18:35', '2024-01-13 14:18:35', 1, 0, 2, 960.83, 192.17, 1153, '3', NULL, NULL, '2023-12-26', 70, 1),
(94, 41, NULL, '0227130124', NULL, '2023-12-26 14:21:45', '2024-01-13 14:21:45', 1, 0, 2, 1700, 340, 2040, '3', NULL, NULL, '2023-12-26', 71, 1),
(95, 41, NULL, '0236130124', NULL, '2023-12-26 14:25:51', '2024-01-13 14:25:51', 1, 0, 2, 2608.33, 521.67, 3130, '3', NULL, NULL, '2023-12-26', 72, 1),
(96, 41, NULL, '0233130124', NULL, '2023-12-27 14:28:24', '2024-01-13 14:28:24', 1, 0, 2, 7916.67, 1583.33, 9500, '3', NULL, NULL, '2023-12-27', 73, 1),
(97, 41, NULL, '0246130124', NULL, '2023-12-27 14:30:30', '2024-01-13 14:30:30', 1, 0, 2, 4083.33, 816.67, 4900, '3', NULL, NULL, '2023-12-27', 74, 1),
(98, 48, NULL, '0254130124', NULL, '2023-12-28 14:35:58', '2024-01-13 14:35:58', 1, 0, 2, 2441.67, 488.33, 2930, '3', NULL, NULL, '2023-12-28', 75, 1),
(99, 12, NULL, '0829140124', NULL, '2024-01-01 20:20:52', '2024-01-14 20:20:52', 1, 0, 2, 1250, 250, 1500, '3', NULL, NULL, '2024-01-01', 76, 1),
(100, 41, NULL, '0826140124', NULL, '2024-01-01 20:31:33', '2024-01-14 20:31:33', 1, 0, 2, 1358.33, 271.67, 1630, '3', NULL, NULL, NULL, 77, 1),
(101, 49, NULL, '0819140124', NULL, '2024-01-02 20:40:52', '2024-01-14 20:40:52', 1, 0, 1, 3083.33, 616.67, 3700, '3', NULL, NULL, NULL, 78, 1),
(102, 41, NULL, '0851140124', NULL, '2024-01-03 20:44:07', '2024-01-14 20:44:07', 1, 0, 2, 5541.67, 1108.33, 6650, '3', NULL, NULL, NULL, 79, 1),
(103, 41, NULL, '0848140124', NULL, '2024-01-03 20:46:52', '2024-01-14 20:46:52', 1, 0, 2, 5541.67, 1108.33, 6650, '3', NULL, NULL, NULL, 80, 1),
(104, 4, NULL, '0801140124', NULL, '2024-01-05 20:51:30', '2024-01-14 20:51:30', 1, 0, 2, 2083.33, 416.67, 2500, '3', NULL, NULL, '2024-01-05', 81, 1),
(105, 48, NULL, '0805140124', NULL, '2024-01-07 21:00:23', '2024-01-14 21:00:23', 1, 0, 1, 1987.5, 397.5, 2385, '3', NULL, NULL, '2024-01-07', 82, 1),
(106, 49, NULL, '0921140124', NULL, '2024-01-12 21:08:47', '2024-01-14 21:08:47', 1, 0, 1, 3333.33, 666.67, 4000, '3', NULL, NULL, '2024-01-12', 83, 1),
(107, 12, NULL, '0902140124', NULL, '2024-01-12 21:12:40', '2024-01-14 21:12:40', 1, 0, 2, 1466.67, 293.33, 1760, '3', NULL, NULL, NULL, 84, 1),
(108, 50, NULL, '1039150124', NULL, '2024-01-12 22:05:36', '2024-01-15 22:05:36', 1, 0, 2, 791.67, 158.33, 950, '3', NULL, NULL, '2024-01-12', 85, 1),
(109, 51, NULL, '0844290124', NULL, '2024-01-22 20:06:26', '2024-01-29 20:06:26', 1, 0, 2, 3958.33, 791.67, 4750, '3', NULL, NULL, '2024-01-22', 86, 1),
(110, 11, NULL, '1026170224', NULL, '2024-01-20 10:23:05', '2024-02-17 10:23:05', 1, 0, 2, 6791.67, 1358.33, 8150, '2', 'DA 2651312', NULL, '2024-02-15', 87, 1),
(111, 52, NULL, '0355240324', NULL, '2024-02-19 15:28:12', '2024-03-24 15:28:12', 1, 0, 2, 2000, 400, 2400, '3', NULL, NULL, '2024-02-19', 88, 1),
(112, 11, NULL, '1231130424', NULL, '2024-02-20 00:44:47', '2024-04-13 00:44:47', 1, 0, 2, 8416.67, 1683.33, 10100, '2', 'DA 2651313', NULL, '2024-02-15', 89, 1),
(113, 11, NULL, '0134140424', NULL, '2024-02-25 13:26:01', '2024-04-14 13:26:01', 1, 0, 2, 9566.67, 1913.33, 11480, '2', 'DA 2651319', NULL, '2024-04-30', 90, 1),
(114, 11, NULL, '0107140424', NULL, '2024-02-25 13:34:41', '2024-04-14 13:34:41', 1, 0, 2, 9950, 1990, 11940, '2', 'DA 2651318', NULL, '2024-04-20', 91, 1),
(115, 11, NULL, '0134140424', NULL, '2024-03-01 09:47:14', '2024-07-17 09:47:14', 1, 0, 2, 9250, 1850, 11100, '2', 'DA 2651325', NULL, '2024-08-30', 92, 1),
(116, 11, NULL, '0140140424', NULL, '2024-03-08 09:45:53', '2024-07-17 09:45:53', 1, 0, 2, 10000, 2000, 12000, '2', 'DA 2651324', NULL, '2024-07-30', 93, 1),
(117, 49, NULL, '0828160424', NULL, '2024-04-16 20:41:38', '2024-04-16 20:41:38', 1, 0, 3, 0, 0, 0, '3', NULL, NULL, NULL, 0, 0),
(118, 53, NULL, '1041170424', NULL, '2024-04-17 10:21:37', '2024-04-17 10:21:37', 1, 0, 2, 2800, 560, 3360, '3', NULL, NULL, NULL, 94, 1),
(119, 54, NULL, '0349280424', NULL, '2024-04-26 15:42:38', '2024-04-28 15:42:38', 1, 0, 2, 666.67, 133.33, 800, '3', NULL, NULL, '2024-04-26', 95, 1),
(120, 11, NULL, '0512280424', NULL, '2024-04-26 09:43:19', '2024-07-17 09:43:19', 1, 0, 2, 9941.67, 1988.33, 11930, '2', 'DA 2651326', NULL, '2024-09-30', 96, 1),
(121, 55, NULL, '0444030524', NULL, '2024-05-03 16:41:53', '2024-05-03 16:41:53', 1, 0, 2, 416.67, 83.33, 500, '3', NULL, NULL, NULL, 97, 1),
(122, 32, NULL, '0845110724', NULL, '2024-05-09 20:33:18', '2024-07-11 20:33:18', 1, 0, 2, 3250, 650, 3900, '3', NULL, NULL, '2024-05-09', 98, 1),
(123, 56, NULL, '0859110724', NULL, '2024-05-09 20:37:50', '2024-07-11 20:37:50', 1, 0, 2, 1633.33, 326.67, 1960, '3', NULL, NULL, '2024-05-09', 99, 1),
(124, 48, NULL, '0823110724', NULL, '2024-05-10 20:40:47', '2024-07-11 20:40:47', 1, 0, 2, 1616.67, 323.33, 1940, '3', NULL, NULL, '2024-05-10', 100, 1),
(125, 11, NULL, '1050110724', NULL, '2024-05-22 22:39:31', '2024-07-11 22:39:31', 1, 0, 2, 7366.67, 1473.33, 8840, '2', 'DA2651327', NULL, '2024-10-30', 101, 1),
(126, 48, NULL, '0758130724', NULL, '2024-07-01 09:35:55', '2024-09-28 09:35:55', 1, 0, 2, 1067.33, 213.47, 1280.8, '3', NULL, NULL, '2024-07-01', 102, 1),
(127, 46, NULL, '0702130724', NULL, '2024-07-01 09:46:56', '2024-09-28 09:46:56', 1, 0, 2, 4941.67, 988.33, 5930, '3', NULL, NULL, '2024-07-01', 103, 1),
(128, 46, NULL, '1119130724', NULL, '2024-07-03 09:53:20', '2024-09-28 09:53:20', 1, 0, 2, 2900, 580, 3480, '3', NULL, NULL, '2024-07-03', 104, 1),
(129, 23, NULL, '1107130724', NULL, '2024-07-03 09:55:12', '2024-09-28 09:55:12', 1, 0, 2, 3666.67, 733.33, 4400, '3', NULL, NULL, '2024-07-03', 105, 1),
(130, 32, NULL, '1159130724', NULL, '2024-07-03 09:57:47', '2024-09-28 09:57:47', 1, 0, 2, 1833.33, 366.67, 2200, '3', NULL, NULL, '2024-07-03', 106, 1),
(131, 14, NULL, '1149130724', NULL, '2024-07-08 10:01:15', '2024-09-28 10:01:15', 1, 0, 2, 1329.17, 265.83, 1595, '3', NULL, NULL, '2024-07-08', 107, 1),
(132, 48, NULL, '1137130724', NULL, '2024-07-09 10:11:18', '2024-09-28 10:11:18', 1, 0, 2, 1316.67, 263.33, 1580, '3', NULL, NULL, '2024-07-09', 108, 1),
(133, 34, NULL, '1113130724', NULL, '2024-07-10 10:13:57', '2024-09-28 10:13:57', 1, 0, 2, 1600, 320, 1920, '3', NULL, NULL, '2024-07-10', 109, 1),
(134, 23, NULL, '1152130724', NULL, '2024-07-10 10:15:24', '2024-09-28 10:15:24', 1, 0, 2, 1833.33, 366.67, 2200, '3', NULL, NULL, '2024-07-10', 110, 1),
(135, 4, NULL, '1139130724', NULL, '2024-07-10 10:18:22', '2024-09-28 10:18:22', 1, 0, 2, 1362.5, 272.5, 1635, '3', NULL, NULL, '2024-07-10', 111, 1),
(136, 51, NULL, '1159130724', NULL, '2024-07-11 10:03:50', '2024-07-22 10:03:50', 1, 0, 2, 3750, 750, 4500, '3', NULL, NULL, '2024-07-11', 112, 1),
(137, 57, NULL, '1042280924', 'VIREMENT', '2024-07-13 10:41:53', '2024-09-28 10:41:53', 1, 0, 2, 4166.67, 833.33, 5000, '4', NULL, NULL, '2024-08-19', 113, 1),
(138, 21, NULL, '0230280924', NULL, '2024-07-13 14:27:36', '2024-09-28 14:27:36', 1, 0, 2, 533.33, 106.67, 640, '3', NULL, NULL, '2024-07-13', 114, 1),
(139, 32, NULL, '0207280924', NULL, '2024-07-13 14:50:04', '2024-09-28 14:50:04', 1, 0, 2, 962.5, 192.5, 1155, '3', NULL, NULL, '2024-07-13', 115, 1),
(140, 48, NULL, '0228280924', NULL, '2024-07-16 14:53:11', '2024-09-28 14:53:11', 1, 0, 3, 1741.67, 348.33, 2090, '3', NULL, NULL, '2024-07-16', 116, 1),
(141, 4, NULL, '0237280924', NULL, '2024-07-16 14:56:16', '2024-09-28 14:56:16', 1, 0, 2, 1112.5, 222.5, 1335, '3', NULL, NULL, '2024-07-16', 117, 1),
(142, 49, NULL, '0239280924', NULL, '2024-07-17 14:58:55', '2024-09-28 14:58:55', 1, 0, 2, 2666.67, 533.33, 3200, '3', NULL, NULL, '2024-07-17', 118, 1),
(143, 11, NULL, '0345280924', NULL, '2024-07-17 15:07:53', '2024-09-28 15:07:53', 1, 0, 1, 5133.33, 1026.67, 6160, '4', NULL, NULL, NULL, 119, 1),
(144, 49, NULL, '0321280924', NULL, '2024-07-24 15:11:17', '2024-09-28 15:11:17', 1, 0, 2, 2875, 575, 3450, '3', NULL, NULL, '2024-07-24', 120, 1),
(145, 23, NULL, '0347280924', NULL, '2024-07-24 15:13:06', '2024-09-28 15:13:06', 1, 0, 3, 1833.33, 366.67, 2200, '3', NULL, NULL, '2024-07-24', 121, 1),
(146, 12, NULL, '0327280924', NULL, '2024-07-24 15:14:53', '2024-09-28 15:14:53', 1, 0, 3, 1450, 290, 1740, '3', NULL, NULL, '2024-07-24', 122, 1),
(147, 46, NULL, '0316280924', NULL, '2024-07-24 15:19:13', '2024-09-28 15:19:13', 1, 0, 2, 3758.33, 751.67, 4510, '3', NULL, NULL, '2024-07-24', 123, 1),
(148, 32, NULL, '0325280924', NULL, '2024-07-25 15:21:31', '2024-09-28 15:21:31', 1, 0, 2, 3666.67, 733.33, 4400, '3', NULL, NULL, '2024-07-25', 124, 1),
(149, 41, NULL, '0357280924', NULL, '2024-07-25 15:23:58', '2024-09-28 15:23:58', 1, 0, 2, 1366.67, 273.33, 1640, '3', NULL, NULL, '2024-07-25', 125, 1),
(150, 11, NULL, '0338280924', NULL, '2024-07-25 15:58:57', '2025-03-18 15:58:57', 1, 0, 1, 4433.33, 886.67, 5320, '4', NULL, NULL, '2024-10-25', 126, 1),
(151, 38, NULL, '0333280924', NULL, '2024-07-29 15:31:14', '2024-09-28 15:31:14', 1, 0, 2, 4666.67, 933.33, 5600, '3', NULL, NULL, '2024-07-29', 127, 1),
(152, 48, NULL, '0339280924', NULL, '2024-07-30 15:34:12', '2024-09-28 15:34:12', 1, 0, 2, 2275, 455, 2730, '3', NULL, NULL, '2024-07-30', 128, 1),
(153, 4, NULL, '0434021024', NULL, '2024-08-01 19:51:23', '2024-10-06 19:51:23', 1, 0, 2, 1041.67, 208.33, 1250, '3', NULL, NULL, '2024-08-01', 129, 1),
(154, 49, NULL, '0443021024', NULL, '2024-08-07 19:53:13', '2024-10-06 19:53:13', 1, 0, 2, 1983.33, 396.67, 2380, '3', NULL, NULL, '2024-08-07', 130, 1),
(155, 50, NULL, '0418021024', NULL, '2024-08-07 20:00:35', '2024-10-06 20:00:35', 1, 0, 2, 1333.33, 266.67, 1600, '3', NULL, NULL, '2024-08-07', 131, 1),
(156, 48, NULL, '0453021024', NULL, '2024-08-13 20:04:23', '2024-10-06 20:04:23', 1, 0, 2, 1983.33, 396.67, 2380, '3', NULL, NULL, '2024-08-13', 132, 1),
(157, 49, NULL, '0424021024', NULL, '2024-08-13 20:07:22', '2024-10-06 20:07:22', 1, 0, 2, 2566.67, 513.33, 3080, '3', NULL, NULL, '2024-08-13', 133, 1),
(158, 59, NULL, '0456021024', NULL, '2024-08-16 20:12:06', '2024-10-06 20:12:06', 1, 0, 2, 2812.5, 562.5, 3375, '3', NULL, NULL, '2024-08-16', 134, 1),
(159, 49, NULL, '0446021024', NULL, '2024-08-23 20:21:13', '2024-10-06 20:21:13', 1, 0, 2, 1833.33, 366.67, 2200, '3', NULL, NULL, '2024-08-23', 135, 1),
(160, 48, NULL, '0412021024', NULL, '2024-08-30 20:25:23', '2024-10-06 20:25:23', 1, 0, 2, 1700, 340, 2040, '3', NULL, NULL, '2024-08-30', 136, 1),
(161, 32, NULL, '0434021024', NULL, '2024-09-05 20:28:50', '2024-10-06 20:28:50', 1, 0, 2, 1375, 275, 1650, '3', NULL, NULL, '2024-09-05', 137, 1),
(162, 34, NULL, '0456021024', NULL, '2024-09-12 16:02:22', '2024-10-23 16:02:22', 1, 0, 3, 3250, 650, 3900, '3', NULL, NULL, '2024-09-12', 138, 1),
(163, 48, NULL, '0432021024', NULL, '2024-09-12 20:33:53', '2024-10-06 20:33:53', 1, 0, 3, 2316.67, 463.33, 2780, '3', NULL, NULL, '2024-09-12', 139, 1),
(164, 60, NULL, '0455021024', NULL, '2024-09-30 20:38:40', '2024-10-06 20:38:40', 1, 0, 3, 1925, 385, 2310, '3', NULL, NULL, '2024-09-30', 140, 1),
(165, 58, NULL, '0424021024', NULL, '2024-10-02 16:33:55', '2024-10-02 16:33:55', 1, 0, 2, 1770.83, 354.17, 2125, '4', NULL, NULL, NULL, 141, 1),
(166, 61, NULL, '1121111124', NULL, '2024-11-11 11:45:31', '2024-11-11 11:45:31', 1, 0, 3, 1200, 240, 1440, '3', NULL, NULL, NULL, 142, 1),
(167, 62, NULL, '0830150125', NULL, '2024-11-13 08:08:53', '2025-01-15 08:08:53', 1, 0, 3, 1500, 300, 1800, '3', NULL, NULL, NULL, 143, 1),
(168, 34, NULL, '1017150125', NULL, '2024-11-14 10:34:49', '2025-01-15 10:34:49', 1, 0, 1, 2375, 475, 2850, '3', NULL, NULL, NULL, 144, 1),
(169, 11, NULL, '1055150125', NULL, '2024-11-14 10:46:04', '2025-01-15 10:46:04', 1, 0, 1, 8575, 1715, 10290, '2', NULL, NULL, NULL, 145, 1),
(170, 49, NULL, '1104150125', NULL, '2024-11-18 11:04:06', '2025-01-15 11:04:06', 1, 0, 2, 1750, 350, 2100, '3', NULL, NULL, NULL, 146, 1),
(171, 49, NULL, '1100150125', NULL, '2024-11-19 11:53:28', '2025-01-15 11:53:28', 1, 0, 2, 2250, 450, 2700, '3', NULL, NULL, NULL, 147, 1),
(172, 23, NULL, '1152150125', NULL, '2024-11-20 11:59:00', '2025-01-15 11:59:00', 1, 0, 2, 3916.67, 783.33, 4700, '3', NULL, NULL, NULL, 148, 1),
(173, 49, NULL, '1258150125', NULL, '2024-11-20 12:05:17', '2025-01-15 12:05:17', 1, 0, 3, 1916.67, 383.33, 2300, '3', NULL, NULL, NULL, 149, 1),
(174, 51, NULL, '1201150125', NULL, '2024-12-19 13:17:28', '2025-03-12 13:17:28', 1, 0, 2, 3750, 750, 4500, '1', '1800177', NULL, '2025-12-12', 150, 1),
(175, 63, NULL, '1246030225', NULL, '2025-01-02 12:05:11', '2025-02-03 12:05:11', 1, 0, 1, 675, 135, 810, '4', NULL, NULL, NULL, 151, 1),
(176, 59, NULL, '1125160225', NULL, '2025-01-03 23:28:54', '2025-02-16 23:28:54', 1, 0, 2, 3783.33, 756.67, 4540, '3', NULL, NULL, NULL, 152, 1),
(177, 66, NULL, '1033170225', NULL, '2025-02-08 10:21:49', '2025-02-21 10:21:49', 1, 0, 2, 2750, 550, 3300, '3', NULL, NULL, NULL, 153, 1),
(178, 59, NULL, '1044170225', NULL, '2025-02-07 10:33:03', '2025-02-25 10:33:03', 1, 0, 2, 3458.33, 691.67, 4150, '3', NULL, NULL, NULL, 154, 1),
(179, 67, NULL, '1057170225', NULL, '2025-02-07 14:20:01', '2025-03-03 14:20:01', 1, 0, 2, 333.33, 66.67, 400, '3', NULL, NULL, NULL, 155, 1),
(180, 64, NULL, '1054170225', NULL, '2025-02-10 12:16:47', '2025-02-25 12:16:47', 1, 0, 2, 1916.67, 383.33, 2300, '5', NULL, NULL, NULL, 156, 1),
(181, 65, NULL, '0943170225', NULL, '2025-02-17 16:52:49', '2025-02-24 16:52:49', 1, 0, 2, 11500, 2300, 13800, '1', '252037543', NULL, NULL, 157, 1),
(182, 61, NULL, '1010020425', NULL, '2025-04-02 10:43:30', '2025-04-02 10:43:30', 1, 0, 2, 1200, 240, 1440, '3', NULL, NULL, NULL, 158, 1);

-- --------------------------------------------------------

--
-- Structure de la table `sales_products`
--

CREATE TABLE `sales_products` (
  `id` int(11) NOT NULL,
  `product_id` int(11) DEFAULT NULL,
  `sale_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `taxe` double NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp() COMMENT '(DC2Type:datetime_immutable)',
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() COMMENT '(DC2Type:datetime_immutable)',
  `taxe_type` varchar(255) NOT NULL,
  `price_ht` double NOT NULL,
  `price_total_ht` double NOT NULL,
  `price_ttc` double NOT NULL,
  `price_total_ttc` double NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `sales_products`
--

INSERT INTO `sales_products` (`id`, `product_id`, `sale_id`, `quantity`, `taxe`, `created_at`, `updated_at`, `taxe_type`, `price_ht`, `price_total_ht`, `price_ttc`, `price_total_ttc`) VALUES
(116, 9, 24, 24, 720, '2023-07-07 11:31:07', '2023-07-07 11:31:07', 'default_taxe', 150, 3600, 180, 4320),
(117, 9, 25, 24, 720, '2023-07-07 11:32:46', '2023-07-07 11:32:46', 'default_taxe', 150, 3600, 180, 4320),
(118, 9, 27, 24, 720, '2023-07-07 11:34:28', '2023-07-07 11:34:28', 'default_taxe', 150, 3600, 180, 4320),
(119, 9, 28, 16, 480, '2023-07-10 11:31:00', '2023-07-10 11:31:00', 'default_taxe', 150, 2400, 180, 2880),
(120, 10, 28, 100, 200, '2023-07-10 11:31:00', '2023-07-10 11:31:00', 'default_taxe', 10, 1000, 12, 1200),
(121, 9, 29, 12, 360, '2023-07-10 11:34:14', '2023-07-10 11:34:14', 'default_taxe', 150, 1800, 180, 2160),
(122, 11, 29, 30, 15, '2023-07-10 11:34:14', '2023-07-10 11:34:14', 'default_taxe', 2.5, 75, 3, 90),
(123, 10, 29, 50, 100, '2023-07-10 11:34:14', '2023-07-10 11:34:14', 'default_taxe', 10, 500, 12, 600),
(127, 16, 31, 500, 65, '2023-07-14 11:25:09', '2023-07-14 11:25:09', 'default_taxe', 0.67, 335, 0.8, 400),
(128, 21, 31, 30, 75, '2023-07-14 11:25:09', '2023-07-14 11:25:09', 'default_taxe', 12.5, 375, 15, 450),
(160, 9, 19, 60, 1849.8, '2023-09-16 12:19:44', '2023-09-16 12:19:44', 'default_taxe', 154.17, 9250.2, 185, 11100),
(161, 14, 30, 60, 550, '2023-09-17 11:11:21', '2023-09-17 11:11:21', 'default_taxe', 45.83, 2749.8, 55, 3300),
(173, 11, 35, 20, 10, '2023-09-17 14:28:52', '2023-09-17 14:28:52', 'default_taxe', 2.5, 50, 3, 60),
(174, 9, 35, 14, 420, '2023-09-17 14:28:52', '2023-09-17 14:28:52', 'default_taxe', 150, 2100, 180, 2520),
(175, 10, 35, 6, 12, '2023-09-17 14:28:52', '2023-09-17 14:28:52', 'default_taxe', 10, 60, 12, 72),
(176, 14, 35, 21, 192.57, '2023-09-17 14:28:52', '2023-09-17 14:28:52', 'default_taxe', 45.83, 962.43, 55, 1155),
(177, 21, 35, 12, 30, '2023-09-17 14:28:52', '2023-09-17 14:28:52', 'default_taxe', 12.5, 150, 15, 180),
(178, 19, 35, 2, 3, '2023-09-17 14:28:52', '2023-09-17 14:28:52', 'default_taxe', 7.5, 15, 9, 18),
(179, 15, 35, 100, 12, '2023-09-17 14:28:53', '2023-09-17 14:28:53', 'default_taxe', 0.58, 58, 0.7, 70),
(184, 9, 34, 16, 480, '2023-09-17 14:31:06', '2023-09-17 14:31:06', 'default_taxe', 150, 2400, 180, 2880),
(185, 14, 34, 40, 366.8, '2023-09-17 14:31:06', '2023-09-17 14:31:06', 'default_taxe', 45.83, 1833.2, 55, 2200),
(186, 15, 34, 1000, 120, '2023-09-17 14:31:07', '2023-09-17 14:31:07', 'default_taxe', 0.58, 580, 0.7, 700),
(187, 18, 34, 20, 33.4, '2023-09-17 14:31:07', '2023-09-17 14:31:07', 'default_taxe', 8.33, 166.6, 10, 200),
(194, 9, 37, 5, 150, '2023-09-17 15:12:55', '2023-09-17 15:12:55', 'default_taxe', 150, 750, 180, 900),
(195, 16, 37, 200, 26, '2023-09-17 15:12:55', '2023-09-17 15:12:55', 'default_taxe', 0.67, 134, 0.8, 160),
(196, 14, 37, 1, 9.17, '2023-09-17 15:12:55', '2023-09-17 15:12:55', 'default_taxe', 45.83, 45.83, 55, 55),
(201, 9, 38, 4, 120, '2023-09-17 15:25:26', '2023-09-17 15:25:26', 'default_taxe', 150, 600, 180, 720),
(202, 10, 38, 14, 28, '2023-09-17 15:25:26', '2023-09-17 15:25:26', 'default_taxe', 10, 140, 12, 168),
(203, 11, 38, 20, 10, '2023-09-17 15:25:26', '2023-09-17 15:25:26', 'default_taxe', 2.5, 50, 3, 60),
(204, 14, 38, 6, 55.02, '2023-09-17 15:25:27', '2023-09-17 15:25:27', 'default_taxe', 45.83, 274.98, 55, 330),
(205, 9, 39, 19, 570, '2023-09-17 15:30:38', '2023-09-17 15:30:38', 'default_taxe', 150, 2850, 180, 3420),
(206, 10, 39, 100, 200, '2023-09-17 15:30:38', '2023-09-17 15:30:38', 'default_taxe', 10, 1000, 12, 1200),
(207, 11, 39, 60, 30, '2023-09-17 15:30:38', '2023-09-17 15:30:38', 'default_taxe', 2.5, 150, 3, 180),
(208, 9, 40, 32, 960, '2023-09-17 15:35:53', '2023-09-17 15:35:53', 'default_taxe', 150, 4800, 180, 5760),
(209, 10, 41, 66, 132, '2023-09-17 15:43:39', '2023-09-17 15:43:39', 'default_taxe', 10, 660, 12, 792),
(210, 9, 41, 16, 480, '2023-09-17 15:43:39', '2023-09-17 15:43:39', 'default_taxe', 150, 2400, 180, 2880),
(211, 11, 41, 40, 20, '2023-09-17 15:43:39', '2023-09-17 15:43:39', 'default_taxe', 2.5, 100, 3, 120),
(212, 22, 41, 10, 50, '2023-09-17 15:43:39', '2023-09-17 15:43:39', 'default_taxe', 25, 250, 30, 300),
(213, 14, 41, 20, 183.4, '2023-09-17 15:43:39', '2023-09-17 15:43:39', 'default_taxe', 45.83, 916.6, 55, 1100),
(214, 9, 42, 20, 600, '2023-09-17 15:56:46', '2023-09-17 15:56:46', 'default_taxe', 150, 3000, 180, 3600),
(215, 10, 42, 40, 80, '2023-09-17 15:56:47', '2023-09-17 15:56:47', 'default_taxe', 10, 400, 12, 480),
(216, 16, 42, 600, 78, '2023-09-17 15:56:47', '2023-09-17 15:56:47', 'default_taxe', 0.67, 402, 0.8, 480),
(217, 21, 42, 60, 150, '2023-09-17 15:56:47', '2023-09-17 15:56:47', 'default_taxe', 12.5, 750, 15, 900),
(218, 14, 42, 21, 192.57, '2023-09-17 15:56:47', '2023-09-17 15:56:47', 'default_taxe', 45.83, 962.43, 55, 1155),
(219, 22, 42, 4, 20, '2023-09-17 15:56:48', '2023-09-17 15:56:48', 'default_taxe', 25, 100, 30, 120),
(220, 10, 43, 72, 144, '2023-09-17 16:04:49', '2023-09-17 16:04:49', 'default_taxe', 10, 720, 12, 864),
(221, 11, 43, 40, 20, '2023-09-17 16:04:50', '2023-09-17 16:04:50', 'default_taxe', 2.5, 100, 3, 120),
(222, 9, 43, 6, 180, '2023-09-17 16:04:50', '2023-09-17 16:04:50', 'default_taxe', 150, 900, 180, 1080),
(223, 14, 43, 16, 146.72, '2023-09-17 16:04:50', '2023-09-17 16:04:50', 'default_taxe', 45.83, 733.28, 55, 880),
(224, 22, 43, 32, 160, '2023-09-17 16:04:50', '2023-09-17 16:04:50', 'default_taxe', 25, 800, 30, 960),
(225, 15, 43, 500, 60, '2023-09-17 16:04:51', '2023-09-17 16:04:51', 'default_taxe', 0.58, 290, 0.7, 350),
(226, 9, 44, 10, 300, '2023-09-17 17:45:25', '2023-09-17 17:45:25', 'default_taxe', 150, 1500, 180, 1800),
(227, 10, 44, 26, 52, '2023-09-17 17:45:26', '2023-09-17 17:45:26', 'default_taxe', 10, 260, 12, 312),
(228, 11, 44, 20, 10, '2023-09-17 17:45:26', '2023-09-17 17:45:26', 'default_taxe', 2.5, 50, 3, 60),
(229, 14, 44, 70, 641.9, '2023-09-17 17:45:26', '2023-09-17 17:45:26', 'default_taxe', 45.83, 3208.1, 55, 3850),
(230, 15, 44, 1600, 192, '2023-09-17 17:45:26', '2023-09-17 17:45:26', 'default_taxe', 0.58, 928, 0.7, 1120),
(231, 16, 44, 200, 26, '2023-09-17 17:45:26', '2023-09-17 17:45:26', 'default_taxe', 0.67, 134, 0.8, 160),
(232, 21, 44, 50, 125, '2023-09-17 17:45:27', '2023-09-17 17:45:27', 'default_taxe', 12.5, 625, 15, 750),
(233, 9, 45, 4, 120, '2023-09-17 17:55:06', '2023-09-17 17:55:06', 'default_taxe', 150, 600, 180, 720),
(234, 10, 45, 20, 40, '2023-09-17 17:55:07', '2023-09-17 17:55:07', 'default_taxe', 10, 200, 12, 240),
(239, 9, 46, 3, 90, '2023-09-17 18:02:52', '2023-09-17 18:02:52', 'default_taxe', 150, 450, 180, 540),
(240, 14, 46, 5, 45.85, '2023-09-17 18:02:52', '2023-09-17 18:02:52', 'default_taxe', 45.83, 229.15, 55, 275),
(241, 10, 47, 20, 40, '2023-09-17 18:15:33', '2023-09-17 18:15:33', 'default_taxe', 10, 200, 12, 240),
(242, 9, 48, 4, 120, '2023-09-17 18:24:06', '2023-09-17 18:24:06', 'default_taxe', 150, 600, 180, 720),
(243, 15, 48, 1000, 120, '2023-09-17 18:24:06', '2023-09-17 18:24:06', 'default_taxe', 0.58, 580, 0.7, 700),
(244, 15, 49, 500, 60, '2023-09-17 18:39:47', '2023-09-17 18:39:47', 'default_taxe', 0.58, 290, 0.7, 350),
(245, 14, 49, 44, 403.48, '2023-09-17 18:39:47', '2023-09-17 18:39:47', 'default_taxe', 45.83, 2016.52, 55, 2420),
(246, 22, 49, 56, 280, '2023-09-17 18:39:47', '2023-09-17 18:39:47', 'default_taxe', 25, 1400, 30, 1680),
(247, 21, 49, 30, 75, '2023-09-17 18:39:47', '2023-09-17 18:39:47', 'default_taxe', 12.5, 375, 15, 450),
(248, 10, 49, 4, 8, '2023-09-17 18:39:48', '2023-09-17 18:39:48', 'default_taxe', 10, 40, 12, 48),
(249, 16, 49, 100, 13, '2023-09-17 18:39:48', '2023-09-17 18:39:48', 'default_taxe', 0.67, 67, 0.8, 80),
(250, 14, 50, 41, 375.97, '2023-09-17 18:50:06', '2023-09-17 18:50:06', 'default_taxe', 45.83, 1879.03, 55, 2255),
(251, 15, 50, 200, 24, '2023-09-17 18:50:06', '2023-09-17 18:50:06', 'default_taxe', 0.58, 116, 0.7, 140),
(252, 21, 50, 10, 25, '2023-09-17 18:50:07', '2023-09-17 18:50:07', 'default_taxe', 12.5, 125, 15, 150),
(253, 22, 50, 19, 95, '2023-09-17 18:50:07', '2023-09-17 18:50:07', 'default_taxe', 25, 475, 30, 570),
(254, 19, 50, 1, 1.5, '2023-09-17 18:50:07', '2023-09-17 18:50:07', 'default_taxe', 7.5, 7.5, 9, 9),
(255, 10, 50, 2, 4, '2023-09-17 18:50:07', '2023-09-17 18:50:07', 'default_taxe', 10, 20, 12, 24),
(256, 21, 51, 40, 100, '2023-09-17 18:55:36', '2023-09-17 18:55:36', 'default_taxe', 12.5, 500, 15, 600),
(259, 14, 52, 120, 1100.4, '2023-09-17 19:34:37', '2023-09-17 19:34:37', 'default_taxe', 45.83, 5499.6, 55, 6600),
(260, 21, 52, 168, 420, '2023-09-17 19:34:37', '2023-09-17 19:34:37', 'default_taxe', 12.5, 2100, 15, 2520),
(263, 14, 36, 40, 366.8, '2023-10-24 09:09:15', '2023-10-24 09:09:15', 'default_taxe', 45.83, 1833.2, 55, 2200),
(264, 21, 36, 100, 250, '2023-10-24 09:09:16', '2023-10-24 09:09:16', 'default_taxe', 12.5, 1250, 15, 1500),
(265, 16, 36, 2000, 260, '2023-10-24 09:09:16', '2023-10-24 09:09:16', 'default_taxe', 0.67, 1340, 0.8, 1600),
(266, 15, 36, 1000, 120, '2023-10-24 09:09:16', '2023-10-24 09:09:16', 'default_taxe', 0.58, 580, 0.7, 700),
(267, 24, 36, 5, 54.15, '2023-10-24 09:09:16', '2023-10-24 09:09:16', 'default_taxe', 54.17, 270.85, 65, 325),
(268, 9, 36, 40, 1200, '2023-10-24 09:09:16', '2023-10-24 09:09:16', 'default_taxe', 150, 6000, 180, 7200),
(346, 14, 54, 20, 183.4, '2024-01-06 13:40:02', '2024-01-06 13:40:02', 'default_taxe', 45.83, 916.6, 55, 1100),
(347, 15, 54, 3000, 360, '2024-01-06 13:40:02', '2024-01-06 13:40:02', 'default_taxe', 0.58, 1740, 0.7, 2100),
(348, 16, 54, 3000, 390, '2024-01-06 13:40:03', '2024-01-06 13:40:03', 'default_taxe', 0.63, 1890, 0.75, 2250),
(349, 11, 54, 40, 20, '2024-01-06 13:40:03', '2024-01-06 13:40:03', 'default_taxe', 2.5, 100, 3, 120),
(350, 18, 54, 40, 66.8, '2024-01-06 13:40:03', '2024-01-06 13:40:03', 'default_taxe', 8.33, 333.2, 10, 400),
(351, 20, 54, 100, 167, '2024-01-06 13:40:03', '2024-01-06 13:40:03', 'default_taxe', 8.33, 833, 10, 1000),
(352, 17, 54, 20, 46.6, '2024-01-06 13:40:03', '2024-01-06 13:40:03', 'default_taxe', 11.67, 233.4, 14, 280),
(353, 19, 54, 20, 30, '2024-01-06 13:40:03', '2024-01-06 13:40:03', 'default_taxe', 7.5, 150, 9, 180),
(354, 22, 54, 60, 300, '2024-01-06 13:40:04', '2024-01-06 13:40:04', 'default_taxe', 25, 1500, 30, 1800),
(355, 9, 54, 4, 120, '2024-01-06 13:40:04', '2024-01-06 13:40:04', 'default_taxe', 150, 600, 180, 720),
(356, 10, 54, 40, 80, '2024-01-06 13:40:04', '2024-01-06 13:40:04', 'default_taxe', 10, 400, 12, 480),
(359, 14, 56, 40, 366.8, '2024-01-06 14:05:21', '2024-01-06 14:05:21', 'default_taxe', 45.83, 1833.2, 55, 2200),
(360, 15, 56, 2000, 240, '2024-01-06 14:05:21', '2024-01-06 14:05:21', 'default_taxe', 0.58, 1160, 0.7, 1400),
(361, 19, 56, 20, 30, '2024-01-06 14:05:22', '2024-01-06 14:05:22', 'default_taxe', 7.5, 150, 9, 180),
(362, 9, 56, 16, 480, '2024-01-06 14:05:22', '2024-01-06 14:05:22', 'default_taxe', 150, 2400, 180, 2880),
(363, 15, 57, 300, 36, '2024-01-06 14:18:37', '2024-01-06 14:18:37', 'default_taxe', 0.58, 174, 0.7, 210),
(364, 18, 57, 10, 20, '2024-01-06 14:18:37', '2024-01-06 14:18:37', 'default_taxe', 10, 100, 12, 120),
(365, 20, 57, 10, 16.7, '2024-01-06 14:18:37', '2024-01-06 14:18:37', 'default_taxe', 8.33, 83.3, 10, 100),
(366, 9, 58, 2, 60, '2024-01-06 14:22:45', '2024-01-06 14:22:45', 'default_taxe', 150, 300, 180, 360),
(367, 14, 58, 9, 82.53, '2024-01-06 14:22:45', '2024-01-06 14:22:45', 'default_taxe', 45.83, 412.47, 55, 495),
(368, 14, 59, 20, 183.4, '2024-01-06 14:30:24', '2024-01-06 14:30:24', 'default_taxe', 45.83, 916.6, 55, 1100),
(369, 9, 59, 20, 600, '2024-01-06 14:30:25', '2024-01-06 14:30:25', 'default_taxe', 150, 3000, 180, 3600),
(370, 19, 59, 10, 15, '2024-01-06 14:30:25', '2024-01-06 14:30:25', 'default_taxe', 7.5, 75, 9, 90),
(371, 22, 59, 15, 75, '2024-01-06 14:30:25', '2024-01-06 14:30:25', 'default_taxe', 25, 375, 30, 450),
(372, 10, 59, 2, 4, '2024-01-06 14:30:25', '2024-01-06 14:30:25', 'default_taxe', 10, 20, 12, 24),
(373, 16, 59, 500, 65, '2024-01-06 14:30:26', '2024-01-06 14:30:26', 'default_taxe', 0.67, 335, 0.8, 400),
(374, 14, 55, 120, 1100.4, '2024-01-06 14:35:31', '2024-01-06 14:35:31', 'default_taxe', 45.83, 5499.6, 55, 6600),
(375, 9, 55, 16, 480, '2024-01-06 14:35:31', '2024-01-06 14:35:31', 'default_taxe', 150, 2400, 180, 2880),
(376, 14, 53, 100, 917, '2024-01-06 14:36:10', '2024-01-06 14:36:10', 'default_taxe', 45.83, 4583, 55, 5500),
(377, 9, 53, 10, 300, '2024-01-06 14:36:10', '2024-01-06 14:36:10', 'default_taxe', 150, 1500, 180, 1800),
(378, 14, 60, 59, 541.03, '2024-01-06 14:44:05', '2024-01-06 14:44:05', 'default_taxe', 45.83, 2703.97, 55, 3245),
(379, 9, 60, 8, 240, '2024-01-06 14:44:06', '2024-01-06 14:44:06', 'default_taxe', 150, 1200, 180, 1440),
(380, 22, 60, 4, 20, '2024-01-06 14:44:06', '2024-01-06 14:44:06', 'default_taxe', 25, 100, 30, 120),
(381, 15, 60, 700, 84, '2024-01-06 14:44:06', '2024-01-06 14:44:06', 'default_taxe', 0.58, 406, 0.7, 490),
(382, 16, 60, 400, 52, '2024-01-06 14:44:06', '2024-01-06 14:44:06', 'default_taxe', 0.67, 268, 0.8, 320),
(383, 14, 61, 10, 91.7, '2024-01-06 14:49:28', '2024-01-06 14:49:28', 'default_taxe', 45.83, 458.3, 55, 550),
(384, 22, 61, 4, 20, '2024-01-06 14:49:29', '2024-01-06 14:49:29', 'default_taxe', 25, 100, 30, 120),
(385, 15, 61, 100, 12, '2024-01-06 14:49:29', '2024-01-06 14:49:29', 'default_taxe', 0.58, 58, 0.7, 70),
(386, 14, 62, 80, 733.6, '2024-01-06 15:00:40', '2024-01-06 15:00:40', 'default_taxe', 45.83, 3666.4, 55, 4400),
(387, 22, 62, 43, 215, '2024-01-06 15:00:40', '2024-01-06 15:00:40', 'default_taxe', 25, 1075, 30, 1290),
(388, 19, 62, 101, 151.5, '2024-01-06 15:00:40', '2024-01-06 15:00:40', 'default_taxe', 7.5, 757.5, 9, 909),
(389, 14, 63, 20, 183.4, '2024-01-06 15:05:23', '2024-01-06 15:05:23', 'default_taxe', 45.83, 916.6, 55, 1100),
(390, 19, 63, 50, 75, '2024-01-06 15:05:23', '2024-01-06 15:05:23', 'default_taxe', 7.5, 375, 9, 450),
(391, 14, 64, 20, 183.4, '2024-01-06 15:25:10', '2024-01-06 15:25:10', 'default_taxe', 45.83, 916.6, 55, 1100),
(392, 22, 64, 10, 50, '2024-01-06 15:25:10', '2024-01-06 15:25:10', 'default_taxe', 25, 250, 30, 300),
(393, 15, 65, 1000, 120, '2024-01-06 15:37:12', '2024-01-06 15:37:12', 'default_taxe', 0.58, 580, 0.7, 700),
(394, 14, 66, 20, 183.4, '2024-01-06 16:30:46', '2024-01-06 16:30:46', 'default_taxe', 45.83, 916.6, 55, 1100),
(395, 18, 66, 80, 133.6, '2024-01-06 16:30:46', '2024-01-06 16:30:46', 'default_taxe', 8.33, 666.4, 10, 800),
(396, 19, 66, 20, 30, '2024-01-06 16:30:47', '2024-01-06 16:30:47', 'default_taxe', 7.5, 150, 9, 180),
(397, 9, 66, 4, 120, '2024-01-06 16:30:47', '2024-01-06 16:30:47', 'default_taxe', 150, 600, 180, 720),
(402, 19, 68, 100, 150, '2024-01-06 16:44:41', '2024-01-06 16:44:41', 'default_taxe', 7.5, 750, 9, 900),
(403, 14, 69, 40, 366.8, '2024-01-06 16:47:23', '2024-01-06 16:47:23', 'default_taxe', 45.83, 1833.2, 55, 2200),
(404, 11, 70, 40, 16.8, '2024-01-06 16:53:41', '2024-01-06 16:53:41', 'default_taxe', 2.08, 83.2, 2.5, 100),
(405, 17, 70, 20, 50, '2024-01-06 16:53:41', '2024-01-06 16:53:41', 'default_taxe', 12.5, 250, 15, 300),
(406, 14, 70, 80, 733.6, '2024-01-06 16:53:41', '2024-01-06 16:53:41', 'default_taxe', 45.83, 3666.4, 55, 4400),
(407, 19, 71, 50, 75, '2024-01-06 17:02:20', '2024-01-06 17:02:20', 'default_taxe', 7.5, 375, 9, 450),
(408, 14, 71, 20, 183.4, '2024-01-06 17:02:21', '2024-01-06 17:02:21', 'default_taxe', 45.83, 916.6, 55, 1100),
(409, 10, 71, 18, 36, '2024-01-06 17:02:21', '2024-01-06 17:02:21', 'default_taxe', 10, 180, 12, 216),
(410, 9, 72, 1, 30, '2024-01-06 17:08:04', '2024-01-06 17:08:04', 'default_taxe', 150, 150, 180, 180),
(411, 14, 72, 50, 458.5, '2024-01-06 17:08:04', '2024-01-06 17:08:04', 'default_taxe', 45.83, 2291.5, 55, 2750),
(413, 14, 67, 20, 183.4, '2024-01-06 17:36:49', '2024-01-06 17:36:49', 'default_taxe', 45.83, 916.6, 55, 1100),
(414, 9, 67, 16, 426.72, '2024-01-06 17:36:49', '2024-01-06 17:36:49', 'default_taxe', 133.33, 2133.28, 160, 2560),
(415, 16, 67, 2000, 260, '2024-01-06 17:36:49', '2024-01-06 17:36:49', 'default_taxe', 0.67, 1340, 0.8, 1600),
(416, 15, 67, 1000, 120, '2024-01-06 17:36:49', '2024-01-06 17:36:49', 'default_taxe', 0.58, 580, 0.7, 700),
(417, 14, 73, 20, 183.4, '2024-01-06 17:43:15', '2024-01-06 17:43:15', 'default_taxe', 45.83, 916.6, 55, 1100),
(418, 14, 74, 126, 1155.42, '2024-01-06 17:54:18', '2024-01-06 17:54:18', 'default_taxe', 45.83, 5774.58, 55, 6930),
(419, 14, 75, 21, 192.57, '2024-01-06 17:58:23', '2024-01-06 17:58:23', 'default_taxe', 45.83, 962.43, 55, 1155),
(420, 14, 76, 80, 733.6, '2024-01-07 10:58:30', '2024-01-07 10:58:30', 'default_taxe', 45.83, 3666.4, 55, 4400),
(422, 14, 77, 80, 733.6, '2024-01-07 11:02:41', '2024-01-07 11:02:41', 'default_taxe', 45.83, 3666.4, 55, 4400),
(423, 14, 78, 20, 183.4, '2024-01-07 12:11:51', '2024-01-07 12:11:51', 'default_taxe', 45.83, 916.6, 55, 1100),
(434, 15, 79, 2000, 240, '2024-01-07 12:32:07', '2024-01-07 12:32:07', 'default_taxe', 0.58, 1160, 0.7, 1400),
(435, 16, 79, 2000, 260, '2024-01-07 12:32:07', '2024-01-07 12:32:07', 'default_taxe', 0.67, 1340, 0.8, 1600),
(436, 11, 79, 60, 30, '2024-01-07 12:32:07', '2024-01-07 12:32:07', 'default_taxe', 2.5, 150, 3, 180),
(437, 14, 79, 20, 183.4, '2024-01-07 12:32:07', '2024-01-07 12:32:07', 'default_taxe', 45.83, 916.6, 55, 1100),
(438, 19, 79, 50, 75, '2024-01-07 12:32:08', '2024-01-07 12:32:08', 'default_taxe', 7.5, 375, 9, 450),
(439, 10, 79, 20, 40, '2024-01-07 12:32:08', '2024-01-07 12:32:08', 'default_taxe', 10, 200, 12, 240),
(440, 20, 79, 50, 83.5, '2024-01-07 12:32:08', '2024-01-07 12:32:08', 'default_taxe', 8.33, 416.5, 10, 500),
(441, 17, 79, 60, 150, '2024-01-07 12:32:08', '2024-01-07 12:32:08', 'default_taxe', 12.5, 750, 15, 900),
(442, 18, 79, 20, 33.4, '2024-01-07 12:32:08', '2024-01-07 12:32:08', 'default_taxe', 8.33, 166.6, 10, 200),
(443, 22, 79, 60, 300, '2024-01-07 12:32:08', '2024-01-07 12:32:08', 'default_taxe', 25, 1500, 30, 1800),
(444, 17, 80, 20, 53.4, '2024-01-07 12:40:14', '2024-01-07 12:40:14', 'default_taxe', 13.33, 266.6, 16, 320),
(445, 16, 80, 500, 65, '2024-01-07 12:40:14', '2024-01-07 12:40:14', 'default_taxe', 0.67, 335, 0.8, 400),
(446, 22, 80, 10, 50, '2024-01-07 12:40:14', '2024-01-07 12:40:14', 'default_taxe', 25, 250, 30, 300),
(447, 22, 81, 14, 70, '2024-01-07 12:50:09', '2024-01-07 12:50:09', 'default_taxe', 25, 350, 30, 420),
(448, 14, 81, 60, 550.2, '2024-01-07 12:50:09', '2024-01-07 12:50:09', 'default_taxe', 45.83, 2749.8, 55, 3300),
(449, 15, 81, 1000, 120, '2024-01-07 12:50:09', '2024-01-07 12:50:09', 'default_taxe', 0.58, 580, 0.7, 700),
(450, 16, 81, 1000, 130, '2024-01-07 12:50:10', '2024-01-07 12:50:10', 'default_taxe', 0.67, 670, 0.8, 800),
(451, 15, 82, 1000, 120, '2024-01-07 18:41:54', '2024-01-07 18:41:54', 'default_taxe', 0.58, 580, 0.7, 700),
(452, 14, 82, 20, 183.4, '2024-01-07 18:41:55', '2024-01-07 18:41:55', 'default_taxe', 45.83, 916.6, 55, 1100),
(453, 22, 82, 10, 50, '2024-01-07 18:41:55', '2024-01-07 18:41:55', 'default_taxe', 25, 250, 30, 300),
(454, 10, 83, 20, 40, '2024-01-07 20:06:37', '2024-01-07 20:06:37', 'default_taxe', 10, 200, 12, 240),
(455, 36, 83, 10, 225, '2024-01-07 20:06:37', '2024-01-07 20:06:37', 'default_taxe', 112.5, 1125, 135, 1350),
(456, 37, 83, 10, 158.3, '2024-01-07 20:06:38', '2024-01-07 20:06:38', 'default_taxe', 79.17, 791.7, 95, 950),
(457, 38, 83, 5, 91.65, '2024-01-07 20:06:38', '2024-01-07 20:06:38', 'default_taxe', 91.67, 458.35, 110, 550),
(458, 22, 83, 60, 300, '2024-01-07 20:06:38', '2024-01-07 20:06:38', 'default_taxe', 25, 1500, 30, 1800),
(459, 32, 84, 2, 16.66, '2024-01-07 20:12:39', '2024-01-07 20:12:39', 'default_taxe', 41.67, 83.34, 50, 100),
(460, 33, 84, 2, 16.66, '2024-01-07 20:12:39', '2024-01-07 20:12:39', 'default_taxe', 41.67, 83.34, 50, 100),
(461, 34, 84, 2, 16.66, '2024-01-07 20:12:39', '2024-01-07 20:12:39', 'default_taxe', 41.67, 83.34, 50, 100),
(462, 35, 84, 2, 16.66, '2024-01-07 20:12:39', '2024-01-07 20:12:39', 'default_taxe', 41.67, 83.34, 50, 100),
(463, 9, 84, 8, 213.36, '2024-01-07 20:12:40', '2024-01-07 20:12:40', 'default_taxe', 133.33, 1066.64, 160, 1280),
(464, 14, 84, 4, 36.68, '2024-01-07 20:12:40', '2024-01-07 20:12:40', 'default_taxe', 45.83, 183.32, 55, 220),
(465, 22, 85, 10, 50, '2024-01-07 20:18:00', '2024-01-07 20:18:00', 'default_taxe', 25, 250, 30, 300),
(466, 9, 85, 4, 106.68, '2024-01-07 20:18:01', '2024-01-07 20:18:01', 'default_taxe', 133.33, 533.32, 160, 640),
(467, 21, 85, 1, 2.5, '2024-01-07 20:18:01', '2024-01-07 20:18:01', 'default_taxe', 12.5, 12.5, 15, 15),
(468, 31, 86, 1, 158.33, '2024-01-11 09:48:25', '2024-01-11 09:48:25', 'default_taxe', 791.67, 791.67, 950, 950),
(469, 21, 86, 1, 2.5, '2024-01-11 09:48:26', '2024-01-11 09:48:26', 'default_taxe', 12.5, 12.5, 15, 15),
(475, 16, 88, 1000, 130, '2024-01-13 13:52:49', '2024-01-13 13:52:49', 'default_taxe', 0.67, 670, 0.8, 800),
(476, 14, 88, 20, 183.4, '2024-01-13 13:52:50', '2024-01-13 13:52:50', 'default_taxe', 45.83, 916.6, 55, 1100),
(477, 31, 89, 2, 316.66, '2024-01-13 13:56:41', '2024-01-13 13:56:41', 'default_taxe', 791.67, 1583.34, 950, 1900),
(478, 30, 89, 15, 124.95, '2024-01-13 13:56:41', '2024-01-13 13:56:41', 'default_taxe', 41.67, 625.05, 50, 750),
(479, 9, 90, 4, 110, '2024-01-13 14:02:20', '2024-01-13 14:02:20', 'default_taxe', 137.5, 550, 165, 660),
(480, 21, 90, 10, 25, '2024-01-13 14:02:20', '2024-01-13 14:02:20', 'default_taxe', 12.5, 125, 15, 150),
(481, 32, 90, 1, 8.33, '2024-01-13 14:02:21', '2024-01-13 14:02:21', 'default_taxe', 41.67, 41.67, 50, 50),
(482, 34, 90, 1, 8.33, '2024-01-13 14:02:21', '2024-01-13 14:02:21', 'default_taxe', 41.67, 41.67, 50, 50),
(483, 33, 90, 1, 8.33, '2024-01-13 14:02:21', '2024-01-13 14:02:21', 'default_taxe', 41.67, 41.67, 50, 50),
(484, 35, 90, 1, 8.33, '2024-01-13 14:02:21', '2024-01-13 14:02:21', 'default_taxe', 41.67, 41.67, 50, 50),
(485, 36, 90, 1, 22.5, '2024-01-13 14:02:22', '2024-01-13 14:02:22', 'default_taxe', 112.5, 112.5, 135, 135),
(486, 37, 90, 1, 15.83, '2024-01-13 14:02:22', '2024-01-13 14:02:22', 'default_taxe', 79.17, 79.17, 95, 95),
(487, 38, 90, 1, 18.33, '2024-01-13 14:02:22', '2024-01-13 14:02:22', 'default_taxe', 91.67, 91.67, 110, 110),
(488, 14, 91, 20, 183.4, '2024-01-13 14:05:05', '2024-01-13 14:05:05', 'default_taxe', 45.83, 916.6, 55, 1100),
(489, 22, 91, 2, 10, '2024-01-13 14:05:05', '2024-01-13 14:05:05', 'default_taxe', 25, 50, 30, 60),
(490, 21, 91, 5, 12.5, '2024-01-13 14:05:06', '2024-01-13 14:05:06', 'default_taxe', 12.5, 62.5, 15, 75),
(491, 14, 92, 20, 183.4, '2024-01-13 14:10:46', '2024-01-13 14:10:46', 'default_taxe', 45.83, 916.6, 55, 1100),
(492, 22, 92, 20, 100, '2024-01-13 14:10:46', '2024-01-13 14:10:46', 'default_taxe', 25, 500, 30, 600),
(493, 9, 92, 8, 220, '2024-01-13 14:10:46', '2024-01-13 14:10:46', 'default_taxe', 137.5, 1100, 165, 1320),
(494, 32, 92, 1, 8.33, '2024-01-13 14:10:46', '2024-01-13 14:10:46', 'default_taxe', 41.67, 41.67, 50, 50),
(495, 33, 92, 1, 8.33, '2024-01-13 14:10:47', '2024-01-13 14:10:47', 'default_taxe', 41.67, 41.67, 50, 50),
(496, 34, 92, 1, 8.33, '2024-01-13 14:10:47', '2024-01-13 14:10:47', 'default_taxe', 41.67, 41.67, 50, 50),
(497, 35, 92, 1, 8.33, '2024-01-13 14:10:47', '2024-01-13 14:10:47', 'default_taxe', 41.67, 41.67, 50, 50),
(498, 15, 92, 500, 60, '2024-01-13 14:10:47', '2024-01-13 14:10:47', 'default_taxe', 0.58, 290, 0.7, 350),
(499, 16, 92, 500, 65, '2024-01-13 14:10:47', '2024-01-13 14:10:47', 'default_taxe', 0.67, 335, 0.8, 400),
(500, 14, 93, 4, 36.68, '2024-01-13 14:18:35', '2024-01-13 14:18:35', 'default_taxe', 45.83, 183.32, 55, 220),
(501, 32, 93, 4, 33.32, '2024-01-13 14:18:35', '2024-01-13 14:18:35', 'default_taxe', 41.67, 166.68, 50, 200),
(502, 21, 93, 5, 12.5, '2024-01-13 14:18:35', '2024-01-13 14:18:35', 'default_taxe', 12.5, 62.5, 15, 75),
(503, 10, 93, 4, 8, '2024-01-13 14:18:36', '2024-01-13 14:18:36', 'default_taxe', 10, 40, 12, 48),
(504, 15, 93, 300, 36, '2024-01-13 14:18:36', '2024-01-13 14:18:36', 'default_taxe', 0.58, 174, 0.7, 210),
(505, 33, 93, 4, 33.32, '2024-01-13 14:18:36', '2024-01-13 14:18:36', 'default_taxe', 41.67, 166.68, 50, 200),
(506, 34, 93, 4, 33.32, '2024-01-13 14:18:36', '2024-01-13 14:18:36', 'default_taxe', 41.67, 166.68, 50, 200),
(507, 14, 94, 20, 183.4, '2024-01-13 14:21:45', '2024-01-13 14:21:45', 'default_taxe', 45.83, 916.6, 55, 1100),
(508, 9, 94, 4, 110, '2024-01-13 14:21:45', '2024-01-13 14:21:45', 'default_taxe', 137.5, 550, 165, 660),
(509, 15, 94, 400, 48, '2024-01-13 14:21:45', '2024-01-13 14:21:45', 'default_taxe', 0.58, 232, 0.7, 280),
(510, 14, 95, 26, 238.42, '2024-01-13 14:25:51', '2024-01-13 14:25:51', 'default_taxe', 45.83, 1191.58, 55, 1430),
(511, 33, 95, 2, 16.66, '2024-01-13 14:25:51', '2024-01-13 14:25:51', 'default_taxe', 41.67, 83.34, 50, 100),
(512, 34, 95, 2, 16.66, '2024-01-13 14:25:52', '2024-01-13 14:25:52', 'default_taxe', 41.67, 83.34, 50, 100),
(513, 15, 95, 1000, 120, '2024-01-13 14:25:52', '2024-01-13 14:25:52', 'default_taxe', 0.58, 580, 0.7, 700),
(514, 16, 95, 1000, 130, '2024-01-13 14:25:52', '2024-01-13 14:25:52', 'default_taxe', 0.67, 670, 0.8, 800),
(515, 31, 96, 10, 1583.3, '2024-01-13 14:28:24', '2024-01-13 14:28:24', 'default_taxe', 791.67, 7916.7, 950, 9500),
(516, 31, 97, 4, 633.32, '2024-01-13 14:30:30', '2024-01-13 14:30:30', 'default_taxe', 791.67, 3166.68, 950, 3800),
(517, 14, 97, 20, 183.4, '2024-01-13 14:30:31', '2024-01-13 14:30:31', 'default_taxe', 45.83, 916.6, 55, 1100),
(518, 14, 98, 20, 183.4, '2024-01-13 14:35:58', '2024-01-13 14:35:58', 'default_taxe', 45.83, 916.6, 55, 1100),
(519, 15, 98, 500, 60, '2024-01-13 14:35:58', '2024-01-13 14:35:58', 'default_taxe', 0.58, 290, 0.7, 350),
(520, 16, 98, 500, 65, '2024-01-13 14:35:58', '2024-01-13 14:35:58', 'default_taxe', 0.67, 335, 0.8, 400),
(521, 32, 98, 2, 16.66, '2024-01-13 14:35:58', '2024-01-13 14:35:58', 'default_taxe', 41.67, 83.34, 50, 100),
(522, 33, 98, 2, 16.66, '2024-01-13 14:35:59', '2024-01-13 14:35:59', 'default_taxe', 41.67, 83.34, 50, 100),
(523, 34, 98, 2, 16.66, '2024-01-13 14:35:59', '2024-01-13 14:35:59', 'default_taxe', 41.67, 83.34, 50, 100),
(524, 35, 98, 2, 16.66, '2024-01-13 14:35:59', '2024-01-13 14:35:59', 'default_taxe', 41.67, 83.34, 50, 100),
(525, 36, 98, 2, 45, '2024-01-13 14:35:59', '2024-01-13 14:35:59', 'default_taxe', 112.5, 225, 135, 270),
(526, 37, 98, 2, 31.66, '2024-01-13 14:35:59', '2024-01-13 14:35:59', 'default_taxe', 79.17, 158.34, 95, 190),
(527, 38, 98, 2, 36.66, '2024-01-13 14:36:00', '2024-01-13 14:36:00', 'default_taxe', 91.67, 183.34, 110, 220),
(528, 9, 99, 4, 110, '2024-01-14 20:20:53', '2024-01-14 20:20:53', 'default_taxe', 137.5, 550, 165, 660),
(529, 22, 99, 10, 48.3, '2024-01-14 20:20:53', '2024-01-14 20:20:53', 'default_taxe', 24.17, 241.7, 29, 290),
(530, 32, 99, 4, 33.32, '2024-01-14 20:20:53', '2024-01-14 20:20:53', 'default_taxe', 41.67, 166.68, 50, 200),
(531, 33, 99, 4, 33.32, '2024-01-14 20:20:53', '2024-01-14 20:20:53', 'default_taxe', 41.67, 166.68, 50, 200),
(532, 34, 99, 3, 24.99, '2024-01-14 20:20:53', '2024-01-14 20:20:53', 'default_taxe', 41.67, 125.01, 50, 150),
(533, 9, 100, 5, 137.5, '2024-01-14 20:31:33', '2024-01-14 20:31:33', 'default_taxe', 137.5, 687.5, 165, 825),
(534, 14, 100, 11, 100.87, '2024-01-14 20:31:34', '2024-01-14 20:31:34', 'default_taxe', 45.83, 504.13, 55, 605),
(535, 10, 100, 10, 20, '2024-01-14 20:31:34', '2024-01-14 20:31:34', 'default_taxe', 10, 100, 12, 120),
(536, 16, 100, 100, 13, '2024-01-14 20:31:34', '2024-01-14 20:31:34', 'default_taxe', 0.67, 67, 0.8, 80),
(537, 9, 101, 8, 220, '2024-01-14 20:40:53', '2024-01-14 20:40:53', 'default_taxe', 137.5, 1100, 165, 1320),
(538, 19, 101, 20, 30, '2024-01-14 20:40:53', '2024-01-14 20:40:53', 'default_taxe', 7.5, 150, 9, 180),
(539, 18, 101, 10, 16.7, '2024-01-14 20:40:53', '2024-01-14 20:40:53', 'default_taxe', 8.33, 83.3, 10, 100),
(540, 20, 101, 10, 16.7, '2024-01-14 20:40:53', '2024-01-14 20:40:53', 'default_taxe', 8.33, 83.3, 10, 100),
(541, 17, 101, 10, 26.7, '2024-01-14 20:40:53', '2024-01-14 20:40:53', 'default_taxe', 13.33, 133.3, 16, 160),
(542, 32, 101, 20, 166.6, '2024-01-14 20:40:54', '2024-01-14 20:40:54', 'default_taxe', 41.67, 833.4, 50, 1000),
(543, 34, 101, 10, 83.3, '2024-01-14 20:40:54', '2024-01-14 20:40:54', 'default_taxe', 41.67, 416.7, 50, 500),
(544, 36, 101, 1, 22.5, '2024-01-14 20:40:54', '2024-01-14 20:40:54', 'default_taxe', 112.5, 112.5, 135, 135),
(545, 37, 101, 1, 15.83, '2024-01-14 20:40:54', '2024-01-14 20:40:54', 'default_taxe', 79.17, 79.17, 95, 95),
(546, 38, 101, 1, 18.33, '2024-01-14 20:40:54', '2024-01-14 20:40:54', 'default_taxe', 91.67, 91.67, 110, 110),
(547, 31, 102, 7, 1108.31, '2024-01-14 20:44:08', '2024-01-14 20:44:08', 'default_taxe', 791.67, 5541.69, 950, 6650),
(548, 31, 103, 7, 1108.31, '2024-01-14 20:46:52', '2024-01-14 20:46:52', 'default_taxe', 791.67, 5541.69, 950, 6650),
(549, 14, 104, 20, 183.4, '2024-01-14 20:51:30', '2024-01-14 20:51:30', 'default_taxe', 45.83, 916.6, 55, 1100),
(550, 21, 104, 100, 233, '2024-01-14 20:51:31', '2024-01-14 20:51:31', 'default_taxe', 11.67, 1167, 14, 1400),
(551, 9, 105, 4, 110, '2024-01-14 21:00:23', '2024-01-14 21:00:23', 'default_taxe', 137.5, 550, 165, 660),
(552, 21, 105, 20, 50, '2024-01-14 21:00:23', '2024-01-14 21:00:23', 'default_taxe', 12.5, 250, 15, 300),
(553, 32, 105, 10, 83.3, '2024-01-14 21:00:24', '2024-01-14 21:00:24', 'default_taxe', 41.67, 416.7, 50, 500),
(554, 33, 105, 5, 41.65, '2024-01-14 21:00:24', '2024-01-14 21:00:24', 'default_taxe', 41.67, 208.35, 50, 250),
(555, 36, 105, 5, 112.5, '2024-01-14 21:00:24', '2024-01-14 21:00:24', 'default_taxe', 112.5, 562.5, 135, 675),
(556, 14, 106, 20, 183.4, '2024-01-14 21:08:47', '2024-01-14 21:08:47', 'default_taxe', 45.83, 916.6, 55, 1100),
(557, 15, 106, 1000, 120, '2024-01-14 21:08:47', '2024-01-14 21:08:47', 'default_taxe', 0.58, 580, 0.7, 700),
(558, 16, 106, 1000, 130, '2024-01-14 21:08:47', '2024-01-14 21:08:47', 'default_taxe', 0.67, 670, 0.8, 800),
(559, 21, 106, 100, 233, '2024-01-14 21:08:48', '2024-01-14 21:08:48', 'default_taxe', 11.67, 1167, 14, 1400),
(560, 14, 107, 20, 183.4, '2024-01-14 21:12:40', '2024-01-14 21:12:40', 'default_taxe', 45.83, 916.6, 55, 1100),
(561, 9, 107, 4, 110, '2024-01-14 21:12:41', '2024-01-14 21:12:41', 'default_taxe', 137.5, 550, 165, 660),
(562, 31, 108, 1, 158.33, '2024-01-15 22:05:36', '2024-01-15 22:05:36', 'default_taxe', 791.67, 791.67, 950, 950),
(563, 31, 109, 5, 791.65, '2024-01-29 20:06:26', '2024-01-29 20:06:26', 'default_taxe', 791.67, 3958.35, 950, 4750),
(569, 9, 87, 20, 550, '2024-02-17 10:14:40', '2024-02-17 10:14:40', 'default_taxe', 137.5, 2750, 165, 3300),
(570, 21, 87, 100, 233, '2024-02-17 10:14:41', '2024-02-17 10:14:41', 'default_taxe', 11.67, 1167, 14, 1400),
(571, 36, 87, 10, 225, '2024-02-17 10:14:41', '2024-02-17 10:14:41', 'default_taxe', 112.5, 1125, 135, 1350),
(572, 37, 87, 10, 166.7, '2024-02-17 10:14:41', '2024-02-17 10:14:41', 'default_taxe', 83.33, 833.3, 100, 1000),
(573, 38, 87, 10, 183.3, '2024-02-17 10:14:41', '2024-02-17 10:14:41', 'default_taxe', 91.67, 916.7, 110, 1100),
(574, 9, 110, 20, 550, '2024-02-17 10:23:05', '2024-02-17 10:23:05', 'default_taxe', 137.5, 2750, 165, 3300),
(575, 21, 110, 100, 233, '2024-02-17 10:23:06', '2024-02-17 10:23:06', 'default_taxe', 11.67, 1167, 14, 1400),
(576, 36, 110, 10, 225, '2024-02-17 10:23:06', '2024-02-17 10:23:06', 'default_taxe', 112.5, 1125, 135, 1350),
(577, 37, 110, 10, 166.7, '2024-02-17 10:23:06', '2024-02-17 10:23:06', 'default_taxe', 83.33, 833.3, 100, 1000),
(578, 38, 110, 10, 183.3, '2024-02-17 10:23:06', '2024-02-17 10:23:06', 'default_taxe', 91.67, 916.7, 110, 1100),
(579, 39, 111, 2, 400, '2024-03-24 15:28:12', '2024-03-24 15:28:12', 'default_taxe', 1000, 2000, 1200, 2400),
(580, 9, 112, 40, 1100, '2024-04-13 00:44:47', '2024-04-13 00:44:47', 'default_taxe', 137.5, 5500, 165, 6600),
(581, 14, 112, 20, 183.4, '2024-04-13 00:44:48', '2024-04-13 00:44:48', 'default_taxe', 45.83, 916.6, 55, 1100),
(582, 21, 112, 100, 250, '2024-04-13 00:44:48', '2024-04-13 00:44:48', 'default_taxe', 12.5, 1250, 15, 1500),
(583, 16, 112, 1000, 130, '2024-04-13 00:44:48', '2024-04-13 00:44:48', 'default_taxe', 0.67, 670, 0.8, 800),
(584, 37, 112, 1, 16.67, '2024-04-13 00:44:48', '2024-04-13 00:44:48', 'default_taxe', 83.33, 83.33, 100, 100),
(592, 9, 113, 32, 880, '2024-04-14 13:26:03', '2024-04-14 13:26:03', 'default_taxe', 137.5, 4400, 165, 5280),
(593, 15, 113, 2000, 240, '2024-04-14 13:26:03', '2024-04-14 13:26:03', 'default_taxe', 0.58, 1160, 0.7, 1400),
(594, 16, 113, 500, 65, '2024-04-14 13:26:03', '2024-04-14 13:26:03', 'default_taxe', 0.67, 335, 0.8, 400),
(595, 14, 113, 20, 183.4, '2024-04-14 13:26:03', '2024-04-14 13:26:03', 'default_taxe', 45.83, 916.6, 55, 1100),
(596, 33, 113, 20, 166.6, '2024-04-14 13:26:03', '2024-04-14 13:26:03', 'default_taxe', 41.67, 833.4, 50, 1000),
(597, 21, 113, 100, 233, '2024-04-14 13:26:04', '2024-04-14 13:26:04', 'default_taxe', 11.67, 1167, 14, 1400),
(598, 19, 113, 100, 150, '2024-04-14 13:26:04', '2024-04-14 13:26:04', 'default_taxe', 7.5, 750, 9, 900),
(599, 9, 114, 40, 1100, '2024-04-14 13:34:41', '2024-04-14 13:34:41', 'default_taxe', 137.5, 5500, 165, 6600),
(600, 14, 114, 60, 550.2, '2024-04-14 13:34:41', '2024-04-14 13:34:41', 'default_taxe', 45.83, 2749.8, 55, 3300),
(601, 22, 114, 60, 300, '2024-04-14 13:34:41', '2024-04-14 13:34:41', 'default_taxe', 25, 1500, 30, 1800),
(602, 10, 114, 20, 40, '2024-04-14 13:34:41', '2024-04-14 13:34:41', 'default_taxe', 10, 200, 12, 240),
(611, 40, 118, 1, 560, '2024-04-17 10:21:38', '2024-04-17 10:21:38', 'default_taxe', 2800, 2800, 3360, 3360),
(613, 41, 119, 50, 133.5, '2024-04-28 15:42:38', '2024-04-28 15:42:38', 'default_taxe', 13.33, 666.5, 16, 800),
(618, 19, 121, 50, 83.5, '2024-05-03 16:41:53', '2024-05-03 16:41:53', 'default_taxe', 8.33, 416.5, 10, 500),
(619, 21, 122, 200, 466, '2024-07-11 20:33:18', '2024-07-11 20:33:18', 'default_taxe', 11.67, 2334, 14, 2800),
(620, 14, 122, 20, 183.4, '2024-07-11 20:33:18', '2024-07-11 20:33:18', 'default_taxe', 45.83, 916.6, 55, 1100),
(621, 22, 123, 20, 100, '2024-07-11 20:37:50', '2024-07-11 20:37:50', 'default_taxe', 25, 500, 30, 600),
(622, 21, 123, 20, 50, '2024-07-11 20:37:50', '2024-07-11 20:37:50', 'default_taxe', 12.5, 250, 15, 300),
(623, 32, 123, 10, 83.3, '2024-07-11 20:37:50', '2024-07-11 20:37:50', 'default_taxe', 41.67, 416.7, 50, 500),
(624, 33, 123, 10, 83.3, '2024-07-11 20:37:50', '2024-07-11 20:37:50', 'default_taxe', 41.67, 416.7, 50, 500),
(625, 11, 123, 20, 10, '2024-07-11 20:37:50', '2024-07-11 20:37:50', 'default_taxe', 2.5, 50, 3, 60),
(626, 32, 124, 5, 41.65, '2024-07-11 20:40:47', '2024-07-11 20:40:47', 'default_taxe', 41.67, 208.35, 50, 250),
(627, 33, 124, 5, 41.65, '2024-07-11 20:40:47', '2024-07-11 20:40:47', 'default_taxe', 41.67, 208.35, 50, 250),
(628, 9, 124, 8, 213.36, '2024-07-11 20:40:47', '2024-07-11 20:40:47', 'default_taxe', 133.33, 1066.64, 160, 1280),
(629, 16, 124, 200, 26, '2024-07-11 20:40:47', '2024-07-11 20:40:47', 'default_taxe', 0.67, 134, 0.8, 160),
(633, 22, 125, 120, 600, '2024-07-11 22:39:31', '2024-07-11 22:39:31', 'default_taxe', 25, 3000, 30, 3600),
(634, 9, 125, 16, 440, '2024-07-11 22:39:31', '2024-07-11 22:39:31', 'default_taxe', 137.5, 2200, 165, 2640),
(635, 21, 125, 100, 250, '2024-07-11 22:39:31', '2024-07-11 22:39:31', 'default_taxe', 12.5, 1250, 15, 1500),
(636, 32, 125, 22, 183.26, '2024-07-11 22:39:31', '2024-07-11 22:39:31', 'default_taxe', 41.67, 916.74, 50, 1100),
(653, 36, 120, 18, 405, '2024-07-17 09:43:19', '2024-07-17 09:43:19', 'default_taxe', 112.5, 2025, 135, 2430),
(654, 14, 120, 20, 183.4, '2024-07-17 09:43:19', '2024-07-17 09:43:19', 'default_taxe', 45.83, 916.6, 55, 1100),
(655, 22, 120, 60, 300, '2024-07-17 09:43:19', '2024-07-17 09:43:19', 'default_taxe', 25, 1500, 30, 1800),
(656, 9, 120, 40, 1100, '2024-07-17 09:43:19', '2024-07-17 09:43:19', 'default_taxe', 137.5, 5500, 165, 6600),
(657, 15, 116, 2000, 240, '2024-07-17 09:45:53', '2024-07-17 09:45:53', 'default_taxe', 0.58, 1160, 0.7, 1400),
(658, 9, 116, 40, 1100, '2024-07-17 09:45:53', '2024-07-17 09:45:53', 'default_taxe', 137.5, 5500, 165, 6600),
(659, 14, 116, 40, 366.8, '2024-07-17 09:45:53', '2024-07-17 09:45:53', 'default_taxe', 45.83, 1833.2, 55, 2200),
(660, 22, 116, 60, 300, '2024-07-17 09:45:53', '2024-07-17 09:45:53', 'default_taxe', 25, 1500, 30, 1800),
(661, 14, 115, 20, 183.4, '2024-07-17 09:47:14', '2024-07-17 09:47:14', 'default_taxe', 45.83, 916.6, 55, 1100),
(662, 22, 115, 60, 300, '2024-07-17 09:47:14', '2024-07-17 09:47:14', 'default_taxe', 25, 1500, 30, 1800),
(663, 16, 115, 2000, 260, '2024-07-17 09:47:14', '2024-07-17 09:47:14', 'default_taxe', 0.67, 1340, 0.8, 1600),
(664, 9, 115, 40, 1100, '2024-07-17 09:47:14', '2024-07-17 09:47:14', 'default_taxe', 137.5, 5500, 165, 6600),
(665, 43, 136, 10, 750, '2024-07-22 10:03:50', '2024-07-22 10:03:50', 'default_taxe', 375, 3750, 450, 4500),
(666, 9, 126, 8, 213.36, '2024-09-28 09:35:55', '2024-09-28 09:35:55', 'default_taxe', 133.33, 1066.64, 160, 1280),
(667, 16, 126, 1, 0.13, '2024-09-28 09:35:55', '2024-09-28 09:35:55', 'default_taxe', 0.67, 0.67, 0.8, 0.8),
(668, 21, 127, 20, 50, '2024-09-28 09:46:56', '2024-09-28 09:46:56', 'default_taxe', 12.5, 250, 15, 300),
(669, 32, 127, 15, 124.95, '2024-09-28 09:46:56', '2024-09-28 09:46:56', 'default_taxe', 41.67, 625.05, 50, 750),
(670, 33, 127, 15, 124.95, '2024-09-28 09:46:56', '2024-09-28 09:46:56', 'default_taxe', 41.67, 625.05, 50, 750),
(671, 34, 127, 15, 124.95, '2024-09-28 09:46:56', '2024-09-28 09:46:56', 'default_taxe', 41.67, 625.05, 50, 750),
(672, 9, 127, 2, 53.34, '2024-09-28 09:46:56', '2024-09-28 09:46:56', 'default_taxe', 133.33, 266.66, 160, 320),
(673, 16, 127, 1000, 130, '2024-09-28 09:46:56', '2024-09-28 09:46:56', 'default_taxe', 0.63, 630, 0.75, 750),
(674, 15, 127, 2000, 240, '2024-09-28 09:46:56', '2024-09-28 09:46:56', 'default_taxe', 0.58, 1160, 0.7, 1400),
(675, 22, 127, 30, 150, '2024-09-28 09:46:56', '2024-09-28 09:46:56', 'default_taxe', 25, 750, 30, 900),
(676, 10, 127, 1, 1.67, '2024-09-28 09:46:56', '2024-09-28 09:46:56', 'default_taxe', 8.33, 8.33, 10, 10),
(679, 14, 128, 40, 366.8, '2024-09-28 09:53:20', '2024-09-28 09:53:20', 'default_taxe', 45.83, 1833.2, 55, 2200),
(680, 9, 128, 8, 213.36, '2024-09-28 09:53:20', '2024-09-28 09:53:20', 'default_taxe', 133.33, 1066.64, 160, 1280),
(681, 14, 129, 80, 733.6, '2024-09-28 09:55:12', '2024-09-28 09:55:12', 'default_taxe', 45.83, 3666.4, 55, 4400),
(682, 14, 130, 40, 366.8, '2024-09-28 09:57:47', '2024-09-28 09:57:47', 'default_taxe', 45.83, 1833.2, 55, 2200),
(683, 18, 131, 20, 33.4, '2024-09-28 10:01:15', '2024-09-28 10:01:15', 'default_taxe', 8.33, 166.6, 10, 200),
(684, 15, 131, 1000, 120, '2024-09-28 10:01:15', '2024-09-28 10:01:15', 'default_taxe', 0.58, 580, 0.7, 700),
(685, 9, 131, 4, 106.68, '2024-09-28 10:01:15', '2024-09-28 10:01:15', 'default_taxe', 133.33, 533.32, 160, 640),
(686, 14, 131, 1, 9.17, '2024-09-28 10:01:15', '2024-09-28 10:01:15', 'default_taxe', 45.83, 45.83, 55, 55),
(687, 21, 132, 20, 50, '2024-09-28 10:11:18', '2024-09-28 10:11:18', 'default_taxe', 12.5, 250, 15, 300),
(688, 9, 132, 8, 213.36, '2024-09-28 10:11:18', '2024-09-28 10:11:18', 'default_taxe', 133.33, 1066.64, 160, 1280),
(689, 9, 133, 12, 320.04, '2024-09-28 10:13:57', '2024-09-28 10:13:57', 'default_taxe', 133.33, 1599.96, 160, 1920),
(690, 14, 134, 40, 366.8, '2024-09-28 10:15:24', '2024-09-28 10:15:24', 'default_taxe', 45.83, 1833.2, 55, 2200),
(691, 14, 135, 14, 128.38, '2024-09-28 10:18:22', '2024-09-28 10:18:22', 'default_taxe', 45.83, 641.62, 55, 770),
(692, 9, 135, 4, 106.68, '2024-09-28 10:18:22', '2024-09-28 10:18:22', 'default_taxe', 133.33, 533.32, 160, 640),
(693, 21, 135, 15, 37.5, '2024-09-28 10:18:22', '2024-09-28 10:18:22', 'default_taxe', 12.5, 187.5, 15, 225),
(694, 9, 137, 16, 440, '2024-09-28 10:41:53', '2024-09-28 10:41:53', 'default_taxe', 137.5, 2200, 165, 2640),
(695, 21, 137, 20, 50, '2024-09-28 10:41:53', '2024-09-28 10:41:53', 'default_taxe', 12.5, 250, 15, 300),
(696, 22, 137, 30, 150, '2024-09-28 10:41:53', '2024-09-28 10:41:53', 'default_taxe', 25, 750, 30, 900),
(697, 32, 137, 5, 41.65, '2024-09-28 10:41:53', '2024-09-28 10:41:53', 'default_taxe', 41.67, 20.85, 50, 250),
(698, 33, 137, 3, 24.99, '2024-09-28 10:41:53', '2024-09-28 10:41:53', 'default_taxe', 41.67, 125.01, 50, 150),
(699, 15, 137, 1000, 120, '2024-09-28 10:41:53', '2024-09-28 10:41:53', 'default_taxe', 0.58, 580, 0.7, 700),
(700, 42, 137, 1, 10, '2024-09-28 10:41:53', '2024-09-28 10:41:53', 'default_taxe', 50, 50, 60, 60),
(702, 9, 138, 4, 106.68, '2024-09-28 14:27:36', '2024-09-28 14:27:36', 'default_taxe', 133.33, 533.32, 160, 640),
(703, 14, 139, 21, 192.57, '2024-09-28 14:50:04', '2024-09-28 14:50:04', 'default_taxe', 45.83, 962.43, 55, 1155),
(704, 9, 140, 8, 213.36, '2024-09-28 14:53:11', '2024-09-28 14:53:11', 'default_taxe', 133.33, 1066.64, 160, 1280),
(705, 16, 140, 1000, 130, '2024-09-28 14:53:11', '2024-09-28 14:53:11', 'default_taxe', 0.63, 630, 0.75, 750),
(706, 10, 140, 6, 10.02, '2024-09-28 14:53:11', '2024-09-28 14:53:11', 'default_taxe', 8.33, 49.98, 10, 60),
(707, 9, 141, 8, 213.36, '2024-09-28 14:56:16', '2024-09-28 14:56:16', 'default_taxe', 133.33, 1066.64, 160, 1280),
(708, 14, 141, 1, 9.17, '2024-09-28 14:56:16', '2024-09-28 14:56:16', 'default_taxe', 45.83, 45.83, 55, 55),
(709, 32, 142, 10, 83.3, '2024-09-28 14:58:55', '2024-09-28 14:58:55', 'default_taxe', 41.67, 416.7, 50, 500),
(710, 33, 142, 10, 83.3, '2024-09-28 14:58:55', '2024-09-28 14:58:55', 'default_taxe', 41.67, 416.7, 50, 500),
(711, 14, 142, 40, 366.8, '2024-09-28 14:58:55', '2024-09-28 14:58:55', 'default_taxe', 45.83, 1833.2, 55, 2200),
(712, 14, 143, 60, 570, '2024-09-28 15:07:53', '2024-09-28 15:07:53', 'default_taxe', 47.5, 2850, 57, 3420),
(713, 42, 143, 20, 206.6, '2024-09-28 15:07:53', '2024-09-28 15:07:53', 'default_taxe', 51.67, 1033.4, 62, 1240),
(714, 21, 143, 100, 250, '2024-09-28 15:07:53', '2024-09-28 15:07:53', 'default_taxe', 12.5, 1250, 15, 1500),
(715, 14, 144, 40, 366.8, '2024-09-28 15:11:17', '2024-09-28 15:11:17', 'default_taxe', 45.83, 1833.2, 55, 2200),
(716, 16, 144, 1000, 130, '2024-09-28 15:11:17', '2024-09-28 15:11:17', 'default_taxe', 0.63, 630, 0.75, 750),
(717, 34, 144, 10, 83.3, '2024-09-28 15:11:17', '2024-09-28 15:11:17', 'default_taxe', 41.67, 416.7, 50, 500),
(718, 14, 145, 40, 366.8, '2024-09-28 15:13:06', '2024-09-28 15:13:06', 'default_taxe', 45.83, 1833.2, 55, 2200),
(719, 14, 146, 20, 183.4, '2024-09-28 15:14:53', '2024-09-28 15:14:53', 'default_taxe', 45.83, 916.6, 55, 1100),
(720, 9, 146, 4, 106.68, '2024-09-28 15:14:53', '2024-09-28 15:14:53', 'default_taxe', 133.33, 533.32, 160, 640),
(721, 14, 147, 20, 183.4, '2024-09-28 15:19:13', '2024-09-28 15:19:13', 'default_taxe', 45.83, 916.6, 55, 1100),
(722, 9, 147, 8, 213.36, '2024-09-28 15:19:13', '2024-09-28 15:19:13', 'default_taxe', 133.33, 1066.64, 160, 1280),
(723, 19, 147, 20, 30, '2024-09-28 15:19:13', '2024-09-28 15:19:13', 'default_taxe', 7.5, 150, 9, 180),
(724, 15, 147, 1000, 120, '2024-09-28 15:19:13', '2024-09-28 15:19:13', 'default_taxe', 0.58, 580, 0.7, 700),
(725, 16, 147, 1000, 130, '2024-09-28 15:19:13', '2024-09-28 15:19:13', 'default_taxe', 0.63, 630, 0.75, 750),
(726, 34, 147, 10, 83.3, '2024-09-28 15:19:13', '2024-09-28 15:19:13', 'default_taxe', 41.67, 416.7, 50, 500),
(727, 14, 148, 80, 733.6, '2024-09-28 15:21:31', '2024-09-28 15:21:31', 'default_taxe', 45.83, 3666.4, 55, 4400),
(728, 42, 149, 6, 60, '2024-09-28 15:23:58', '2024-09-28 15:23:58', 'default_taxe', 50, 300, 60, 360),
(729, 9, 149, 8, 213.36, '2024-09-28 15:23:58', '2024-09-28 15:23:58', 'default_taxe', 133.33, 1066.64, 160, 1280),
(733, 14, 151, 80, 733.6, '2024-09-28 15:31:14', '2024-09-28 15:31:14', 'default_taxe', 45.83, 3666.4, 55, 4400),
(734, 42, 151, 20, 200, '2024-09-28 15:31:14', '2024-09-28 15:31:14', 'default_taxe', 50, 1000, 60, 1200),
(738, 9, 152, 8, 213.36, '2024-09-28 15:34:12', '2024-09-28 15:34:12', 'default_taxe', 133.33, 1066.64, 160, 1280),
(739, 16, 152, 1000, 130, '2024-09-28 15:34:12', '2024-09-28 15:34:12', 'default_taxe', 0.63, 630, 0.75, 750),
(740, 15, 152, 1000, 120, '2024-09-28 15:34:12', '2024-09-28 15:34:12', 'default_taxe', 0.58, 580, 0.7, 700),
(753, 48, 165, 5, 183.35, '2024-10-02 16:33:55', '2024-10-02 16:33:55', 'default_taxe', 183.33, 916.65, 220, 1100),
(754, 47, 165, 5, 170.85, '2024-10-02 16:33:55', '2024-10-02 16:33:55', 'default_taxe', 170.83, 854.15, 205, 1025),
(755, 14, 153, 20, 183.4, '2024-10-06 19:51:23', '2024-10-06 19:51:23', 'default_taxe', 45.83, 916.6, 55, 1100),
(756, 21, 153, 10, 25, '2024-10-06 19:51:23', '2024-10-06 19:51:23', 'default_taxe', 12.5, 125, 15, 150),
(757, 9, 154, 8, 213.36, '2024-10-06 19:53:13', '2024-10-06 19:53:13', 'default_taxe', 133.33, 1066.64, 160, 1280),
(758, 14, 154, 20, 183.4, '2024-10-06 19:53:13', '2024-10-06 19:53:13', 'default_taxe', 45.83, 916.6, 55, 1100),
(759, 9, 155, 10, 266.7, '2024-10-06 20:00:35', '2024-10-06 20:00:35', 'default_taxe', 133.33, 1333.3, 160, 1600),
(760, 9, 156, 8, 213.36, '2024-10-06 20:04:23', '2024-10-06 20:04:23', 'default_taxe', 133.33, 1066.64, 160, 1280),
(761, 14, 156, 20, 183.4, '2024-10-06 20:04:23', '2024-10-06 20:04:23', 'default_taxe', 45.83, 916.6, 55, 1100),
(762, 9, 157, 8, 213.36, '2024-10-06 20:07:22', '2024-10-06 20:07:22', 'default_taxe', 133.33, 1066.64, 160, 1280),
(763, 14, 157, 20, 183.4, '2024-10-06 20:07:22', '2024-10-06 20:07:22', 'default_taxe', 45.83, 916.6, 55, 1100),
(764, 15, 157, 1000, 120, '2024-10-06 20:07:22', '2024-10-06 20:07:22', 'default_taxe', 0.58, 580, 0.7, 700),
(765, 14, 158, 60, 550.2, '2024-10-06 20:12:06', '2024-10-06 20:12:06', 'default_taxe', 45.83, 2749.8, 55, 3300),
(766, 21, 158, 5, 12.5, '2024-10-06 20:12:06', '2024-10-06 20:12:06', 'default_taxe', 12.5, 62.5, 15, 75),
(767, 14, 159, 40, 366.8, '2024-10-06 20:21:13', '2024-10-06 20:21:13', 'default_taxe', 45.83, 1833.2, 55, 2200),
(768, 9, 160, 8, 213.36, '2024-10-06 20:25:23', '2024-10-06 20:25:23', 'default_taxe', 133.33, 1066.64, 160, 1280),
(769, 38, 160, 1, 18.33, '2024-10-06 20:25:23', '2024-10-06 20:25:23', 'default_taxe', 91.67, 91.67, 110, 110),
(770, 37, 160, 1, 16.67, '2024-10-06 20:25:23', '2024-10-06 20:25:23', 'default_taxe', 83.33, 83.33, 100, 100),
(771, 14, 160, 10, 91.7, '2024-10-06 20:25:23', '2024-10-06 20:25:23', 'default_taxe', 45.83, 458.3, 55, 550),
(774, 42, 161, 10, 91.7, '2024-10-06 20:28:50', '2024-10-06 20:28:50', 'default_taxe', 45.83, 458.3, 55, 550),
(775, 14, 161, 20, 183.4, '2024-10-06 20:28:50', '2024-10-06 20:28:50', 'default_taxe', 45.83, 916.6, 55, 1100),
(777, 9, 163, 8, 213.36, '2024-10-06 20:33:53', '2024-10-06 20:33:53', 'default_taxe', 133.33, 1066.64, 160, 1280),
(778, 16, 163, 2000, 260, '2024-10-06 20:33:53', '2024-10-06 20:33:53', 'default_taxe', 0.63, 1260, 0.75, 1500),
(779, 19, 164, 30, 45, '2024-10-06 20:38:40', '2024-10-06 20:38:40', 'default_taxe', 7.5, 225, 9, 270),
(780, 9, 164, 4, 106.68, '2024-10-06 20:38:40', '2024-10-06 20:38:40', 'default_taxe', 133.33, 533.32, 160, 640),
(781, 14, 164, 20, 183.4, '2024-10-06 20:38:40', '2024-10-06 20:38:40', 'default_taxe', 45.83, 916.6, 55, 1100),
(782, 45, 164, 2, 50, '2024-10-06 20:38:40', '2024-10-06 20:38:40', 'default_taxe', 125, 250, 150, 300),
(783, 44, 162, 2, 650, '2024-10-23 16:02:22', '2024-10-23 16:02:22', 'default_taxe', 1625, 3250, 1950, 3900),
(784, 49, 166, 24, 240, '2024-11-11 11:45:31', '2024-11-11 11:45:31', 'default_taxe', 50, 1200, 60, 1440),
(786, 19, 167, 200, 300, '2025-01-15 08:08:53', '2025-01-15 08:08:53', 'default_taxe', 7.5, 1500, 9, 1800),
(787, 32, 168, 10, 83.3, '2025-01-15 10:34:49', '2025-01-15 10:34:49', 'default_taxe', 41.67, 416.7, 50, 500),
(788, 33, 168, 10, 83.3, '2025-01-15 10:34:49', '2025-01-15 10:34:49', 'default_taxe', 41.67, 416.7, 50, 500),
(789, 34, 168, 10, 83.3, '2025-01-15 10:34:49', '2025-01-15 10:34:49', 'default_taxe', 41.67, 416.7, 50, 500),
(790, 9, 168, 8, 200, '2025-01-15 10:34:49', '2025-01-15 10:34:49', 'default_taxe', 125, 1000, 150, 1200),
(791, 45, 168, 1, 25, '2025-01-15 10:34:49', '2025-01-15 10:34:49', 'default_taxe', 125, 125, 150, 150),
(792, 37, 169, 10, 183.3, '2025-01-15 10:46:04', '2025-01-15 10:46:04', 'default_taxe', 91.67, 916.7, 110, 1100),
(793, 38, 169, 10, 200, '2025-01-15 10:46:04', '2025-01-15 10:46:04', 'default_taxe', 100, 1000, 120, 1200),
(794, 18, 169, 100, 167, '2025-01-15 10:46:04', '2025-01-15 10:46:04', 'default_taxe', 8.33, 833, 10, 1000),
(795, 19, 169, 100, 150, '2025-01-15 10:46:04', '2025-01-15 10:46:04', 'default_taxe', 7.5, 750, 9, 900),
(796, 9, 169, 24, 640.08, '2025-01-15 10:46:04', '2025-01-15 10:46:04', 'default_taxe', 133.33, 3199.92, 160, 3840),
(797, 16, 169, 3000, 390, '2025-01-15 10:46:04', '2025-01-15 10:46:04', 'default_taxe', 0.63, 1890, 0.75, 2250),
(799, 16, 170, 2000, 260, '2025-01-15 11:04:06', '2025-01-15 11:04:06', 'default_taxe', 0.63, 1260, 0.75, 1500),
(800, 22, 170, 20, 100, '2025-01-15 11:04:06', '2025-01-15 11:04:06', 'default_taxe', 25, 500, 30, 600),
(801, 9, 171, 8, 200, '2025-01-15 11:53:28', '2025-01-15 11:53:28', 'default_taxe', 125, 1000, 150, 1200),
(802, 16, 171, 2000, 260, '2025-01-15 11:53:28', '2025-01-15 11:53:28', 'default_taxe', 0.63, 1260, 0.75, 1500),
(803, 14, 172, 60, 550.2, '2025-01-15 11:59:00', '2025-01-15 11:59:00', 'default_taxe', 45.83, 2749.8, 55, 3300),
(804, 9, 172, 8, 200, '2025-01-15 11:59:00', '2025-01-15 11:59:00', 'default_taxe', 125, 1000, 150, 1200),
(805, 10, 172, 20, 33.4, '2025-01-15 11:59:00', '2025-01-15 11:59:00', 'default_taxe', 8.33, 166.6, 10, 200),
(806, 14, 173, 20, 183.4, '2025-01-15 12:05:17', '2025-01-15 12:05:17', 'default_taxe', 45.83, 916.6, 55, 1100),
(807, 9, 173, 8, 200, '2025-01-15 12:05:17', '2025-01-15 12:05:17', 'default_taxe', 125, 1000, 150, 1200),
(809, 42, 175, 9, 90, '2025-02-03 12:05:11', '2025-02-03 12:05:11', 'default_taxe', 50, 450, 60, 540),
(810, 19, 175, 30, 45, '2025-02-03 12:05:11', '2025-02-03 12:05:11', 'default_taxe', 7.5, 225, 9, 270),
(811, 31, 176, 2, 300, '2025-02-16 23:28:54', '2025-02-16 23:28:54', 'default_taxe', 750, 1500, 900, 1800),
(812, 30, 176, 30, 249.9, '2025-02-16 23:28:54', '2025-02-16 23:28:54', 'default_taxe', 41.67, 1250.1, 50, 1500),
(813, 42, 176, 20, 206.6, '2025-02-16 23:28:54', '2025-02-16 23:28:54', 'default_taxe', 51.67, 1033.4, 62, 1240),
(822, 50, 177, 6, 550.02, '2025-02-21 10:21:49', '2025-02-21 10:21:49', 'default_taxe', 458.33, 2749.98, 550, 3300),
(823, 51, 181, 1, 2300, '2025-02-24 16:52:49', '2025-02-24 16:52:49', 'default_taxe', 11500, 11500, 13800, 13800),
(824, 42, 178, 40, 333.2, '2025-02-25 10:33:03', '2025-02-25 10:33:03', 'default_taxe', 41.67, 1666.8, 50, 2000);
INSERT INTO `sales_products` (`id`, `product_id`, `sale_id`, `quantity`, `taxe`, `created_at`, `updated_at`, `taxe_type`, `price_ht`, `price_total_ht`, `price_ttc`, `price_total_ttc`) VALUES
(825, 31, 178, 1, 158.33, '2025-02-25 10:33:03', '2025-02-25 10:33:03', 'default_taxe', 791.67, 791.67, 950, 950),
(826, 21, 178, 100, 200, '2025-02-25 10:33:03', '2025-02-25 10:33:03', 'default_taxe', 10, 1000, 12, 1200),
(828, 10, 180, 20, 50, '2025-02-25 12:16:47', '2025-02-25 12:16:47', 'default_taxe', 12.5, 250, 15, 300),
(829, 46, 180, 20, 33.4, '2025-02-25 12:16:47', '2025-02-25 12:16:47', 'default_taxe', 8.33, 166.6, 10, 200),
(830, 30, 180, 30, 300, '2025-02-25 12:16:47', '2025-02-25 12:16:47', 'default_taxe', 50, 1500, 60, 1800),
(832, 14, 179, 8, 66.64, '2025-03-03 14:20:01', '2025-03-03 14:20:01', 'default_taxe', 41.67, 333.36, 50, 400),
(833, 43, 174, 10, 750, '2025-03-12 13:17:28', '2025-03-12 13:17:28', 'default_taxe', 375, 3750, 450, 4500),
(834, 22, 150, 60, 300, '2025-03-18 15:58:57', '2025-03-18 15:58:57', 'default_taxe', 25, 1500, 30, 1800),
(835, 14, 150, 40, 380, '2025-03-18 15:58:57', '2025-03-18 15:58:57', 'default_taxe', 47.5, 1900, 57, 2280),
(836, 42, 150, 20, 206.6, '2025-03-18 15:58:57', '2025-03-18 15:58:57', 'default_taxe', 51.67, 1033.4, 62, 1240),
(837, 49, 182, 24, 240, '2025-04-02 10:43:30', '2025-04-02 10:43:30', 'default_taxe', 50, 1200, 60, 1440);

-- --------------------------------------------------------

--
-- Structure de la table `sales_status`
--

CREATE TABLE `sales_status` (
  `id` int(11) NOT NULL,
  `label` varchar(150) NOT NULL,
  `icon` varchar(100) NOT NULL,
  `name` varchar(255) NOT NULL,
  `color` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `sales_status`
--

INSERT INTO `sales_status` (`id`, `label`, `icon`, `name`, `color`) VALUES
(1, 'En attente paiement', '', 'pending', NULL),
(2, 'Payée', '', 'paid', NULL),
(3, 'Créée', '', 'created', NULL),
(4, 'Envoyée', '', 'sent', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `setting`
--

CREATE TABLE `setting` (
  `id` int(11) NOT NULL,
  `logo` varchar(100) NOT NULL,
  `logomin` varchar(100) NOT NULL,
  `currency` varchar(5) NOT NULL,
  `signaturepath` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `agent`
--
ALTER TABLE `agent`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UNIQ_268B9C9DF85E0677` (`username`);

--
-- Index pour la table `bl_head`
--
ALTER TABLE `bl_head`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_C2873C099395C3F3` (`customer_id`);

--
-- Index pour la table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `distributor`
--
ALTER TABLE `distributor`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `doctrine_migration_versions`
--
ALTER TABLE `doctrine_migration_versions`
  ADD PRIMARY KEY (`version`);

--
-- Index pour la table `expenditure`
--
ALTER TABLE `expenditure`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_B3BA5A5A2D863A58` (`distributor_id`);

--
-- Index pour la table `rate_type`
--
ALTER TABLE `rate_type`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UNIQ_6B81704469BF9101` (`bl_head_id`),
  ADD KEY `IDX_6B8170449395C3F3` (`customer_id`),
  ADD KEY `IDX_6B8170446BF700BD` (`status_id`);

--
-- Index pour la table `sales_products`
--
ALTER TABLE `sales_products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_FE06C27E4584665A` (`product_id`),
  ADD KEY `IDX_FE06C27E4A7E4868` (`sale_id`);

--
-- Index pour la table `sales_status`
--
ALTER TABLE `sales_status`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `setting`
--
ALTER TABLE `setting`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `agent`
--
ALTER TABLE `agent`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT pour la table `bl_head`
--
ALTER TABLE `bl_head`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=68;

--
-- AUTO_INCREMENT pour la table `distributor`
--
ALTER TABLE `distributor`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT pour la table `expenditure`
--
ALTER TABLE `expenditure`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT pour la table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT pour la table `rate_type`
--
ALTER TABLE `rate_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `sales`
--
ALTER TABLE `sales`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=183;

--
-- AUTO_INCREMENT pour la table `sales_products`
--
ALTER TABLE `sales_products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=838;

--
-- AUTO_INCREMENT pour la table `sales_status`
--
ALTER TABLE `sales_status`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `setting`
--
ALTER TABLE `setting`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `bl_head`
--
ALTER TABLE `bl_head`
  ADD CONSTRAINT `FK_C2873C099395C3F3` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`);

--
-- Contraintes pour la table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `FK_B3BA5A5A2D863A58` FOREIGN KEY (`distributor_id`) REFERENCES `distributor` (`id`);

--
-- Contraintes pour la table `sales`
--
ALTER TABLE `sales`
  ADD CONSTRAINT `FK_6B81704469BF9101` FOREIGN KEY (`bl_head_id`) REFERENCES `bl_head` (`id`),
  ADD CONSTRAINT `FK_6B8170446BF700BD` FOREIGN KEY (`status_id`) REFERENCES `sales_status` (`id`),
  ADD CONSTRAINT `FK_6B8170449395C3F3` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`);

--
-- Contraintes pour la table `sales_products`
--
ALTER TABLE `sales_products`
  ADD CONSTRAINT `FK_FE06C27E4584665A` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `FK_FE06C27E4A7E4868` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
