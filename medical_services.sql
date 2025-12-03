-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 27, 2025 at 04:04 PM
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
-- Database: `medical_services`
--

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `doctor_id` bigint(20) UNSIGNED NOT NULL,
  `slot_id` bigint(20) UNSIGNED NOT NULL,
  `date` date NOT NULL,
  `time` time NOT NULL,
  `reason` text DEFAULT NULL,
  `status` enum('scheduled','completed','cancelled') DEFAULT 'scheduled',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `appointment_type` enum('online','offline') NOT NULL DEFAULT 'offline'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`id`, `user_id`, `doctor_id`, `slot_id`, `date`, `time`, `reason`, `status`, `created_at`, `appointment_type`) VALUES
(2, 1, 2, 191, '2025-04-23', '09:00:00', 'heart attack', 'scheduled', '2025-04-23 13:56:59', 'offline'),
(3, 1, 6, 362, '2025-04-28', '09:00:00', 'psycho', 'scheduled', '2025-04-27 09:43:09', 'offline'),
(4, 1, 4, 308, '2025-04-29', '09:00:00', 'Shomossha', 'scheduled', '2025-04-27 11:18:15', 'online');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `doctor_slots`
--

CREATE TABLE `doctor_slots` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `doctor_id` bigint(20) UNSIGNED NOT NULL,
  `date` date NOT NULL,
  `time` time NOT NULL,
  `is_booked` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `doctor_slots`
--

INSERT INTO `doctor_slots` (`id`, `doctor_id`, `date`, `time`, `is_booked`, `created_at`) VALUES
(191, 2, '2025-04-23', '09:00:00', 1, '2025-04-23 13:47:00'),
(192, 2, '2025-04-23', '10:00:00', 0, '2025-04-23 13:47:00'),
(193, 2, '2025-04-23', '11:00:00', 0, '2025-04-23 13:47:00'),
(194, 2, '2025-04-23', '12:00:00', 0, '2025-04-23 13:47:00'),
(195, 2, '2025-04-23', '13:00:00', 0, '2025-04-23 13:47:00'),
(196, 2, '2025-04-23', '14:00:00', 0, '2025-04-23 13:47:00'),
(197, 2, '2025-04-23', '15:00:00', 0, '2025-04-23 13:47:00'),
(198, 2, '2025-04-23', '16:00:00', 0, '2025-04-23 13:47:00'),
(199, 2, '2025-04-23', '17:00:00', 0, '2025-04-23 13:47:00'),
(200, 2, '2025-04-24', '09:00:00', 0, '2025-04-23 13:47:00'),
(201, 2, '2025-04-24', '10:00:00', 0, '2025-04-23 13:47:00'),
(202, 2, '2025-04-24', '11:00:00', 0, '2025-04-23 13:47:00'),
(203, 2, '2025-04-24', '12:00:00', 0, '2025-04-23 13:47:00'),
(204, 2, '2025-04-24', '13:00:00', 0, '2025-04-23 13:47:00'),
(205, 2, '2025-04-24', '14:00:00', 0, '2025-04-23 13:47:00'),
(206, 2, '2025-04-24', '15:00:00', 0, '2025-04-23 13:47:00'),
(207, 2, '2025-04-24', '16:00:00', 0, '2025-04-23 13:47:00'),
(208, 2, '2025-04-24', '17:00:00', 0, '2025-04-23 13:47:00'),
(209, 2, '2025-04-25', '09:00:00', 0, '2025-04-23 13:47:00'),
(210, 2, '2025-04-25', '10:00:00', 0, '2025-04-23 13:47:00'),
(211, 2, '2025-04-25', '11:00:00', 0, '2025-04-23 13:47:00'),
(212, 2, '2025-04-25', '12:00:00', 0, '2025-04-23 13:47:00'),
(213, 2, '2025-04-25', '13:00:00', 0, '2025-04-23 13:47:00'),
(214, 2, '2025-04-25', '14:00:00', 0, '2025-04-23 13:47:00'),
(215, 2, '2025-04-25', '15:00:00', 0, '2025-04-23 13:47:00'),
(216, 2, '2025-04-25', '16:00:00', 0, '2025-04-23 13:47:00'),
(217, 2, '2025-04-25', '17:00:00', 0, '2025-04-23 13:47:00'),
(218, 2, '2025-04-26', '09:00:00', 0, '2025-04-23 13:47:00'),
(219, 2, '2025-04-26', '10:00:00', 0, '2025-04-23 13:47:00'),
(220, 2, '2025-04-26', '11:00:00', 0, '2025-04-23 13:47:00'),
(221, 2, '2025-04-26', '12:00:00', 0, '2025-04-23 13:47:00'),
(222, 2, '2025-04-26', '13:00:00', 0, '2025-04-23 13:47:00'),
(223, 2, '2025-04-26', '14:00:00', 0, '2025-04-23 13:47:00'),
(224, 2, '2025-04-26', '15:00:00', 0, '2025-04-23 13:47:00'),
(225, 2, '2025-04-26', '16:00:00', 0, '2025-04-23 13:47:00'),
(226, 2, '2025-04-26', '17:00:00', 0, '2025-04-23 13:47:00'),
(227, 2, '2025-04-27', '09:00:00', 0, '2025-04-23 13:47:00'),
(228, 2, '2025-04-27', '10:00:00', 0, '2025-04-23 13:47:00'),
(229, 2, '2025-04-27', '11:00:00', 0, '2025-04-23 13:47:00'),
(230, 2, '2025-04-27', '12:00:00', 0, '2025-04-23 13:47:00'),
(231, 2, '2025-04-27', '13:00:00', 0, '2025-04-23 13:47:00'),
(232, 2, '2025-04-27', '14:00:00', 0, '2025-04-23 13:47:00'),
(233, 2, '2025-04-27', '15:00:00', 0, '2025-04-23 13:47:00'),
(234, 2, '2025-04-27', '16:00:00', 0, '2025-04-23 13:47:00'),
(235, 2, '2025-04-27', '17:00:00', 0, '2025-04-23 13:47:00'),
(236, 2, '2025-04-28', '09:00:00', 0, '2025-04-23 13:47:00'),
(237, 2, '2025-04-28', '10:00:00', 0, '2025-04-23 13:47:00'),
(238, 2, '2025-04-28', '11:00:00', 0, '2025-04-23 13:47:00'),
(239, 2, '2025-04-28', '12:00:00', 0, '2025-04-23 13:47:00'),
(240, 2, '2025-04-28', '13:00:00', 0, '2025-04-23 13:47:00'),
(241, 2, '2025-04-28', '14:00:00', 0, '2025-04-23 13:47:00'),
(242, 2, '2025-04-28', '15:00:00', 0, '2025-04-23 13:47:00'),
(243, 2, '2025-04-28', '16:00:00', 0, '2025-04-23 13:47:00'),
(244, 2, '2025-04-28', '17:00:00', 0, '2025-04-23 13:47:00'),
(245, 2, '2025-04-29', '09:00:00', 0, '2025-04-23 13:47:00'),
(246, 2, '2025-04-29', '10:00:00', 0, '2025-04-23 13:47:00'),
(247, 2, '2025-04-29', '11:00:00', 0, '2025-04-23 13:47:00'),
(248, 2, '2025-04-29', '12:00:00', 0, '2025-04-23 13:47:00'),
(249, 2, '2025-04-29', '13:00:00', 0, '2025-04-23 13:47:00'),
(250, 2, '2025-04-29', '14:00:00', 0, '2025-04-23 13:47:00'),
(251, 2, '2025-04-29', '15:00:00', 0, '2025-04-23 13:47:00'),
(252, 2, '2025-04-29', '16:00:00', 0, '2025-04-23 13:47:00'),
(253, 2, '2025-04-29', '17:00:00', 0, '2025-04-23 13:47:00'),
(254, 4, '2025-04-23', '09:00:00', 0, '2025-04-23 13:47:00'),
(255, 4, '2025-04-23', '10:00:00', 0, '2025-04-23 13:47:00'),
(256, 4, '2025-04-23', '11:00:00', 0, '2025-04-23 13:47:00'),
(257, 4, '2025-04-23', '12:00:00', 0, '2025-04-23 13:47:00'),
(258, 4, '2025-04-23', '13:00:00', 0, '2025-04-23 13:47:00'),
(259, 4, '2025-04-23', '14:00:00', 0, '2025-04-23 13:47:00'),
(260, 4, '2025-04-23', '15:00:00', 0, '2025-04-23 13:47:00'),
(261, 4, '2025-04-23', '16:00:00', 0, '2025-04-23 13:47:00'),
(262, 4, '2025-04-23', '17:00:00', 0, '2025-04-23 13:47:00'),
(263, 4, '2025-04-24', '09:00:00', 0, '2025-04-23 13:47:00'),
(264, 4, '2025-04-24', '10:00:00', 0, '2025-04-23 13:47:00'),
(265, 4, '2025-04-24', '11:00:00', 0, '2025-04-23 13:47:00'),
(266, 4, '2025-04-24', '12:00:00', 0, '2025-04-23 13:47:00'),
(267, 4, '2025-04-24', '13:00:00', 0, '2025-04-23 13:47:00'),
(268, 4, '2025-04-24', '14:00:00', 0, '2025-04-23 13:47:00'),
(269, 4, '2025-04-24', '15:00:00', 0, '2025-04-23 13:47:00'),
(270, 4, '2025-04-24', '16:00:00', 0, '2025-04-23 13:47:00'),
(271, 4, '2025-04-24', '17:00:00', 0, '2025-04-23 13:47:00'),
(272, 4, '2025-04-25', '09:00:00', 0, '2025-04-23 13:47:00'),
(273, 4, '2025-04-25', '10:00:00', 0, '2025-04-23 13:47:00'),
(274, 4, '2025-04-25', '11:00:00', 0, '2025-04-23 13:47:00'),
(275, 4, '2025-04-25', '12:00:00', 0, '2025-04-23 13:47:00'),
(276, 4, '2025-04-25', '13:00:00', 0, '2025-04-23 13:47:00'),
(277, 4, '2025-04-25', '14:00:00', 0, '2025-04-23 13:47:00'),
(278, 4, '2025-04-25', '15:00:00', 0, '2025-04-23 13:47:00'),
(279, 4, '2025-04-25', '16:00:00', 0, '2025-04-23 13:47:00'),
(280, 4, '2025-04-25', '17:00:00', 0, '2025-04-23 13:47:00'),
(281, 4, '2025-04-26', '09:00:00', 0, '2025-04-23 13:47:00'),
(282, 4, '2025-04-26', '10:00:00', 0, '2025-04-23 13:47:00'),
(283, 4, '2025-04-26', '11:00:00', 0, '2025-04-23 13:47:00'),
(284, 4, '2025-04-26', '12:00:00', 0, '2025-04-23 13:47:00'),
(285, 4, '2025-04-26', '13:00:00', 0, '2025-04-23 13:47:00'),
(286, 4, '2025-04-26', '14:00:00', 0, '2025-04-23 13:47:00'),
(287, 4, '2025-04-26', '15:00:00', 0, '2025-04-23 13:47:00'),
(288, 4, '2025-04-26', '16:00:00', 0, '2025-04-23 13:47:00'),
(289, 4, '2025-04-26', '17:00:00', 0, '2025-04-23 13:47:00'),
(290, 4, '2025-04-27', '09:00:00', 0, '2025-04-23 13:47:00'),
(291, 4, '2025-04-27', '10:00:00', 0, '2025-04-23 13:47:00'),
(292, 4, '2025-04-27', '11:00:00', 0, '2025-04-23 13:47:00'),
(293, 4, '2025-04-27', '12:00:00', 0, '2025-04-23 13:47:00'),
(294, 4, '2025-04-27', '13:00:00', 0, '2025-04-23 13:47:00'),
(295, 4, '2025-04-27', '14:00:00', 0, '2025-04-23 13:47:00'),
(296, 4, '2025-04-27', '15:00:00', 0, '2025-04-23 13:47:00'),
(297, 4, '2025-04-27', '16:00:00', 0, '2025-04-23 13:47:00'),
(298, 4, '2025-04-27', '17:00:00', 0, '2025-04-23 13:47:00'),
(299, 4, '2025-04-28', '09:00:00', 0, '2025-04-23 13:47:00'),
(300, 4, '2025-04-28', '10:00:00', 0, '2025-04-23 13:47:00'),
(301, 4, '2025-04-28', '11:00:00', 0, '2025-04-23 13:47:00'),
(302, 4, '2025-04-28', '12:00:00', 0, '2025-04-23 13:47:00'),
(303, 4, '2025-04-28', '13:00:00', 0, '2025-04-23 13:47:00'),
(304, 4, '2025-04-28', '14:00:00', 0, '2025-04-23 13:47:00'),
(305, 4, '2025-04-28', '15:00:00', 0, '2025-04-23 13:47:00'),
(306, 4, '2025-04-28', '16:00:00', 0, '2025-04-23 13:47:00'),
(307, 4, '2025-04-28', '17:00:00', 0, '2025-04-23 13:47:00'),
(308, 4, '2025-04-29', '09:00:00', 1, '2025-04-23 13:47:00'),
(309, 4, '2025-04-29', '10:00:00', 0, '2025-04-23 13:47:00'),
(310, 4, '2025-04-29', '11:00:00', 0, '2025-04-23 13:47:00'),
(311, 4, '2025-04-29', '12:00:00', 0, '2025-04-23 13:47:00'),
(312, 4, '2025-04-29', '13:00:00', 0, '2025-04-23 13:47:00'),
(313, 4, '2025-04-29', '14:00:00', 0, '2025-04-23 13:47:00'),
(314, 4, '2025-04-29', '15:00:00', 0, '2025-04-23 13:47:00'),
(315, 4, '2025-04-29', '16:00:00', 0, '2025-04-23 13:47:00'),
(316, 4, '2025-04-29', '17:00:00', 0, '2025-04-23 13:47:00'),
(317, 6, '2025-04-23', '09:00:00', 0, '2025-04-23 13:47:00'),
(318, 6, '2025-04-23', '10:00:00', 0, '2025-04-23 13:47:00'),
(319, 6, '2025-04-23', '11:00:00', 0, '2025-04-23 13:47:00'),
(320, 6, '2025-04-23', '12:00:00', 0, '2025-04-23 13:47:00'),
(321, 6, '2025-04-23', '13:00:00', 0, '2025-04-23 13:47:00'),
(322, 6, '2025-04-23', '14:00:00', 0, '2025-04-23 13:47:00'),
(323, 6, '2025-04-23', '15:00:00', 0, '2025-04-23 13:47:00'),
(324, 6, '2025-04-23', '16:00:00', 0, '2025-04-23 13:47:00'),
(325, 6, '2025-04-23', '17:00:00', 0, '2025-04-23 13:47:00'),
(326, 6, '2025-04-24', '09:00:00', 0, '2025-04-23 13:47:00'),
(327, 6, '2025-04-24', '10:00:00', 0, '2025-04-23 13:47:00'),
(328, 6, '2025-04-24', '11:00:00', 0, '2025-04-23 13:47:00'),
(329, 6, '2025-04-24', '12:00:00', 0, '2025-04-23 13:47:00'),
(330, 6, '2025-04-24', '13:00:00', 0, '2025-04-23 13:47:00'),
(331, 6, '2025-04-24', '14:00:00', 0, '2025-04-23 13:47:00'),
(332, 6, '2025-04-24', '15:00:00', 0, '2025-04-23 13:47:00'),
(333, 6, '2025-04-24', '16:00:00', 0, '2025-04-23 13:47:00'),
(334, 6, '2025-04-24', '17:00:00', 0, '2025-04-23 13:47:00'),
(335, 6, '2025-04-25', '09:00:00', 0, '2025-04-23 13:47:00'),
(336, 6, '2025-04-25', '10:00:00', 0, '2025-04-23 13:47:00'),
(337, 6, '2025-04-25', '11:00:00', 0, '2025-04-23 13:47:00'),
(338, 6, '2025-04-25', '12:00:00', 0, '2025-04-23 13:47:00'),
(339, 6, '2025-04-25', '13:00:00', 0, '2025-04-23 13:47:00'),
(340, 6, '2025-04-25', '14:00:00', 0, '2025-04-23 13:47:00'),
(341, 6, '2025-04-25', '15:00:00', 0, '2025-04-23 13:47:00'),
(342, 6, '2025-04-25', '16:00:00', 0, '2025-04-23 13:47:00'),
(343, 6, '2025-04-25', '17:00:00', 0, '2025-04-23 13:47:00'),
(344, 6, '2025-04-26', '09:00:00', 0, '2025-04-23 13:47:00'),
(345, 6, '2025-04-26', '10:00:00', 0, '2025-04-23 13:47:00'),
(346, 6, '2025-04-26', '11:00:00', 0, '2025-04-23 13:47:00'),
(347, 6, '2025-04-26', '12:00:00', 0, '2025-04-23 13:47:00'),
(348, 6, '2025-04-26', '13:00:00', 0, '2025-04-23 13:47:00'),
(349, 6, '2025-04-26', '14:00:00', 0, '2025-04-23 13:47:00'),
(350, 6, '2025-04-26', '15:00:00', 0, '2025-04-23 13:47:00'),
(351, 6, '2025-04-26', '16:00:00', 0, '2025-04-23 13:47:00'),
(352, 6, '2025-04-26', '17:00:00', 0, '2025-04-23 13:47:00'),
(353, 6, '2025-04-27', '09:00:00', 0, '2025-04-23 13:47:00'),
(354, 6, '2025-04-27', '10:00:00', 0, '2025-04-23 13:47:00'),
(355, 6, '2025-04-27', '11:00:00', 0, '2025-04-23 13:47:00'),
(356, 6, '2025-04-27', '12:00:00', 0, '2025-04-23 13:47:00'),
(357, 6, '2025-04-27', '13:00:00', 0, '2025-04-23 13:47:00'),
(358, 6, '2025-04-27', '14:00:00', 0, '2025-04-23 13:47:00'),
(359, 6, '2025-04-27', '15:00:00', 0, '2025-04-23 13:47:00'),
(360, 6, '2025-04-27', '16:00:00', 0, '2025-04-23 13:47:00'),
(361, 6, '2025-04-27', '17:00:00', 0, '2025-04-23 13:47:00'),
(362, 6, '2025-04-28', '09:00:00', 1, '2025-04-23 13:47:00'),
(363, 6, '2025-04-28', '10:00:00', 0, '2025-04-23 13:47:00'),
(364, 6, '2025-04-28', '11:00:00', 0, '2025-04-23 13:47:00'),
(365, 6, '2025-04-28', '12:00:00', 0, '2025-04-23 13:47:00'),
(366, 6, '2025-04-28', '13:00:00', 0, '2025-04-23 13:47:00'),
(367, 6, '2025-04-28', '14:00:00', 0, '2025-04-23 13:47:00'),
(368, 6, '2025-04-28', '15:00:00', 0, '2025-04-23 13:47:00'),
(369, 6, '2025-04-28', '16:00:00', 0, '2025-04-23 13:47:00'),
(370, 6, '2025-04-28', '17:00:00', 0, '2025-04-23 13:47:00'),
(371, 6, '2025-04-29', '09:00:00', 0, '2025-04-23 13:47:00'),
(372, 6, '2025-04-29', '10:00:00', 0, '2025-04-23 13:47:00'),
(373, 6, '2025-04-29', '11:00:00', 0, '2025-04-23 13:47:00'),
(374, 6, '2025-04-29', '12:00:00', 0, '2025-04-23 13:47:00'),
(375, 6, '2025-04-29', '13:00:00', 0, '2025-04-23 13:47:00'),
(376, 6, '2025-04-29', '14:00:00', 0, '2025-04-23 13:47:00'),
(377, 6, '2025-04-29', '15:00:00', 0, '2025-04-23 13:47:00'),
(378, 6, '2025-04-29', '16:00:00', 0, '2025-04-23 13:47:00'),
(379, 6, '2025-04-29', '17:00:00', 0, '2025-04-23 13:47:00');

-- --------------------------------------------------------

--
-- Table structure for table `emergency_bookings`
--

CREATE TABLE `emergency_bookings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `hospital_id` bigint(20) UNSIGNED NOT NULL,
  `ambulance_type` enum('normal','air') NOT NULL,
  `pickup_location` text NOT NULL,
  `emergency_type` varchar(255) NOT NULL,
  `notes` text DEFAULT NULL,
  `status` enum('dispatched','pickup','completed','cancelled') DEFAULT 'dispatched',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `emergency_bookings`
--

INSERT INTO `emergency_bookings` (`id`, `user_id`, `hospital_id`, `ambulance_type`, `pickup_location`, `emergency_type`, `notes`, `status`, `created_at`, `updated_at`) VALUES
(3, 1, 3, 'normal', 'Aftabnagar', 'Electric shock', 'Come fast paitent dying', 'dispatched', '2025-04-27 07:44:01', '2025-04-27 07:44:01'),
(4, 1, 8, 'normal', 'Aftabnagar', 'Electric shock', NULL, 'dispatched', '2025-04-27 07:53:51', '2025-04-27 07:53:51');

-- --------------------------------------------------------

--
-- Table structure for table `emergency_services`
--

CREATE TABLE `emergency_services` (
  `service_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `service_type` varchar(50) DEFAULT NULL,
  `request_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` varchar(20) DEFAULT NULL,
  `location` text DEFAULT NULL,
  `notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `health_goals`
--

CREATE TABLE `health_goals` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `category` varchar(50) DEFAULT NULL,
  `target_value` decimal(10,2) DEFAULT NULL,
  `current_value` decimal(10,2) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `target_date` date DEFAULT NULL,
  `status` enum('active','completed','failed') DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `health_metrics`
--

CREATE TABLE `health_metrics` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `weight` decimal(5,2) DEFAULT NULL,
  `height` decimal(5,2) DEFAULT NULL,
  `blood_pressure` varchar(20) DEFAULT NULL,
  `heart_rate` int(11) DEFAULT NULL,
  `blood_sugar` decimal(5,2) DEFAULT NULL,
  `sleep_hours` decimal(3,1) DEFAULT NULL,
  `mood` varchar(50) DEFAULT NULL,
  `measured_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hospitals`
--

CREATE TABLE `hospitals` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `address` text NOT NULL,
  `phone` varchar(20) NOT NULL,
  `emergency_phone` varchar(20) NOT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `available_beds` int(11) DEFAULT 0,
  `wait_time` int(11) DEFAULT 0,
  `has_air_ambulance` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `normal_ambulances` int(10) UNSIGNED DEFAULT 5,
  `air_ambulances` int(10) UNSIGNED DEFAULT 1,
  `available_ambulances` int(10) UNSIGNED GENERATED ALWAYS AS (`normal_ambulances` + `air_ambulances`) STORED
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hospitals`
--

INSERT INTO `hospitals` (`id`, `name`, `address`, `phone`, `emergency_phone`, `latitude`, `longitude`, `available_beds`, `wait_time`, `has_air_ambulance`, `created_at`, `updated_at`, `normal_ambulances`, `air_ambulances`) VALUES
(1, 'Square Hospitals Ltd', '18/F, Bir Uttam Qazi Nuruzzaman Sarak, West Panthapath', '+880-2-8159457', '+880-2-8142431', 23.75110000, 90.37850000, 50, 20, 1, '2025-04-23 14:47:40', '2025-04-23 14:47:40', 5, 1),
(2, 'United Hospital Limited', 'Plot 15, Road 71, Gulshan', '+880-2-8836444', '+880-2-8836000', 23.80120000, 90.41450000, 45, 15, 1, '2025-04-23 14:47:40', '2025-04-23 14:47:40', 5, 1),
(3, 'Apollo Hospitals Dhaka', 'Plot 81, Block E, Bashundhara R/A', '+880-2-8401661', '+880-2-8401600', 23.81390000, 90.43110000, 60, 25, 1, '2025-04-23 14:47:40', '2025-04-27 13:44:58', 0, 1),
(4, 'Evercare Hospital Dhaka', 'Plot 81, Block E, Bashundhara R/A', '+880-2-8833939', '+880-2-8833939', 23.81360000, 90.43210000, 40, 30, 0, '2025-04-23 14:47:40', '2025-04-23 14:47:40', 5, 1),
(5, 'Bangladesh Medical College Hospital', 'House-34, Road-14/A, Dhanmondi R/A', '+880-2-9669480', '+880-2-9661551', 23.74610000, 90.37420000, 35, 20, 0, '2025-04-23 14:47:40', '2025-04-23 14:47:40', 5, 1),
(6, 'Labaid Specialized Hospital', 'House-6, Road-4, Dhanmondi', '+880-2-9676356', '+880-2-9676356', 23.74140000, 90.38140000, 30, 15, 0, '2025-04-23 14:47:40', '2025-04-23 14:47:40', 5, 1),
(7, 'Ibn Sina Hospital', 'House-48, Road-9/A, Dhanmondi', '+880-2-9128835', '+880-2-9128835', 23.74450000, 90.37700000, 25, 25, 0, '2025-04-23 14:47:40', '2025-04-23 14:47:40', 5, 1),
(8, 'Dhaka Medical College Hospital', 'Secretariat Rd, Shahbag', '+880-2-8626812', '+880-2-8626812', 23.72720000, 90.39730000, 99, 40, 1, '2025-04-23 14:47:40', '2025-04-27 13:53:51', 4, 1),
(9, 'Popular Medical College Hospital', 'Dhanmondi-2, Dhaka', '+880-2-9669480', '+880-2-9669480', 23.74370000, 90.37510000, 40, 20, 0, '2025-04-23 14:47:40', '2025-04-23 14:47:40', 5, 1),
(10, 'Green Life Medical College Hospital', '32 Green Road, Dhanmondi', '+880-2-9612345', '+880-2-9612345', 23.75050000, 90.38330000, 35, 30, 0, '2025-04-23 14:47:40', '2025-04-23 14:47:40', 5, 1);

-- --------------------------------------------------------

--
-- Table structure for table `insurance_policies`
--

CREATE TABLE `insurance_policies` (
  `policy_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `policy_type` varchar(50) DEFAULT NULL,
  `policy_number` varchar(50) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `coverage_amount` decimal(10,2) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `medical_records`
--

CREATE TABLE `medical_records` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `doctor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `record_type` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `diagnosis` text DEFAULT NULL,
  `treatment` text DEFAULT NULL,
  `status` enum('active','completed') DEFAULT 'active',
  `file_path` varchar(255) DEFAULT NULL,
  `next_appointment` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `medical_records`
--

INSERT INTO `medical_records` (`id`, `user_id`, `doctor_id`, `record_type`, `description`, `diagnosis`, `treatment`, `status`, `file_path`, `next_appointment`, `created_at`, `updated_at`) VALUES
(11, 1, 2, 'General Checkup', 'Regular health examination conducted', 'Patient is in good health. BP: 120/80, Heart Rate: 72 bpm', 'Regular exercise and balanced diet recommended. Take vitamins daily.', 'completed', NULL, '2024-05-15 03:30:00', '2025-04-21 20:04:17', '2025-04-21 20:04:17');

-- --------------------------------------------------------

--
-- Table structure for table `medical_record_shares`
--

CREATE TABLE `medical_record_shares` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `medical_record_id` bigint(20) UNSIGNED NOT NULL,
  `shared_with` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`shared_with`)),
  `provider_email` varchar(255) NOT NULL,
  `valid_until` date NOT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `medical_record_shares`
--

INSERT INTO `medical_record_shares` (`id`, `medical_record_id`, `shared_with`, `provider_email`, `valid_until`, `notes`, `created_at`, `updated_at`) VALUES
(1, 11, '[\"hospital\"]', 'ifaz@gmail.com', '2025-04-24', NULL, '2025-04-21 20:54:29', '2025-04-21 20:54:29'),
(2, 11, '[\"hospital\"]', 'ifaz@gmail.com', '2025-04-24', NULL, '2025-04-21 20:56:59', '2025-04-21 20:56:59'),
(3, 11, '[\"hospital\"]', 'monirakib10@gmail.com', '2025-04-24', NULL, '2025-04-21 20:57:22', '2025-04-21 20:57:22'),
(4, 11, '[\"insurance\"]', 'akib11.dhaka@gmail.com', '2025-04-24', NULL, '2025-04-21 20:58:14', '2025-04-21 20:58:14'),
(5, 11, '[\"hospital\"]', 'ifaz@gmail.com', '2025-04-26', NULL, '2025-04-23 10:56:57', '2025-04-23 10:56:57');

-- --------------------------------------------------------

--
-- Table structure for table `medical_travel`
--

CREATE TABLE `medical_travel` (
  `booking_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `destination` varchar(100) DEFAULT NULL,
  `departure_date` date DEFAULT NULL,
  `return_date` date DEFAULT NULL,
  `travel_purpose` text DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `medical_users`
--

CREATE TABLE `medical_users` (
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `first_name` varchar(255) NOT NULL,
  `last_name` varchar(255) NOT NULL,
  `specialization` varchar(100) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `date_of_birth` date DEFAULT NULL,
  `gender` enum('male','female','other') DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `role` enum('patient','doctor','admin') DEFAULT 'patient'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `medical_users`
--

INSERT INTO `medical_users` (`user_id`, `first_name`, `last_name`, `specialization`, `email`, `password`, `date_of_birth`, `gender`, `phone`, `address`, `created_at`, `updated_at`, `role`) VALUES
(1, 'Monir', 'Akib', NULL, 'monirakib@gmail.com', '$2y$12$sKtKAD3kHyX04XR1zBBeQ./MTwPq0VyjqvKbeRA3wnP3hfTOkJPvK', '2025-04-03', 'male', '01705502194', 'Lake City Concord, Namapara, Khilkhet', '2025-04-20 10:15:03', '2025-04-27 05:04:02', 'admin'),
(2, 'Ifaz', 'Alamgir', 'Cardiologist', 'ifaz@gmail.com', '$2y$12$rCtSnqy9GTVrmc7WOr6dC.UTID1rOW8fwNdR8bVKIJVjP4Jbswmhi', '2002-01-07', 'male', '01705502194', 'Lake City Concord, Namapara, Khilkhet', '2025-04-21 07:20:36', '2025-04-21 07:20:36', 'doctor'),
(3, 'Imteshar', 'Ahmed', NULL, 'ia.yamin@gmail.com', '$2y$12$Eujnxx1FbxHK5qplSHbDnegwaY7rEQYyAu3TtfHJgiR.c89GuTZ9S', '2002-02-05', 'male', '01739933678', 'Lake City Concord, Namapara, Khilkhet', '2025-04-21 07:23:17', '2025-04-21 07:23:17', 'patient'),
(4, 'Humaira', 'Maria', 'Gynecologic', 'maria@gmail.com', '$2y$12$XcyLMl5PoHHDdwWy6ujOFuOzWNOmJib7FiqLaCXQRtyB.jbEMC3IC', '2001-09-20', 'male', '01739933678', 'Lake City Concord, Namapara, Khilkhet', '2025-04-21 08:34:33', '2025-04-21 08:34:33', 'doctor'),
(6, 'Mir', 'Upoma', 'Psychiatrist', 'upoma@gmail.com', '$2y$12$5IjzFGxBirJMJCo0IWtfrO4l0RreRgHx4EFKR16Kd6bu2IAimosnu', '2001-07-16', 'female', '0177777777', 'Lake City Concord, Namapara, Khilkhet', '2025-04-21 08:42:11', '2025-04-21 08:42:11', 'doctor');

-- --------------------------------------------------------

--
-- Table structure for table `medication_reminders`
--

CREATE TABLE `medication_reminders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `medication_name` varchar(255) DEFAULT NULL,
  `dosage` varchar(100) DEFAULT NULL,
  `frequency` varchar(100) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `reminder_time` time DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `status` enum('active','completed','cancelled') DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_04_21_195518_create_medical_records_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `online_consultations`
--

CREATE TABLE `online_consultations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `appointment_id` bigint(20) UNSIGNED NOT NULL,
  `meeting_link` varchar(255) NOT NULL,
  `patient_joined_at` timestamp NULL DEFAULT NULL,
  `doctor_joined_at` timestamp NULL DEFAULT NULL,
  `ended_at` timestamp NULL DEFAULT NULL,
  `prescription` text DEFAULT NULL,
  `consultation_notes` text DEFAULT NULL,
  `status` enum('waiting','ongoing','completed','cancelled') DEFAULT 'waiting',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `online_consultations`
--

INSERT INTO `online_consultations` (`id`, `appointment_id`, `meeting_link`, `patient_joined_at`, `doctor_joined_at`, `ended_at`, `prescription`, `consultation_notes`, `status`, `created_at`, `updated_at`) VALUES
(1, 4, 'consultation-680e169b47dd6', NULL, NULL, NULL, NULL, NULL, 'waiting', '2025-04-27 05:35:55', '2025-04-27 05:35:55');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('3ZlqYvTxFp79J3rAjbTx94Ta0FVorXj3ziCpxjiW', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiUDNBSVVyc1J5S3FUNFVBUHV0TXV2UHowV0pWUTJjZ2pENDBuY2d0cyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9kYXNoYm9hcmQiO31zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO30=', 1745762627);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `doctor_id` (`doctor_id`),
  ADD KEY `slot_id` (`slot_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `doctor_slots`
--
ALTER TABLE `doctor_slots`
  ADD PRIMARY KEY (`id`),
  ADD KEY `doctor_id` (`doctor_id`);

--
-- Indexes for table `emergency_bookings`
--
ALTER TABLE `emergency_bookings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `hospital_id` (`hospital_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `health_goals`
--
ALTER TABLE `health_goals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `health_metrics`
--
ALTER TABLE `health_metrics`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `hospitals`
--
ALTER TABLE `hospitals`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `medical_records`
--
ALTER TABLE `medical_records`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `doctor_id` (`doctor_id`);

--
-- Indexes for table `medical_record_shares`
--
ALTER TABLE `medical_record_shares`
  ADD PRIMARY KEY (`id`),
  ADD KEY `medical_record_id` (`medical_record_id`);

--
-- Indexes for table `medical_users`
--
ALTER TABLE `medical_users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `medication_reminders`
--
ALTER TABLE `medication_reminders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `online_consultations`
--
ALTER TABLE `online_consultations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `appointment_id` (`appointment_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `doctor_slots`
--
ALTER TABLE `doctor_slots`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=446;

--
-- AUTO_INCREMENT for table `emergency_bookings`
--
ALTER TABLE `emergency_bookings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `health_goals`
--
ALTER TABLE `health_goals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `health_metrics`
--
ALTER TABLE `health_metrics`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hospitals`
--
ALTER TABLE `hospitals`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `medical_records`
--
ALTER TABLE `medical_records`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `medical_record_shares`
--
ALTER TABLE `medical_record_shares`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `medical_users`
--
ALTER TABLE `medical_users`
  MODIFY `user_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `medication_reminders`
--
ALTER TABLE `medication_reminders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `online_consultations`
--
ALTER TABLE `online_consultations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `appointments`
--
ALTER TABLE `appointments`
  ADD CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `medical_users` (`user_id`),
  ADD CONSTRAINT `appointments_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `medical_users` (`user_id`),
  ADD CONSTRAINT `appointments_ibfk_3` FOREIGN KEY (`slot_id`) REFERENCES `doctor_slots` (`id`);

--
-- Constraints for table `doctor_slots`
--
ALTER TABLE `doctor_slots`
  ADD CONSTRAINT `doctor_slots_ibfk_1` FOREIGN KEY (`doctor_id`) REFERENCES `medical_users` (`user_id`);

--
-- Constraints for table `emergency_bookings`
--
ALTER TABLE `emergency_bookings`
  ADD CONSTRAINT `emergency_bookings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `medical_users` (`user_id`),
  ADD CONSTRAINT `emergency_bookings_ibfk_2` FOREIGN KEY (`hospital_id`) REFERENCES `hospitals` (`id`);

--
-- Constraints for table `health_goals`
--
ALTER TABLE `health_goals`
  ADD CONSTRAINT `health_goals_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `medical_users` (`user_id`);

--
-- Constraints for table `health_metrics`
--
ALTER TABLE `health_metrics`
  ADD CONSTRAINT `health_metrics_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `medical_users` (`user_id`);

--
-- Constraints for table `medical_records`
--
ALTER TABLE `medical_records`
  ADD CONSTRAINT `medical_records_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `medical_users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `medical_records_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `medical_users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `medical_record_shares`
--
ALTER TABLE `medical_record_shares`
  ADD CONSTRAINT `medical_record_shares_ibfk_1` FOREIGN KEY (`medical_record_id`) REFERENCES `medical_records` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `medication_reminders`
--
ALTER TABLE `medication_reminders`
  ADD CONSTRAINT `medication_reminders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `medical_users` (`user_id`);

--
-- Constraints for table `online_consultations`
--
ALTER TABLE `online_consultations`
  ADD CONSTRAINT `online_consultations_ibfk_1` FOREIGN KEY (`appointment_id`) REFERENCES `appointments` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
