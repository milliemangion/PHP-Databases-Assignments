-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 18, 2026 at 01:49 PM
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
-- Database: `sortly`
--

-- --------------------------------------------------------

--
-- Table structure for table `centre_accepted_categories`
--

CREATE TABLE `centre_accepted_categories` (
  `centre_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `centre_accepted_categories`
--

INSERT INTO `centre_accepted_categories` (`centre_id`, `category_id`) VALUES
(1, 2),
(1, 4),
(2, 2),
(2, 4),
(3, 2),
(3, 4),
(4, 2),
(4, 4),
(5, 2),
(5, 4),
(6, 2),
(6, 4);

-- --------------------------------------------------------

--
-- Table structure for table `centre_opening_hours`
--

CREATE TABLE `centre_opening_hours` (
  `hours_id` int(11) NOT NULL,
  `centre_id` int(11) NOT NULL,
  `weekday` tinyint(4) NOT NULL,
  `opens_at` time DEFAULT NULL,
  `closes_at` time DEFAULT NULL,
  `is_closed` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `centre_opening_hours`
--

INSERT INTO `centre_opening_hours` (`hours_id`, `centre_id`, `weekday`, `opens_at`, `closes_at`, `is_closed`) VALUES
(1, 1, 1, '07:30:00', '17:30:00', 0),
(2, 3, 1, '07:30:00', '17:30:00', 0),
(3, 2, 1, '07:30:00', '17:30:00', 0),
(4, 5, 1, '07:30:00', '17:30:00', 0),
(5, 4, 1, '07:30:00', '17:30:00', 0),
(6, 6, 1, '07:30:00', '17:30:00', 0),
(7, 1, 2, '07:30:00', '17:30:00', 0),
(8, 3, 2, '07:30:00', '17:30:00', 0),
(9, 2, 2, '07:30:00', '17:30:00', 0),
(10, 5, 2, '07:30:00', '17:30:00', 0),
(11, 4, 2, '07:30:00', '17:30:00', 0),
(12, 6, 2, '07:30:00', '17:30:00', 0),
(13, 1, 3, '07:30:00', '17:30:00', 0),
(14, 3, 3, '07:30:00', '17:30:00', 0),
(15, 2, 3, '07:30:00', '17:30:00', 0),
(16, 5, 3, '07:30:00', '17:30:00', 0),
(17, 4, 3, '07:30:00', '17:30:00', 0),
(18, 6, 3, '07:30:00', '17:30:00', 0),
(19, 1, 4, '07:30:00', '17:30:00', 0),
(20, 3, 4, '07:30:00', '17:30:00', 0),
(21, 2, 4, '07:30:00', '17:30:00', 0),
(22, 5, 4, '07:30:00', '17:30:00', 0),
(23, 4, 4, '07:30:00', '17:30:00', 0),
(24, 6, 4, '07:30:00', '17:30:00', 0),
(25, 1, 5, '07:30:00', '17:30:00', 0),
(26, 3, 5, '07:30:00', '17:30:00', 0),
(27, 2, 5, '07:30:00', '17:30:00', 0),
(28, 5, 5, '07:30:00', '17:30:00', 0),
(29, 4, 5, '07:30:00', '17:30:00', 0),
(30, 6, 5, '07:30:00', '17:30:00', 0),
(31, 1, 6, '07:30:00', '17:30:00', 0),
(32, 3, 6, '07:30:00', '17:30:00', 0),
(33, 2, 6, '07:30:00', '17:30:00', 0),
(34, 5, 6, '07:30:00', '17:30:00', 0),
(35, 4, 6, '07:30:00', '17:30:00', 0),
(36, 6, 6, '07:30:00', '17:30:00', 0),
(37, 1, 7, '07:30:00', '17:30:00', 0),
(38, 3, 7, '07:30:00', '17:30:00', 0),
(39, 2, 7, '07:30:00', '17:30:00', 0),
(40, 5, 7, '07:30:00', '17:30:00', 0),
(41, 4, 7, '07:30:00', '17:30:00', 0),
(42, 6, 7, '07:30:00', '17:30:00', 0);

-- --------------------------------------------------------

--
-- Table structure for table `collection_date_overrides`
--

CREATE TABLE `collection_date_overrides` (
  `override_id` int(11) NOT NULL,
  `schedule_id` int(11) NOT NULL,
  `override_date` date NOT NULL,
  `is_cancelled` tinyint(1) NOT NULL DEFAULT 0,
  `notes` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `collection_schedules`
--

CREATE TABLE `collection_schedules` (
  `schedule_id` int(11) NOT NULL,
  `locality_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `weekday` tinyint(4) NOT NULL,
  `week_of_month` tinyint(4) DEFAULT NULL,
  `collection_time` time DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `collection_schedules`
--

INSERT INTO `collection_schedules` (`schedule_id`, `locality_id`, `category_id`, `weekday`, `week_of_month`, `collection_time`, `active`) VALUES
(1, 3, 4, 5, 1, NULL, 1),
(2, 3, 4, 5, 3, NULL, 1),
(3, 6, 1, 1, NULL, NULL, 1),
(4, 6, 3, 2, NULL, NULL, 1),
(5, 6, 1, 3, NULL, NULL, 1),
(6, 6, 2, 4, NULL, NULL, 1),
(7, 6, 1, 5, NULL, NULL, 1),
(8, 6, 3, 6, NULL, NULL, 1),
(9, 6, 4, 5, 1, NULL, 1),
(10, 6, 4, 5, 3, NULL, 1),
(11, 7, 1, 1, NULL, NULL, 1),
(12, 7, 3, 2, NULL, NULL, 1),
(13, 7, 1, 3, NULL, NULL, 1),
(14, 7, 2, 4, NULL, NULL, 1),
(15, 7, 1, 5, NULL, NULL, 1),
(16, 7, 3, 6, NULL, NULL, 1),
(17, 7, 4, 5, 1, NULL, 1),
(18, 7, 4, 5, 3, NULL, 1),
(19, 8, 1, 1, NULL, NULL, 1),
(20, 8, 3, 2, NULL, NULL, 1),
(21, 8, 1, 3, NULL, NULL, 1),
(22, 8, 2, 4, NULL, NULL, 1),
(23, 8, 1, 5, NULL, NULL, 1),
(24, 8, 3, 6, NULL, NULL, 1),
(25, 8, 4, 5, 1, NULL, 1),
(26, 8, 4, 5, 3, NULL, 1),
(27, 9, 1, 1, NULL, NULL, 1),
(28, 9, 3, 2, NULL, NULL, 1),
(29, 9, 1, 3, NULL, NULL, 1),
(30, 9, 2, 4, NULL, NULL, 1),
(31, 9, 1, 5, NULL, NULL, 1),
(32, 9, 3, 6, NULL, NULL, 1),
(33, 9, 4, 5, 1, NULL, 1),
(34, 9, 4, 5, 3, NULL, 1),
(35, 10, 1, 1, NULL, NULL, 1),
(36, 10, 3, 2, NULL, NULL, 1),
(37, 10, 1, 3, NULL, NULL, 1),
(38, 10, 2, 4, NULL, NULL, 1),
(39, 10, 1, 5, NULL, NULL, 1),
(40, 10, 3, 6, NULL, NULL, 1),
(41, 10, 4, 5, 1, NULL, 1),
(42, 10, 4, 5, 3, NULL, 1),
(43, 11, 1, 1, NULL, NULL, 1),
(44, 11, 3, 2, NULL, NULL, 1),
(45, 11, 1, 3, NULL, NULL, 1),
(46, 11, 2, 4, NULL, NULL, 1),
(47, 11, 1, 5, NULL, NULL, 1),
(48, 11, 3, 6, NULL, NULL, 1),
(49, 11, 4, 5, 1, NULL, 1),
(50, 11, 4, 5, 3, NULL, 1),
(51, 12, 1, 1, NULL, NULL, 1),
(52, 12, 3, 2, NULL, NULL, 1),
(53, 12, 1, 3, NULL, NULL, 1),
(54, 12, 2, 4, NULL, NULL, 1),
(55, 12, 1, 5, NULL, NULL, 1),
(56, 12, 3, 6, NULL, NULL, 1),
(57, 12, 4, 5, 1, NULL, 1),
(58, 12, 4, 5, 3, NULL, 1),
(59, 13, 1, 1, NULL, NULL, 1),
(60, 13, 3, 2, NULL, NULL, 1),
(61, 13, 1, 3, NULL, NULL, 1),
(62, 13, 2, 4, NULL, NULL, 1),
(63, 13, 1, 5, NULL, NULL, 1),
(64, 13, 3, 6, NULL, NULL, 1),
(65, 13, 4, 5, 1, NULL, 1),
(66, 13, 4, 5, 3, NULL, 1),
(67, 14, 1, 1, NULL, NULL, 1),
(68, 14, 3, 2, NULL, NULL, 1),
(69, 14, 1, 3, NULL, NULL, 1),
(70, 14, 2, 4, NULL, NULL, 1),
(71, 14, 1, 5, NULL, NULL, 1),
(72, 14, 3, 6, NULL, NULL, 1),
(73, 14, 4, 5, 1, NULL, 1),
(74, 14, 4, 5, 3, NULL, 1),
(75, 55, 1, 1, NULL, NULL, 1),
(76, 55, 3, 2, NULL, NULL, 1),
(77, 55, 1, 3, NULL, NULL, 1),
(78, 55, 2, 4, NULL, NULL, 1),
(79, 55, 1, 5, NULL, NULL, 1),
(80, 55, 3, 6, NULL, NULL, 1),
(81, 55, 4, 5, 1, NULL, 1),
(82, 55, 4, 5, 3, NULL, 1),
(83, 56, 1, 1, NULL, NULL, 1),
(84, 56, 3, 2, NULL, NULL, 1),
(85, 56, 1, 3, NULL, NULL, 1),
(86, 56, 2, 4, NULL, NULL, 1),
(87, 56, 1, 5, NULL, NULL, 1),
(88, 56, 3, 6, NULL, NULL, 1),
(89, 56, 4, 5, 1, NULL, 1),
(90, 56, 4, 5, 3, NULL, 1),
(91, 57, 1, 1, NULL, NULL, 1),
(92, 57, 3, 2, NULL, NULL, 1),
(93, 57, 1, 3, NULL, NULL, 1),
(94, 57, 2, 4, NULL, NULL, 1),
(95, 57, 1, 5, NULL, NULL, 1),
(96, 57, 3, 6, NULL, NULL, 1),
(97, 57, 4, 5, 1, NULL, 1),
(98, 57, 4, 5, 3, NULL, 1),
(99, 15, 1, 1, NULL, NULL, 1),
(100, 15, 3, 2, NULL, NULL, 1),
(101, 15, 1, 3, NULL, NULL, 1),
(102, 15, 2, 4, NULL, NULL, 1),
(103, 15, 1, 5, NULL, NULL, 1),
(104, 15, 3, 6, NULL, NULL, 1),
(105, 15, 4, 5, 1, NULL, 1),
(106, 15, 4, 5, 3, NULL, 1),
(107, 58, 1, 1, NULL, NULL, 1),
(108, 58, 3, 2, NULL, NULL, 1),
(109, 58, 1, 3, NULL, NULL, 1),
(110, 58, 2, 4, NULL, NULL, 1),
(111, 58, 1, 5, NULL, NULL, 1),
(112, 58, 3, 6, NULL, NULL, 1),
(113, 58, 4, 5, 1, NULL, 1),
(114, 58, 4, 5, 3, NULL, 1),
(115, 16, 1, 1, NULL, NULL, 1),
(116, 16, 3, 2, NULL, NULL, 1),
(117, 16, 1, 3, NULL, NULL, 1),
(118, 16, 2, 4, NULL, NULL, 1),
(119, 16, 1, 5, NULL, NULL, 1),
(120, 16, 3, 6, NULL, NULL, 1),
(121, 16, 4, 5, 1, NULL, 1),
(122, 16, 4, 5, 3, NULL, 1),
(123, 17, 1, 1, NULL, NULL, 1),
(124, 17, 3, 2, NULL, NULL, 1),
(125, 17, 1, 3, NULL, NULL, 1),
(126, 17, 2, 4, NULL, NULL, 1),
(127, 17, 1, 5, NULL, NULL, 1),
(128, 17, 3, 6, NULL, NULL, 1),
(129, 17, 4, 5, 1, NULL, 1),
(130, 17, 4, 5, 3, NULL, 1),
(131, 18, 1, 1, NULL, NULL, 1),
(132, 18, 3, 2, NULL, NULL, 1),
(133, 18, 1, 3, NULL, NULL, 1),
(134, 18, 2, 4, NULL, NULL, 1),
(135, 18, 1, 5, NULL, NULL, 1),
(136, 18, 3, 6, NULL, NULL, 1),
(137, 18, 4, 5, 1, NULL, 1),
(138, 18, 4, 5, 3, NULL, 1),
(139, 3, 1, 1, NULL, NULL, 1),
(140, 3, 3, 2, NULL, NULL, 1),
(141, 3, 1, 3, NULL, NULL, 1),
(142, 3, 2, 4, NULL, NULL, 1),
(143, 3, 1, 5, NULL, NULL, 1),
(144, 3, 3, 6, NULL, NULL, 1),
(145, 19, 1, 1, NULL, NULL, 1),
(146, 19, 3, 2, NULL, NULL, 1),
(147, 19, 1, 3, NULL, NULL, 1),
(148, 19, 2, 4, NULL, NULL, 1),
(149, 19, 1, 5, NULL, NULL, 1),
(150, 19, 3, 6, NULL, NULL, 1),
(151, 19, 4, 5, 1, NULL, 1),
(152, 19, 4, 5, 3, NULL, 1),
(153, 20, 1, 1, NULL, NULL, 1),
(154, 20, 3, 2, NULL, NULL, 1),
(155, 20, 1, 3, NULL, NULL, 1),
(156, 20, 2, 4, NULL, NULL, 1),
(157, 20, 1, 5, NULL, NULL, 1),
(158, 20, 3, 6, NULL, NULL, 1),
(159, 20, 4, 5, 1, NULL, 1),
(160, 20, 4, 5, 3, NULL, 1),
(161, 21, 1, 1, NULL, NULL, 1),
(162, 21, 3, 2, NULL, NULL, 1),
(163, 21, 1, 3, NULL, NULL, 1),
(164, 21, 2, 4, NULL, NULL, 1),
(165, 21, 1, 5, NULL, NULL, 1),
(166, 21, 3, 6, NULL, NULL, 1),
(167, 21, 4, 5, 1, NULL, 1),
(168, 21, 4, 5, 3, NULL, 1),
(169, 59, 1, 1, NULL, NULL, 1),
(170, 59, 3, 2, NULL, NULL, 1),
(171, 59, 1, 3, NULL, NULL, 1),
(172, 59, 2, 4, NULL, NULL, 1),
(173, 59, 1, 5, NULL, NULL, 1),
(174, 59, 3, 6, NULL, NULL, 1),
(175, 59, 4, 5, 1, NULL, 1),
(176, 59, 4, 5, 3, NULL, 1),
(177, 22, 1, 1, NULL, NULL, 1),
(178, 22, 3, 2, NULL, NULL, 1),
(179, 22, 1, 3, NULL, NULL, 1),
(180, 22, 2, 4, NULL, NULL, 1),
(181, 22, 1, 5, NULL, NULL, 1),
(182, 22, 3, 6, NULL, NULL, 1),
(183, 22, 4, 5, 1, NULL, 1),
(184, 22, 4, 5, 3, NULL, 1),
(185, 23, 1, 1, NULL, NULL, 1),
(186, 23, 3, 2, NULL, NULL, 1),
(187, 23, 1, 3, NULL, NULL, 1),
(188, 23, 2, 4, NULL, NULL, 1),
(189, 23, 1, 5, NULL, NULL, 1),
(190, 23, 3, 6, NULL, NULL, 1),
(191, 23, 4, 5, 1, NULL, 1),
(192, 23, 4, 5, 3, NULL, 1),
(193, 24, 1, 1, NULL, NULL, 1),
(194, 24, 3, 2, NULL, NULL, 1),
(195, 24, 1, 3, NULL, NULL, 1),
(196, 24, 2, 4, NULL, NULL, 1),
(197, 24, 1, 5, NULL, NULL, 1),
(198, 24, 3, 6, NULL, NULL, 1),
(199, 24, 4, 5, 1, NULL, 1),
(200, 24, 4, 5, 3, NULL, 1),
(201, 25, 1, 1, NULL, NULL, 1),
(202, 25, 3, 2, NULL, NULL, 1),
(203, 25, 1, 3, NULL, NULL, 1),
(204, 25, 2, 4, NULL, NULL, 1),
(205, 25, 1, 5, NULL, NULL, 1),
(206, 25, 3, 6, NULL, NULL, 1),
(207, 25, 4, 5, 1, NULL, 1),
(208, 25, 4, 5, 3, NULL, 1),
(209, 26, 1, 1, NULL, NULL, 1),
(210, 26, 3, 2, NULL, NULL, 1),
(211, 26, 1, 3, NULL, NULL, 1),
(212, 26, 2, 4, NULL, NULL, 1),
(213, 26, 1, 5, NULL, NULL, 1),
(214, 26, 3, 6, NULL, NULL, 1),
(215, 26, 4, 5, 1, NULL, 1),
(216, 26, 4, 5, 3, NULL, 1),
(217, 27, 1, 1, NULL, NULL, 1),
(218, 27, 3, 2, NULL, NULL, 1),
(219, 27, 1, 3, NULL, NULL, 1),
(220, 27, 2, 4, NULL, NULL, 1),
(221, 27, 1, 5, NULL, NULL, 1),
(222, 27, 3, 6, NULL, NULL, 1),
(223, 27, 4, 5, 1, NULL, 1),
(224, 27, 4, 5, 3, NULL, 1),
(225, 28, 1, 1, NULL, NULL, 1),
(226, 28, 3, 2, NULL, NULL, 1),
(227, 28, 1, 3, NULL, NULL, 1),
(228, 28, 2, 4, NULL, NULL, 1),
(229, 28, 1, 5, NULL, NULL, 1),
(230, 28, 3, 6, NULL, NULL, 1),
(231, 28, 4, 5, 1, NULL, 1),
(232, 28, 4, 5, 3, NULL, 1),
(233, 29, 1, 1, NULL, NULL, 1),
(234, 29, 3, 2, NULL, NULL, 1),
(235, 29, 1, 3, NULL, NULL, 1),
(236, 29, 2, 4, NULL, NULL, 1),
(237, 29, 1, 5, NULL, NULL, 1),
(238, 29, 3, 6, NULL, NULL, 1),
(239, 29, 4, 5, 1, NULL, 1),
(240, 29, 4, 5, 3, NULL, 1),
(241, 30, 1, 1, NULL, NULL, 1),
(242, 30, 3, 2, NULL, NULL, 1),
(243, 30, 1, 3, NULL, NULL, 1),
(244, 30, 2, 4, NULL, NULL, 1),
(245, 30, 1, 5, NULL, NULL, 1),
(246, 30, 3, 6, NULL, NULL, 1),
(247, 30, 4, 5, 1, NULL, 1),
(248, 30, 4, 5, 3, NULL, 1),
(249, 5, 1, 1, NULL, NULL, 1),
(250, 5, 3, 2, NULL, NULL, 1),
(251, 5, 1, 3, NULL, NULL, 1),
(252, 5, 2, 4, NULL, NULL, 1),
(253, 5, 1, 5, NULL, NULL, 1),
(254, 5, 3, 6, NULL, NULL, 1),
(255, 5, 4, 5, 1, NULL, 1),
(256, 5, 4, 5, 3, NULL, 1),
(257, 31, 1, 1, NULL, NULL, 1),
(258, 31, 3, 2, NULL, NULL, 1),
(259, 31, 1, 3, NULL, NULL, 1),
(260, 31, 2, 4, NULL, NULL, 1),
(261, 31, 1, 5, NULL, NULL, 1),
(262, 31, 3, 6, NULL, NULL, 1),
(263, 31, 4, 5, 1, NULL, 1),
(264, 31, 4, 5, 3, NULL, 1),
(265, 32, 1, 1, NULL, NULL, 1),
(266, 32, 3, 2, NULL, NULL, 1),
(267, 32, 1, 3, NULL, NULL, 1),
(268, 32, 2, 4, NULL, NULL, 1),
(269, 32, 1, 5, NULL, NULL, 1),
(270, 32, 3, 6, NULL, NULL, 1),
(271, 32, 4, 5, 1, NULL, 1),
(272, 32, 4, 5, 3, NULL, 1),
(273, 33, 1, 1, NULL, NULL, 1),
(274, 33, 3, 2, NULL, NULL, 1),
(275, 33, 1, 3, NULL, NULL, 1),
(276, 33, 2, 4, NULL, NULL, 1),
(277, 33, 1, 5, NULL, NULL, 1),
(278, 33, 3, 6, NULL, NULL, 1),
(279, 33, 4, 5, 1, NULL, 1),
(280, 33, 4, 5, 3, NULL, 1),
(281, 60, 1, 1, NULL, NULL, 1),
(282, 60, 3, 2, NULL, NULL, 1),
(283, 60, 1, 3, NULL, NULL, 1),
(284, 60, 2, 4, NULL, NULL, 1),
(285, 60, 1, 5, NULL, NULL, 1),
(286, 60, 3, 6, NULL, NULL, 1),
(287, 60, 4, 5, 1, NULL, 1),
(288, 60, 4, 5, 3, NULL, 1),
(289, 61, 1, 1, NULL, NULL, 1),
(290, 61, 3, 2, NULL, NULL, 1),
(291, 61, 1, 3, NULL, NULL, 1),
(292, 61, 2, 4, NULL, NULL, 1),
(293, 61, 1, 5, NULL, NULL, 1),
(294, 61, 3, 6, NULL, NULL, 1),
(295, 61, 4, 5, 1, NULL, 1),
(296, 61, 4, 5, 3, NULL, 1),
(297, 1, 1, 1, NULL, NULL, 1),
(298, 1, 3, 2, NULL, NULL, 1),
(299, 1, 1, 3, NULL, NULL, 1),
(300, 1, 2, 4, NULL, NULL, 1),
(301, 1, 1, 5, NULL, NULL, 1),
(302, 1, 3, 6, NULL, NULL, 1),
(303, 1, 4, 5, 1, NULL, 1),
(304, 1, 4, 5, 3, NULL, 1),
(305, 34, 1, 1, NULL, NULL, 1),
(306, 34, 3, 2, NULL, NULL, 1),
(307, 34, 1, 3, NULL, NULL, 1),
(308, 34, 2, 4, NULL, NULL, 1),
(309, 34, 1, 5, NULL, NULL, 1),
(310, 34, 3, 6, NULL, NULL, 1),
(311, 34, 4, 5, 1, NULL, 1),
(312, 34, 4, 5, 3, NULL, 1),
(313, 35, 1, 1, NULL, NULL, 1),
(314, 35, 3, 2, NULL, NULL, 1),
(315, 35, 1, 3, NULL, NULL, 1),
(316, 35, 2, 4, NULL, NULL, 1),
(317, 35, 1, 5, NULL, NULL, 1),
(318, 35, 3, 6, NULL, NULL, 1),
(319, 35, 4, 5, 1, NULL, 1),
(320, 35, 4, 5, 3, NULL, 1),
(321, 36, 1, 1, NULL, NULL, 1),
(322, 36, 3, 2, NULL, NULL, 1),
(323, 36, 1, 3, NULL, NULL, 1),
(324, 36, 2, 4, NULL, NULL, 1),
(325, 36, 1, 5, NULL, NULL, 1),
(326, 36, 3, 6, NULL, NULL, 1),
(327, 36, 4, 5, 1, NULL, 1),
(328, 36, 4, 5, 3, NULL, 1),
(329, 62, 1, 1, NULL, NULL, 1),
(330, 62, 3, 2, NULL, NULL, 1),
(331, 62, 1, 3, NULL, NULL, 1),
(332, 62, 2, 4, NULL, NULL, 1),
(333, 62, 1, 5, NULL, NULL, 1),
(334, 62, 3, 6, NULL, NULL, 1),
(335, 62, 4, 5, 1, NULL, 1),
(336, 62, 4, 5, 3, NULL, 1),
(337, 37, 1, 1, NULL, NULL, 1),
(338, 37, 3, 2, NULL, NULL, 1),
(339, 37, 1, 3, NULL, NULL, 1),
(340, 37, 2, 4, NULL, NULL, 1),
(341, 37, 1, 5, NULL, NULL, 1),
(342, 37, 3, 6, NULL, NULL, 1),
(343, 37, 4, 5, 1, NULL, 1),
(344, 37, 4, 5, 3, NULL, 1),
(345, 38, 1, 1, NULL, NULL, 1),
(346, 38, 3, 2, NULL, NULL, 1),
(347, 38, 1, 3, NULL, NULL, 1),
(348, 38, 2, 4, NULL, NULL, 1),
(349, 38, 1, 5, NULL, NULL, 1),
(350, 38, 3, 6, NULL, NULL, 1),
(351, 38, 4, 5, 1, NULL, 1),
(352, 38, 4, 5, 3, NULL, 1),
(353, 39, 1, 1, NULL, NULL, 1),
(354, 39, 3, 2, NULL, NULL, 1),
(355, 39, 1, 3, NULL, NULL, 1),
(356, 39, 2, 4, NULL, NULL, 1),
(357, 39, 1, 5, NULL, NULL, 1),
(358, 39, 3, 6, NULL, NULL, 1),
(359, 39, 4, 5, 1, NULL, 1),
(360, 39, 4, 5, 3, NULL, 1),
(361, 40, 1, 1, NULL, NULL, 1),
(362, 40, 3, 2, NULL, NULL, 1),
(363, 40, 1, 3, NULL, NULL, 1),
(364, 40, 2, 4, NULL, NULL, 1),
(365, 40, 1, 5, NULL, NULL, 1),
(366, 40, 3, 6, NULL, NULL, 1),
(367, 40, 4, 5, 1, NULL, 1),
(368, 40, 4, 5, 3, NULL, 1),
(369, 41, 1, 1, NULL, NULL, 1),
(370, 41, 3, 2, NULL, NULL, 1),
(371, 41, 1, 3, NULL, NULL, 1),
(372, 41, 2, 4, NULL, NULL, 1),
(373, 41, 1, 5, NULL, NULL, 1),
(374, 41, 3, 6, NULL, NULL, 1),
(375, 41, 4, 5, 1, NULL, 1),
(376, 41, 4, 5, 3, NULL, 1),
(377, 63, 1, 1, NULL, NULL, 1),
(378, 63, 3, 2, NULL, NULL, 1),
(379, 63, 1, 3, NULL, NULL, 1),
(380, 63, 2, 4, NULL, NULL, 1),
(381, 63, 1, 5, NULL, NULL, 1),
(382, 63, 3, 6, NULL, NULL, 1),
(383, 63, 4, 5, 1, NULL, 1),
(384, 63, 4, 5, 3, NULL, 1),
(385, 64, 1, 1, NULL, NULL, 1),
(386, 64, 3, 2, NULL, NULL, 1),
(387, 64, 1, 3, NULL, NULL, 1),
(388, 64, 2, 4, NULL, NULL, 1),
(389, 64, 1, 5, NULL, NULL, 1),
(390, 64, 3, 6, NULL, NULL, 1),
(391, 64, 4, 5, 1, NULL, 1),
(392, 64, 4, 5, 3, NULL, 1),
(393, 42, 1, 1, NULL, NULL, 1),
(394, 42, 3, 2, NULL, NULL, 1),
(395, 42, 1, 3, NULL, NULL, 1),
(396, 42, 2, 4, NULL, NULL, 1),
(397, 42, 1, 5, NULL, NULL, 1),
(398, 42, 3, 6, NULL, NULL, 1),
(399, 42, 4, 5, 1, NULL, 1),
(400, 42, 4, 5, 3, NULL, 1),
(401, 43, 1, 1, NULL, NULL, 1),
(402, 43, 3, 2, NULL, NULL, 1),
(403, 43, 1, 3, NULL, NULL, 1),
(404, 43, 2, 4, NULL, NULL, 1),
(405, 43, 1, 5, NULL, NULL, 1),
(406, 43, 3, 6, NULL, NULL, 1),
(407, 43, 4, 5, 1, NULL, 1),
(408, 43, 4, 5, 3, NULL, 1),
(409, 44, 1, 1, NULL, NULL, 1),
(410, 44, 3, 2, NULL, NULL, 1),
(411, 44, 1, 3, NULL, NULL, 1),
(412, 44, 2, 4, NULL, NULL, 1),
(413, 44, 1, 5, NULL, NULL, 1),
(414, 44, 3, 6, NULL, NULL, 1),
(415, 44, 4, 5, 1, NULL, 1),
(416, 44, 4, 5, 3, NULL, 1),
(417, 4, 1, 1, NULL, NULL, 1),
(418, 4, 3, 2, NULL, NULL, 1),
(419, 4, 1, 3, NULL, NULL, 1),
(420, 4, 2, 4, NULL, NULL, 1),
(421, 4, 1, 5, NULL, NULL, 1),
(422, 4, 3, 6, NULL, NULL, 1),
(423, 4, 4, 5, 1, NULL, 1),
(424, 4, 4, 5, 3, NULL, 1),
(425, 45, 1, 1, NULL, NULL, 1),
(426, 45, 3, 2, NULL, NULL, 1),
(427, 45, 1, 3, NULL, NULL, 1),
(428, 45, 2, 4, NULL, NULL, 1),
(429, 45, 1, 5, NULL, NULL, 1),
(430, 45, 3, 6, NULL, NULL, 1),
(431, 45, 4, 5, 1, NULL, 1),
(432, 45, 4, 5, 3, NULL, 1),
(433, 46, 1, 1, NULL, NULL, 1),
(434, 46, 3, 2, NULL, NULL, 1),
(435, 46, 1, 3, NULL, NULL, 1),
(436, 46, 2, 4, NULL, NULL, 1),
(437, 46, 1, 5, NULL, NULL, 1),
(438, 46, 3, 6, NULL, NULL, 1),
(439, 46, 4, 5, 1, NULL, 1),
(440, 46, 4, 5, 3, NULL, 1),
(441, 2, 1, 1, NULL, NULL, 1),
(442, 2, 3, 2, NULL, NULL, 1),
(443, 2, 1, 3, NULL, NULL, 1),
(444, 2, 2, 4, NULL, NULL, 1),
(445, 2, 1, 5, NULL, NULL, 1),
(446, 2, 3, 6, NULL, NULL, 1),
(447, 2, 4, 5, 1, NULL, 1),
(448, 2, 4, 5, 3, NULL, 1),
(449, 47, 1, 1, NULL, NULL, 1),
(450, 47, 3, 2, NULL, NULL, 1),
(451, 47, 1, 3, NULL, NULL, 1),
(452, 47, 2, 4, NULL, NULL, 1),
(453, 47, 1, 5, NULL, NULL, 1),
(454, 47, 3, 6, NULL, NULL, 1),
(455, 47, 4, 5, 1, NULL, 1),
(456, 47, 4, 5, 3, NULL, 1),
(457, 48, 1, 1, NULL, NULL, 1),
(458, 48, 3, 2, NULL, NULL, 1),
(459, 48, 1, 3, NULL, NULL, 1),
(460, 48, 2, 4, NULL, NULL, 1),
(461, 48, 1, 5, NULL, NULL, 1),
(462, 48, 3, 6, NULL, NULL, 1),
(463, 48, 4, 5, 1, NULL, 1),
(464, 48, 4, 5, 3, NULL, 1),
(465, 49, 1, 1, NULL, NULL, 1),
(466, 49, 3, 2, NULL, NULL, 1),
(467, 49, 1, 3, NULL, NULL, 1),
(468, 49, 2, 4, NULL, NULL, 1),
(469, 49, 1, 5, NULL, NULL, 1),
(470, 49, 3, 6, NULL, NULL, 1),
(471, 49, 4, 5, 1, NULL, 1),
(472, 49, 4, 5, 3, NULL, 1),
(473, 65, 1, 1, NULL, NULL, 1),
(474, 65, 3, 2, NULL, NULL, 1),
(475, 65, 1, 3, NULL, NULL, 1),
(476, 65, 2, 4, NULL, NULL, 1),
(477, 65, 1, 5, NULL, NULL, 1),
(478, 65, 3, 6, NULL, NULL, 1),
(479, 65, 4, 5, 1, NULL, 1),
(480, 65, 4, 5, 3, NULL, 1),
(481, 66, 1, 1, NULL, NULL, 1),
(482, 66, 3, 2, NULL, NULL, 1),
(483, 66, 1, 3, NULL, NULL, 1),
(484, 66, 2, 4, NULL, NULL, 1),
(485, 66, 1, 5, NULL, NULL, 1),
(486, 66, 3, 6, NULL, NULL, 1),
(487, 66, 4, 5, 1, NULL, 1),
(488, 66, 4, 5, 3, NULL, 1),
(489, 67, 1, 1, NULL, NULL, 1),
(490, 67, 3, 2, NULL, NULL, 1),
(491, 67, 1, 3, NULL, NULL, 1),
(492, 67, 2, 4, NULL, NULL, 1),
(493, 67, 1, 5, NULL, NULL, 1),
(494, 67, 3, 6, NULL, NULL, 1),
(495, 67, 4, 5, 1, NULL, 1),
(496, 67, 4, 5, 3, NULL, 1),
(497, 50, 1, 1, NULL, NULL, 1),
(498, 50, 3, 2, NULL, NULL, 1),
(499, 50, 1, 3, NULL, NULL, 1),
(500, 50, 2, 4, NULL, NULL, 1),
(501, 50, 1, 5, NULL, NULL, 1),
(502, 50, 3, 6, NULL, NULL, 1),
(503, 50, 4, 5, 1, NULL, 1),
(504, 50, 4, 5, 3, NULL, 1),
(505, 51, 1, 1, NULL, NULL, 1),
(506, 51, 3, 2, NULL, NULL, 1),
(507, 51, 1, 3, NULL, NULL, 1),
(508, 51, 2, 4, NULL, NULL, 1),
(509, 51, 1, 5, NULL, NULL, 1),
(510, 51, 3, 6, NULL, NULL, 1),
(511, 51, 4, 5, 1, NULL, 1),
(512, 51, 4, 5, 3, NULL, 1),
(513, 68, 1, 1, NULL, NULL, 1),
(514, 68, 3, 2, NULL, NULL, 1),
(515, 68, 1, 3, NULL, NULL, 1),
(516, 68, 2, 4, NULL, NULL, 1),
(517, 68, 1, 5, NULL, NULL, 1),
(518, 68, 3, 6, NULL, NULL, 1),
(519, 68, 4, 5, 1, NULL, 1),
(520, 68, 4, 5, 3, NULL, 1),
(521, 52, 1, 1, NULL, NULL, 1),
(522, 52, 3, 2, NULL, NULL, 1),
(523, 52, 1, 3, NULL, NULL, 1),
(524, 52, 2, 4, NULL, NULL, 1),
(525, 52, 1, 5, NULL, NULL, 1),
(526, 52, 3, 6, NULL, NULL, 1),
(527, 52, 4, 5, 1, NULL, 1),
(528, 52, 4, 5, 3, NULL, 1),
(529, 53, 1, 1, NULL, NULL, 1),
(530, 53, 3, 2, NULL, NULL, 1),
(531, 53, 1, 3, NULL, NULL, 1),
(532, 53, 2, 4, NULL, NULL, 1),
(533, 53, 1, 5, NULL, NULL, 1),
(534, 53, 3, 6, NULL, NULL, 1),
(535, 53, 4, 5, 1, NULL, 1),
(536, 53, 4, 5, 3, NULL, 1),
(537, 54, 1, 1, NULL, NULL, 1),
(538, 54, 3, 2, NULL, NULL, 1),
(539, 54, 1, 3, NULL, NULL, 1),
(540, 54, 2, 4, NULL, NULL, 1),
(541, 54, 1, 5, NULL, NULL, 1),
(542, 54, 3, 6, NULL, NULL, 1),
(543, 54, 4, 5, 1, NULL, 1),
(544, 54, 4, 5, 3, NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `disposal_instructions`
--

CREATE TABLE `disposal_instructions` (
  `instruction_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `instruction_text` text NOT NULL,
  `display_order` smallint(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `disposal_instructions`
--

INSERT INTO `disposal_instructions` (`instruction_id`, `item_id`, `instruction_text`, `display_order`) VALUES
(1, 31, 'Empty the container and remove its lid or cap.', 1),
(2, 32, 'Empty the container and remove its lid or cap.', 1),
(3, 33, 'Empty the container and remove its lid or cap.', 1),
(4, 34, 'Empty the container and remove its lid or cap.', 1),
(5, 35, 'Empty the container and remove its lid or cap.', 1),
(6, 36, 'Separate any components requiring special disposal.', 1),
(7, 37, 'Separate any components requiring special disposal.', 1),
(8, 38, 'Separate any components requiring special disposal.', 1),
(9, 39, 'Separate any components requiring special disposal.', 1),
(10, 40, 'Separate any components requiring special disposal.', 1),
(11, 41, 'Separate any components requiring special disposal.', 1),
(12, 42, 'Separate any components requiring special disposal.', 1),
(13, 43, 'Separate any components requiring special disposal.', 1),
(14, 44, 'Separate any components requiring special disposal.', 1),
(15, 45, 'Separate any components requiring special disposal.', 1),
(16, 46, 'Separate any components requiring special disposal.', 1),
(17, 47, 'Separate any components requiring special disposal.', 1),
(18, 48, 'Separate any components requiring special disposal.', 1),
(19, 49, 'Separate any components requiring special disposal.', 1),
(20, 50, 'Separate any components requiring special disposal.', 1),
(21, 16, 'Remove any non-compostable packaging.', 1),
(22, 17, 'Remove any non-compostable packaging.', 1),
(23, 18, 'Remove any non-compostable packaging.', 1),
(24, 19, 'Remove any non-compostable packaging.', 1),
(25, 20, 'Remove any non-compostable packaging.', 1),
(26, 21, 'Remove any non-compostable packaging.', 1),
(27, 22, 'Remove any non-compostable packaging.', 1),
(28, 23, 'Remove any non-compostable packaging.', 1),
(29, 24, 'Remove any non-compostable packaging.', 1),
(30, 25, 'Remove any non-compostable packaging.', 1),
(31, 26, 'Remove any non-compostable packaging.', 1),
(32, 27, 'Remove any non-compostable packaging.', 1),
(33, 28, 'Remove any non-compostable packaging.', 1),
(34, 29, 'Remove any non-compostable packaging.', 1),
(35, 30, 'Remove any non-compostable packaging.', 1),
(36, 51, 'Ensure the item is empty, clean and dry.', 1),
(37, 52, 'Ensure the item is empty, clean and dry.', 1),
(38, 53, 'Ensure the item is empty, clean and dry.', 1),
(39, 54, 'Ensure the item is empty, clean and dry.', 1),
(40, 55, 'Ensure the item is empty, clean and dry.', 1),
(41, 56, 'Ensure the item is empty, clean and dry.', 1),
(42, 57, 'Ensure the item is empty, clean and dry.', 1),
(43, 58, 'Ensure the item is empty, clean and dry.', 1),
(44, 59, 'Ensure the item is empty, clean and dry.', 1),
(45, 60, 'Ensure the item is empty, clean and dry.', 1),
(46, 61, 'Ensure the item is empty, clean and dry.', 1),
(47, 62, 'Ensure the item is empty, clean and dry.', 1),
(48, 63, 'Ensure the item is empty, clean and dry.', 1),
(49, 64, 'Ensure the item is empty, clean and dry.', 1),
(50, 65, 'Ensure the item is empty, clean and dry.', 1),
(51, 66, 'Ensure the item is empty, clean and dry.', 1),
(52, 67, 'Ensure the item is empty, clean and dry.', 1),
(53, 68, 'Ensure the item is empty, clean and dry.', 1),
(54, 69, 'Ensure the item is empty, clean and dry.', 1),
(55, 70, 'Ensure the item is empty, clean and dry.', 1),
(56, 71, 'Ensure the item is empty, clean and dry.', 1),
(57, 72, 'Ensure the item is empty, clean and dry.', 1),
(58, 73, 'Ensure the item is empty, clean and dry.', 1),
(59, 74, 'Ensure the item is empty, clean and dry.', 1),
(60, 75, 'Ensure the item is empty, clean and dry.', 1),
(64, 31, 'Place in a suitable container for glass collection.', 2),
(65, 32, 'Place in a suitable container for glass collection.', 2),
(66, 33, 'Place in a suitable container for glass collection.', 2),
(67, 34, 'Place in a suitable container for glass collection.', 2),
(68, 35, 'Place in a suitable container for glass collection.', 2),
(69, 36, 'Place in the designated black mixed waste bag.', 2),
(70, 37, 'Place in the designated black mixed waste bag.', 2),
(71, 38, 'Place in the designated black mixed waste bag.', 2),
(72, 39, 'Place in the designated black mixed waste bag.', 2),
(73, 40, 'Place in the designated black mixed waste bag.', 2),
(74, 41, 'Place in the designated black mixed waste bag.', 2),
(75, 42, 'Place in the designated black mixed waste bag.', 2),
(76, 43, 'Place in the designated black mixed waste bag.', 2),
(77, 44, 'Place in the designated black mixed waste bag.', 2),
(78, 45, 'Place in the designated black mixed waste bag.', 2),
(79, 46, 'Place in the designated black mixed waste bag.', 2),
(80, 47, 'Place in the designated black mixed waste bag.', 2),
(81, 48, 'Place in the designated black mixed waste bag.', 2),
(82, 49, 'Place in the designated black mixed waste bag.', 2),
(83, 50, 'Place in the designated black mixed waste bag.', 2),
(84, 16, 'Place in the designated white organic waste bag.', 2),
(85, 17, 'Place in the designated white organic waste bag.', 2),
(86, 18, 'Place in the designated white organic waste bag.', 2),
(87, 19, 'Place in the designated white organic waste bag.', 2),
(88, 20, 'Place in the designated white organic waste bag.', 2),
(89, 21, 'Place in the designated white organic waste bag.', 2),
(90, 22, 'Place in the designated white organic waste bag.', 2),
(91, 23, 'Place in the designated white organic waste bag.', 2),
(92, 24, 'Place in the designated white organic waste bag.', 2),
(93, 25, 'Place in the designated white organic waste bag.', 2),
(94, 26, 'Place in the designated white organic waste bag.', 2),
(95, 27, 'Place in the designated white organic waste bag.', 2),
(96, 28, 'Place in the designated white organic waste bag.', 2),
(97, 29, 'Place in the designated white organic waste bag.', 2),
(98, 30, 'Place in the designated white organic waste bag.', 2),
(99, 51, 'Place in the designated recycling waste bag.', 2),
(100, 52, 'Place in the designated recycling waste bag.', 2),
(101, 53, 'Place in the designated recycling waste bag.', 2),
(102, 54, 'Place in the designated recycling waste bag.', 2),
(103, 55, 'Place in the designated recycling waste bag.', 2),
(104, 56, 'Place in the designated recycling waste bag.', 2),
(105, 57, 'Place in the designated recycling waste bag.', 2),
(106, 58, 'Place in the designated recycling waste bag.', 2),
(107, 59, 'Place in the designated recycling waste bag.', 2),
(108, 60, 'Place in the designated recycling waste bag.', 2),
(109, 61, 'Place in the designated recycling waste bag.', 2),
(110, 62, 'Place in the designated recycling waste bag.', 2),
(111, 63, 'Place in the designated recycling waste bag.', 2),
(112, 64, 'Place in the designated recycling waste bag.', 2),
(113, 65, 'Place in the designated recycling waste bag.', 2),
(114, 66, 'Place in the designated recycling waste bag.', 2),
(115, 67, 'Place in the designated recycling waste bag.', 2),
(116, 68, 'Place in the designated recycling waste bag.', 2),
(117, 69, 'Place in the designated recycling waste bag.', 2),
(118, 70, 'Place in the designated recycling waste bag.', 2),
(119, 71, 'Place in the designated recycling waste bag.', 2),
(120, 72, 'Place in the designated recycling waste bag.', 2),
(121, 73, 'Place in the designated recycling waste bag.', 2),
(122, 74, 'Place in the designated recycling waste bag.', 2),
(123, 75, 'Place in the designated recycling waste bag.', 2);

-- --------------------------------------------------------

--
-- Table structure for table `fines`
--

CREATE TABLE `fines` (
  `fine_id` int(11) NOT NULL,
  `fine_title` varchar(150) NOT NULL,
  `fine_description` text NOT NULL,
  `amount_eur` decimal(10,2) DEFAULT NULL,
  `payment_url` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fines`
--

INSERT INTO `fines` (`fine_id`, `fine_title`, `fine_description`, `amount_eur`, `payment_url`) VALUES
(1, 'Incorrect household waste separation - First offence', 'An official warning is issued.', NULL, ''),
(2, 'Incorrect household waste separation - Second offence', 'Penalty for a second household waste separation offence.', 25.00, ''),
(3, 'Incorrect household waste separation - Subsequent offences', 'Penalty for further household waste separation offences.', 50.00, ''),
(4, 'Incorrect commercial waste separation - First offence', 'An official warning is issued to the offender.', NULL, ''),
(5, 'Incorrect commercial waste separation - Second offence', 'Penalty for a second commercial waste separation offence.', 75.00, ''),
(6, 'Incorrect commercial waste separation - Subsequent offences', 'Penalty for further commercial waste separation offences.', 150.00, ''),
(7, 'Waste placed outside on the wrong day', 'Penalty for failing to follow the designated waste collection day.', 150.00, '');

-- --------------------------------------------------------

--
-- Table structure for table `fine_categories`
--

CREATE TABLE `fine_categories` (
  `fine_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fine_categories`
--

INSERT INTO `fine_categories` (`fine_id`, `category_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(2, 1),
(2, 2),
(2, 3),
(2, 4),
(3, 1),
(3, 2),
(3, 3),
(3, 4),
(4, 1),
(4, 2),
(4, 3),
(4, 4),
(5, 1),
(5, 2),
(5, 3),
(5, 4),
(6, 1),
(6, 2),
(6, 3),
(6, 4),
(7, 1),
(7, 2),
(7, 3),
(7, 4);

-- --------------------------------------------------------

--
-- Table structure for table `fine_sources`
--

CREATE TABLE `fine_sources` (
  `fine_id` int(11) NOT NULL,
  `source_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fine_sources`
--

INSERT INTO `fine_sources` (`fine_id`, `source_id`) VALUES
(1, 7),
(2, 7),
(3, 7),
(4, 7),
(5, 7),
(6, 7),
(7, 7);

-- --------------------------------------------------------

--
-- Table structure for table `guidance_articles`
--

CREATE TABLE `guidance_articles` (
  `article_id` int(11) NOT NULL,
  `created_by` int(11) NOT NULL,
  `title` varchar(180) NOT NULL,
  `body` text NOT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `guidance_articles`
--

INSERT INTO `guidance_articles` (`article_id`, `created_by`, `title`, `body`, `updated_at`) VALUES
(1, 1, 'Understanding organic waste', 'Separate food scraps from packaging and place them in the white organic waste bag.', '2026-12-18 13:47:05'),
(2, 1, 'How to recycle correctly', 'Place clean and dry recyclable paper, cardboard, plastic and metal packaging in the grey or green recycling bag.', '2026-12-18 13:47:05'),
(3, 1, 'Understanding mixed waste', 'Use the designated mixed waste bag for ordinary household waste that cannot be recycled or composted. Keep hazardous waste separate.', '2026-12-18 13:47:05'),
(4, 1, 'How to dispose of glass', 'Separate glass bottles and jars from other waste. Use a sturdy reusable container on the designated glass collection day.', '2026-12-18 13:47:05'),
(5, 1, 'Following your collection schedule', 'Check your locality collection schedule before taking out your waste. Follow the collection times specified by your local council.', '2026-12-18 13:47:05'),
(6, 1, 'Using civic amenity sites', 'Take specialised household waste to an appropriate civic amenity site. Check accepted materials and opening hours before visiting.', '2026-12-18 13:47:05'),
(7, 1, 'Reducing household waste', 'Reduce unnecessary purchases, reuse suitable containers, repair items and donate unwanted belongings whenever possible.', '2026-12-18 13:47:05'),
(8, 1, 'Mandatory waste separation', 'Households and businesses must separate waste correctly. Failure to comply may result in warnings or financial penalties.', '2026-12-18 13:47:05');

-- --------------------------------------------------------

--
-- Table structure for table `guidance_article_items`
--

CREATE TABLE `guidance_article_items` (
  `article_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `guidance_article_items`
--

INSERT INTO `guidance_article_items` (`article_id`, `item_id`) VALUES
(1, 16),
(1, 17),
(1, 18),
(1, 19),
(1, 20),
(1, 21),
(1, 22),
(1, 23),
(1, 24),
(1, 25),
(1, 26),
(1, 27),
(1, 28),
(1, 29),
(1, 30),
(2, 51),
(2, 52),
(2, 53),
(2, 54),
(2, 55),
(2, 56),
(2, 57),
(2, 58),
(2, 59),
(2, 60),
(2, 61),
(2, 62),
(2, 63),
(2, 64),
(2, 65),
(2, 66),
(2, 67),
(2, 68),
(2, 69),
(2, 70),
(2, 71),
(2, 72),
(2, 73),
(2, 74),
(2, 75),
(3, 36),
(3, 37),
(3, 38),
(3, 39),
(3, 40),
(3, 41),
(3, 42),
(3, 43),
(3, 44),
(3, 45),
(3, 46),
(3, 47),
(3, 48),
(3, 49),
(3, 50),
(4, 31),
(4, 32),
(4, 33),
(4, 34),
(4, 35);

-- --------------------------------------------------------

--
-- Table structure for table `guidance_sources`
--

CREATE TABLE `guidance_sources` (
  `article_id` int(11) NOT NULL,
  `source_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `guidance_sources`
--

INSERT INTO `guidance_sources` (`article_id`, `source_id`) VALUES
(1, 6),
(2, 6),
(3, 6),
(4, 6),
(5, 4),
(6, 5),
(8, 8);

-- --------------------------------------------------------

--
-- Table structure for table `localities`
--

CREATE TABLE `localities` (
  `locality_id` int(11) NOT NULL,
  `locality_name` varchar(30) NOT NULL,
  `region` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `localities`
--

INSERT INTO `localities` (`locality_id`, `locality_name`, `region`) VALUES
(1, 'Naxxar', 'Northern'),
(2, 'Swieqi', 'Eastern'),
(3, 'Ħamrun', 'Port'),
(4, 'Sliema', 'Eastern'),
(5, 'Mosta', 'Northern'),
(6, 'Attard', 'Western'),
(7, 'Balzan', 'Eastern'),
(8, 'Birgu', 'Southern'),
(9, 'Birkirkara', 'Eastern'),
(10, 'Birżebbuġa', 'Southern'),
(11, 'Bormla', 'Southern'),
(12, 'Dingli', 'Western'),
(13, 'Fgura', 'Southern'),
(14, 'Floriana', 'Port'),
(15, 'Għargħur', 'Northern'),
(16, 'Għaxaq', 'Southern'),
(17, 'Gudja', 'Southern'),
(18, 'Gżira', 'Eastern'),
(19, 'Iklin', 'Eastern'),
(20, 'Isla', 'Port'),
(21, 'Kalkara', 'Port'),
(22, 'Kirkop', 'Western'),
(23, 'Lija', 'Eastern'),
(24, 'Luqa', 'Southern'),
(25, 'Marsa', 'Southern'),
(26, 'Marsaskala', 'Southern'),
(27, 'Marsaxlokk', 'Southern'),
(28, 'Mdina', 'Western'),
(29, 'Mellieħa', 'Northern'),
(30, 'Mġarr', 'Northern'),
(31, 'Mqabba', 'Western'),
(32, 'Msida', 'Eastern'),
(33, 'Mtarfa', 'Northern'),
(34, 'Paola', 'Port'),
(35, 'Pembroke', 'Eastern'),
(36, 'Pietà', 'Eastern'),
(37, 'Qormi', 'Southern'),
(38, 'Qrendi', 'Western'),
(39, 'Rabat', 'Western'),
(40, 'Safi', 'Western'),
(41, 'San Ġwann', 'Northern'),
(42, 'Santa Luċija', 'Southern'),
(43, 'Santa Venera', 'Southern'),
(44, 'Siġġiewi', 'Western'),
(45, 'St Julian\'s', 'Eastern'),
(46, 'St Paul\'s Bay', 'Northern'),
(47, 'Ta\' Xbiex', 'Eastern'),
(48, 'Tarxien', 'Port'),
(49, 'Valletta', 'Port'),
(50, 'Xgħajra', 'Port'),
(51, 'Żabbar', 'Port'),
(52, 'Żebbuġ (Malta)', 'Western'),
(53, 'Żejtun', 'Southern'),
(54, 'Żurrieq', 'Western'),
(55, 'Fontana', 'Gozo'),
(56, 'Għajnsielem', 'Gozo'),
(57, 'Għarb', 'Gozo'),
(58, 'Għasri', 'Gozo'),
(59, 'Kerċem', 'Gozo'),
(60, 'Munxar', 'Gozo'),
(61, 'Nadur', 'Gozo'),
(62, 'Qala', 'Gozo'),
(63, 'San Lawrenz', 'Gozo'),
(64, 'Sannat', 'Gozo'),
(65, 'Victoria', 'Gozo'),
(66, 'Xagħra', 'Gozo'),
(67, 'Xewkija', 'Gozo'),
(68, 'Żebbuġ (Gozo)', 'Gozo');

-- --------------------------------------------------------

--
-- Table structure for table `official_sources`
--

CREATE TABLE `official_sources` (
  `source_id` int(11) NOT NULL,
  `source_name` varchar(160) NOT NULL,
  `source_url` varchar(500) NOT NULL,
  `accessed_on` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `official_sources`
--

INSERT INTO `official_sources` (`source_id`, `source_name`, `source_url`, `accessed_on`) VALUES
(1, 'WasteServ Malta', 'https://www.wsm.com.mt/', '2026-12-18'),
(2, 'Environment and Resources Authority', 'https://era.org.mt/', '2026-12-18'),
(3, 'Legislation Malta', 'https://legislation.mt/', '2026-12-18'),
(4, 'National Waste Collection', 'https://www.wastecollection.mt/?utm_source=chatgpt.com', '2026-12-18'),
(5, 'WasteServ – Civic Amenity Sites', 'https://www.wsm.com.mt/en/ca-sites?utm_source=chatgpt.com', '2026-12-18'),
(6, 'ERA – Waste Separation Guidelines', 'https://era.org.mt/wp-content/uploads/2023/02/User-Guidelines-mandatory-separation-EN.pdf?utm_source=chatgpt.com#page=3', '2026-12-18'),
(7, 'ERA – Waste Separation Fines', 'https://era.org.mt/press-releases/46524/?utm_source=chatgpt.com', '2026-12-18'),
(8, 'Malta Waste Regulations – SL 549.63', 'https://legislation.mt/eli/sl/549.63/eng?utm_source=chatgpt.com', '2026-12-18'),
(9, 'ERA – Illegal Disposal of Waste', 'https://era.org.mt/topic/illegal-disposing-of-waste/?utm_source=chatgpt.com', '2026-12-18');

-- --------------------------------------------------------

--
-- Table structure for table `recycling_centres`
--

CREATE TABLE `recycling_centres` (
  `centre_id` int(11) NOT NULL,
  `locality_id` int(11) NOT NULL,
  `centre_name` varchar(150) NOT NULL,
  `address` varchar(255) NOT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `recycling_centres`
--

INSERT INTO `recycling_centres` (`centre_id`, `locality_id`, `centre_name`, `address`, `latitude`, `longitude`) VALUES
(1, 1, 'Magħtab Civic Amenity Site', 'Magħtab, Naxxar, Malta', NULL, NULL),
(2, 9, 'Mrieħel Civic Amenity Site', 'Triq it-Territorjal, Mrieħel, Malta', NULL, NULL),
(3, 6, 'Ta\' Qali Civic Amenity Site', 'Ta\' Qali, Malta', NULL, NULL),
(4, 24, 'Luqa Civic Amenity Site', 'Triq Valletta, Luqa, Malta', NULL, NULL),
(5, 10, 'Ħal Far Civic Amenity Site', 'Triq Birżebbuġa, Ħal Far, Malta', NULL, NULL),
(6, 67, 'Tal-Kus Civic Amenity Site', 'Triq is-Salvatur, Xewkija, Gozo', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `role_id` int(11) NOT NULL,
  `role_name` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`role_id`, `role_name`) VALUES
(1, 'resident'),
(2, 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `locality_id` int(11) DEFAULT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `role_id`, `locality_id`, `full_name`, `email`, `password_hash`, `created_at`) VALUES
(1, 2, NULL, 'Sortly Administrator', 'admin@sortly.example', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', '2026-12-18 13:38:50'),
(2, 1, 3, 'Test Resident', 'resident@sortly.example', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.', '2026-12-18 13:39:52');

-- --------------------------------------------------------

--
-- Table structure for table `waste_categories`
--

CREATE TABLE `waste_categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(80) NOT NULL,
  `colour_hex` char(7) NOT NULL,
  `description` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `waste_categories`
--

INSERT INTO `waste_categories` (`category_id`, `category_name`, `colour_hex`, `description`) VALUES
(1, 'Organic', '#34C759', ''),
(2, 'Recycling', '#2F80ED', ''),
(3, 'Mixed', '#2D2D2D', ''),
(4, 'Glass', '#F59E0B', '');

-- --------------------------------------------------------

--
-- Table structure for table `waste_items`
--

CREATE TABLE `waste_items` (
  `item_id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `created_by` int(11) NOT NULL,
  `item_name` varchar(150) NOT NULL,
  `description` text NOT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `waste_items`
--

INSERT INTO `waste_items` (`item_id`, `category_id`, `created_by`, `item_name`, `description`, `updated_at`) VALUES
(16, 1, 1, 'Fruit peels', 'Leftover skins and peels from fruit.', '2026-12-18 13:42:57'),
(17, 1, 1, 'Vegetable peels', 'Vegetable scraps produced during food preparation.', '2026-12-18 13:42:57'),
(18, 1, 1, 'Eggshells', 'Shells remaining after cracking eggs.', '2026-12-18 13:42:57'),
(19, 1, 1, 'Bread', 'Stale, mouldy or leftover bread.', '2026-12-18 13:42:57'),
(20, 1, 1, 'Pasta', 'Unwanted cooked or uncooked pasta.', '2026-12-18 13:42:57'),
(21, 1, 1, 'Rice', 'Leftover cooked or uncooked rice.', '2026-12-18 13:42:57'),
(22, 1, 1, 'Meat', 'Unwanted raw or cooked meat.', '2026-12-18 13:42:57'),
(23, 1, 1, 'Fish', 'Unwanted raw or cooked fish.', '2026-12-18 13:42:57'),
(24, 1, 1, 'Bones', 'Bones remaining from meat or fish.', '2026-12-18 13:42:57'),
(25, 1, 1, 'Tea bags', 'Used tea bags after brewing.', '2026-12-18 13:42:57'),
(26, 1, 1, 'Coffee grounds', 'Used ground coffee after brewing.', '2026-12-18 13:42:57'),
(27, 1, 1, 'Cheese', 'Leftover or expired cheese without packaging.', '2026-12-18 13:42:57'),
(28, 1, 1, 'Flowers', 'Wilted or dried flowers.', '2026-12-18 13:42:57'),
(29, 1, 1, 'Leaves', 'Fallen or dried plant leaves.', '2026-12-18 13:42:57'),
(30, 1, 1, 'Food-soiled napkins', 'Paper napkins contaminated with food.', '2026-12-18 13:42:57'),
(31, 4, 1, 'Pickle jars', 'Empty glass jars used for preserved food.', '2026-12-18 13:45:01'),
(32, 4, 1, 'Sauce jars', 'Empty glass sauce containers.', '2026-12-18 13:45:01'),
(33, 4, 1, 'Jam jars', 'Empty glass jam containers.', '2026-12-18 13:45:01'),
(34, 4, 1, 'Glass oil bottles', 'Empty glass cooking oil bottles.', '2026-12-18 13:45:01'),
(35, 4, 1, 'Wine bottles', 'Empty glass wine bottles.', '2026-12-18 13:45:01'),
(36, 3, 1, 'Dirty takeaway boxes', 'Food packaging contaminated with grease or food.', '2026-12-18 13:45:01'),
(37, 3, 1, 'Face masks', 'Used household disposable face masks.', '2026-12-18 13:45:01'),
(38, 3, 1, 'Photographs', 'Unwanted printed photographs.', '2026-12-18 13:45:01'),
(39, 3, 1, 'Broken ceramics', 'Broken ceramic household objects.', '2026-12-18 13:45:01'),
(40, 3, 1, 'Snack packets', 'Empty crisp and snack wrappers.', '2026-12-18 13:45:01'),
(41, 3, 1, 'Candles', 'Unwanted candle wax.', '2026-12-18 13:45:01'),
(42, 3, 1, 'Pet litter', 'Used animal litter.', '2026-12-18 13:45:01'),
(43, 3, 1, 'Used sponges', 'Worn household cleaning sponges.', '2026-12-18 13:45:01'),
(44, 3, 1, 'Toothpaste tubes', 'Empty toothpaste packaging.', '2026-12-18 13:45:01'),
(45, 3, 1, 'Coffee pods', 'Used coffee machine capsules.', '2026-12-18 13:45:01'),
(46, 3, 1, 'Cling film', 'Used plastic food wrapping film.', '2026-12-18 13:45:01'),
(47, 3, 1, 'Baking paper', 'Used baking and parchment paper.', '2026-12-18 13:45:01'),
(48, 3, 1, 'Cotton buds', 'Used cotton-tipped cleaning sticks.', '2026-12-18 13:45:01'),
(49, 3, 1, 'Wet wipes', 'Used disposable cleaning or baby wipes.', '2026-12-18 13:45:01'),
(50, 3, 1, 'Nappies', 'Used disposable nappies.', '2026-12-18 13:45:01'),
(51, 2, 1, 'Plastic food containers', 'Clean plastic food packaging.', '2026-12-18 13:45:01'),
(52, 2, 1, 'Cooking oil bottles', 'Empty and clean plastic oil bottles.', '2026-12-18 13:45:01'),
(53, 2, 1, 'Plastic caps', 'Plastic bottle caps.', '2026-12-18 13:45:01'),
(54, 2, 1, 'Plastic bags', 'Clean plastic shopping bags.', '2026-12-18 13:45:01'),
(55, 2, 1, 'Margarine tubs', 'Empty and clean margarine containers.', '2026-12-18 13:45:01'),
(56, 2, 1, 'Yoghurt pots', 'Clean plastic yoghurt containers.', '2026-12-18 13:45:01'),
(57, 2, 1, 'Liquid soap bottles', 'Empty plastic soap containers.', '2026-12-18 13:45:01'),
(58, 2, 1, 'Shower gel bottles', 'Empty plastic shower gel containers.', '2026-12-18 13:45:01'),
(59, 2, 1, 'Detergent bottles', 'Empty household detergent containers.', '2026-12-18 13:45:01'),
(60, 2, 1, 'Shampoo bottles', 'Empty and rinsed plastic shampoo bottles.', '2026-12-18 13:45:01'),
(61, 2, 1, 'Metal jar lids', 'Metal lids removed from glass jars.', '2026-12-18 13:45:01'),
(62, 2, 1, 'Aluminium trays', 'Clean aluminium food trays.', '2026-12-18 13:45:01'),
(63, 2, 1, 'Aluminium foil', 'Clean aluminium foil.', '2026-12-18 13:45:01'),
(64, 2, 1, 'Food cans', 'Empty and rinsed metal food tins.', '2026-12-18 13:45:01'),
(65, 2, 1, 'Pizza boxes', 'Clean pizza boxes without food or grease.', '2026-12-18 13:45:01'),
(66, 2, 1, 'Toilet roll tubes', 'Cardboard tubes from toilet rolls.', '2026-12-18 13:45:01'),
(67, 2, 1, 'Juice cartons', 'Empty and rinsed juice cartons.', '2026-12-18 13:45:01'),
(68, 2, 1, 'Milk cartons', 'Empty and rinsed milk cartons.', '2026-12-18 13:45:01'),
(69, 2, 1, 'Notebooks', 'Paper notebooks without non-recyclable attachments.', '2026-12-18 13:45:01'),
(70, 2, 1, 'Office paper', 'Used sheets of clean paper.', '2026-12-18 13:45:01'),
(71, 2, 1, 'Paper bags', 'Clean paper shopping bags.', '2026-12-18 13:45:01'),
(72, 2, 1, 'Magazines', 'Printed magazines and publications.', '2026-12-18 13:45:01'),
(73, 2, 1, 'Newspapers', 'Clean newspapers without food residue.', '2026-12-18 13:45:01'),
(74, 2, 1, 'Cereal boxes', 'Empty cardboard cereal packaging.', '2026-12-18 13:45:01'),
(75, 2, 1, 'Cardboard boxes', 'Clean cardboard packaging.', '2026-12-18 13:45:01');

-- --------------------------------------------------------

--
-- Table structure for table `waste_item_keywords`
--

CREATE TABLE `waste_item_keywords` (
  `keyword_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `keyword` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `waste_item_keywords`
--

INSERT INTO `waste_item_keywords` (`keyword_id`, `item_id`, `keyword`) VALUES
(1, 16, 'fruit peels'),
(2, 17, 'vegetable peels'),
(3, 18, 'eggshells'),
(4, 19, 'bread'),
(5, 20, 'pasta'),
(6, 21, 'rice'),
(7, 22, 'meat'),
(8, 23, 'fish'),
(9, 24, 'bones'),
(10, 25, 'tea bags'),
(11, 26, 'coffee grounds'),
(12, 27, 'cheese'),
(13, 28, 'flowers'),
(14, 29, 'leaves'),
(15, 30, 'food-soiled napkins'),
(16, 31, 'pickle jars'),
(17, 32, 'sauce jars'),
(18, 33, 'jam jars'),
(19, 34, 'glass oil bottles'),
(20, 35, 'wine bottles'),
(21, 36, 'dirty takeaway boxes'),
(22, 37, 'face masks'),
(23, 38, 'photographs'),
(24, 39, 'broken ceramics'),
(25, 40, 'snack packets'),
(26, 41, 'candles'),
(27, 42, 'pet litter'),
(28, 43, 'used sponges'),
(29, 44, 'toothpaste tubes'),
(30, 45, 'coffee pods'),
(31, 46, 'cling film'),
(32, 47, 'baking paper'),
(33, 48, 'cotton buds'),
(34, 49, 'wet wipes'),
(35, 50, 'nappies'),
(36, 51, 'plastic food containers'),
(37, 52, 'cooking oil bottles'),
(38, 53, 'plastic caps'),
(39, 54, 'plastic bags'),
(40, 55, 'margarine tubs'),
(41, 56, 'yoghurt pots'),
(42, 57, 'liquid soap bottles'),
(43, 58, 'shower gel bottles'),
(44, 59, 'detergent bottles'),
(45, 60, 'shampoo bottles'),
(46, 61, 'metal jar lids'),
(47, 62, 'aluminium trays'),
(48, 63, 'aluminium foil'),
(49, 64, 'food cans'),
(50, 65, 'pizza boxes'),
(51, 66, 'toilet roll tubes'),
(52, 67, 'juice cartons'),
(53, 68, 'milk cartons'),
(54, 69, 'notebooks'),
(55, 70, 'office paper'),
(56, 71, 'paper bags'),
(57, 72, 'magazines'),
(58, 73, 'newspapers'),
(59, 74, 'cereal boxes'),
(60, 75, 'cardboard boxes'),
(64, 16, 'orange peel'),
(65, 16, 'banana skin'),
(66, 17, 'potato skins'),
(67, 18, 'eggs'),
(68, 25, 'tea'),
(69, 26, 'coffee'),
(70, 30, 'serviettes'),
(71, 33, 'glass jars'),
(72, 35, 'wine'),
(73, 37, 'surgical masks'),
(74, 39, 'broken plates'),
(75, 40, 'crisp packets'),
(76, 42, 'cat litter'),
(77, 45, 'coffee capsules'),
(78, 46, 'plastic wrap'),
(79, 47, 'parchment paper'),
(80, 48, 'q tips'),
(81, 49, 'baby wipes'),
(82, 50, 'diapers'),
(83, 53, 'bottle tops'),
(84, 54, 'carrier bags'),
(85, 56, 'yogurt'),
(86, 59, 'washing liquid'),
(87, 60, 'shampoo'),
(88, 63, 'tin foil'),
(89, 64, 'tins'),
(90, 68, 'tetra pak'),
(91, 70, 'printing paper'),
(92, 73, 'newspaper'),
(93, 75, 'cardboard');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `centre_accepted_categories`
--
ALTER TABLE `centre_accepted_categories`
  ADD PRIMARY KEY (`centre_id`,`category_id`),
  ADD KEY `fk_accepted_category` (`category_id`);

--
-- Indexes for table `centre_opening_hours`
--
ALTER TABLE `centre_opening_hours`
  ADD PRIMARY KEY (`hours_id`),
  ADD KEY `centre_id` (`centre_id`);

--
-- Indexes for table `collection_date_overrides`
--
ALTER TABLE `collection_date_overrides`
  ADD PRIMARY KEY (`override_id`),
  ADD KEY `schedule_id` (`schedule_id`);

--
-- Indexes for table `collection_schedules`
--
ALTER TABLE `collection_schedules`
  ADD PRIMARY KEY (`schedule_id`),
  ADD KEY `locality_id` (`locality_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `disposal_instructions`
--
ALTER TABLE `disposal_instructions`
  ADD PRIMARY KEY (`instruction_id`),
  ADD KEY `item_id` (`item_id`);

--
-- Indexes for table `fines`
--
ALTER TABLE `fines`
  ADD PRIMARY KEY (`fine_id`);

--
-- Indexes for table `fine_categories`
--
ALTER TABLE `fine_categories`
  ADD PRIMARY KEY (`fine_id`,`category_id`),
  ADD KEY `fk_fine_categories_category` (`category_id`);

--
-- Indexes for table `fine_sources`
--
ALTER TABLE `fine_sources`
  ADD PRIMARY KEY (`fine_id`,`source_id`),
  ADD KEY `fk_fine_sources_source` (`source_id`);

--
-- Indexes for table `guidance_articles`
--
ALTER TABLE `guidance_articles`
  ADD PRIMARY KEY (`article_id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `guidance_article_items`
--
ALTER TABLE `guidance_article_items`
  ADD PRIMARY KEY (`article_id`,`item_id`),
  ADD KEY `fk_article_items_item` (`item_id`);

--
-- Indexes for table `guidance_sources`
--
ALTER TABLE `guidance_sources`
  ADD PRIMARY KEY (`article_id`,`source_id`),
  ADD KEY `fk_guidance_source` (`source_id`);

--
-- Indexes for table `localities`
--
ALTER TABLE `localities`
  ADD PRIMARY KEY (`locality_id`),
  ADD UNIQUE KEY `locality_name` (`locality_name`);

--
-- Indexes for table `official_sources`
--
ALTER TABLE `official_sources`
  ADD PRIMARY KEY (`source_id`);

--
-- Indexes for table `recycling_centres`
--
ALTER TABLE `recycling_centres`
  ADD PRIMARY KEY (`centre_id`),
  ADD KEY `locality_id` (`locality_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD UNIQUE KEY `role_id` (`role_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `role_id` (`role_id`),
  ADD KEY `locality_id` (`locality_id`);

--
-- Indexes for table `waste_categories`
--
ALTER TABLE `waste_categories`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `category_name` (`category_name`);

--
-- Indexes for table `waste_items`
--
ALTER TABLE `waste_items`
  ADD PRIMARY KEY (`item_id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `waste_item_keywords`
--
ALTER TABLE `waste_item_keywords`
  ADD PRIMARY KEY (`keyword_id`),
  ADD KEY `item_id` (`item_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `centre_opening_hours`
--
ALTER TABLE `centre_opening_hours`
  MODIFY `hours_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT for table `collection_date_overrides`
--
ALTER TABLE `collection_date_overrides`
  MODIFY `override_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `collection_schedules`
--
ALTER TABLE `collection_schedules`
  MODIFY `schedule_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1026;

--
-- AUTO_INCREMENT for table `disposal_instructions`
--
ALTER TABLE `disposal_instructions`
  MODIFY `instruction_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=127;

--
-- AUTO_INCREMENT for table `fines`
--
ALTER TABLE `fines`
  MODIFY `fine_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `guidance_articles`
--
ALTER TABLE `guidance_articles`
  MODIFY `article_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `localities`
--
ALTER TABLE `localities`
  MODIFY `locality_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=69;

--
-- AUTO_INCREMENT for table `official_sources`
--
ALTER TABLE `official_sources`
  MODIFY `source_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `recycling_centres`
--
ALTER TABLE `recycling_centres`
  MODIFY `centre_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `role_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `waste_categories`
--
ALTER TABLE `waste_categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `waste_items`
--
ALTER TABLE `waste_items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=94;

--
-- AUTO_INCREMENT for table `waste_item_keywords`
--
ALTER TABLE `waste_item_keywords`
  MODIFY `keyword_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=95;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `centre_accepted_categories`
--
ALTER TABLE `centre_accepted_categories`
  ADD CONSTRAINT `fk_accepted_category` FOREIGN KEY (`category_id`) REFERENCES `waste_categories` (`category_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_accepted_centre` FOREIGN KEY (`centre_id`) REFERENCES `recycling_centres` (`centre_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `centre_opening_hours`
--
ALTER TABLE `centre_opening_hours`
  ADD CONSTRAINT `fk_hours_centre` FOREIGN KEY (`centre_id`) REFERENCES `recycling_centres` (`centre_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `collection_date_overrides`
--
ALTER TABLE `collection_date_overrides`
  ADD CONSTRAINT `fk_overrides_schedule` FOREIGN KEY (`schedule_id`) REFERENCES `collection_schedules` (`schedule_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `collection_schedules`
--
ALTER TABLE `collection_schedules`
  ADD CONSTRAINT `fk_schedules_category` FOREIGN KEY (`category_id`) REFERENCES `waste_categories` (`category_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_schedules_locality` FOREIGN KEY (`locality_id`) REFERENCES `localities` (`locality_id`) ON UPDATE CASCADE;

--
-- Constraints for table `disposal_instructions`
--
ALTER TABLE `disposal_instructions`
  ADD CONSTRAINT `fk_instructions_item` FOREIGN KEY (`item_id`) REFERENCES `waste_items` (`item_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `fine_categories`
--
ALTER TABLE `fine_categories`
  ADD CONSTRAINT `fk_fine_categories_category` FOREIGN KEY (`category_id`) REFERENCES `waste_categories` (`category_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_fine_categories_fine` FOREIGN KEY (`fine_id`) REFERENCES `fines` (`fine_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `fine_sources`
--
ALTER TABLE `fine_sources`
  ADD CONSTRAINT `fk_fine_sources_fine` FOREIGN KEY (`fine_id`) REFERENCES `fines` (`fine_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_fine_sources_source` FOREIGN KEY (`source_id`) REFERENCES `official_sources` (`source_id`) ON UPDATE CASCADE;

--
-- Constraints for table `guidance_articles`
--
ALTER TABLE `guidance_articles`
  ADD CONSTRAINT `fk_articles_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE;

--
-- Constraints for table `guidance_article_items`
--
ALTER TABLE `guidance_article_items`
  ADD CONSTRAINT `fk_article_items_article` FOREIGN KEY (`article_id`) REFERENCES `guidance_articles` (`article_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_article_items_item` FOREIGN KEY (`item_id`) REFERENCES `waste_items` (`item_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `guidance_sources`
--
ALTER TABLE `guidance_sources`
  ADD CONSTRAINT `fk_guidance_article` FOREIGN KEY (`article_id`) REFERENCES `guidance_articles` (`article_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_guidance_source` FOREIGN KEY (`source_id`) REFERENCES `official_sources` (`source_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recycling_centres`
--
ALTER TABLE `recycling_centres`
  ADD CONSTRAINT `fk_centres_locality` FOREIGN KEY (`locality_id`) REFERENCES `localities` (`locality_id`) ON UPDATE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_locality` FOREIGN KEY (`locality_id`) REFERENCES `localities` (`locality_id`) ON UPDATE SET NULL,
  ADD CONSTRAINT `fk_users_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`) ON UPDATE CASCADE;

--
-- Constraints for table `waste_items`
--
ALTER TABLE `waste_items`
  ADD CONSTRAINT `fk_items_category` FOREIGN KEY (`category_id`) REFERENCES `waste_categories` (`category_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_items_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`) ON UPDATE CASCADE;

--
-- Constraints for table `waste_item_keywords`
--
ALTER TABLE `waste_item_keywords`
  ADD CONSTRAINT `fk_keywords_item` FOREIGN KEY (`item_id`) REFERENCES `waste_items` (`item_id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
