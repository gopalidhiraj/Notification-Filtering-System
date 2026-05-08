-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 21, 2026 at 03:55 PM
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
(74, 4, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-16 09:46:47'),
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
(151, 4, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 04:55:47'),
(152, 4, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 10:04:01'),
(153, 4, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 10:04:13'),
(154, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 10:04:17'),
(155, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 10:04:34'),
(156, 4, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 10:04:39'),
(157, 4, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 10:04:54'),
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
(181, 4, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 10:56:32'),
(182, 4, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 11:11:39'),
(183, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 11:11:43'),
(184, 1, 'CREATE_NOTIFICATION', 'notifications', 21, 'Created: Presntation of thesis | Filtered: 0', '::1', '2026-04-21 11:12:34'),
(185, 1, 'CREATE_NOTIFICATION', 'notifications', 22, 'Created: fire | Filtered: 0', '::1', '2026-04-21 11:13:12'),
(186, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 11:13:16'),
(187, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 11:13:19'),
(188, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 11:27:24'),
(189, 4, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 11:27:29'),
(190, 4, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 11:29:19'),
(191, 4, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 11:29:22'),
(192, 4, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 11:30:37'),
(193, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 11:30:40'),
(194, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 11:31:07'),
(195, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 11:31:18'),
(196, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 11:31:43'),
(197, 4, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 11:31:45'),
(198, 4, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 11:32:51'),
(199, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 11:32:54'),
(200, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 11:34:37'),
(201, 7, 'LOGIN', 'users', 7, 'User logged in', '::1', '2026-04-21 11:34:48'),
(202, 7, 'LOGOUT', 'users', 7, 'User logged out', '::1', '2026-04-21 11:35:57'),
(203, 4, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 11:35:59'),
(204, 4, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 11:36:10'),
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
(219, 4, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 13:03:03'),
(220, 4, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 13:03:26'),
(221, 4, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 13:03:29'),
(222, 4, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 13:03:59'),
(223, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 13:04:05'),
(224, 1, 'CREATE_NOTIFICATION', 'notifications', 24, 'Created: Happy Birthday | Filtered: 0', '::1', '2026-04-21 13:15:29'),
(225, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 13:15:36'),
(226, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 13:15:40'),
(227, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 13:16:19'),
(228, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 13:16:24'),
(229, 1, 'CREATE_NOTIFICATION', 'notifications', 25, 'Created: Hearing | Filtered: 0', '::1', '2026-04-21 13:17:21'),
(230, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 13:17:25'),
(231, 4, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 13:17:33'),
(232, 4, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 13:21:31'),
(233, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 13:21:39'),
(234, 1, 'CREATE_NOTIFICATION', 'notifications', 26, 'Created: Special Meeting | Filtered: 0', '::1', '2026-04-21 13:22:19'),
(235, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 13:22:23'),
(236, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 13:22:28'),
(237, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 13:23:28'),
(238, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 13:23:34'),
(239, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 13:24:10'),
(240, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 13:24:15'),
(241, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 13:27:22'),
(242, 4, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 13:27:25'),
(243, 4, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 13:35:51'),
(244, 4, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 13:35:53'),
(245, 4, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 13:37:09'),
(246, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 13:37:17'),
(247, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 13:38:01'),
(248, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 13:38:05'),
(249, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 13:43:40'),
(250, 4, 'LOGIN', 'users', 4, 'User logged in', '::1', '2026-04-21 13:43:43'),
(251, 4, 'LOGOUT', 'users', 4, 'User logged out', '::1', '2026-04-21 13:44:02'),
(252, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 13:44:07'),
(253, 1, 'CREATE_NOTIFICATION', 'notifications', 27, 'Created: Orienntation Program | Filtered: 0', '::1', '2026-04-21 13:44:50'),
(254, 1, 'LOGOUT', 'users', 1, 'User logged out', '::1', '2026-04-21 13:44:55'),
(255, 2, 'LOGIN', 'users', 2, 'User logged in', '::1', '2026-04-21 13:44:59'),
(256, 2, 'LOGOUT', 'users', 2, 'User logged out', '::1', '2026-04-21 13:45:48'),
(257, 1, 'LOGIN', 'users', 1, 'User logged in', '::1', '2026-04-21 13:45:52');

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
(2, 'Upgrade Emergency Source', 'Upgrade all Emergency Office notifications to Critical', 'source', 'Emergency Office', 'upgrade', 'Critical', 1, 1, '2026-03-12 14:32:10'),
(3, 'Downgrade Late Night Alerts', 'Delay non-critical alerts sent between 11pm-6am', 'time_based', '23:00-06:00', 'delay', '08:00', 1, 1, '2026-03-12 14:32:10'),
(4, 'Auto-Block Low Priority Social', 'Filter generic social posts unless user opted in', 'category', 'Campus Events', 'downgrade', 'Low Priority', 1, 1, '2026-03-12 14:32:10');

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
(27, 'Orienntation Program', 'fbewhvuh', 'General', 1, '', 'Students', 1, 0, NULL, 1, NULL, NULL, NULL, '2026-04-21 13:44:50', '2026-04-21 13:44:50');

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
(2, 'Dhiraj Gopali', '48767@niels.brock.dk', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'student', 'P2837467', 'BSc (Hons) in Computer Science', 1, '2026-03-12 14:32:10', '2026-03-12 14:32:10'),
(3, 'Eugene Badzongoly', 'supervisor@university.edu', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'staff', NULL, NULL, 1, '2026-03-12 14:32:10', '2026-03-12 14:32:10'),
(4, 'Santosh Shah', 'san@university.edu', '$2y$10$Id1/4M/nt2rokeThVbECNOnGGZYC2wjVe9g02HinkfqgsIAzcWQ32', 'student', 'P5464616', 'BSc (Hons) in Software Engineering', 1, '2026-04-16 09:41:33', '2026-04-16 09:41:33'),
(6, 'Suman Khanal', 'khanal@gmail.com', '$2y$10$/kZ.ZX8SJT2ObdXgG4KLvOIIW9Pne/xbKOsy0kz8icS5JwLtbfAu6', 'staff', '', 'BSc (Hons) in Software Engineering', 1, '2026-04-17 11:10:26', '2026-04-17 11:10:26'),
(7, 'Rajan Chy', 'chy@gmail.com', '$2y$10$IaQpJTBqW/OhDdbgyg2N2Oq9t1HDPkBbroaHEGp8otAITJhHiH0aq', 'student', 'vjgv', '', 1, '2026-04-21 11:34:27', '2026-04-21 11:34:27');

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
(12, 4, 12, 1, 0, '2026-04-16 10:32:19', '2026-04-21 13:36:38'),
(18, 1, 14, 0, 0, '2026-04-17 11:35:09', NULL),
(19, 2, 14, 1, 0, '2026-04-17 11:35:09', '2026-04-21 04:07:32'),
(20, 3, 14, 1, 0, '2026-04-17 11:35:09', '2026-04-21 04:29:22'),
(21, 4, 14, 1, 0, '2026-04-17 11:35:09', '2026-04-21 13:36:32'),
(22, 6, 14, 0, 0, '2026-04-17 11:35:09', NULL),
(23, 1, 15, 0, 0, '2026-04-21 04:06:27', NULL),
(24, 2, 15, 1, 0, '2026-04-21 04:06:27', '2026-04-21 04:07:28'),
(25, 3, 15, 1, 0, '2026-04-21 04:06:27', '2026-04-21 04:28:29'),
(26, 4, 15, 1, 0, '2026-04-21 04:06:27', '2026-04-21 13:35:37'),
(27, 6, 15, 0, 0, '2026-04-21 04:06:27', NULL),
(29, 2, 1, 1, 0, '2026-04-21 04:07:24', '2026-04-21 04:07:24'),
(33, 2, 5, 1, 0, '2026-04-21 04:08:42', '2026-04-21 04:08:42'),
(35, 2, 3, 1, 0, '2026-04-21 04:08:46', '2026-04-21 04:08:46'),
(39, 2, 4, 1, 0, '2026-04-21 04:08:59', '2026-04-21 04:08:59'),
(40, 2, 2, 1, 0, '2026-04-21 04:09:01', '2026-04-21 04:09:01'),
(42, 1, 16, 0, 0, '2026-04-21 04:21:15', NULL),
(43, 2, 16, 1, 0, '2026-04-21 04:21:15', '2026-04-21 04:25:04'),
(44, 3, 16, 1, 0, '2026-04-21 04:21:15', '2026-04-21 04:28:24'),
(45, 4, 16, 1, 0, '2026-04-21 04:21:15', '2026-04-21 11:30:17'),
(46, 6, 16, 0, 0, '2026-04-21 04:21:15', NULL),
(47, 1, 17, 0, 0, '2026-04-21 04:23:03', NULL),
(48, 2, 17, 1, 0, '2026-04-21 04:23:03', '2026-04-21 04:25:08'),
(49, 3, 17, 0, 0, '2026-04-21 04:23:03', NULL),
(50, 4, 17, 1, 0, '2026-04-21 04:23:03', '2026-04-21 13:36:28'),
(51, 6, 17, 0, 0, '2026-04-21 04:23:03', NULL),
(52, 1, 18, 0, 0, '2026-04-21 04:24:17', NULL),
(53, 2, 18, 1, 0, '2026-04-21 04:24:17', '2026-04-21 04:25:13'),
(54, 3, 18, 0, 0, '2026-04-21 04:24:17', NULL),
(55, 4, 18, 1, 0, '2026-04-21 04:24:17', '2026-04-21 13:36:25'),
(56, 6, 18, 0, 0, '2026-04-21 04:24:17', NULL),
(62, 3, 4, 1, 0, '2026-04-21 04:28:42', '2026-04-21 04:28:42'),
(63, 3, 2, 1, 0, '2026-04-21 04:28:52', '2026-04-21 04:28:52'),
(64, 3, 5, 1, 0, '2026-04-21 04:29:06', '2026-04-21 04:29:06'),
(67, 4, 19, 1, 0, '2026-04-21 04:55:26', '2026-04-21 13:36:20'),
(68, 1, 20, 0, 0, '2026-04-21 10:06:13', NULL),
(69, 2, 20, 1, 0, '2026-04-21 10:06:13', '2026-04-21 11:45:05'),
(70, 3, 20, 0, 0, '2026-04-21 10:06:13', NULL),
(71, 4, 20, 1, 0, '2026-04-21 10:06:13', '2026-04-21 13:36:00'),
(72, 6, 20, 0, 0, '2026-04-21 10:06:13', NULL),
(73, 1, 21, 0, 0, '2026-04-21 11:12:34', NULL),
(74, 2, 21, 1, 0, '2026-04-21 11:12:34', '2026-04-21 11:27:16'),
(75, 3, 21, 0, 0, '2026-04-21 11:12:34', NULL),
(76, 4, 21, 1, 0, '2026-04-21 11:12:34', '2026-04-21 13:36:16'),
(77, 6, 21, 0, 0, '2026-04-21 11:12:34', NULL),
(78, 1, 22, 0, 0, '2026-04-21 11:13:12', NULL),
(79, 2, 22, 1, 0, '2026-04-21 11:13:12', '2026-04-21 11:26:48'),
(80, 3, 22, 0, 0, '2026-04-21 11:13:12', NULL),
(81, 4, 22, 1, 0, '2026-04-21 11:13:12', '2026-04-21 11:30:10'),
(82, 6, 22, 0, 0, '2026-04-21 11:13:12', NULL),
(87, 4, 8, 1, 0, '2026-04-21 11:30:22', '2026-04-21 11:30:22'),
(88, 4, 11, 1, 0, '2026-04-21 11:32:04', '2026-04-21 11:32:04'),
(89, 1, 23, 0, 0, '2026-04-21 11:44:32', NULL),
(90, 2, 23, 1, 0, '2026-04-21 11:44:32', '2026-04-21 11:45:01'),
(91, 3, 23, 0, 0, '2026-04-21 11:44:32', NULL),
(92, 4, 23, 1, 0, '2026-04-21 11:44:32', '2026-04-21 13:36:11'),
(93, 6, 23, 0, 0, '2026-04-21 11:44:32', NULL),
(94, 7, 23, 0, 0, '2026-04-21 11:44:32', NULL),
(97, 2, 24, 1, 0, '2026-04-21 13:15:29', '2026-04-21 13:37:38'),
(98, 4, 25, 1, 0, '2026-04-21 13:17:21', '2026-04-21 13:36:07'),
(99, 2, 26, 1, 0, '2026-04-21 13:22:19', '2026-04-21 13:37:27'),
(100, 4, 1, 1, 0, '2026-04-21 13:35:23', '2026-04-21 13:35:23'),
(101, 4, 4, 1, 0, '2026-04-21 13:35:32', '2026-04-21 13:35:32'),
(104, 4, 2, 1, 0, '2026-04-21 13:36:03', '2026-04-21 13:36:03'),
(113, 4, 10, 1, 0, '2026-04-21 13:36:42', '2026-04-21 13:36:42'),
(114, 4, 9, 1, 0, '2026-04-21 13:36:47', '2026-04-21 13:36:47'),
(115, 4, 7, 1, 0, '2026-04-21 13:36:51', '2026-04-21 13:36:51'),
(116, 4, 3, 1, 0, '2026-04-21 13:36:55', '2026-04-21 13:36:55'),
(117, 4, 5, 1, 0, '2026-04-21 13:37:01', '2026-04-21 13:37:01'),
(120, 2, 27, 1, 0, '2026-04-21 13:44:50', '2026-04-21 13:45:10'),
(121, 4, 27, 0, 0, '2026-04-21 13:44:50', NULL),
(122, 7, 27, 0, 0, '2026-04-21 13:44:50', NULL);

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
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=258;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `filter_rules`
--
ALTER TABLE `filter_rules`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `user_notifications`
--
ALTER TABLE `user_notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=124;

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
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
