-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 08, 2026 at 05:30 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `notification_system`
--
CREATE DATABASE IF NOT EXISTS `notification_system` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `notification_system`;

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `table_name` varchar(50) DEFAULT NULL,
  `record_id` int(11) DEFAULT NULL,
  `details` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `table_name`, `record_id`, `details`, `ip_address`, `created_at`) VALUES
(1, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-03-12 14:36:10'),
(2, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-03-12 19:29:44'),
(3, 1, 'CREATE_NOTIFICATION', 'notifications', 6, 'Created: Tomorrow Holiday | Filtered: 0', '::1', '2026-03-12 19:32:04'),
(4, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-03-12 19:32:47'),
(5, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-03-12 19:32:51'),
(6, 2, 'SURVEY_SUBMIT', 'survey_responses', NULL, 'Survey submitted', '::1', '2026-03-12 19:38:37'),
(7, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-03-12 19:44:34'),
(8, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-03-12 19:44:37'),
(9, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-03-12 19:50:46'),
(10, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-03-12 19:50:57'),
(11, 1, 'DELETE_NOTIFICATION', 'notifications', 6, NULL, '::1', '2026-03-12 19:51:54'),
(12, 1, 'UPDATE_NOTIFICATION', 'notifications', 5, 'Updated: Library Extended Hours This Week', '::1', '2026-03-12 19:52:27'),
(13, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-03-12 19:53:58'),
(14, 3, 'LOGIN', 'users', 3, 'User logged in', '::1', '2026-03-12 19:54:03'),
(15, 3, 'LOGOUT', 'users', 3, 'User logged out', '::1', '2026-03-12 20:10:15'),
(16, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-03-12 20:10:18'),
(17, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-03-12 20:11:31'),
(18, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-03-19 13:03:05'),
(19, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-03-19 13:04:35'),
(20, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-03-19 13:04:40'),
(21, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-13 11:36:53'),
(22, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-13 11:37:08'),
(23, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-13 11:37:22'),
(24, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-13 11:37:46'),
(25, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-13 11:38:11'),
(26, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-13 11:38:27'),
(27, 3, 'LOGIN', 'users', 3, 'User logged in', '::1', '2026-04-13 11:39:18'),
(28, 3, 'LOGOUT', 'users', 3, 'User logged out', '::1', '2026-04-13 11:39:54'),
(29, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-13 11:40:22'),
(30, 1, 'CREATE_NOTIFICATION', 'notifications', 7, 'Created: Happy New Year | Filtered: 0', '::1', '2026-04-13 11:41:41'),
(31, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-13 11:41:47'),
(32, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-13 11:41:51'),
(33, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-14 10:40:53'),
(34, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-14 10:51:22'),
(35, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-14 10:51:28'),
(36, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-15 10:37:40'),
(37, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-15 11:07:35'),
(38, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-15 11:07:41'),
(39, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-15 11:07:45'),
(40, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-15 11:09:13'),
(41, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-15 11:09:16'),
(42, 1, 'CREATE_NOTIFICATION', 'notifications', 8, 'Created: Thesis deadlne | Filtered: 0', '::1', '2026-04-15 11:10:07'),
(43, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-15 11:10:12'),
(44, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-15 11:10:16'),
(45, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-15 11:11:00'),
(46, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-15 11:11:04'),
(47, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-15 11:11:11'),
(48, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-15 11:11:14'),
(49, 1, 'CREATE_NOTIFICATION', 'notifications', 9, 'Created: happy holi | Filtered: 0', '::1', '2026-04-15 11:11:37'),
(50, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-15 11:11:44'),
(51, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-15 11:11:47'),
(52, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-16 09:16:12'),
(53, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-16 09:21:47'),
(54, 3, 'LOGIN', 'users', 3, 'User logged in', '::1', '2026-04-16 09:22:41'),
(55, 3, 'LOGOUT', 'users', 3, 'User logged out', '::1', '2026-04-16 09:22:54'),
(56, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-16 09:22:57'),
(57, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-16 09:24:32'),
(58, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-16 09:24:36'),
(59, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-16 09:31:09'),
(60, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-16 09:31:13'),
(61, 1, 'CREATE_NOTIFICATION', 'notifications', 10, 'Created: Happy Friday | Filtered: 0', '::1', '2026-04-16 09:32:02'),
(62, 1, 'CREATE_NOTIFICATION', 'notifications', 11, 'Created: Thesis Defend | Filtered: 0', '::1', '2026-04-16 09:32:38'),
(63, 1, 'UPDATE_NOTIFICATION', 'notifications', 11, 'Updated: Thesis Defend', '::1', '2026-04-16 09:32:57'),
(64, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-16 09:33:03'),
(65, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-16 09:33:08'),
(66, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-16 09:39:01'),
(67, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-16 09:39:12'),
(68, 1, 'CREATE_USER', 'users', 4, 'Created student: Santosh Shah', '::1', '2026-04-16 09:41:33'),
(69, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-16 09:41:48'),
(70, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-16 09:41:51'),
(71, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-16 09:46:22'),
(72, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-16 09:46:27'),
(73, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-16 09:46:37'),
(74, NULL, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-16 09:46:47'),
(75, NULL, 'SURVEY_SUBMIT', 'survey_responses', NULL, 'Survey submitted', '::1', '2026-04-16 09:47:39'),
(76, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-16 10:29:56'),
(77, 1, 'CREATE_NOTIFICATION', 'notifications', 12, 'Created: Assignment Deadline | Filtered: 0', '::1', '2026-04-16 10:32:19'),
(78, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-17 10:17:18'),
(79, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-17 10:39:44'),
(80, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-17 10:40:12'),
(81, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-17 10:57:53'),
(82, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-17 10:57:57'),
(83, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-17 10:58:21'),
(84, 3, 'LOGIN', 'users', 3, 'User logged in', '::1', '2026-04-17 10:58:25'),
(85, 3, 'LOGOUT', 'users', 3, 'User logged out', '::1', '2026-04-17 11:01:50'),
(86, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-17 11:01:55'),
(87, 3, 'LOGIN', 'users', 3, 'User logged in', '::1', '2026-04-17 11:07:51'),
(88, 3, 'LOGOUT', 'users', 3, 'User logged out', '::1', '2026-04-17 11:08:52'),
(89, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-17 11:08:54'),
(90, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-17 11:10:32'),
(91, 6, 'LOGIN', 'users', 6, 'User logged in', '::1', '2026-04-17 11:10:41'),
(92, 6, 'LOGOUT', 'users', 6, 'User logged out', '::1', '2026-04-17 11:12:42'),
(93, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-17 11:12:46'),
(94, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-17 11:12:59'),
(95, 6, 'LOGIN', 'users', 6, 'User logged in', '::1', '2026-04-17 11:13:04'),
(96, 6, 'LOGOUT', 'users', 6, 'User logged out', '::1', '2026-04-17 11:19:42'),
(97, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-17 11:19:45'),
(98, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-17 11:24:07'),
(99, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-17 11:24:11'),
(100, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-17 11:25:39'),
(101, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-17 11:25:44'),
(102, 1, 'CREATE_NOTIFICATION', 'notifications', 13, 'Created: Discount sale | Filtered: 1', '::1', '2026-04-17 11:30:41'),
(103, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-17 11:30:48'),
(104, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-17 11:30:52'),
(105, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-17 11:31:48'),
(106, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-17 11:31:53'),
(107, 1, 'CREATE_NOTIFICATION', 'notifications', 14, 'Created: campus event | Filtered: 0', '::1', '2026-04-17 11:35:09'),
(108, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-17 11:35:13'),
(109, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-17 11:35:19'),
(110, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-20 07:39:32'),
(111, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 04:05:27'),
(112, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 04:05:44'),
(113, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 04:05:49'),
(114, 1, 'CREATE_NOTIFICATION', 'notifications', 15, 'Created: farewell program | Filtered: 0', '::1', '2026-04-21 04:06:27'),
(115, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 04:06:36'),
(116, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 04:06:39'),
(117, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 04:20:13'),
(118, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 04:20:16'),
(119, 1, 'CREATE_NOTIFICATION', 'notifications', 16, 'Created: Phase Test tomorrow 12 am | Filtered: 0', '::1', '2026-04-21 04:21:15'),
(120, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 04:21:31'),
(121, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 04:21:35'),
(122, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 04:21:53'),
(123, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 04:21:56'),
(124, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 04:22:12'),
(125, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 04:22:17'),
(126, 1, 'CREATE_NOTIFICATION', 'notifications', 17, 'Created: Ester Holiday | Filtered: 0', '::1', '2026-04-21 04:23:03'),
(127, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 04:23:07'),
(128, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 04:23:09'),
(129, 1, 'CREATE_NOTIFICATION', 'notifications', 18, 'Created: thesis meeting | Filtered: 0', '::1', '2026-04-21 04:24:17'),
(130, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 04:24:22'),
(131, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 04:24:26'),
(132, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 04:27:51'),
(133, 3, 'LOGIN', 'users', 3, 'User logged in', '::1', '2026-04-21 04:27:54'),
(134, 3, 'LOGOUT', 'users', 3, 'User logged out', '::1', '2026-04-21 04:29:31'),
(135, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 04:29:37'),
(136, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 04:35:24'),
(137, 3, 'LOGIN', 'users', 3, 'User logged in', '::1', '2026-04-21 04:35:30'),
(138, 3, 'LOGOUT', 'users', 3, 'User logged out', '::1', '2026-04-21 04:40:24'),
(139, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 04:40:27'),
(140, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 04:45:32'),
(141, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 04:45:36'),
(142, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 04:46:29'),
(143, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 04:46:31'),
(144, 1, 'DELETE_NOTIFICATION', 'notifications', 13, NULL, '::1', '2026-04-21 04:46:54'),
(145, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 04:46:58'),
(146, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 04:47:01'),
(147, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 04:47:53'),
(148, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 04:48:44'),
(149, 1, 'CREATE_NOTIFICATION', 'notifications', 19, 'Created: Sunday Meeting | Filtered: 0', '::1', '2026-04-21 04:55:26'),
(150, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 04:55:31'),
(151, NULL, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 04:55:47'),
(152, NULL, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 10:04:01'),
(153, NULL, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 10:04:13'),
(154, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 10:04:17'),
(155, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 10:04:34'),
(156, NULL, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 10:04:39'),
(157, NULL, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 10:04:54'),
(158, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 10:04:59'),
(159, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 10:05:42'),
(160, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 10:05:46'),
(161, 1, 'CREATE_NOTIFICATION', 'notifications', 20, 'Created: football match | Filtered: 0', '::1', '2026-04-21 10:06:13'),
(162, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 10:06:18'),
(163, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 10:06:21'),
(164, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 10:10:35'),
(165, 3, 'LOGIN', 'users', 3, 'User logged in', '::1', '2026-04-21 10:10:39'),
(166, 3, 'LOGOUT', 'users', 3, 'User logged out', '::1', '2026-04-21 10:11:38'),
(167, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 10:11:42'),
(168, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 10:39:54'),
(169, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 10:40:00'),
(170, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 10:44:23'),
(171, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 10:44:26'),
(172, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 10:44:33'),
(173, 3, 'LOGIN', 'users', 3, 'User logged in', '::1', '2026-04-21 10:44:37'),
(174, 3, 'LOGOUT', 'users', 3, 'User logged out', '::1', '2026-04-21 10:45:22'),
(175, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 10:45:25'),
(176, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 10:55:04'),
(177, 3, 'LOGIN', 'users', 3, 'User logged in', '::1', '2026-04-21 10:55:07'),
(178, 3, 'LOGOUT', 'users', 3, 'User logged out', '::1', '2026-04-21 10:55:32'),
(179, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 10:55:37'),
(180, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 10:56:21'),
(181, NULL, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 10:56:32'),
(182, NULL, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 11:11:39'),
(183, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 11:11:43'),
(184, 1, 'CREATE_NOTIFICATION', 'notifications', 21, 'Created: Presntation of thesis | Filtered: 0', '::1', '2026-04-21 11:12:34'),
(185, 1, 'CREATE_NOTIFICATION', 'notifications', 22, 'Created: fire | Filtered: 0', '::1', '2026-04-21 11:13:12'),
(186, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 11:13:16'),
(187, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 11:13:19'),
(188, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 11:27:24'),
(189, NULL, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 11:27:29'),
(190, NULL, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 11:29:19'),
(191, NULL, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 11:29:22'),
(192, NULL, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 11:30:37'),
(193, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 11:30:40'),
(194, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 11:31:07'),
(195, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 11:31:18'),
(196, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 11:31:43'),
(197, NULL, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 11:31:45'),
(198, NULL, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 11:32:51'),
(199, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 11:32:54'),
(200, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 11:34:37'),
(201, NULL, 'LOGIN', 'users', 7, 'User logged in', '::1', '2026-04-21 11:34:48'),
(202, NULL, 'LOGOUT', 'users', 7, 'User logged out', '::1', '2026-04-21 11:35:57'),
(203, NULL, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 11:35:59'),
(204, NULL, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 11:36:10'),
(205, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 11:36:14'),
(206, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 11:37:36'),
(207, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 11:37:40'),
(208, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 11:42:39'),
(209, 3, 'LOGIN', 'users', 3, 'User logged in', '::1', '2026-04-21 11:42:42'),
(210, 3, 'LOGOUT', 'users', 3, 'User logged out', '::1', '2026-04-21 11:43:02'),
(211, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 11:43:06'),
(212, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 11:43:43'),
(213, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 11:43:47'),
(214, 1, 'CREATE_NOTIFICATION', 'notifications', 23, 'Created: cultural program | Filtered: 0', '::1', '2026-04-21 11:44:32'),
(215, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 11:44:36'),
(216, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 11:44:40'),
(217, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 11:47:15'),
(218, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 11:47:19'),
(219, NULL, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 13:03:03'),
(220, NULL, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 13:03:26'),
(221, NULL, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 13:03:29'),
(222, NULL, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 13:03:59'),
(223, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 13:04:05'),
(224, 1, 'CREATE_NOTIFICATION', 'notifications', 24, 'Created: Happy Birthday | Filtered: 0', '::1', '2026-04-21 13:15:29'),
(225, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 13:15:36'),
(226, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 13:15:40'),
(227, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 13:16:19'),
(228, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 13:16:24'),
(229, 1, 'CREATE_NOTIFICATION', 'notifications', 25, 'Created: Hearing | Filtered: 0', '::1', '2026-04-21 13:17:21'),
(230, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 13:17:25'),
(231, NULL, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 13:17:33'),
(232, NULL, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 13:21:31'),
(233, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 13:21:39'),
(234, 1, 'CREATE_NOTIFICATION', 'notifications', 26, 'Created: Special Meeting | Filtered: 0', '::1', '2026-04-21 13:22:19'),
(235, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 13:22:23'),
(236, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 13:22:28'),
(237, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 13:23:28'),
(238, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 13:23:34'),
(239, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 13:24:10'),
(240, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 13:24:15'),
(241, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 13:27:22'),
(242, NULL, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 13:27:25'),
(243, NULL, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 13:35:51'),
(244, NULL, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 13:35:53'),
(245, NULL, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 13:37:09'),
(246, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 13:37:17'),
(247, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 13:38:01'),
(248, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 13:38:05'),
(249, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 13:43:40'),
(250, NULL, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 13:43:43'),
(251, NULL, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 13:44:02'),
(252, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 13:44:07'),
(253, 1, 'CREATE_NOTIFICATION', 'notifications', 27, 'Created: Orienntation Program | Filtered: 0', '::1', '2026-04-21 13:44:50'),
(254, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 13:44:55'),
(255, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 13:44:59'),
(256, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 13:45:48'),
(257, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 13:45:52'),
(258, NULL, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-22 09:01:30'),
(259, NULL, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-22 09:02:22'),
(260, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-22 09:02:25'),
(261, 1, 'CREATE_NOTIFICATION', 'notifications', 28, 'Created: Thesis Deadline | Filtered: 0', '::1', '2026-04-22 09:02:56'),
(262, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-22 09:03:03'),
(263, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-22 09:03:07'),
(264, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-22 09:04:57'),
(265, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-22 09:05:01'),
(266, 1, 'CREATE_NOTIFICATION', 'notifications', 29, 'Created: assignment deadline | Filtered: 0', '::1', '2026-04-22 09:13:11'),
(267, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-22 09:13:29'),
(268, NULL, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-22 09:13:31'),
(269, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-22 10:41:08'),
(270, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-22 13:08:50'),
(271, 1, 'CREATE_NOTIFICATION', 'notifications', 30, 'Created: Deadline of assignment | Filtered: 0', '::1', '2026-04-22 13:09:45'),
(272, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-22 13:09:50'),
(273, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-22 13:09:53'),
(274, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-22 13:11:59'),
(275, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-22 13:12:02'),
(276, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-22 13:12:57'),
(277, NULL, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-22 13:16:29'),
(278, NULL, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-22 13:18:39'),
(279, NULL, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-22 13:18:51'),
(280, NULL, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-23 05:42:17'),
(281, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-23 07:03:39'),
(282, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-23 07:03:56'),
(283, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-23 07:03:59'),
(284, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-23 07:04:10'),
(285, 3, 'LOGIN', 'users', 3, 'User logged in', '::1', '2026-04-23 07:04:14'),
(286, NULL, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-25 06:01:06'),
(287, NULL, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-25 06:02:02'),
(288, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 06:02:07'),
(289, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 06:15:21'),
(290, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 06:16:56'),
(291, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 06:19:21'),
(292, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-25 06:19:32'),
(293, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-25 06:26:14'),
(294, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 06:26:19'),
(295, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 06:27:36'),
(296, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-25 06:27:51'),
(297, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 07:59:13'),
(298, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 08:01:44'),
(299, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 08:01:48'),
(300, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 08:05:02'),
(301, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 08:05:05'),
(302, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-25 08:21:48'),
(303, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 09:05:17'),
(304, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 09:05:19'),
(305, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 09:06:03'),
(306, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-25 09:06:40'),
(307, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 15:02:19'),
(308, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 15:07:26'),
(309, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 15:07:34'),
(310, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 15:09:54'),
(311, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 15:09:59'),
(312, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 15:13:27'),
(313, 3, 'LOGIN', 'users', 3, 'User logged in', '::1', '2026-04-25 15:13:30'),
(314, 3, 'LOGOUT', 'users', 3, 'User logged out', '::1', '2026-04-25 15:14:17'),
(315, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 15:14:25'),
(316, 1, 'CREATE_NOTIFICATION', 'notifications', 31, 'Created: Fire in Canteen | Filtered: 0', '::1', '2026-04-25 15:20:47'),
(317, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 15:21:08'),
(318, 3, 'LOGIN', 'users', 3, 'User logged in', '::1', '2026-04-25 15:21:12'),
(319, 3, 'LOGOUT', 'users', 3, 'User logged out', '::1', '2026-04-25 15:22:00'),
(320, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 15:22:04'),
(321, 1, 'DELETE_RULE', 'filter_rules', 6, NULL, '::1', '2026-04-25 15:25:34'),
(322, 1, 'CREATE_NOTIFICATION', 'notifications', 32, 'Created: Meeting at 10 | Filtered: 0', '::1', '2026-04-25 15:26:19'),
(323, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 15:26:48'),
(324, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-25 15:26:59'),
(325, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-25 15:27:15'),
(326, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 15:27:20'),
(327, 1, 'CREATE_NOTIFICATION', 'notifications', 33, 'Created: farewell | Filtered: 0', '::1', '2026-04-25 15:28:53'),
(328, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 15:29:04'),
(329, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-25 15:29:13'),
(330, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-25 15:30:24'),
(331, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 15:30:28'),
(332, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 15:30:43'),
(333, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-25 15:30:51'),
(334, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-25 15:37:29'),
(335, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-25 15:37:31'),
(336, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-25 15:37:40'),
(337, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 15:37:43'),
(338, 1, 'CREATE_NOTIFICATION', 'notifications', 34, 'Created: hi | Filtered: 0', '::1', '2026-04-25 15:38:54'),
(339, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 15:38:57'),
(340, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-25 15:39:05'),
(341, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-25 15:40:41'),
(342, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-25 15:40:45'),
(343, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-25 15:40:51'),
(344, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 15:40:54'),
(345, 1, 'CREATE_NOTIFICATION', 'notifications', 35, 'Created: Cultural Program | Filtered: 0', '::1', '2026-04-25 15:41:59'),
(346, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 15:42:05'),
(347, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-25 15:42:08'),
(348, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-25 15:42:16'),
(349, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 15:42:19'),
(350, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 15:42:36'),
(351, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-25 15:42:44'),
(352, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-25 15:46:17'),
(353, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 15:46:21'),
(354, 1, 'CREATE_NOTIFICATION', 'notifications', 36, 'Created: Online Class Tomorrow | Filtered: 0', '::1', '2026-04-25 15:47:36'),
(355, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 15:47:40'),
(356, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-25 15:47:47'),
(357, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-25 15:48:09'),
(358, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 15:48:13'),
(359, 1, 'CREATE_NOTIFICATION', 'notifications', 37, 'Created: Online Discussion About Report | Filtered: 0', '::1', '2026-04-25 15:49:44'),
(360, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 15:49:49'),
(361, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-25 15:49:51'),
(362, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-25 15:50:45'),
(363, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 15:50:49'),
(364, 1, 'CREATE_NOTIFICATION', 'notifications', 38, 'Created: Meeting Request | Filtered: 0', '::1', '2026-04-25 15:53:26'),
(365, 1, 'CREATE_NOTIFICATION', 'notifications', 39, 'Created: feedback forms | Filtered: 0', '::1', '2026-04-25 15:53:59'),
(366, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 15:54:03'),
(367, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-25 15:54:11'),
(368, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-25 15:54:42'),
(369, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 15:54:46'),
(370, 1, 'CREATE_NOTIFICATION', 'notifications', 40, 'Created: Time Delay Testing | Filtered: 0', '::1', '2026-04-25 16:02:49'),
(371, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 16:02:52'),
(372, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-25 16:02:58'),
(373, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-25 16:03:23'),
(374, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 16:03:29'),
(375, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 16:07:36'),
(376, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 16:07:40'),
(377, 1, 'CREATE_NOTIFICATION', 'notifications', 41, 'Created: Delay Testing Again | Filtered: 0', '::1', '2026-04-25 16:08:31'),
(378, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 16:08:36'),
(379, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-25 16:08:45'),
(380, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-25 16:09:07'),
(381, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 16:09:10'),
(382, 1, 'CREATE_NOTIFICATION', 'notifications', 42, 'Created: Hidden | Filtered: 0', '::1', '2026-04-25 16:12:10'),
(383, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 16:12:15'),
(384, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-25 16:12:22'),
(385, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-25 16:18:57'),
(386, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 16:19:01'),
(387, 1, 'CREATE_NOTIFICATION', 'notifications', 43, 'Created: waiting hidden | Filtered: 0', '::1', '2026-04-25 16:19:46'),
(388, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 16:19:50'),
(389, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-25 16:19:58'),
(390, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-25 16:20:10'),
(391, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 16:20:31'),
(392, 1, 'CREATE_NOTIFICATION', 'notifications', 44, 'Created: Delay REy | Filtered: 0', '::1', '2026-04-25 16:21:44'),
(393, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 16:21:51'),
(394, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-25 16:22:02'),
(395, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-25 16:45:44'),
(396, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 16:45:56'),
(397, 1, 'CREATE_NOTIFICATION', 'notifications', 45, 'Created: Delay Delay RElay | Filtered: 0', '::1', '2026-04-25 16:47:27'),
(398, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 16:47:32'),
(399, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 16:47:38'),
(400, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 16:47:44'),
(401, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-25 16:47:56'),
(402, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-25 16:48:20'),
(403, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 16:48:23'),
(404, 1, 'CREATE_NOTIFICATION', 'notifications', 46, 'Created: Okay | Filtered: 0', '::1', '2026-04-25 16:49:11'),
(405, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 16:49:15'),
(406, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-25 16:49:21'),
(407, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-25 17:00:22'),
(408, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 17:00:26'),
(409, 1, 'CREATE_NOTIFICATION', 'notifications', 47, 'Created: Happy Weekend | Filtered: 0 | Delayed: 2026-04-25 19:05:00', '::1', '2026-04-25 17:01:54'),
(410, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 17:02:07'),
(411, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-25 17:02:19'),
(412, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-25 17:05:34'),
(413, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-25 17:05:38'),
(414, 1, 'CREATE_NOTIFICATION', 'notifications', 48, 'Created: Holiday Tomorrow | Filtered: 0 | Delayed: 2026-04-25 19:10:00', '::1', '2026-04-25 17:06:35'),
(415, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-25 17:06:54'),
(416, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-25 17:06:58'),
(417, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-26 08:36:10'),
(418, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-26 08:38:04'),
(419, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-26 08:38:08'),
(420, 1, 'DELETE_USER', 'users', 4, NULL, '::1', '2026-04-26 08:38:17'),
(421, 1, 'DELETE_USER', 'users', 7, NULL, '::1', '2026-04-26 08:38:24'),
(422, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-26 08:40:00'),
(423, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-26 08:40:26'),
(424, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-26 08:41:18'),
(425, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-26 08:41:21'),
(426, 1, 'CREATE_NOTIFICATION', 'notifications', 49, 'Created: Lab Session | Filtered: 0 | Delayed: no', '::1', '2026-04-26 08:42:17'),
(427, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-26 08:42:25'),
(428, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-26 08:42:35'),
(429, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-26 09:02:01'),
(430, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-27 10:32:56'),
(431, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-27 10:34:57'),
(432, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-27 10:35:05'),
(433, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-27 14:39:17'),
(434, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-27 14:43:16'),
(435, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-27 14:43:25'),
(436, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-27 14:45:14'),
(437, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-27 14:45:17'),
(438, 1, 'CREATE_NOTIFICATION', 'notifications', 50, 'Created: Deadline | Filtered: 0 | Delayed: no', '::1', '2026-04-27 14:45:49'),
(439, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-27 14:45:56'),
(440, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-27 14:46:04'),
(441, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-27 14:59:05'),
(442, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-27 15:16:11'),
(443, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-27 15:16:15'),
(444, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-28 11:30:19'),
(445, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-28 11:30:43'),
(446, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-28 11:31:01'),
(447, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-29 09:14:16'),
(448, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-29 09:14:24'),
(449, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-29 09:14:33'),
(450, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-29 11:40:12'),
(451, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-29 11:40:19'),
(452, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-29 11:40:25'),
(453, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-29 11:40:44'),
(454, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-29 11:40:51'),
(455, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-29 11:40:57'),
(456, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-29 11:41:06'),
(457, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-29 11:41:09'),
(458, 1, 'CREATE_NOTIFICATION', 'notifications', 51, 'Created: Fire in Canteen | Filtered: 0 | Delayed: no', '::1', '2026-04-29 11:42:10'),
(459, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-29 11:42:16'),
(460, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-29 11:42:22'),
(461, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-29 11:42:30'),
(462, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-29 11:42:33'),
(463, 1, 'CREATE_NOTIFICATION', 'notifications', 52, 'Created: Happy New Year | Filtered: 0 | Delayed: no', '::1', '2026-04-29 11:42:59'),
(464, 1, 'CREATE_NOTIFICATION', 'notifications', 53, 'Created: Holiday | Filtered: 0 | Delayed: 2026-04-29 13:46:00', '::1', '2026-04-29 11:45:00'),
(465, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-29 11:45:08'),
(466, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-29 11:45:13'),
(467, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-29 11:52:32'),
(468, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-29 11:52:36'),
(469, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-29 11:53:22'),
(470, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-29 11:53:30'),
(471, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-29 11:53:34'),
(472, 3, 'LOGIN', 'users', 3, 'User logged in', '::1', '2026-04-29 11:53:38'),
(473, 3, 'LOGOUT', 'users', 3, 'User logged out', '::1', '2026-04-29 11:54:17'),
(474, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-29 11:54:22'),
(475, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-29 11:58:49'),
(476, 3, 'LOGIN', 'users', 3, 'User logged in', '::1', '2026-04-29 11:58:53'),
(477, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-04-29 12:33:53'),
(478, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-04-29 12:34:06'),
(479, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-29 12:34:10'),
(480, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-29 12:41:00'),
(481, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-05-05 10:14:32'),
(482, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-05-05 10:14:38'),
(483, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-05-05 10:14:45'),
(484, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-05-05 10:15:17'),
(485, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-05-05 10:15:26'),
(486, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-05-05 10:17:24'),
(487, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-05-05 10:17:31'),
(488, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-05-05 10:17:52'),
(489, 3, 'LOGIN', 'users', 3, 'User logged in', '::1', '2026-05-05 10:17:58'),
(490, 3, 'LOGOUT', 'users', 3, 'User logged out', '::1', '2026-05-05 10:18:52'),
(491, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-05-05 10:19:01'),
(492, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-05-05 10:43:34'),
(493, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-05-06 09:30:30'),
(494, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-05-06 09:30:36'),
(495, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-05-06 09:30:50'),
(496, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-05-06 16:26:05'),
(497, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-05-07 13:09:48'),
(498, 1, 'CREATE_NOTIFICATION', 'notifications', 54, 'Created: helllo | Filtered: 0 | Delayed: 2026-05-07 15:14:00', '::1', '2026-05-07 13:10:52'),
(499, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-05-07 13:11:02'),
(500, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-05-07 13:11:08'),
(501, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-05-07 13:11:15'),
(502, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-05-07 13:11:23'),
(503, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-05-07 13:11:48'),
(504, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-05-07 13:11:54'),
(505, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-05-07 13:55:18'),
(506, 8, 'LOGIN', 'users', 8, 'User logged in', '::1', '2026-05-07 13:55:20'),
(507, 8, 'LOGOUT', 'users', 8, 'User logged out', '::1', '2026-05-07 13:55:26'),
(508, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-05-07 13:55:32'),
(509, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-05-07 20:24:50'),
(510, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-05-07 20:24:59'),
(511, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-05-07 20:25:02'),
(512, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-05-07 20:27:27'),
(513, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-05-07 20:27:35'),
(514, 1, 'CREATE_NOTIFICATION', 'notifications', 55, 'Created: Fire Alarm Testing | Filtered: 0 | Delayed: no', '::1', '2026-05-07 20:33:16'),
(515, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-05-07 20:33:20'),
(516, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-05-07 20:33:23'),
(517, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-05-07 20:34:33'),
(518, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-05-07 20:34:36'),
(519, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-05-07 20:35:05'),
(520, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-05-07 20:35:10');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `color_code` varchar(10) DEFAULT '#333333',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `description`, `color_code`, `created_at`) VALUES
(1, 'Academic', 'Exam schedules, deadlines, results', '#e74c3c', '2026-03-12 14:32:10'),
(2, 'Administrative', 'University policies, forms, registrations', '#3498db', '2026-03-12 14:32:10'),
(3, 'Campus Events', 'Social events, workshops, seminars', '#2ecc71', '2026-03-12 14:32:10'),
(4, 'Emergency', 'Safety alerts, urgent university notices', '#c0392b', '2026-03-12 14:32:10'),
(5, 'General', 'General announcements', '#95a5a6', '2026-03-12 14:32:10');

-- --------------------------------------------------------

--
-- Table structure for table `filter_rules`
--

CREATE TABLE `filter_rules` (
  `id` int(11) NOT NULL,
  `rule_name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `condition_type` enum('keyword','source','time_based','priority','category') NOT NULL,
  `condition_value` varchar(255) NOT NULL,
  `action` enum('block','downgrade','upgrade','delay') NOT NULL DEFAULT 'block',
  `action_value` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_by` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `filter_rules`
--

INSERT INTO `filter_rules` (`id`, `rule_name`, `description`, `condition_type`, `condition_value`, `action`, `action_value`, `is_active`, `created_by`, `created_at`) VALUES
(1, 'Block Promotional Keywords', 'Block notifications with promotional language', 'keyword', 'discount,sale,offer,promo', 'block', NULL, 1, 1, '2026-03-12 14:32:10'),
(2, 'Upgrade Emergency Source', 'Upgrade all Emergency Office notifications to Critical', 'source', 'Emergency Office, Exam Office', 'upgrade', 'Critical', 1, 1, '2026-03-12 14:32:10'),
(3, 'Downgrade Late Night Alerts', 'Delay non-critical alerts sent between', 'time_based', '15:00-15:20', 'delay', '15:14', 1, 1, '2026-03-12 14:32:10'),
(4, 'Auto-Block Low Priority Social', 'Filter generic social posts unless user opted in', 'category', 'Campus Events', 'downgrade', 'Low Priority', 1, 1, '2026-03-12 14:32:10'),
(5, 'Upgrade Importance', '', 'keyword', 'deadline, fire, warning, exam', 'upgrade', 'Critical', 1, 1, '2026-04-22 09:12:37');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `message` text NOT NULL,
  `priority` enum('Critical','Important','General','Low Priority') NOT NULL DEFAULT 'General',
  `category_id` int(11) DEFAULT NULL,
  `source` varchar(100) DEFAULT 'System',
  `target_audience` enum('All','Students','Staff','Admin') DEFAULT 'All',
  `is_active` tinyint(1) DEFAULT 1,
  `is_filtered` tinyint(1) DEFAULT 0,
  `filter_reason` varchar(255) DEFAULT NULL,
  `created_by` int(11) NOT NULL,
  `scheduled_at` timestamp NULL DEFAULT NULL,
  `sent_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `title`, `message`, `priority`, `category_id`, `source`, `target_audience`, `is_active`, `is_filtered`, `filter_reason`, `created_by`, `scheduled_at`, `sent_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'Final Exam Schedule Released', 'The final examination schedule for Semester 2 is now available on the student portal. Please check your allocated time slots.', 'Critical', 1, 'Academic Registry', 'Students', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-03-12 14:32:10', '2026-03-12 14:32:10'),
(2, 'Campus Wi-Fi Maintenance Tonight', 'Scheduled maintenance on campus Wi-Fi from 11pm to 2am. Plan downloads accordingly.', 'Important', 2, 'IT Department', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-03-12 14:32:10', '2026-03-12 14:32:10'),
(3, 'Free Pizza at Student Union', 'Come join the international student meetup! Free food and games.', 'Low Priority', 3, 'Student Union', 'Students', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-03-12 14:32:10', '2026-03-12 14:32:10'),
(4, 'Fire Drill - Block C - 10am Friday', 'Mandatory fire drill for Block C students and staff. Evacuation at 10am sharp.', 'Critical', 4, 'Emergency Office', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-03-12 14:32:10', '2026-03-12 14:32:10'),
(5, 'Library Extended Hours This Week', 'The library will remain open until midnight from Monday to Friday this exam season.', 'Low Priority', 2, 'Library Services', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-03-12 14:32:10', '2026-03-12 19:52:27'),
(7, 'Happy New Year', 'happy new year 2082', 'General', 5, '', 'Students', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-13 11:41:41', '2026-04-13 11:41:41'),
(8, 'Thesis deadlne', 'final', 'Critical', 1, '', 'Students', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-15 11:10:07', '2026-04-15 11:10:07'),
(9, 'happy holi', 'happy holi', 'General', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-15 11:11:37', '2026-04-15 11:11:37'),
(10, 'Happy Friday', 'po', 'General', 5, '', 'Students', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-16 09:32:02', '2026-04-17 11:26:24'),
(11, 'Thesis Defend', 'opop', 'Critical', 1, '', 'Students', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-16 09:32:38', '2026-04-17 11:26:21'),
(12, 'Assignment Deadline', 'chdyuxud', 'General', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-16 10:32:19', '2026-04-17 11:26:20'),
(14, 'campus event', 'golden jubile', 'General', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-17 11:35:09', '2026-04-17 11:35:09'),
(15, 'farewell program', 'njb', 'Important', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-21 04:06:27', '2026-04-21 04:06:27'),
(16, 'Phase Test tomorrow 12 am', 'm;vfpp', 'Critical', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-21 04:21:15', '2026-04-21 04:21:15'),
(17, 'Ester Holiday', 'jojoe', 'General', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-21 04:23:03', '2026-04-21 04:23:03'),
(18, 'thesis meeting', 'ojuhdeu', 'General', 1, '', 'All', 1, 1, NULL, 1, NULL, NULL, NULL, '2026-04-21 04:24:17', '2026-04-21 13:05:08'),
(19, 'Sunday Meeting', 'djyfjfk', 'General', 5, '', '', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-21 04:55:26', '2026-04-21 04:55:26'),
(20, 'football match', 'fyi', 'Important', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-21 10:06:13', '2026-04-21 10:06:13'),
(21, 'Presntation of thesis', 'fufu', 'General', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-21 11:12:34', '2026-04-21 11:12:34'),
(22, 'fire', 'hoho', 'Critical', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-21 11:13:12', '2026-04-21 11:13:12'),
(23, 'cultural program', 'cvjgc', 'General', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-21 11:44:32', '2026-04-21 11:44:32'),
(24, 'Happy Birthday', 'blblib', 'General', NULL, '', '', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-21 13:15:29', '2026-04-21 13:15:29'),
(25, 'Hearing', 'bui', 'General', NULL, '', '', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-21 13:17:21', '2026-04-21 13:17:21'),
(26, 'Special Meeting', 'bkhbci', 'General', NULL, '', '', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-21 13:22:19', '2026-04-21 13:22:19'),
(27, 'Orienntation Program', 'fbewhvuh', 'General', 1, '', 'Students', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-21 13:44:50', '2026-04-21 13:44:50'),
(28, 'Thesis Deadline', 'ejhwdgiwegik', 'General', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-22 09:02:56', '2026-04-22 09:02:56'),
(29, 'assignment deadline', 'uygui', 'Critical', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-22 09:13:11', '2026-04-22 09:13:11'),
(30, 'Deadline of assignment', 'vutf8f8', 'Critical', NULL, '', 'Students', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-22 13:09:45', '2026-04-22 13:09:45'),
(31, 'Fire in Canteen', 'There occured fine in just now. everyone move in safe place and keep calm', 'Critical', NULL, 'Emergency Office', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-25 15:20:47', '2026-04-25 15:20:47'),
(32, 'Meeting at 10', 'c akhbiwbcu', 'General', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-25 15:26:19', '2026-04-25 15:26:42'),
(33, 'farewell', 'ubu', 'General', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-25 15:28:53', '2026-04-25 15:28:53'),
(34, 'hi', 'ebi', 'Important', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-25 15:38:54', '2026-04-25 15:38:54'),
(35, 'Cultural Program', 'Come and join Us', 'General', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-25 15:41:59', '2026-04-25 15:41:59'),
(36, 'Online Class Tomorrow', 'There will bbemkiefw\r\n\r\n\r\n\r\n\r\ncw\r\nc\r\n ckbhbk', 'General', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-25 15:47:36', '2026-04-25 15:47:36'),
(37, 'Online Discussion About Report', 'kbvbk', 'General', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-25 15:49:44', '2026-04-25 15:49:44'),
(38, 'Meeting Request', 'khv', 'General', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-25 15:53:26', '2026-04-25 15:53:26'),
(39, 'feedback forms', 'iygli', 'General', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-25 15:53:59', '2026-04-25 15:53:59'),
(40, 'Time Delay Testing', 'bliy', 'General', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-25 16:02:49', '2026-04-25 16:02:49'),
(41, 'Delay Testing Again', 'fbwkebil', 'General', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-25 16:08:31', '2026-04-25 16:08:31'),
(42, 'Hidden', 'csnBKVK', 'General', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-25 16:12:10', '2026-04-25 16:12:10'),
(43, 'waiting hidden', 'v ejkfb;ew', 'General', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-25 16:19:46', '2026-04-25 16:19:46'),
(44, 'Delay REy', 'djkbefu', 'General', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-25 16:21:43', '2026-04-25 16:21:43'),
(45, 'Delay Delay RElay', 'vjgvjv', 'General', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-25 16:47:27', '2026-04-25 16:47:27'),
(46, 'Okay', 'fygi', 'General', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-25 16:49:11', '2026-04-25 16:49:11'),
(47, 'Happy Weekend', 'sckvbk', 'General', NULL, '', 'All', 1, 0, 'Delayed by rule: Downgrade Late Night Alerts (delivers at 19:05)', 1, '2026-04-25 17:05:00', NULL, NULL, '2026-04-25 17:01:54', '2026-04-25 17:01:54'),
(48, 'Holiday Tomorrow', 'cw khv', 'General', NULL, '', 'All', 1, 0, 'Delayed by rule: Downgrade Late Night Alerts (delivers at 19:10)', 1, '2026-04-25 17:10:00', NULL, NULL, '2026-04-25 17:06:35', '2026-04-25 17:06:35'),
(49, 'Lab Session', 'bugafkgk\r\nakjfbk\r\nfjvahvj\r\nbkfhvk\r\nfvjhavj\r\nvjfahv\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\n\r\nhflahbl', 'General', NULL, 'Dhiarj', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-26 08:42:17', '2026-04-26 08:42:17'),
(50, 'Deadline', 'cddjchch', 'Critical', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-27 14:45:49', '2026-04-27 14:45:49'),
(51, 'Fire in Canteen', 'uvyvuyvgyu', 'Critical', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-29 11:42:10', '2026-04-29 11:42:10'),
(52, 'Happy New Year', 'yf88yfviygviy', 'General', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-29 11:42:59', '2026-04-29 11:42:59'),
(53, 'Holiday', 'biyvyu', 'General', NULL, '', 'All', 1, 0, 'Delayed by rule: Downgrade Late Night Alerts (delivers at 13:46)', 1, '2026-04-29 11:46:00', NULL, NULL, '2026-04-29 11:44:59', '2026-04-29 11:44:59'),
(54, 'helllo', 'dkwjVK', 'General', NULL, '', 'All', 1, 0, 'Delayed by rule: Downgrade Late Night Alerts (delivers at 15:14)', 1, '2026-05-07 13:14:00', NULL, NULL, '2026-05-07 13:10:52', '2026-05-07 13:10:52'),
(55, 'Fire Alarm Testing', 'jgjg', 'Critical', NULL, '', 'All', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-05-07 20:33:16', '2026-05-07 20:33:16');

-- --------------------------------------------------------

--
-- Table structure for table `notification_reads`
--

CREATE TABLE `notification_reads` (
  `user_id` int(11) NOT NULL,
  `notification_id` int(11) NOT NULL,
  `read_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','student','staff') DEFAULT 'student',
  `student_id` varchar(20) DEFAULT NULL,
  `programme` varchar(150) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `email`, `password`, `role`, `student_id`, `programme`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Admin User', 'admin@university.edu', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin', NULL, NULL, 1, '2026-03-12 14:32:10', '2026-03-12 14:32:10'),
(2, 'Dhiraj Gopali', '48767@gmail.com', '$2y$10$xQGsuJlWBqPzmJFWM7Q5Ze/OVkT8THW440ulFWe0hmTT4AKNPVcpC', 'student', 'P2837467', 'BSc (Hons) in Computer Science', 1, '2026-03-12 14:32:10', '2026-05-07 20:27:56'),
(3, 'Philip', 'supervisor@university.edu', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'staff', '', '', 1, '2026-03-12 14:32:10', '2026-04-25 15:15:37'),
(6, 'Suman Khanal', 'khanal@gmail.com', '$2y$10$/kZ.ZX8SJT2ObdXgG4KLvOIIW9Pne/xbKOsy0kz8icS5JwLtbfAu6', 'staff', '', 'BSc (Hons) in Software Engineering', 1, '2026-04-17 11:10:26', '2026-04-17 11:10:26'),
(8, 'Sapana Lama', 'lama@gmail.com', '$2y$10$4W9a1MdyDqoIgsPG3ge12ucmSsz7RpUvBx.v1xFD06g32mLejPrPK', 'student', 'P5464626', 'BSc (Hons) in Computer Science', 1, '2026-04-25 06:27:28', '2026-04-25 06:27:28');

-- --------------------------------------------------------

--
-- Table structure for table `user_notifications`
--

CREATE TABLE `user_notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `notification_id` int(11) NOT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `is_dismissed` tinyint(1) DEFAULT 0,
  `delivered_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `read_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_notifications`
--

INSERT INTO `user_notifications` (`id`, `user_id`, `notification_id`, `is_read`, `is_dismissed`, `delivered_at`, `read_at`) VALUES
(2, 2, 7, 1, 0, '2026-04-13 11:41:41', '2026-04-21 04:08:45'),
(3, 2, 8, 1, 0, '2026-04-15 11:10:07', '2026-04-21 04:08:27'),
(4, 1, 9, 0, 0, '2026-04-15 11:11:37', NULL),
(5, 2, 9, 1, 0, '2026-04-15 11:11:37', '2026-04-21 04:08:50'),
(6, 3, 9, 0, 0, '2026-04-15 11:11:37', NULL),
(7, 2, 10, 1, 0, '2026-04-16 09:32:02', '2026-04-21 04:08:48'),
(8, 2, 11, 1, 0, '2026-04-16 09:32:38', '2026-04-21 04:07:14'),
(9, 1, 12, 0, 0, '2026-04-16 10:32:19', NULL),
(10, 2, 12, 1, 0, '2026-04-16 10:32:19', '2026-04-21 04:08:51'),
(11, 3, 12, 1, 0, '2026-04-16 10:32:19', '2026-04-21 04:29:13'),
(18, 1, 14, 0, 0, '2026-04-17 11:35:09', NULL),
(19, 2, 14, 1, 0, '2026-04-17 11:35:09', '2026-04-21 04:07:32'),
(20, 3, 14, 1, 0, '2026-04-17 11:35:09', '2026-04-21 04:29:22'),
(22, 6, 14, 0, 0, '2026-04-17 11:35:09', NULL),
(23, 1, 15, 0, 0, '2026-04-21 04:06:27', NULL),
(24, 2, 15, 1, 0, '2026-04-21 04:06:27', '2026-04-21 04:07:28'),
(25, 3, 15, 1, 0, '2026-04-21 04:06:27', '2026-04-21 04:28:29'),
(27, 6, 15, 0, 0, '2026-04-21 04:06:27', NULL),
(29, 2, 1, 1, 0, '2026-04-21 04:07:24', '2026-04-21 04:07:24'),
(33, 2, 5, 1, 0, '2026-04-21 04:08:42', '2026-04-21 04:08:42'),
(35, 2, 3, 1, 0, '2026-04-21 04:08:46', '2026-04-21 04:08:46'),
(39, 2, 4, 1, 0, '2026-04-21 04:08:59', '2026-04-21 04:08:59'),
(40, 2, 2, 1, 0, '2026-04-21 04:09:01', '2026-04-21 04:09:01'),
(42, 1, 16, 0, 0, '2026-04-21 04:21:15', NULL),
(43, 2, 16, 1, 0, '2026-04-21 04:21:15', '2026-04-21 04:25:04'),
(44, 3, 16, 1, 0, '2026-04-21 04:21:15', '2026-04-21 04:28:24'),
(46, 6, 16, 0, 0, '2026-04-21 04:21:15', NULL),
(47, 1, 17, 0, 0, '2026-04-21 04:23:03', NULL),
(48, 2, 17, 1, 0, '2026-04-21 04:23:03', '2026-04-21 04:25:08'),
(49, 3, 17, 0, 0, '2026-04-21 04:23:03', NULL),
(51, 6, 17, 0, 0, '2026-04-21 04:23:03', NULL),
(52, 1, 18, 0, 0, '2026-04-21 04:24:17', NULL),
(53, 2, 18, 1, 0, '2026-04-21 04:24:17', '2026-04-21 04:25:13'),
(54, 3, 18, 0, 0, '2026-04-21 04:24:17', NULL),
(56, 6, 18, 0, 0, '2026-04-21 04:24:17', NULL),
(62, 3, 4, 1, 0, '2026-04-21 04:28:42', '2026-04-21 04:28:42'),
(63, 3, 2, 1, 0, '2026-04-21 04:28:52', '2026-04-21 04:28:52'),
(64, 3, 5, 1, 0, '2026-04-21 04:29:06', '2026-04-21 04:29:06'),
(68, 1, 20, 0, 0, '2026-04-21 10:06:13', NULL),
(69, 2, 20, 1, 0, '2026-04-21 10:06:13', '2026-04-21 11:45:05'),
(70, 3, 20, 0, 0, '2026-04-21 10:06:13', NULL),
(72, 6, 20, 0, 0, '2026-04-21 10:06:13', NULL),
(73, 1, 21, 0, 0, '2026-04-21 11:12:34', NULL),
(74, 2, 21, 1, 0, '2026-04-21 11:12:34', '2026-04-21 11:27:16'),
(75, 3, 21, 0, 0, '2026-04-21 11:12:34', NULL),
(77, 6, 21, 0, 0, '2026-04-21 11:12:34', NULL),
(78, 1, 22, 0, 0, '2026-04-21 11:13:12', NULL),
(79, 2, 22, 1, 0, '2026-04-21 11:13:12', '2026-04-21 11:26:48'),
(80, 3, 22, 0, 0, '2026-04-21 11:13:12', NULL),
(82, 6, 22, 0, 0, '2026-04-21 11:13:12', NULL),
(89, 1, 23, 0, 0, '2026-04-21 11:44:32', NULL),
(90, 2, 23, 1, 0, '2026-04-21 11:44:32', '2026-04-21 11:45:01'),
(91, 3, 23, 0, 0, '2026-04-21 11:44:32', NULL),
(93, 6, 23, 0, 0, '2026-04-21 11:44:32', NULL),
(97, 2, 24, 1, 0, '2026-04-21 13:15:29', '2026-04-21 13:37:38'),
(99, 2, 26, 1, 0, '2026-04-21 13:22:19', '2026-04-21 13:37:27'),
(120, 2, 27, 1, 0, '2026-04-21 13:44:50', '2026-04-21 13:45:10'),
(124, 1, 28, 0, 0, '2026-04-22 09:02:56', NULL),
(125, 2, 28, 1, 0, '2026-04-22 09:02:56', '2026-04-22 09:03:20'),
(126, 3, 28, 0, 0, '2026-04-22 09:02:56', NULL),
(128, 6, 28, 0, 0, '2026-04-22 09:02:56', NULL),
(131, 1, 29, 0, 0, '2026-04-22 09:13:11', NULL),
(132, 2, 29, 1, 0, '2026-04-22 09:13:11', '2026-04-26 08:40:55'),
(133, 3, 29, 0, 0, '2026-04-22 09:13:11', NULL),
(135, 6, 29, 0, 0, '2026-04-22 09:13:11', NULL),
(137, 2, 30, 1, 0, '2026-04-22 13:09:45', '2026-04-26 08:36:51'),
(141, 1, 31, 0, 0, '2026-04-25 15:20:47', NULL),
(142, 2, 31, 1, 0, '2026-04-25 15:20:47', '2026-04-26 08:36:46'),
(143, 3, 31, 0, 0, '2026-04-25 15:20:47', NULL),
(145, 6, 31, 0, 0, '2026-04-25 15:20:47', NULL),
(147, 8, 31, 1, 0, '2026-04-25 15:20:47', '2026-04-25 15:30:05'),
(148, 1, 32, 0, 0, '2026-04-25 15:26:19', NULL),
(149, 2, 32, 1, 0, '2026-04-25 15:26:19', '2026-04-27 10:34:25'),
(150, 3, 32, 0, 0, '2026-04-25 15:26:19', NULL),
(152, 6, 32, 0, 0, '2026-04-25 15:26:19', NULL),
(154, 8, 32, 1, 0, '2026-04-25 15:26:19', '2026-04-25 15:43:11'),
(155, 1, 33, 0, 0, '2026-04-25 15:28:53', NULL),
(156, 2, 33, 1, 0, '2026-04-25 15:28:53', '2026-04-27 10:34:22'),
(157, 3, 33, 0, 0, '2026-04-25 15:28:53', NULL),
(159, 6, 33, 0, 0, '2026-04-25 15:28:53', NULL),
(161, 8, 33, 1, 0, '2026-04-25 15:28:53', '2026-04-25 15:43:07'),
(163, 8, 30, 1, 0, '2026-04-25 15:35:49', '2026-04-25 15:35:49'),
(164, 8, 29, 1, 0, '2026-04-25 15:36:17', '2026-04-25 15:36:17'),
(165, 8, 22, 1, 0, '2026-04-25 15:36:20', '2026-04-25 15:36:20'),
(166, 8, 16, 1, 0, '2026-04-25 15:36:22', '2026-04-25 15:36:22'),
(167, 8, 11, 1, 0, '2026-04-25 15:36:30', '2026-04-25 15:36:30'),
(168, 8, 8, 1, 0, '2026-04-25 15:36:33', '2026-04-25 15:36:33'),
(169, 8, 1, 1, 0, '2026-04-25 15:36:49', '2026-04-25 15:36:49'),
(170, 1, 34, 0, 0, '2026-04-25 15:38:54', NULL),
(171, 2, 34, 1, 0, '2026-04-25 15:38:54', '2026-04-26 08:37:00'),
(172, 3, 34, 0, 0, '2026-04-25 15:38:54', NULL),
(174, 6, 34, 0, 0, '2026-04-25 15:38:54', NULL),
(176, 8, 34, 1, 0, '2026-04-25 15:38:54', '2026-04-25 15:40:33'),
(178, 1, 35, 0, 0, '2026-04-25 15:41:59', NULL),
(179, 2, 35, 1, 0, '2026-04-25 15:41:59', '2026-04-27 10:34:11'),
(180, 3, 35, 0, 0, '2026-04-25 15:41:59', NULL),
(182, 6, 35, 0, 0, '2026-04-25 15:41:59', NULL),
(184, 8, 35, 1, 0, '2026-04-25 15:41:59', '2026-04-25 15:43:04'),
(185, 8, 4, 1, 0, '2026-04-25 15:42:52', '2026-04-25 15:42:52'),
(186, 8, 20, 1, 0, '2026-04-25 15:42:55', '2026-04-25 15:42:55'),
(187, 8, 15, 1, 0, '2026-04-25 15:42:58', '2026-04-25 15:42:58'),
(188, 8, 2, 1, 0, '2026-04-25 15:43:01', '2026-04-25 15:43:01'),
(192, 8, 28, 1, 0, '2026-04-25 15:43:14', '2026-04-25 15:43:14'),
(193, 8, 27, 1, 0, '2026-04-25 15:43:17', '2026-04-25 15:43:17'),
(194, 8, 23, 1, 0, '2026-04-25 15:43:20', '2026-04-25 15:43:20'),
(195, 8, 21, 1, 0, '2026-04-25 15:43:25', '2026-04-25 15:43:25'),
(196, 8, 18, 1, 0, '2026-04-25 15:43:28', '2026-04-25 15:43:28'),
(197, 8, 17, 1, 0, '2026-04-25 15:43:32', '2026-04-25 15:43:32'),
(198, 8, 14, 1, 0, '2026-04-25 15:43:35', '2026-04-25 15:43:35'),
(199, 8, 12, 1, 0, '2026-04-25 15:43:41', '2026-04-25 15:43:41'),
(200, 8, 10, 1, 0, '2026-04-25 15:43:44', '2026-04-25 15:43:44'),
(201, 8, 9, 1, 0, '2026-04-25 15:43:48', '2026-04-25 15:43:48'),
(202, 8, 7, 1, 0, '2026-04-25 15:43:52', '2026-04-25 15:43:52'),
(203, 8, 3, 1, 0, '2026-04-25 15:43:56', '2026-04-27 15:12:48'),
(204, 8, 5, 1, 0, '2026-04-25 15:44:01', '2026-04-25 15:44:01'),
(205, 1, 36, 0, 0, '2026-04-25 15:47:36', NULL),
(206, 2, 36, 1, 0, '2026-04-25 15:47:36', '2026-04-27 10:34:03'),
(207, 3, 36, 0, 0, '2026-04-25 15:47:36', NULL),
(209, 6, 36, 0, 0, '2026-04-25 15:47:36', NULL),
(211, 8, 36, 0, 0, '2026-04-25 15:47:36', NULL),
(212, 1, 37, 0, 0, '2026-04-25 15:49:44', NULL),
(213, 2, 37, 1, 0, '2026-04-25 15:49:44', '2026-04-27 10:34:00'),
(214, 3, 37, 0, 0, '2026-04-25 15:49:44', NULL),
(216, 6, 37, 0, 0, '2026-04-25 15:49:44', NULL),
(218, 8, 37, 0, 0, '2026-04-25 15:49:44', NULL),
(219, 1, 38, 0, 0, '2026-04-25 15:53:26', NULL),
(220, 2, 38, 1, 0, '2026-04-25 15:53:26', '2026-04-27 10:33:56'),
(221, 3, 38, 0, 0, '2026-04-25 15:53:26', NULL),
(223, 6, 38, 0, 0, '2026-04-25 15:53:26', NULL),
(225, 8, 38, 0, 0, '2026-04-25 15:53:26', NULL),
(226, 1, 39, 0, 0, '2026-04-25 15:53:59', NULL),
(227, 2, 39, 1, 0, '2026-04-25 15:53:59', '2026-04-27 10:33:12'),
(228, 3, 39, 0, 0, '2026-04-25 15:53:59', NULL),
(230, 6, 39, 0, 0, '2026-04-25 15:53:59', NULL),
(232, 8, 39, 0, 0, '2026-04-25 15:53:59', NULL),
(233, 1, 40, 0, 0, '2026-04-25 16:02:49', NULL),
(234, 2, 40, 1, 0, '2026-04-25 16:02:49', '2026-04-26 09:30:00'),
(235, 3, 40, 0, 0, '2026-04-25 16:02:49', NULL),
(237, 6, 40, 0, 0, '2026-04-25 16:02:49', NULL),
(239, 8, 40, 0, 0, '2026-04-25 16:02:49', NULL),
(240, 1, 41, 0, 0, '2026-04-25 16:08:31', NULL),
(241, 2, 41, 1, 0, '2026-04-25 16:08:31', '2026-04-26 09:29:57'),
(242, 3, 41, 0, 0, '2026-04-25 16:08:31', NULL),
(244, 6, 41, 0, 0, '2026-04-25 16:08:31', NULL),
(246, 8, 41, 0, 0, '2026-04-25 16:08:31', NULL),
(247, 1, 42, 0, 0, '2026-04-25 16:12:10', NULL),
(248, 2, 42, 1, 0, '2026-04-25 16:12:10', '2026-04-26 09:29:53'),
(249, 3, 42, 0, 0, '2026-04-25 16:12:10', NULL),
(251, 6, 42, 0, 0, '2026-04-25 16:12:10', NULL),
(253, 8, 42, 0, 0, '2026-04-25 16:12:10', NULL),
(254, 1, 43, 0, 0, '2026-04-25 16:19:46', NULL),
(255, 2, 43, 1, 0, '2026-04-25 16:19:46', '2026-04-26 09:29:36'),
(256, 3, 43, 0, 0, '2026-04-25 16:19:46', NULL),
(258, 6, 43, 0, 0, '2026-04-25 16:19:46', NULL),
(260, 8, 43, 0, 0, '2026-04-25 16:19:46', NULL),
(261, 1, 44, 0, 0, '2026-04-25 16:21:43', NULL),
(262, 2, 44, 1, 0, '2026-04-25 16:21:43', '2026-04-26 09:29:47'),
(263, 3, 44, 0, 0, '2026-04-25 16:21:43', NULL),
(265, 6, 44, 0, 0, '2026-04-25 16:21:43', NULL),
(267, 8, 44, 0, 0, '2026-04-25 16:21:44', NULL),
(268, 1, 45, 0, 0, '2026-04-25 16:47:27', NULL),
(269, 2, 45, 1, 0, '2026-04-25 16:47:27', '2026-04-26 09:29:32'),
(270, 3, 45, 0, 0, '2026-04-25 16:47:27', NULL),
(272, 6, 45, 0, 0, '2026-04-25 16:47:27', NULL),
(274, 8, 45, 0, 0, '2026-04-25 16:47:27', NULL),
(275, 1, 46, 0, 0, '2026-04-25 16:49:11', NULL),
(276, 2, 46, 1, 0, '2026-04-25 16:49:11', '2026-04-26 09:28:56'),
(277, 3, 46, 0, 0, '2026-04-25 16:49:11', NULL),
(279, 6, 46, 0, 0, '2026-04-25 16:49:11', NULL),
(281, 8, 46, 0, 0, '2026-04-25 16:49:11', NULL),
(282, 8, 47, 1, 0, '2026-04-25 17:05:25', '2026-04-25 17:05:25'),
(287, 1, 49, 0, 0, '2026-04-26 08:42:17', NULL),
(288, 2, 49, 1, 0, '2026-04-26 08:42:17', '2026-04-26 09:25:08'),
(289, 3, 49, 0, 0, '2026-04-26 08:42:17', NULL),
(290, 6, 49, 0, 0, '2026-04-26 08:42:17', NULL),
(291, 8, 49, 0, 0, '2026-04-26 08:42:17', NULL),
(292, 2, 48, 1, 0, '2026-04-26 09:28:46', '2026-04-26 09:28:46'),
(293, 2, 47, 1, 0, '2026-04-26 09:28:50', '2026-04-26 09:28:50'),
(308, 1, 50, 0, 0, '2026-04-27 14:45:49', NULL),
(309, 2, 50, 0, 0, '2026-04-27 14:45:49', NULL),
(310, 3, 50, 0, 0, '2026-04-27 14:45:49', NULL),
(311, 6, 50, 0, 0, '2026-04-27 14:45:49', NULL),
(312, 8, 50, 1, 0, '2026-04-27 14:45:49', '2026-04-29 11:46:25'),
(314, 1, 51, 0, 0, '2026-04-29 11:42:10', NULL),
(315, 2, 51, 1, 0, '2026-04-29 11:42:10', '2026-05-07 20:34:23'),
(316, 3, 51, 0, 0, '2026-04-29 11:42:10', NULL),
(317, 6, 51, 0, 0, '2026-04-29 11:42:10', NULL),
(318, 8, 51, 1, 0, '2026-04-29 11:42:10', '2026-04-29 11:46:15'),
(319, 1, 52, 0, 0, '2026-04-29 11:42:59', NULL),
(320, 2, 52, 0, 0, '2026-04-29 11:42:59', NULL),
(321, 3, 52, 0, 0, '2026-04-29 11:42:59', NULL),
(322, 6, 52, 0, 0, '2026-04-29 11:42:59', NULL),
(323, 8, 52, 0, 0, '2026-04-29 11:42:59', NULL),
(326, 8, 54, 1, 0, '2026-05-07 13:14:07', '2026-05-07 13:14:07'),
(327, 1, 55, 0, 0, '2026-05-07 20:33:16', NULL),
(328, 2, 55, 1, 0, '2026-05-07 20:33:16', '2026-05-07 20:33:30'),
(329, 3, 55, 0, 0, '2026-05-07 20:33:16', NULL),
(330, 6, 55, 0, 0, '2026-05-07 20:33:16', NULL),
(331, 8, 55, 0, 0, '2026-05-07 20:33:16', NULL),
(334, 2, 54, 1, 0, '2026-05-07 20:34:42', '2026-05-07 20:34:42');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `filter_rules`
--
ALTER TABLE `filter_rules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `notification_reads`
--
ALTER TABLE `notification_reads`
  ADD PRIMARY KEY (`user_id`,`notification_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_notifications`
--
ALTER TABLE `user_notifications`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_user_notif` (`user_id`,`notification_id`),
  ADD KEY `notification_id` (`notification_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=521;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `filter_rules`
--
ALTER TABLE `filter_rules`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=56;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `user_notifications`
--
ALTER TABLE `user_notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=335;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `audit_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `filter_rules`
--
ALTER TABLE `filter_rules`
  ADD CONSTRAINT `filter_rules_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `notifications_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_notifications`
--
ALTER TABLE `user_notifications`
  ADD CONSTRAINT `user_notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_notifications_ibfk_2` FOREIGN KEY (`notification_id`) REFERENCES `notifications` (`id`) ON DELETE CASCADE;
--
-- Database: `phpmyadmin`
--
CREATE DATABASE IF NOT EXISTS `phpmyadmin` DEFAULT CHARACTER SET utf8 COLLATE utf8_bin;
USE `phpmyadmin`;

-- --------------------------------------------------------

--
-- Table structure for table `pma__bookmark`
--
-- Error reading structure for table phpmyadmin.pma__bookmark: #1932 - Table 'phpmyadmin.pma__bookmark' doesn't exist in engine
-- Error reading data for table phpmyadmin.pma__bookmark: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near 'FROM `phpmyadmin`.`pma__bookmark`' at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__central_columns`
--
-- Error reading structure for table phpmyadmin.pma__central_columns: #1932 - Table 'phpmyadmin.pma__central_columns' doesn't exist in engine
-- Error reading data for table phpmyadmin.pma__central_columns: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near 'FROM `phpmyadmin`.`pma__central_columns`' at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__column_info`
--
-- Error reading structure for table phpmyadmin.pma__column_info: #1932 - Table 'phpmyadmin.pma__column_info' doesn't exist in engine
-- Error reading data for table phpmyadmin.pma__column_info: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near 'FROM `phpmyadmin`.`pma__column_info`' at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__designer_settings`
--
-- Error reading structure for table phpmyadmin.pma__designer_settings: #1932 - Table 'phpmyadmin.pma__designer_settings' doesn't exist in engine
-- Error reading data for table phpmyadmin.pma__designer_settings: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near 'FROM `phpmyadmin`.`pma__designer_settings`' at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__export_templates`
--
-- Error reading structure for table phpmyadmin.pma__export_templates: #1932 - Table 'phpmyadmin.pma__export_templates' doesn't exist in engine
-- Error reading data for table phpmyadmin.pma__export_templates: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near 'FROM `phpmyadmin`.`pma__export_templates`' at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__favorite`
--
-- Error reading structure for table phpmyadmin.pma__favorite: #1932 - Table 'phpmyadmin.pma__favorite' doesn't exist in engine
-- Error reading data for table phpmyadmin.pma__favorite: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near 'FROM `phpmyadmin`.`pma__favorite`' at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__history`
--
-- Error reading structure for table phpmyadmin.pma__history: #1932 - Table 'phpmyadmin.pma__history' doesn't exist in engine
-- Error reading data for table phpmyadmin.pma__history: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near 'FROM `phpmyadmin`.`pma__history`' at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__navigationhiding`
--
-- Error reading structure for table phpmyadmin.pma__navigationhiding: #1932 - Table 'phpmyadmin.pma__navigationhiding' doesn't exist in engine
-- Error reading data for table phpmyadmin.pma__navigationhiding: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near 'FROM `phpmyadmin`.`pma__navigationhiding`' at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__pdf_pages`
--
-- Error reading structure for table phpmyadmin.pma__pdf_pages: #1932 - Table 'phpmyadmin.pma__pdf_pages' doesn't exist in engine
-- Error reading data for table phpmyadmin.pma__pdf_pages: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near 'FROM `phpmyadmin`.`pma__pdf_pages`' at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__recent`
--
-- Error reading structure for table phpmyadmin.pma__recent: #1932 - Table 'phpmyadmin.pma__recent' doesn't exist in engine
-- Error reading data for table phpmyadmin.pma__recent: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near 'FROM `phpmyadmin`.`pma__recent`' at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__relation`
--
-- Error reading structure for table phpmyadmin.pma__relation: #1932 - Table 'phpmyadmin.pma__relation' doesn't exist in engine
-- Error reading data for table phpmyadmin.pma__relation: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near 'FROM `phpmyadmin`.`pma__relation`' at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__savedsearches`
--
-- Error reading structure for table phpmyadmin.pma__savedsearches: #1932 - Table 'phpmyadmin.pma__savedsearches' doesn't exist in engine
-- Error reading data for table phpmyadmin.pma__savedsearches: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near 'FROM `phpmyadmin`.`pma__savedsearches`' at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_coords`
--
-- Error reading structure for table phpmyadmin.pma__table_coords: #1932 - Table 'phpmyadmin.pma__table_coords' doesn't exist in engine
-- Error reading data for table phpmyadmin.pma__table_coords: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near 'FROM `phpmyadmin`.`pma__table_coords`' at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_info`
--
-- Error reading structure for table phpmyadmin.pma__table_info: #1932 - Table 'phpmyadmin.pma__table_info' doesn't exist in engine
-- Error reading data for table phpmyadmin.pma__table_info: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near 'FROM `phpmyadmin`.`pma__table_info`' at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__table_uiprefs`
--
-- Error reading structure for table phpmyadmin.pma__table_uiprefs: #1932 - Table 'phpmyadmin.pma__table_uiprefs' doesn't exist in engine
-- Error reading data for table phpmyadmin.pma__table_uiprefs: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near 'FROM `phpmyadmin`.`pma__table_uiprefs`' at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__tracking`
--
-- Error reading structure for table phpmyadmin.pma__tracking: #1932 - Table 'phpmyadmin.pma__tracking' doesn't exist in engine
-- Error reading data for table phpmyadmin.pma__tracking: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near 'FROM `phpmyadmin`.`pma__tracking`' at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__userconfig`
--
-- Error reading structure for table phpmyadmin.pma__userconfig: #1932 - Table 'phpmyadmin.pma__userconfig' doesn't exist in engine
-- Error reading data for table phpmyadmin.pma__userconfig: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near 'FROM `phpmyadmin`.`pma__userconfig`' at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__usergroups`
--
-- Error reading structure for table phpmyadmin.pma__usergroups: #1932 - Table 'phpmyadmin.pma__usergroups' doesn't exist in engine
-- Error reading data for table phpmyadmin.pma__usergroups: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near 'FROM `phpmyadmin`.`pma__usergroups`' at line 1

-- --------------------------------------------------------

--
-- Table structure for table `pma__users`
--
-- Error reading structure for table phpmyadmin.pma__users: #1932 - Table 'phpmyadmin.pma__users' doesn't exist in engine
-- Error reading data for table phpmyadmin.pma__users: #1064 - You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near 'FROM `phpmyadmin`.`pma__users`' at line 1
--
-- Database: `test`
--
CREATE DATABASE IF NOT EXISTS `test` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `test`;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
