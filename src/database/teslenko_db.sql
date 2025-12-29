-- phpMyAdmin SQL Dump
-- version 4.9.5deb2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 29, 2025 at 03:45 AM
-- Server version: 8.0.42-0ubuntu0.20.04.1
-- PHP Version: 7.4.3-4ubuntu2.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `teslenko045913271225`
--

-- --------------------------------------------------------

--
-- Table structure for table `wp_actionscheduler_actions`
--

CREATE TABLE `wp_actionscheduler_actions` (
  `action_id` bigint UNSIGNED NOT NULL,
  `hook` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `scheduled_date_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `scheduled_date_local` datetime DEFAULT '0000-00-00 00:00:00',
  `priority` tinyint UNSIGNED NOT NULL DEFAULT '10',
  `args` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `schedule` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `group_id` bigint UNSIGNED NOT NULL DEFAULT '0',
  `attempts` int NOT NULL DEFAULT '0',
  `last_attempt_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `last_attempt_local` datetime DEFAULT '0000-00-00 00:00:00',
  `claim_id` bigint UNSIGNED NOT NULL DEFAULT '0',
  `extended_args` varchar(8000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_actionscheduler_actions`
--

INSERT INTO `wp_actionscheduler_actions` (`action_id`, `hook`, `status`, `scheduled_date_gmt`, `scheduled_date_local`, `priority`, `args`, `schedule`, `group_id`, `attempts`, `last_attempt_gmt`, `last_attempt_local`, `claim_id`, `extended_args`) VALUES
(87, 'action_scheduler_run_recurring_actions_schedule_hook', 'complete', '2025-12-13 09:13:03', '2025-12-13 09:13:03', 20, '[]', 'O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1765617183;s:18:\"\0*\0first_timestamp\";i:1765617183;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1765617183;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}', 1, 1, '2025-12-13 09:13:21', '2025-12-13 09:13:21', 1, NULL),
(88, 'action_scheduler/migration_hook', 'complete', '2025-12-13 09:14:20', '2025-12-13 09:14:20', 10, '[]', 'O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1765617260;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1765617260;}', 2, 1, '2025-12-13 09:15:07', '2025-12-13 09:15:07', 10, NULL),
(89, 'woocommerce_scheduled_sales', 'pending', '2025-12-14 00:00:00', '2025-12-14 00:00:00', 10, '[]', 'O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1765670400;s:18:\"\0*\0first_timestamp\";i:1765670400;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1765670400;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}', 3, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL),
(90, 'woocommerce_cancel_unpaid_orders', 'pending', '2025-12-13 10:13:21', '2025-12-13 10:13:21', 10, '[]', 'O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1765620801;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1765620801;}', 3, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL),
(91, 'woocommerce_cleanup_personal_data', 'complete', '2025-12-13 09:13:31', '2025-12-13 09:13:31', 10, '[]', 'O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1765617211;s:18:\"\0*\0first_timestamp\";i:1765617211;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1765617211;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}', 3, 1, '2025-12-13 09:13:41', '2025-12-13 09:13:41', 6, NULL),
(92, 'woocommerce_cleanup_logs', 'pending', '2025-12-14 03:00:00', '2025-12-14 03:00:00', 10, '[]', 'O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1765681200;s:18:\"\0*\0first_timestamp\";i:1765681200;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1765681200;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}', 3, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL),
(93, 'woocommerce_cleanup_sessions', 'pending', '2025-12-14 06:00:00', '2025-12-14 06:00:00', 10, '[]', 'O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1765692000;s:18:\"\0*\0first_timestamp\";i:1765692000;s:13:\"\0*\0recurrence\";i:43200;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1765692000;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:43200;}', 3, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL),
(94, 'woocommerce_geoip_updater', 'pending', '2025-12-14 06:00:00', '2025-12-14 06:00:00', 10, '[]', 'O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1765692000;s:18:\"\0*\0first_timestamp\";i:1765692000;s:13:\"\0*\0recurrence\";i:1296000;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1765692000;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:1296000;}', 3, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL),
(95, 'woocommerce_cleanup_rate_limits_wrapper', 'pending', '2025-12-14 03:00:00', '2025-12-14 03:00:00', 10, '[]', 'O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1765681200;s:18:\"\0*\0first_timestamp\";i:1765681200;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1765681200;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}', 3, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL),
(96, 'wc_admin_daily_wrapper', 'complete', '2025-12-13 09:13:21', '2025-12-13 09:13:21', 10, '[]', 'O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1765617201;s:18:\"\0*\0first_timestamp\";i:1765617201;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1765617201;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}', 3, 1, '2025-12-13 09:13:25', '2025-12-13 09:13:25', 2, NULL),
(97, 'generate_category_lookup_table_wrapper', 'complete', '2025-12-13 09:13:31', '2025-12-13 09:13:31', 10, '[]', 'O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1765617211;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1765617211;}', 3, 1, '2025-12-13 09:13:41', '2025-12-13 09:13:41', 6, NULL),
(98, 'woocommerce_refresh_order_count_cache', 'canceled', '2025-12-13 21:13:21', '2025-12-13 21:13:21', 10, '[\"shop_order\"]', 'O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1765660401;s:18:\"\0*\0first_timestamp\";i:1765660401;s:13:\"\0*\0recurrence\";i:43200;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1765660401;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:43200;}', 4, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL),
(99, 'action_scheduler_run_recurring_actions_schedule_hook', 'pending', '2025-12-14 09:13:21', '2025-12-14 09:13:21', 20, '[]', 'O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1765703601;s:18:\"\0*\0first_timestamp\";i:1765617183;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1765703601;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}', 1, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL),
(100, 'wc_admin_daily_wrapper', 'pending', '2025-12-14 09:13:25', '2025-12-14 09:13:25', 10, '[]', 'O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1765703605;s:18:\"\0*\0first_timestamp\";i:1765617201;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1765703605;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}', 3, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL),
(101, 'woocommerce_cleanup_draft_orders', 'complete', '2025-12-13 09:13:26', '2025-12-13 09:13:26', 10, '[]', 'O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1765617206;s:18:\"\0*\0first_timestamp\";i:1765617206;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1765617206;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}', 5, 1, '2025-12-13 09:13:26', '2025-12-13 09:13:26', 4, NULL),
(102, 'woocommerce_cleanup_draft_orders', 'canceled', '2025-12-14 09:13:26', '2025-12-14 09:13:26', 10, '[]', 'O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1765703606;s:18:\"\0*\0first_timestamp\";i:1765617206;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1765703606;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}', 5, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL),
(103, 'woocommerce_update_marketplace_suggestions', 'complete', '2025-12-13 09:13:30', '2025-12-13 09:13:30', 10, '[]', 'O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1765617210;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1765617210;}', 5, 1, '2025-12-13 09:13:39', '2025-12-13 09:13:39', 6, NULL),
(104, 'woocommerce_cleanup_personal_data', 'pending', '2025-12-14 09:13:41', '2025-12-14 09:13:41', 10, '[]', 'O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1765703621;s:18:\"\0*\0first_timestamp\";i:1765617211;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1765703621;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}', 3, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL),
(105, 'woocommerce_tracker_send_event_wrapper', 'complete', '2025-12-13 09:14:28', '2025-12-13 09:14:28', 10, '[]', 'O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1765617268;s:18:\"\0*\0first_timestamp\";i:1765617268;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1765617268;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}', 3, 1, '2025-12-13 09:15:09', '2025-12-13 09:15:09', 10, NULL),
(106, 'woocommerce_install_assembler_fonts', 'complete', '2025-12-13 09:14:18', '2025-12-13 09:14:18', 10, '[]', 'O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1765617258;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1765617258;}', 5, 1, '2025-12-13 09:15:04', '2025-12-13 09:15:04', 9, NULL),
(107, 'fetch_patterns', 'complete', '2025-12-13 09:14:18', '2025-12-13 09:14:18', 10, '[]', 'O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1765617258;s:18:\"\0*\0first_timestamp\";i:1765617258;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1765617258;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}', 3, 1, '2025-12-13 09:15:07', '2025-12-13 09:15:07', 10, NULL),
(109, 'action_scheduler/migration_hook', 'failed', '2025-12-13 09:16:08', '2025-12-13 09:16:08', 10, '[]', 'O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1765617368;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1765617368;}', 2, 1, '2025-12-13 09:16:14', '2025-12-13 09:16:14', 12, NULL),
(110, 'woocommerce_tracker_send_event_wrapper', 'pending', '2025-12-14 09:15:09', '2025-12-14 09:15:09', 10, '[]', 'O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1765703709;s:18:\"\0*\0first_timestamp\";i:1765617268;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1765703709;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}', 3, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL),
(111, 'fetch_patterns', 'complete', '2025-12-13 09:29:17', '2025-12-13 09:29:17', 10, '[]', 'O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1765618157;s:18:\"\0*\0first_timestamp\";i:1765618157;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1765618157;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}', 3, 1, '2025-12-13 09:29:18', '2025-12-13 09:29:18', 26, NULL),
(112, 'action_scheduler/migration_hook', 'pending', '2025-12-13 09:30:18', '2025-12-13 09:30:18', 10, '[]', 'O:30:\"ActionScheduler_SimpleSchedule\":2:{s:22:\"\0*\0scheduled_timestamp\";i:1765618218;s:41:\"\0ActionScheduler_SimpleSchedule\0timestamp\";i:1765618218;}', 2, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL),
(113, 'fetch_patterns', 'canceled', '2025-12-14 09:29:18', '2025-12-14 09:29:18', 10, '[]', 'O:32:\"ActionScheduler_IntervalSchedule\":5:{s:22:\"\0*\0scheduled_timestamp\";i:1765704558;s:18:\"\0*\0first_timestamp\";i:1765618157;s:13:\"\0*\0recurrence\";i:86400;s:49:\"\0ActionScheduler_IntervalSchedule\0start_timestamp\";i:1765704558;s:53:\"\0ActionScheduler_IntervalSchedule\0interval_in_seconds\";i:86400;}', 3, 0, '0000-00-00 00:00:00', '0000-00-00 00:00:00', 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `wp_actionscheduler_claims`
--

CREATE TABLE `wp_actionscheduler_claims` (
  `claim_id` bigint UNSIGNED NOT NULL,
  `date_created_gmt` datetime DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_actionscheduler_groups`
--

CREATE TABLE `wp_actionscheduler_groups` (
  `group_id` bigint UNSIGNED NOT NULL,
  `slug` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_actionscheduler_groups`
--

INSERT INTO `wp_actionscheduler_groups` (`group_id`, `slug`) VALUES
(1, 'ActionScheduler'),
(2, 'action-scheduler-migration'),
(3, 'woocommerce'),
(4, 'count'),
(5, '');

-- --------------------------------------------------------

--
-- Table structure for table `wp_actionscheduler_logs`
--

CREATE TABLE `wp_actionscheduler_logs` (
  `log_id` bigint UNSIGNED NOT NULL,
  `action_id` bigint UNSIGNED NOT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `log_date_gmt` datetime DEFAULT '0000-00-00 00:00:00',
  `log_date_local` datetime DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_actionscheduler_logs`
--

INSERT INTO `wp_actionscheduler_logs` (`log_id`, `action_id`, `message`, `log_date_gmt`, `log_date_local`) VALUES
(1, 87, 'action created', '2025-12-13 09:13:03', '2025-12-13 09:13:03'),
(2, 88, 'action created', '2025-12-13 09:13:20', '2025-12-13 09:13:20'),
(3, 87, 'action started via WP Cron', '2025-12-13 09:13:21', '2025-12-13 09:13:21'),
(4, 89, 'action created', '2025-12-13 09:13:21', '2025-12-13 09:13:21'),
(5, 90, 'action created', '2025-12-13 09:13:21', '2025-12-13 09:13:21'),
(6, 91, 'action created', '2025-12-13 09:13:21', '2025-12-13 09:13:21'),
(7, 92, 'action created', '2025-12-13 09:13:21', '2025-12-13 09:13:21'),
(8, 93, 'action created', '2025-12-13 09:13:21', '2025-12-13 09:13:21'),
(9, 94, 'action created', '2025-12-13 09:13:21', '2025-12-13 09:13:21'),
(10, 95, 'action created', '2025-12-13 09:13:21', '2025-12-13 09:13:21'),
(11, 96, 'action created', '2025-12-13 09:13:21', '2025-12-13 09:13:21'),
(12, 97, 'action created', '2025-12-13 09:13:21', '2025-12-13 09:13:21'),
(13, 98, 'action created', '2025-12-13 09:13:21', '2025-12-13 09:13:21'),
(14, 87, 'action complete via WP Cron', '2025-12-13 09:13:21', '2025-12-13 09:13:21'),
(15, 99, 'action created', '2025-12-13 09:13:21', '2025-12-13 09:13:21'),
(16, 96, 'action started via WP Cron', '2025-12-13 09:13:21', '2025-12-13 09:13:21'),
(17, 96, 'action complete via WP Cron', '2025-12-13 09:13:25', '2025-12-13 09:13:25'),
(18, 100, 'action created', '2025-12-13 09:13:25', '2025-12-13 09:13:25'),
(19, 101, 'action created', '2025-12-13 09:13:26', '2025-12-13 09:13:26'),
(20, 101, 'action started via Async Request', '2025-12-13 09:13:26', '2025-12-13 09:13:26'),
(21, 101, 'action complete via Async Request', '2025-12-13 09:13:26', '2025-12-13 09:13:26'),
(22, 102, 'action created', '2025-12-13 09:13:26', '2025-12-13 09:13:26'),
(23, 103, 'action created', '2025-12-13 09:13:30', '2025-12-13 09:13:30'),
(24, 103, 'action started via Async Request', '2025-12-13 09:13:36', '2025-12-13 09:13:36'),
(25, 103, 'action complete via Async Request', '2025-12-13 09:13:39', '2025-12-13 09:13:39'),
(26, 91, 'action started via Async Request', '2025-12-13 09:13:39', '2025-12-13 09:13:39'),
(27, 91, 'action complete via Async Request', '2025-12-13 09:13:40', '2025-12-13 09:13:40'),
(28, 104, 'action created', '2025-12-13 09:13:41', '2025-12-13 09:13:41'),
(29, 97, 'action started via Async Request', '2025-12-13 09:13:41', '2025-12-13 09:13:41'),
(30, 97, 'action complete via Async Request', '2025-12-13 09:13:41', '2025-12-13 09:13:41'),
(31, 105, 'action created', '2025-12-13 09:14:18', '2025-12-13 09:14:18'),
(32, 106, 'action created', '2025-12-13 09:14:18', '2025-12-13 09:14:18'),
(33, 107, 'action created', '2025-12-13 09:14:18', '2025-12-13 09:14:18'),
(34, 106, 'action started via Async Request', '2025-12-13 09:14:38', '2025-12-13 09:14:38'),
(35, 106, 'action complete via Async Request', '2025-12-13 09:15:04', '2025-12-13 09:15:04'),
(36, 107, 'action started via WP Cron', '2025-12-13 09:15:05', '2025-12-13 09:15:05'),
(37, 107, 'action complete via WP Cron', '2025-12-13 09:15:07', '2025-12-13 09:15:07'),
(39, 88, 'action started via WP Cron', '2025-12-13 09:15:07', '2025-12-13 09:15:07'),
(40, 88, 'action complete via WP Cron', '2025-12-13 09:15:07', '2025-12-13 09:15:07'),
(41, 105, 'action started via WP Cron', '2025-12-13 09:15:07', '2025-12-13 09:15:07'),
(42, 109, 'action created', '2025-12-13 09:15:08', '2025-12-13 09:15:08'),
(43, 105, 'action complete via WP Cron', '2025-12-13 09:15:09', '2025-12-13 09:15:09'),
(44, 110, 'action created', '2025-12-13 09:15:09', '2025-12-13 09:15:09'),
(45, 109, 'action started via Async Request', '2025-12-13 09:16:14', '2025-12-13 09:16:14'),
(46, 109, 'action failed via Async Request: Scheduled action for action_scheduler/migration_hook will not be executed as no callbacks are registered.', '2025-12-13 09:16:14', '2025-12-13 09:16:14'),
(48, 111, 'action created', '2025-12-13 09:29:18', '2025-12-13 09:29:18'),
(49, 112, 'action created', '2025-12-13 09:29:18', '2025-12-13 09:29:18'),
(50, 111, 'action started via WP Cron', '2025-12-13 09:29:18', '2025-12-13 09:29:18'),
(51, 111, 'action complete via WP Cron', '2025-12-13 09:29:18', '2025-12-13 09:29:18'),
(52, 113, 'action created', '2025-12-13 09:29:18', '2025-12-13 09:29:18'),
(53, 98, 'action canceled', '2025-12-13 09:29:24', '2025-12-13 09:29:24'),
(54, 98, 'action canceled', '2025-12-13 09:29:24', '2025-12-13 09:29:24'),
(55, 102, 'action canceled', '2025-12-13 09:29:24', '2025-12-13 09:29:24'),
(56, 102, 'action canceled', '2025-12-13 09:29:24', '2025-12-13 09:29:24'),
(57, 113, 'action canceled', '2025-12-13 09:29:24', '2025-12-13 09:29:24');

-- --------------------------------------------------------

--
-- Table structure for table `wp_commentmeta`
--

CREATE TABLE `wp_commentmeta` (
  `meta_id` bigint UNSIGNED NOT NULL,
  `comment_id` bigint UNSIGNED NOT NULL DEFAULT '0',
  `meta_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_comments`
--

CREATE TABLE `wp_comments` (
  `comment_ID` bigint UNSIGNED NOT NULL,
  `comment_post_ID` bigint UNSIGNED NOT NULL DEFAULT '0',
  `comment_author` tinytext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `comment_author_email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_author_url` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_author_IP` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `comment_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `comment_karma` int NOT NULL DEFAULT '0',
  `comment_approved` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '1',
  `comment_agent` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'comment',
  `comment_parent` bigint UNSIGNED NOT NULL DEFAULT '0',
  `user_id` bigint UNSIGNED NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_comments`
--

INSERT INTO `wp_comments` (`comment_ID`, `comment_post_ID`, `comment_author`, `comment_author_email`, `comment_author_url`, `comment_author_IP`, `comment_date`, `comment_date_gmt`, `comment_content`, `comment_karma`, `comment_approved`, `comment_agent`, `comment_type`, `comment_parent`, `user_id`) VALUES
(1, 1, 'A WordPress Commenter', 'wapuu@wordpress.example', 'https://wordpress.org/', '', '2025-12-11 07:39:08', '2025-12-11 07:39:08', 'Hi, this is a comment.\nTo get started with moderating, editing, and deleting comments, please visit the Comments screen in the dashboard.\nCommenter avatars come from <a href=\"https://gravatar.com/\">Gravatar</a>.', 0, '1', '', 'comment', 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `wp_duplicator_packages`
--

CREATE TABLE `wp_duplicator_packages` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `hash` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `status` int NOT NULL,
  `created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `owner` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `package` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_links`
--

CREATE TABLE `wp_links` (
  `link_id` bigint UNSIGNED NOT NULL,
  `link_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_target` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_visible` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'Y',
  `link_owner` bigint UNSIGNED NOT NULL DEFAULT '1',
  `link_rating` int NOT NULL DEFAULT '0',
  `link_updated` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `link_rel` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `link_notes` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `link_rss` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_options`
--

CREATE TABLE `wp_options` (
  `option_id` bigint UNSIGNED NOT NULL,
  `option_name` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `option_value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `autoload` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'yes'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_options`
--

INSERT INTO `wp_options` (`option_id`, `option_name`, `option_value`, `autoload`) VALUES
(1, 'cron', 'a:16:{i:1766934799;a:1:{s:20:\"jetpack_clean_nonces\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}}i:1766936384;a:1:{s:34:\"wp_privacy_delete_old_export_files\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"hourly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:3600;}}}i:1766950795;a:1:{s:21:\"wp_update_user_counts\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1766954347;a:1:{s:16:\"wp_version_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1766956147;a:1:{s:17:\"wp_update_plugins\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1766957947;a:1:{s:16:\"wp_update_themes\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:10:\"twicedaily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:43200;}}}i:1766993984;a:1:{s:32:\"recovery_mode_clean_expired_keys\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1766993995;a:2:{s:19:\"wp_scheduled_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}s:25:\"delete_expired_transients\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1766994002;a:1:{s:30:\"wp_scheduled_auto_draft_delete\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1766999599;a:1:{s:20:\"jetpack_v2_heartbeat\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:5:\"daily\";s:4:\"args\";a:0:{}s:8:\"interval\";i:86400;}}}i:1767016800;a:1:{s:29:\"duplicator_email_summary_cron\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:22:\"duplicator_weekly_cron\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}i:1767253280;a:1:{s:30:\"wp_delete_temp_updater_backups\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}i:1767256938;a:1:{s:27:\"acf_update_site_health_data\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}i:1767310554;a:1:{s:30:\"duplicator_usage_tracking_cron\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:22:\"duplicator_weekly_cron\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}i:1767339584;a:1:{s:30:\"wp_site_health_scheduled_check\";a:1:{s:32:\"40cd750bba9870f18aada2478b24840a\";a:3:{s:8:\"schedule\";s:6:\"weekly\";s:4:\"args\";a:0:{}s:8:\"interval\";i:604800;}}}s:7:\"version\";i:2;}', 'on'),
(2, 'siteurl', 'http://ready-for-feedback3.com/ppfc/teslenko', 'on'),
(3, 'home', 'http://ready-for-feedback3.com/ppfc/teslenko', 'on'),
(4, 'blogname', 'myshop', 'on'),
(5, 'blogdescription', '', 'on'),
(6, 'users_can_register', '1', 'on'),
(7, 'admin_email', 'teslenkopasha5@gmail.com', 'on'),
(8, 'start_of_week', '1', 'on'),
(9, 'use_balanceTags', '0', 'on'),
(10, 'use_smilies', '1', 'on'),
(11, 'require_name_email', '1', 'on'),
(12, 'comments_notify', '1', 'on'),
(13, 'posts_per_rss', '10', 'on'),
(14, 'rss_use_excerpt', '0', 'on'),
(15, 'mailserver_url', 'mail.example.com', 'on'),
(16, 'mailserver_login', 'login@example.com', 'on'),
(17, 'mailserver_pass', '', 'on'),
(18, 'mailserver_port', '110', 'on'),
(19, 'default_category', '1', 'on'),
(20, 'default_comment_status', 'open', 'on'),
(21, 'default_ping_status', 'open', 'on'),
(22, 'default_pingback_flag', '1', 'on'),
(23, 'posts_per_page', '10', 'on'),
(24, 'date_format', 'F j, Y', 'on'),
(25, 'time_format', 'g:i a', 'on'),
(26, 'links_updated_date_format', 'F j, Y g:i a', 'on'),
(27, 'comment_moderation', '0', 'on'),
(28, 'moderation_notify', '1', 'on'),
(29, 'permalink_structure', '/%postname%/', 'on'),
(30, 'rewrite_rules', 'a:125:{s:11:\"^wp-json/?$\";s:22:\"index.php?rest_route=/\";s:14:\"^wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:21:\"^index.php/wp-json/?$\";s:22:\"index.php?rest_route=/\";s:24:\"^index.php/wp-json/(.*)?\";s:33:\"index.php?rest_route=/$matches[1]\";s:17:\"^wp-sitemap\\.xml$\";s:23:\"index.php?sitemap=index\";s:17:\"^wp-sitemap\\.xsl$\";s:36:\"index.php?sitemap-stylesheet=sitemap\";s:23:\"^wp-sitemap-index\\.xsl$\";s:34:\"index.php?sitemap-stylesheet=index\";s:48:\"^wp-sitemap-([a-z]+?)-([a-z\\d_-]+?)-(\\d+?)\\.xml$\";s:75:\"index.php?sitemap=$matches[1]&sitemap-subtype=$matches[2]&paged=$matches[3]\";s:34:\"^wp-sitemap-([a-z]+?)-(\\d+?)\\.xml$\";s:47:\"index.php?sitemap=$matches[1]&paged=$matches[2]\";s:9:\"phones/?$\";s:25:\"index.php?post_type=phone\";s:39:\"phones/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?post_type=phone&feed=$matches[1]\";s:34:\"phones/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?post_type=phone&feed=$matches[1]\";s:26:\"phones/page/([0-9]{1,})/?$\";s:43:\"index.php?post_type=phone&paged=$matches[1]\";s:47:\"category/(.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:42:\"category/(.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:52:\"index.php?category_name=$matches[1]&feed=$matches[2]\";s:23:\"category/(.+?)/embed/?$\";s:46:\"index.php?category_name=$matches[1]&embed=true\";s:35:\"category/(.+?)/page/?([0-9]{1,})/?$\";s:53:\"index.php?category_name=$matches[1]&paged=$matches[2]\";s:17:\"category/(.+?)/?$\";s:35:\"index.php?category_name=$matches[1]\";s:44:\"tag/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:39:\"tag/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?tag=$matches[1]&feed=$matches[2]\";s:20:\"tag/([^/]+)/embed/?$\";s:36:\"index.php?tag=$matches[1]&embed=true\";s:32:\"tag/([^/]+)/page/?([0-9]{1,})/?$\";s:43:\"index.php?tag=$matches[1]&paged=$matches[2]\";s:14:\"tag/([^/]+)/?$\";s:25:\"index.php?tag=$matches[1]\";s:45:\"type/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:40:\"type/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?post_format=$matches[1]&feed=$matches[2]\";s:21:\"type/([^/]+)/embed/?$\";s:44:\"index.php?post_format=$matches[1]&embed=true\";s:33:\"type/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?post_format=$matches[1]&paged=$matches[2]\";s:15:\"type/([^/]+)/?$\";s:33:\"index.php?post_format=$matches[1]\";s:33:\"phone/[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:43:\"phone/[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:63:\"phone/[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:58:\"phone/[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:58:\"phone/[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:39:\"phone/[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:22:\"phone/([^/]+)/embed/?$\";s:38:\"index.php?phone=$matches[1]&embed=true\";s:26:\"phone/([^/]+)/trackback/?$\";s:32:\"index.php?phone=$matches[1]&tb=1\";s:46:\"phone/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:44:\"index.php?phone=$matches[1]&feed=$matches[2]\";s:41:\"phone/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:44:\"index.php?phone=$matches[1]&feed=$matches[2]\";s:34:\"phone/([^/]+)/page/?([0-9]{1,})/?$\";s:45:\"index.php?phone=$matches[1]&paged=$matches[2]\";s:41:\"phone/([^/]+)/comment-page-([0-9]{1,})/?$\";s:45:\"index.php?phone=$matches[1]&cpage=$matches[2]\";s:30:\"phone/([^/]+)(?:/([0-9]+))?/?$\";s:44:\"index.php?phone=$matches[1]&page=$matches[2]\";s:22:\"phone/[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:32:\"phone/[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:52:\"phone/[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:47:\"phone/[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:47:\"phone/[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:28:\"phone/[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:46:\"brand/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?phone_brand=$matches[1]&feed=$matches[2]\";s:41:\"brand/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?phone_brand=$matches[1]&feed=$matches[2]\";s:22:\"brand/([^/]+)/embed/?$\";s:44:\"index.php?phone_brand=$matches[1]&embed=true\";s:34:\"brand/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?phone_brand=$matches[1]&paged=$matches[2]\";s:16:\"brand/([^/]+)/?$\";s:33:\"index.php?phone_brand=$matches[1]\";s:55:\"phone-category/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:53:\"index.php?phone_category=$matches[1]&feed=$matches[2]\";s:50:\"phone-category/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:53:\"index.php?phone_category=$matches[1]&feed=$matches[2]\";s:31:\"phone-category/([^/]+)/embed/?$\";s:47:\"index.php?phone_category=$matches[1]&embed=true\";s:43:\"phone-category/([^/]+)/page/?([0-9]{1,})/?$\";s:54:\"index.php?phone_category=$matches[1]&paged=$matches[2]\";s:25:\"phone-category/([^/]+)/?$\";s:36:\"index.php?phone_category=$matches[1]\";s:48:\".*wp-(atom|rdf|rss|rss2|feed|commentsrss2)\\.php$\";s:18:\"index.php?feed=old\";s:20:\".*wp-app\\.php(/.*)?$\";s:19:\"index.php?error=403\";s:18:\".*wp-register.php$\";s:23:\"index.php?register=true\";s:32:\"feed/(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:27:\"(feed|rdf|rss|rss2|atom)/?$\";s:27:\"index.php?&feed=$matches[1]\";s:8:\"embed/?$\";s:21:\"index.php?&embed=true\";s:20:\"page/?([0-9]{1,})/?$\";s:28:\"index.php?&paged=$matches[1]\";s:27:\"comment-page-([0-9]{1,})/?$\";s:40:\"index.php?&page_id=220&cpage=$matches[1]\";s:41:\"comments/feed/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:36:\"comments/(feed|rdf|rss|rss2|atom)/?$\";s:42:\"index.php?&feed=$matches[1]&withcomments=1\";s:17:\"comments/embed/?$\";s:21:\"index.php?&embed=true\";s:44:\"search/(.+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:39:\"search/(.+)/(feed|rdf|rss|rss2|atom)/?$\";s:40:\"index.php?s=$matches[1]&feed=$matches[2]\";s:20:\"search/(.+)/embed/?$\";s:34:\"index.php?s=$matches[1]&embed=true\";s:32:\"search/(.+)/page/?([0-9]{1,})/?$\";s:41:\"index.php?s=$matches[1]&paged=$matches[2]\";s:14:\"search/(.+)/?$\";s:23:\"index.php?s=$matches[1]\";s:47:\"author/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:42:\"author/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:50:\"index.php?author_name=$matches[1]&feed=$matches[2]\";s:23:\"author/([^/]+)/embed/?$\";s:44:\"index.php?author_name=$matches[1]&embed=true\";s:35:\"author/([^/]+)/page/?([0-9]{1,})/?$\";s:51:\"index.php?author_name=$matches[1]&paged=$matches[2]\";s:17:\"author/([^/]+)/?$\";s:33:\"index.php?author_name=$matches[1]\";s:69:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:64:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:80:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&feed=$matches[4]\";s:45:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/embed/?$\";s:74:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&embed=true\";s:57:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:81:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]&paged=$matches[4]\";s:39:\"([0-9]{4})/([0-9]{1,2})/([0-9]{1,2})/?$\";s:63:\"index.php?year=$matches[1]&monthnum=$matches[2]&day=$matches[3]\";s:56:\"([0-9]{4})/([0-9]{1,2})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:51:\"([0-9]{4})/([0-9]{1,2})/(feed|rdf|rss|rss2|atom)/?$\";s:64:\"index.php?year=$matches[1]&monthnum=$matches[2]&feed=$matches[3]\";s:32:\"([0-9]{4})/([0-9]{1,2})/embed/?$\";s:58:\"index.php?year=$matches[1]&monthnum=$matches[2]&embed=true\";s:44:\"([0-9]{4})/([0-9]{1,2})/page/?([0-9]{1,})/?$\";s:65:\"index.php?year=$matches[1]&monthnum=$matches[2]&paged=$matches[3]\";s:26:\"([0-9]{4})/([0-9]{1,2})/?$\";s:47:\"index.php?year=$matches[1]&monthnum=$matches[2]\";s:43:\"([0-9]{4})/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:38:\"([0-9]{4})/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?year=$matches[1]&feed=$matches[2]\";s:19:\"([0-9]{4})/embed/?$\";s:37:\"index.php?year=$matches[1]&embed=true\";s:31:\"([0-9]{4})/page/?([0-9]{1,})/?$\";s:44:\"index.php?year=$matches[1]&paged=$matches[2]\";s:13:\"([0-9]{4})/?$\";s:26:\"index.php?year=$matches[1]\";s:27:\".?.+?/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\".?.+?/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\".?.+?/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\".?.+?/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\".?.+?/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:16:\"(.?.+?)/embed/?$\";s:41:\"index.php?pagename=$matches[1]&embed=true\";s:20:\"(.?.+?)/trackback/?$\";s:35:\"index.php?pagename=$matches[1]&tb=1\";s:40:\"(.?.+?)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:35:\"(.?.+?)/(feed|rdf|rss|rss2|atom)/?$\";s:47:\"index.php?pagename=$matches[1]&feed=$matches[2]\";s:28:\"(.?.+?)/page/?([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&paged=$matches[2]\";s:35:\"(.?.+?)/comment-page-([0-9]{1,})/?$\";s:48:\"index.php?pagename=$matches[1]&cpage=$matches[2]\";s:24:\"(.?.+?)(?:/([0-9]+))?/?$\";s:47:\"index.php?pagename=$matches[1]&page=$matches[2]\";s:27:\"[^/]+/attachment/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:37:\"[^/]+/attachment/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:57:\"[^/]+/attachment/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\"[^/]+/attachment/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:52:\"[^/]+/attachment/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:33:\"[^/]+/attachment/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";s:16:\"([^/]+)/embed/?$\";s:37:\"index.php?name=$matches[1]&embed=true\";s:20:\"([^/]+)/trackback/?$\";s:31:\"index.php?name=$matches[1]&tb=1\";s:40:\"([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:35:\"([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:43:\"index.php?name=$matches[1]&feed=$matches[2]\";s:28:\"([^/]+)/page/?([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&paged=$matches[2]\";s:35:\"([^/]+)/comment-page-([0-9]{1,})/?$\";s:44:\"index.php?name=$matches[1]&cpage=$matches[2]\";s:24:\"([^/]+)(?:/([0-9]+))?/?$\";s:43:\"index.php?name=$matches[1]&page=$matches[2]\";s:16:\"[^/]+/([^/]+)/?$\";s:32:\"index.php?attachment=$matches[1]\";s:26:\"[^/]+/([^/]+)/trackback/?$\";s:37:\"index.php?attachment=$matches[1]&tb=1\";s:46:\"[^/]+/([^/]+)/feed/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:41:\"[^/]+/([^/]+)/(feed|rdf|rss|rss2|atom)/?$\";s:49:\"index.php?attachment=$matches[1]&feed=$matches[2]\";s:41:\"[^/]+/([^/]+)/comment-page-([0-9]{1,})/?$\";s:50:\"index.php?attachment=$matches[1]&cpage=$matches[2]\";s:22:\"[^/]+/([^/]+)/embed/?$\";s:43:\"index.php?attachment=$matches[1]&embed=true\";}', 'on'),
(31, 'hack_file', '0', 'on'),
(32, 'blog_charset', 'UTF-8', 'on'),
(33, 'moderation_keys', '', 'off'),
(34, 'active_plugins', 'a:3:{i:0;s:34:\"advanced-custom-fields-pro/acf.php\";i:1;s:25:\"duplicator/duplicator.php\";i:2;s:25:\"duplicator/duplicator.php\";}', 'on'),
(35, 'category_base', '', 'on'),
(36, 'ping_sites', 'https://rpc.pingomatic.com/', 'on'),
(37, 'comment_max_links', '2', 'on'),
(38, 'gmt_offset', '0', 'on'),
(39, 'default_email_category', '1', 'on'),
(40, 'recently_edited', 'a:3:{i:0;s:69:\"/var/www/html/ppfc/teslenko/wp-content/themes/awesometheme/footer.php\";i:1;s:68:\"/var/www/html/ppfc/teslenko/wp-content/themes/awesometheme/style.css\";i:2;s:0:\"\";}', 'off'),
(41, 'template', 'awesometheme', 'on'),
(42, 'stylesheet', 'awesometheme', 'on'),
(43, 'comment_registration', '0', 'on'),
(44, 'html_type', 'text/html', 'on'),
(45, 'use_trackback', '0', 'on'),
(46, 'default_role', 'subscriber', 'on'),
(47, 'db_version', '60717', 'on'),
(48, 'uploads_use_yearmonth_folders', '1', 'on'),
(49, 'upload_path', '', 'on'),
(50, 'blog_public', '1', 'on'),
(51, 'default_link_category', '2', 'on'),
(52, 'show_on_front', 'page', 'on'),
(53, 'tag_base', '', 'on'),
(54, 'show_avatars', '1', 'on'),
(55, 'avatar_rating', 'G', 'on'),
(56, 'upload_url_path', '', 'on'),
(57, 'thumbnail_size_w', '150', 'on'),
(58, 'thumbnail_size_h', '150', 'on'),
(59, 'thumbnail_crop', '1', 'on'),
(60, 'medium_size_w', '300', 'on'),
(61, 'medium_size_h', '300', 'on'),
(62, 'avatar_default', 'mystery', 'on'),
(63, 'large_size_w', '1024', 'on'),
(64, 'large_size_h', '1024', 'on'),
(65, 'image_default_link_type', 'none', 'on'),
(66, 'image_default_size', '', 'on'),
(67, 'image_default_align', '', 'on'),
(68, 'close_comments_for_old_posts', '0', 'on'),
(69, 'close_comments_days_old', '14', 'on'),
(70, 'thread_comments', '1', 'on'),
(71, 'thread_comments_depth', '5', 'on'),
(72, 'page_comments', '0', 'on'),
(73, 'comments_per_page', '50', 'on'),
(74, 'default_comments_page', 'newest', 'on'),
(75, 'comment_order', 'asc', 'on'),
(76, 'sticky_posts', 'a:0:{}', 'on'),
(77, 'widget_categories', 'a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}', 'auto'),
(78, 'widget_text', 'a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}', 'auto'),
(79, 'widget_rss', 'a:2:{i:1;a:0:{}s:12:\"_multiwidget\";i:1;}', 'auto'),
(80, 'uninstall_plugins', 'a:0:{}', 'off'),
(81, 'timezone_string', '', 'on'),
(82, 'page_for_posts', '0', 'on'),
(83, 'page_on_front', '220', 'on'),
(84, 'default_post_format', '0', 'on'),
(85, 'link_manager_enabled', '0', 'on'),
(86, 'finished_splitting_shared_terms', '1', 'on'),
(87, 'site_icon', '0', 'on'),
(88, 'medium_large_size_w', '768', 'on'),
(89, 'medium_large_size_h', '0', 'on'),
(90, 'wp_page_for_privacy_policy', '3', 'on'),
(91, 'show_comments_cookies_opt_in', '1', 'on'),
(92, 'admin_email_lifespan', '1780990747', 'on'),
(93, 'disallowed_keys', '', 'off'),
(94, 'comment_previously_approved', '1', 'on'),
(95, 'auto_plugin_theme_update_emails', 'a:0:{}', 'off'),
(96, 'auto_update_core_dev', 'enabled', 'on'),
(97, 'auto_update_core_minor', 'enabled', 'on'),
(98, 'auto_update_core_major', 'enabled', 'on'),
(99, 'wp_force_deactivated_plugins', 'a:0:{}', 'on'),
(100, 'wp_attachment_pages_enabled', '0', 'on'),
(101, 'wp_notes_notify', '1', 'on'),
(102, 'initial_db_version', '60717', 'on'),
(103, 'wp_user_roles', 'a:7:{s:13:\"administrator\";a:2:{s:4:\"name\";s:13:\"Administrator\";s:12:\"capabilities\";a:115:{s:13:\"switch_themes\";b:1;s:11:\"edit_themes\";b:1;s:16:\"activate_plugins\";b:1;s:12:\"edit_plugins\";b:1;s:10:\"edit_users\";b:1;s:10:\"edit_files\";b:1;s:14:\"manage_options\";b:1;s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:6:\"import\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:8:\"level_10\";b:1;s:7:\"level_9\";b:1;s:7:\"level_8\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;s:12:\"delete_users\";b:1;s:12:\"create_users\";b:1;s:17:\"unfiltered_upload\";b:1;s:14:\"edit_dashboard\";b:1;s:14:\"update_plugins\";b:1;s:14:\"delete_plugins\";b:1;s:15:\"install_plugins\";b:1;s:13:\"update_themes\";b:1;s:14:\"install_themes\";b:1;s:11:\"update_core\";b:1;s:10:\"list_users\";b:1;s:12:\"remove_users\";b:1;s:13:\"promote_users\";b:1;s:18:\"edit_theme_options\";b:1;s:13:\"delete_themes\";b:1;s:6:\"export\";b:1;s:18:\"manage_woocommerce\";b:1;s:16:\"create_customers\";b:1;s:24:\"view_woocommerce_reports\";b:1;s:12:\"edit_product\";b:1;s:12:\"read_product\";b:1;s:14:\"delete_product\";b:1;s:13:\"edit_products\";b:1;s:20:\"edit_others_products\";b:1;s:16:\"publish_products\";b:1;s:21:\"read_private_products\";b:1;s:15:\"delete_products\";b:1;s:23:\"delete_private_products\";b:1;s:25:\"delete_published_products\";b:1;s:22:\"delete_others_products\";b:1;s:21:\"edit_private_products\";b:1;s:23:\"edit_published_products\";b:1;s:20:\"manage_product_terms\";b:1;s:18:\"edit_product_terms\";b:1;s:20:\"delete_product_terms\";b:1;s:20:\"assign_product_terms\";b:1;s:15:\"edit_shop_order\";b:1;s:15:\"read_shop_order\";b:1;s:17:\"delete_shop_order\";b:1;s:16:\"edit_shop_orders\";b:1;s:23:\"edit_others_shop_orders\";b:1;s:19:\"publish_shop_orders\";b:1;s:24:\"read_private_shop_orders\";b:1;s:18:\"delete_shop_orders\";b:1;s:26:\"delete_private_shop_orders\";b:1;s:28:\"delete_published_shop_orders\";b:1;s:25:\"delete_others_shop_orders\";b:1;s:24:\"edit_private_shop_orders\";b:1;s:26:\"edit_published_shop_orders\";b:1;s:23:\"manage_shop_order_terms\";b:1;s:21:\"edit_shop_order_terms\";b:1;s:23:\"delete_shop_order_terms\";b:1;s:23:\"assign_shop_order_terms\";b:1;s:16:\"edit_shop_coupon\";b:1;s:16:\"read_shop_coupon\";b:1;s:18:\"delete_shop_coupon\";b:1;s:17:\"edit_shop_coupons\";b:1;s:24:\"edit_others_shop_coupons\";b:1;s:20:\"publish_shop_coupons\";b:1;s:25:\"read_private_shop_coupons\";b:1;s:19:\"delete_shop_coupons\";b:1;s:27:\"delete_private_shop_coupons\";b:1;s:29:\"delete_published_shop_coupons\";b:1;s:26:\"delete_others_shop_coupons\";b:1;s:25:\"edit_private_shop_coupons\";b:1;s:27:\"edit_published_shop_coupons\";b:1;s:24:\"manage_shop_coupon_terms\";b:1;s:22:\"edit_shop_coupon_terms\";b:1;s:24:\"delete_shop_coupon_terms\";b:1;s:24:\"assign_shop_coupon_terms\";b:1;}}s:6:\"editor\";a:2:{s:4:\"name\";s:6:\"Editor\";s:12:\"capabilities\";a:34:{s:17:\"moderate_comments\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:12:\"upload_files\";b:1;s:15:\"unfiltered_html\";b:1;s:10:\"edit_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:10:\"edit_pages\";b:1;s:4:\"read\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:17:\"edit_others_pages\";b:1;s:20:\"edit_published_pages\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_pages\";b:1;s:19:\"delete_others_pages\";b:1;s:22:\"delete_published_pages\";b:1;s:12:\"delete_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:22:\"delete_published_posts\";b:1;s:20:\"delete_private_posts\";b:1;s:18:\"edit_private_posts\";b:1;s:18:\"read_private_posts\";b:1;s:20:\"delete_private_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"read_private_pages\";b:1;}}s:6:\"author\";a:2:{s:4:\"name\";s:6:\"Author\";s:12:\"capabilities\";a:10:{s:12:\"upload_files\";b:1;s:10:\"edit_posts\";b:1;s:20:\"edit_published_posts\";b:1;s:13:\"publish_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;s:22:\"delete_published_posts\";b:1;}}s:11:\"contributor\";a:2:{s:4:\"name\";s:11:\"Contributor\";s:12:\"capabilities\";a:5:{s:10:\"edit_posts\";b:1;s:4:\"read\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:12:\"delete_posts\";b:1;}}s:10:\"subscriber\";a:2:{s:4:\"name\";s:10:\"Subscriber\";s:12:\"capabilities\";a:2:{s:4:\"read\";b:1;s:7:\"level_0\";b:1;}}s:8:\"customer\";a:2:{s:4:\"name\";s:16:\"Покупець\";s:12:\"capabilities\";a:3:{s:4:\"read\";b:1;s:10:\"edit_posts\";b:0;s:12:\"delete_posts\";b:0;}}s:12:\"shop_manager\";a:2:{s:4:\"name\";s:12:\"Shop manager\";s:12:\"capabilities\";a:93:{s:7:\"level_9\";b:1;s:7:\"level_8\";b:1;s:7:\"level_7\";b:1;s:7:\"level_6\";b:1;s:7:\"level_5\";b:1;s:7:\"level_4\";b:1;s:7:\"level_3\";b:1;s:7:\"level_2\";b:1;s:7:\"level_1\";b:1;s:7:\"level_0\";b:1;s:4:\"read\";b:1;s:18:\"read_private_pages\";b:1;s:18:\"read_private_posts\";b:1;s:10:\"edit_posts\";b:1;s:10:\"edit_pages\";b:1;s:20:\"edit_published_posts\";b:1;s:20:\"edit_published_pages\";b:1;s:18:\"edit_private_pages\";b:1;s:18:\"edit_private_posts\";b:1;s:17:\"edit_others_posts\";b:1;s:17:\"edit_others_pages\";b:1;s:13:\"publish_posts\";b:1;s:13:\"publish_pages\";b:1;s:12:\"delete_posts\";b:1;s:12:\"delete_pages\";b:1;s:20:\"delete_private_pages\";b:1;s:20:\"delete_private_posts\";b:1;s:22:\"delete_published_pages\";b:1;s:22:\"delete_published_posts\";b:1;s:19:\"delete_others_posts\";b:1;s:19:\"delete_others_pages\";b:1;s:17:\"manage_categories\";b:1;s:12:\"manage_links\";b:1;s:17:\"moderate_comments\";b:1;s:12:\"upload_files\";b:1;s:6:\"export\";b:1;s:6:\"import\";b:1;s:10:\"list_users\";b:1;s:18:\"edit_theme_options\";b:1;s:18:\"manage_woocommerce\";b:1;s:16:\"create_customers\";b:1;s:24:\"view_woocommerce_reports\";b:1;s:12:\"edit_product\";b:1;s:12:\"read_product\";b:1;s:14:\"delete_product\";b:1;s:13:\"edit_products\";b:1;s:20:\"edit_others_products\";b:1;s:16:\"publish_products\";b:1;s:21:\"read_private_products\";b:1;s:15:\"delete_products\";b:1;s:23:\"delete_private_products\";b:1;s:25:\"delete_published_products\";b:1;s:22:\"delete_others_products\";b:1;s:21:\"edit_private_products\";b:1;s:23:\"edit_published_products\";b:1;s:20:\"manage_product_terms\";b:1;s:18:\"edit_product_terms\";b:1;s:20:\"delete_product_terms\";b:1;s:20:\"assign_product_terms\";b:1;s:15:\"edit_shop_order\";b:1;s:15:\"read_shop_order\";b:1;s:17:\"delete_shop_order\";b:1;s:16:\"edit_shop_orders\";b:1;s:23:\"edit_others_shop_orders\";b:1;s:19:\"publish_shop_orders\";b:1;s:24:\"read_private_shop_orders\";b:1;s:18:\"delete_shop_orders\";b:1;s:26:\"delete_private_shop_orders\";b:1;s:28:\"delete_published_shop_orders\";b:1;s:25:\"delete_others_shop_orders\";b:1;s:24:\"edit_private_shop_orders\";b:1;s:26:\"edit_published_shop_orders\";b:1;s:23:\"manage_shop_order_terms\";b:1;s:21:\"edit_shop_order_terms\";b:1;s:23:\"delete_shop_order_terms\";b:1;s:23:\"assign_shop_order_terms\";b:1;s:16:\"edit_shop_coupon\";b:1;s:16:\"read_shop_coupon\";b:1;s:18:\"delete_shop_coupon\";b:1;s:17:\"edit_shop_coupons\";b:1;s:24:\"edit_others_shop_coupons\";b:1;s:20:\"publish_shop_coupons\";b:1;s:25:\"read_private_shop_coupons\";b:1;s:19:\"delete_shop_coupons\";b:1;s:27:\"delete_private_shop_coupons\";b:1;s:29:\"delete_published_shop_coupons\";b:1;s:26:\"delete_others_shop_coupons\";b:1;s:25:\"edit_private_shop_coupons\";b:1;s:27:\"edit_published_shop_coupons\";b:1;s:24:\"manage_shop_coupon_terms\";b:1;s:22:\"edit_shop_coupon_terms\";b:1;s:24:\"delete_shop_coupon_terms\";b:1;s:24:\"assign_shop_coupon_terms\";b:1;}}}', 'on'),
(104, 'fresh_site', '0', 'off'),
(105, 'user_count', '3', 'off'),
(106, 'widget_block', 'a:6:{i:2;a:1:{s:7:\"content\";s:19:\"<!-- wp:search /-->\";}i:3;a:1:{s:7:\"content\";s:154:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Recent Posts</h2><!-- /wp:heading --><!-- wp:latest-posts /--></div><!-- /wp:group -->\";}i:4;a:1:{s:7:\"content\";s:227:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Recent Comments</h2><!-- /wp:heading --><!-- wp:latest-comments {\"displayAvatar\":false,\"displayDate\":false,\"displayExcerpt\":false} /--></div><!-- /wp:group -->\";}i:5;a:1:{s:7:\"content\";s:146:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Archives</h2><!-- /wp:heading --><!-- wp:archives /--></div><!-- /wp:group -->\";}i:6;a:1:{s:7:\"content\";s:150:\"<!-- wp:group --><div class=\"wp-block-group\"><!-- wp:heading --><h2>Categories</h2><!-- /wp:heading --><!-- wp:categories /--></div><!-- /wp:group -->\";}s:12:\"_multiwidget\";i:1;}', 'auto'),
(107, 'sidebars_widgets', 'a:6:{s:19:\"wp_inactive_widgets\";a:5:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";i:3;s:7:\"block-5\";i:4;s:7:\"block-6\";}s:12:\"shop-sidebar\";a:0:{}s:8:\"footer-1\";a:0:{}s:8:\"footer-2\";a:0:{}s:8:\"footer-3\";a:0:{}s:13:\"array_version\";i:3;}', 'auto'),
(108, 'widget_pages', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(109, 'widget_calendar', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(110, 'widget_archives', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(111, 'widget_media_audio', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(112, 'widget_media_image', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(113, 'widget_media_gallery', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(114, 'widget_media_video', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(115, 'widget_meta', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(116, 'widget_search', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(117, 'widget_recent-posts', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(118, 'widget_recent-comments', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(119, 'widget_tag_cloud', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(120, 'widget_nav_menu', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(121, 'widget_custom_html', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(126, 'recovery_keys', 'a:0:{}', 'off'),
(137, 'can_compress_scripts', '1', 'on'),
(145, 'recently_activated', 'a:1:{s:39:\"wp-file-manager/file_folder_manager.php\";i:1766934229;}', 'off'),
(152, 'theme_mods_twentytwentyfive', 'a:4:{s:18:\"custom_css_post_id\";i:-1;s:16:\"sidebars_widgets\";a:2:{s:4:\"time\";i:1765447701;s:4:\"data\";a:3:{s:19:\"wp_inactive_widgets\";a:0:{}s:9:\"sidebar-1\";a:3:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";}s:9:\"sidebar-2\";a:2:{i:0;s:7:\"block-5\";i:1;s:7:\"block-6\";}}}s:19:\"wp_classic_sidebars\";a:0:{}s:18:\"nav_menu_locations\";a:0:{}}', 'off'),
(158, 'finished_updating_comment_type', '1', 'auto'),
(159, 'current_theme', 'Awesome Theme', 'auto'),
(160, 'theme_mods_myshop-theme', 'a:4:{i:0;b:0;s:18:\"nav_menu_locations\";a:0:{}s:18:\"custom_css_post_id\";i:-1;s:16:\"sidebars_widgets\";a:2:{s:4:\"time\";i:1765447692;s:4:\"data\";a:1:{s:19:\"wp_inactive_widgets\";a:5:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";i:3;s:7:\"block-5\";i:4;s:7:\"block-6\";}}}}', 'off'),
(161, 'theme_switched', '', 'auto'),
(177, 'acf_first_activated_version', '6.7.0', 'on'),
(178, 'acf_site_health', '{\"version\":\"6.7.0\",\"plugin_type\":\"Free\",\"update_source\":\"wordpress.org\",\"wp_version\":\"6.9\",\"mysql_version\":\"8.4.6\",\"is_multisite\":false,\"active_theme\":{\"name\":\"Awesome Theme\",\"version\":\"1.0.0\",\"theme_uri\":\"http:\\/\\/ready-for-feedback3.com\\/ppfc\\/teslenko\\/awesometheme\",\"stylesheet\":false},\"active_plugins\":{\"advanced-custom-fields\\/acf.php\":{\"name\":\"Advanced Custom Fields\",\"version\":\"6.7.0\",\"plugin_uri\":\"https:\\/\\/www.advancedcustomfields.com\"}},\"ui_field_groups\":\"1\",\"php_field_groups\":\"0\",\"json_field_groups\":\"0\",\"rest_field_groups\":\"0\",\"all_location_rules\":[\"post_type==phone\"],\"number_of_fields_by_type\":{\"number\":1,\"select\":1,\"text\":10,\"true_false\":1},\"number_of_third_party_fields_by_type\":[],\"post_types_enabled\":true,\"ui_post_types\":\"5\",\"json_post_types\":\"0\",\"ui_taxonomies\":\"5\",\"json_taxonomies\":\"0\",\"rest_api_format\":\"light\",\"admin_ui_enabled\":true,\"field_type-modal_enabled\":true,\"field_settings_tabs_enabled\":false,\"shortcode_enabled\":false,\"registered_acf_forms\":\"0\",\"json_save_paths\":1,\"json_load_paths\":1,\"event_first_activated\":1765442538,\"event_first_created_field_group\":1765444318,\"event_first_created_post_type\":1765450216,\"last_updated\":1766679474}', 'off'),
(180, 'acf_version', '6.2.7', 'auto'),
(195, 'theme_mods_twentytwentythree', 'a:5:{i:0;b:0;s:19:\"wp_classic_sidebars\";a:0:{}s:18:\"nav_menu_locations\";a:0:{}s:18:\"custom_css_post_id\";i:-1;s:16:\"sidebars_widgets\";a:2:{s:4:\"time\";i:1765449089;s:4:\"data\";a:1:{s:19:\"wp_inactive_widgets\";a:5:{i:0;s:7:\"block-2\";i:1;s:7:\"block-3\";i:2;s:7:\"block-4\";i:3;s:7:\"block-5\";i:4;s:7:\"block-6\";}}}}', 'off'),
(199, 'theme_mods_awesometheme', 'a:3:{i:0;b:0;s:18:\"nav_menu_locations\";a:1:{s:7:\"primary\";i:17;}s:18:\"custom_css_post_id\";i:-1;}', 'on'),
(223, 'awesometheme_pages_created', '1', 'auto'),
(234, 'recovery_mode_email_last_sent', '1765465837', 'auto'),
(249, 'phone_brand_children', 'a:0:{}', 'auto'),
(331, 'awesometheme_orders', 'a:2:{s:21:\"ORDER_1765563107_6229\";a:15:{s:12:\"order_number\";s:21:\"ORDER_1765563107_6229\";s:7:\"user_id\";i:2;s:6:\"status\";s:7:\"pending\";s:8:\"customer\";a:4:{s:10:\"first_name\";s:6:\"имт\";s:9:\"last_name\";s:8:\"апта\";s:5:\"email\";s:18:\"veler491@gmail.com\";s:5:\"phone\";s:13:\"+380969032235\";}s:8:\"delivery\";a:3:{s:6:\"method\";s:6:\"pickup\";s:4:\"city\";s:0:\"\";s:9:\"warehouse\";s:0:\"\";}s:14:\"payment_method\";s:3:\"cod\";s:7:\"comment\";s:0:\"\";s:5:\"items\";a:1:{i:9;i:1;}s:8:\"subtotal\";d:59999;s:8:\"discount\";i:0;s:5:\"total\";d:59999;s:5:\"promo\";N;s:10:\"created_at\";s:19:\"2025-12-12 18:11:47\";s:10:\"updated_at\";s:19:\"2025-12-12 18:11:47\";s:12:\"payment_info\";a:0:{}}s:21:\"ORDER_1765563209_5553\";a:15:{s:12:\"order_number\";s:21:\"ORDER_1765563209_5553\";s:7:\"user_id\";i:2;s:6:\"status\";s:7:\"pending\";s:8:\"customer\";a:4:{s:10:\"first_name\";s:4:\"па\";s:9:\"last_name\";s:8:\"павр\";s:5:\"email\";s:14:\"fgdgh@gmai.com\";s:5:\"phone\";s:13:\"+380954115235\";}s:8:\"delivery\";a:3:{s:6:\"method\";s:6:\"pickup\";s:4:\"city\";s:0:\"\";s:9:\"warehouse\";s:0:\"\";}s:14:\"payment_method\";s:3:\"cod\";s:7:\"comment\";s:0:\"\";s:5:\"items\";a:1:{i:48;i:1;}s:8:\"subtotal\";d:57799;s:8:\"discount\";i:0;s:5:\"total\";d:57799;s:5:\"promo\";N;s:10:\"created_at\";s:19:\"2025-12-12 18:13:29\";s:10:\"updated_at\";s:19:\"2025-12-12 18:13:29\";s:12:\"payment_info\";a:0:{}}}', 'auto'),
(375, 'action_scheduler_hybrid_store_demarkation', '86', 'auto'),
(376, 'schema-ActionScheduler_StoreSchema', '8.0.1765617182', 'auto'),
(377, 'schema-ActionScheduler_LoggerSchema', '3.0.1765617183', 'auto'),
(380, 'woocommerce_newly_installed', 'no', 'auto'),
(381, 'woocommerce_order_stats_has_fulfillment_column', 'no', 'off'),
(382, 'woocommerce_schema_version', '920', 'auto'),
(383, 'woocommerce_store_address', '', 'on'),
(384, 'woocommerce_store_address_2', '', 'on'),
(385, 'woocommerce_store_city', '', 'on'),
(386, 'woocommerce_default_country', 'UA:UA53', 'on'),
(387, 'woocommerce_store_postcode', '', 'on'),
(388, 'woocommerce_allowed_countries', 'all', 'on'),
(389, 'woocommerce_all_except_countries', '', 'on'),
(390, 'woocommerce_specific_allowed_countries', '', 'on'),
(391, 'woocommerce_ship_to_countries', '', 'on'),
(392, 'woocommerce_specific_ship_to_countries', '', 'on'),
(393, 'woocommerce_default_customer_address', 'base', 'on'),
(394, 'woocommerce_address_autocomplete_enabled', 'no', 'on'),
(395, 'woocommerce_calc_taxes', 'no', 'on'),
(396, 'woocommerce_enable_coupons', 'yes', 'on'),
(397, 'woocommerce_calc_discounts_sequentially', 'no', 'off'),
(398, 'woocommerce_currency', 'UAH', 'on'),
(399, 'woocommerce_currency_pos', 'right_space', 'on'),
(400, 'woocommerce_price_thousand_sep', ' ', 'on'),
(401, 'woocommerce_price_decimal_sep', ',', 'on'),
(402, 'woocommerce_price_num_decimals', '2', 'on'),
(403, 'woocommerce_shop_page_id', '87', 'on'),
(404, 'woocommerce_cart_redirect_after_add', 'no', 'on'),
(405, 'woocommerce_enable_ajax_add_to_cart', 'yes', 'on'),
(406, 'woocommerce_placeholder_image', '86', 'on'),
(407, 'woocommerce_weight_unit', 'kg', 'on'),
(408, 'woocommerce_dimension_unit', 'cm', 'on'),
(409, 'woocommerce_enable_reviews', 'yes', 'on'),
(410, 'woocommerce_review_rating_verification_label', 'yes', 'off'),
(411, 'woocommerce_review_rating_verification_required', 'no', 'off'),
(412, 'woocommerce_enable_review_rating', 'yes', 'on'),
(413, 'woocommerce_review_rating_required', 'yes', 'off'),
(414, 'woocommerce_manage_stock', 'yes', 'on'),
(415, 'woocommerce_hold_stock_minutes', '60', 'off'),
(416, 'woocommerce_notify_low_stock', 'yes', 'off'),
(417, 'woocommerce_notify_no_stock', 'yes', 'off'),
(418, 'woocommerce_stock_email_recipient', 'teslenkopasha5@gmail.com', 'off'),
(419, 'woocommerce_notify_low_stock_amount', '2', 'off'),
(420, 'woocommerce_notify_no_stock_amount', '0', 'on'),
(421, 'woocommerce_hide_out_of_stock_items', 'no', 'on'),
(422, 'woocommerce_stock_format', '', 'on'),
(423, 'woocommerce_file_download_method', 'force', 'off'),
(424, 'woocommerce_downloads_redirect_fallback_allowed', 'no', 'off'),
(425, 'woocommerce_downloads_require_login', 'no', 'off'),
(426, 'woocommerce_downloads_grant_access_after_payment', 'yes', 'off'),
(427, 'woocommerce_downloads_deliver_inline', '', 'off'),
(428, 'woocommerce_downloads_add_hash_to_filename', 'yes', 'on'),
(429, 'woocommerce_downloads_count_partial', 'yes', 'on'),
(431, 'woocommerce_attribute_lookup_direct_updates', 'no', 'on'),
(432, 'woocommerce_attribute_lookup_optimized_updates', 'no', 'on'),
(433, 'woocommerce_product_match_featured_image_by_sku', 'no', 'on'),
(434, 'woocommerce_prices_include_tax', 'no', 'on'),
(435, 'woocommerce_tax_based_on', 'shipping', 'on'),
(436, 'woocommerce_shipping_tax_class', 'inherit', 'on'),
(437, 'woocommerce_tax_round_at_subtotal', 'no', 'on'),
(438, 'woocommerce_tax_classes', '', 'on'),
(439, 'woocommerce_tax_display_shop', 'excl', 'on'),
(440, 'woocommerce_tax_display_cart', 'excl', 'on'),
(441, 'woocommerce_price_display_suffix', '', 'on'),
(442, 'woocommerce_tax_total_display', 'itemized', 'off'),
(443, 'woocommerce_enable_shipping_calc', 'yes', 'off'),
(444, 'woocommerce_shipping_cost_requires_address', 'no', 'on'),
(445, 'woocommerce_shipping_hide_rates_when_free', 'no', 'off'),
(446, 'woocommerce_ship_to_destination', 'billing', 'off'),
(447, 'woocommerce_shipping_debug_mode', 'no', 'on'),
(448, 'woocommerce_enable_guest_checkout', 'yes', 'off'),
(449, 'woocommerce_enable_checkout_login_reminder', 'no', 'off'),
(450, 'woocommerce_enable_signup_and_login_from_checkout', 'no', 'off'),
(451, 'woocommerce_enable_myaccount_registration', 'no', 'off'),
(452, 'woocommerce_registration_generate_password', 'yes', 'off'),
(453, 'woocommerce_registration_generate_username', 'yes', 'off'),
(454, 'woocommerce_erasure_request_removes_order_data', 'no', 'off'),
(455, 'woocommerce_erasure_request_removes_download_data', 'no', 'off'),
(456, 'woocommerce_allow_bulk_remove_personal_data', 'no', 'off'),
(457, 'woocommerce_registration_privacy_policy_text', 'Your personal data will be used to support your experience throughout this website, to manage access to your account, and for other purposes described in our [privacy_policy].', 'on'),
(458, 'woocommerce_checkout_privacy_policy_text', 'Your personal data will be used to process your order, support your experience throughout this website, and for other purposes described in our [privacy_policy].', 'on'),
(459, 'woocommerce_delete_inactive_accounts', 'a:2:{s:6:\"number\";s:0:\"\";s:4:\"unit\";s:6:\"months\";}', 'off'),
(460, 'woocommerce_trash_pending_orders', '', 'off'),
(461, 'woocommerce_trash_failed_orders', '', 'off'),
(462, 'woocommerce_trash_cancelled_orders', '', 'off'),
(463, 'woocommerce_anonymize_refunded_orders', 'a:2:{s:6:\"number\";s:0:\"\";s:4:\"unit\";s:6:\"months\";}', 'off'),
(464, 'woocommerce_anonymize_completed_orders', 'a:2:{s:6:\"number\";s:0:\"\";s:4:\"unit\";s:6:\"months\";}', 'off'),
(465, 'woocommerce_email_from_name', 'myshop', 'off'),
(466, 'woocommerce_email_from_address', 'teslenkopasha5@gmail.com', 'off'),
(467, 'woocommerce_email_header_image', '', 'off'),
(468, 'woocommerce_email_header_image_width', '120', 'on'),
(469, 'woocommerce_email_header_alignment', 'left', 'on'),
(470, 'woocommerce_email_font_family', 'Helvetica', 'on'),
(471, 'woocommerce_email_footer_text', '{site_title}<br />{store_address}', 'off'),
(472, 'woocommerce_email_base_color', '#8526ff', 'off'),
(473, 'woocommerce_email_background_color', '#ffffff', 'off'),
(474, 'woocommerce_email_body_background_color', '#ffffff', 'off'),
(475, 'woocommerce_email_text_color', '#1e1e1e', 'off'),
(476, 'woocommerce_email_footer_text_color', '#787c82', 'off'),
(477, 'woocommerce_email_auto_sync_with_theme', 'yes', 'off'),
(478, 'woocommerce_pos_store_name', 'myshop', 'on'),
(479, 'woocommerce_pos_store_address', '', 'on'),
(480, 'woocommerce_pos_store_phone', '', 'on'),
(481, 'woocommerce_pos_store_email', 'teslenkopasha5@gmail.com', 'on'),
(482, 'woocommerce_pos_refund_returns_policy', '', 'on'),
(483, 'woocommerce_cart_page_id', '88', 'off'),
(484, 'woocommerce_checkout_page_id', '89', 'off'),
(485, 'woocommerce_myaccount_page_id', '90', 'off'),
(486, 'woocommerce_terms_page_id', '', 'off'),
(487, 'woocommerce_checkout_pay_endpoint', 'order-pay', 'on'),
(488, 'woocommerce_checkout_order_received_endpoint', 'order-received', 'on'),
(489, 'woocommerce_myaccount_add_payment_method_endpoint', 'add-payment-method', 'on'),
(490, 'woocommerce_myaccount_delete_payment_method_endpoint', 'delete-payment-method', 'on'),
(491, 'woocommerce_myaccount_set_default_payment_method_endpoint', 'set-default-payment-method', 'on'),
(492, 'woocommerce_myaccount_orders_endpoint', 'orders', 'on'),
(493, 'woocommerce_myaccount_view_order_endpoint', 'view-order', 'on'),
(494, 'woocommerce_myaccount_downloads_endpoint', 'downloads', 'on'),
(495, 'woocommerce_myaccount_edit_account_endpoint', 'edit-account', 'on'),
(496, 'woocommerce_myaccount_edit_address_endpoint', 'edit-address', 'on'),
(497, 'woocommerce_myaccount_payment_methods_endpoint', 'payment-methods', 'on'),
(498, 'woocommerce_myaccount_lost_password_endpoint', 'lost-password', 'on'),
(499, 'woocommerce_logout_endpoint', 'customer-logout', 'on'),
(500, 'woocommerce_api_enabled', 'no', 'on'),
(501, 'woocommerce_allow_tracking', 'yes', 'on'),
(502, 'woocommerce_show_marketplace_suggestions', 'yes', 'off'),
(503, 'woocommerce_custom_orders_table_enabled', 'yes', 'on'),
(504, 'woocommerce_analytics_enabled', 'yes', 'on'),
(505, 'woocommerce_feature_rate_limit_checkout_enabled', 'no', 'on'),
(506, 'woocommerce_feature_order_attribution_enabled', 'yes', 'on'),
(507, 'woocommerce_feature_site_visibility_badge_enabled', 'yes', 'on'),
(508, 'woocommerce_hpos_datastore_caching_enabled', 'no', 'on'),
(509, 'woocommerce_feature_remote_logging_enabled', 'yes', 'on'),
(510, 'woocommerce_feature_email_improvements_enabled', 'yes', 'on'),
(513, 'woocommerce_email_improvements_disabled_count', '1', 'auto'),
(514, 'woocommerce_email_improvements_first_disabled_at', '2025-12-13 09:13:09', 'auto'),
(515, 'woocommerce_email_improvements_last_disabled_at', '2025-12-13 09:13:09', 'auto'),
(516, 'woocommerce_feature_blueprint_enabled', 'yes', 'on'),
(517, 'woocommerce_feature_cost_of_goods_sold_enabled', 'no', 'on'),
(518, 'woocommerce_hpos_fts_index_enabled', 'no', 'on'),
(519, 'woocommerce_feature_block_email_editor_enabled', 'no', 'on'),
(520, 'woocommerce_feature_point_of_sale_enabled', 'yes', 'on'),
(521, 'woocommerce_feature_mcp_integration_enabled', 'no', 'on'),
(522, 'woocommerce_feature_destroy-empty-sessions_enabled', 'no', 'on'),
(523, 'woocommerce_single_image_width', '600', 'on'),
(524, 'woocommerce_thumbnail_image_width', '300', 'on'),
(525, 'woocommerce_checkout_highlight_required_fields', 'yes', 'on'),
(526, 'woocommerce_demo_store', 'no', 'off'),
(527, 'wc_downloads_approved_directories_mode', 'enabled', 'auto'),
(528, 'woocommerce_permalinks', 'a:5:{s:12:\"product_base\";s:7:\"product\";s:13:\"category_base\";s:16:\"product-category\";s:8:\"tag_base\";s:11:\"product-tag\";s:14:\"attribute_base\";s:0:\"\";s:22:\"use_verbose_page_rules\";b:0;}', 'auto'),
(529, 'current_theme_supports_woocommerce', 'no', 'auto'),
(530, 'woocommerce_queue_flush_rewrite_rules', 'no', 'auto'),
(532, 'product_cat_children', 'a:0:{}', 'auto'),
(533, 'default_product_cat', '16', 'auto'),
(535, 'woocommerce_refund_returns_page_id', '91', 'auto'),
(538, 'woocommerce_paypal_settings', 'a:25:{s:7:\"enabled\";s:2:\"no\";s:5:\"title\";s:6:\"PayPal\";s:11:\"description\";s:85:\"Pay via PayPal; you can pay with your credit card if you don\'t have a PayPal account.\";s:5:\"email\";s:24:\"teslenkopasha5@gmail.com\";s:8:\"advanced\";s:0:\"\";s:8:\"testmode\";s:2:\"no\";s:13:\"paymentaction\";s:4:\"sale\";s:14:\"paypal_buttons\";s:3:\"yes\";s:14:\"invoice_prefix\";s:3:\"WC-\";s:13:\"send_shipping\";s:3:\"yes\";s:16:\"address_override\";s:2:\"no\";s:5:\"debug\";s:2:\"no\";s:9:\"image_url\";s:0:\"\";s:16:\"ipn_notification\";s:3:\"yes\";s:14:\"receiver_email\";s:24:\"teslenkopasha5@gmail.com\";s:14:\"identity_token\";s:0:\"\";s:11:\"api_details\";s:0:\"\";s:12:\"api_username\";s:0:\"\";s:12:\"api_password\";s:0:\"\";s:13:\"api_signature\";s:0:\"\";s:20:\"sandbox_api_username\";s:0:\"\";s:20:\"sandbox_api_password\";s:0:\"\";s:21:\"sandbox_api_signature\";s:0:\"\";s:28:\"transact_onboarding_complete\";s:2:\"no\";s:12:\"_should_load\";s:2:\"no\";}', 'on'),
(539, 'woocommerce_version', '10.4.2', 'auto'),
(540, 'woocommerce_db_version', '10.4.2', 'auto'),
(541, 'woocommerce_store_id', '8e590bfd-fde7-415b-8563-dc2dfab383f3', 'auto'),
(542, 'woocommerce_admin_install_timestamp', '1765617195', 'auto'),
(543, 'woocommerce_inbox_variant_assignment', '11', 'auto'),
(544, 'woocommerce_remote_variant_assignment', '79', 'auto'),
(545, 'woocommerce_attribute_lookup_enabled', 'no', 'auto'),
(551, 'action_scheduler_lock_async-request-runner', '693d31d817f588.78087232|1765618196', 'no'),
(552, 'woocommerce_admin_notices', 'a:0:{}', 'auto'),
(553, 'woocommerce_maxmind_geolocation_settings', 'a:1:{s:15:\"database_prefix\";s:32:\"IBYulnWLf2txepCs5awKUTvhdp0CSQGK\";}', 'on'),
(555, 'widget_woocommerce_widget_cart', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(556, 'widget_woocommerce_layered_nav_filters', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(557, 'widget_woocommerce_layered_nav', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(558, 'widget_woocommerce_price_filter', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(559, 'widget_woocommerce_product_categories', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(560, 'widget_woocommerce_product_search', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(561, 'widget_woocommerce_product_tag_cloud', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(562, 'widget_woocommerce_products', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(563, 'widget_woocommerce_recently_viewed_products', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(564, 'widget_woocommerce_top_rated_products', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(565, 'widget_woocommerce_recent_reviews', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(566, 'widget_woocommerce_rating_filter', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(567, 'widget_wc_brands_brand_description', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(568, 'widget_woocommerce_brand_nav', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(569, 'widget_wc_brands_brand_thumbnails', 'a:1:{s:12:\"_multiwidget\";i:1;}', 'auto'),
(576, 'woocommerce_admin_pes_incentive_woopayments_store_had_woopayments', 'no', 'auto'),
(581, 'woocommerce_gateway_order', 'a:8:{s:15:\"_wc_pes_visa_as\";i:0;s:19:\"_wc_pes_woopayments\";i:1;s:25:\"_wc_pes_paypal_full_stack\";i:2;s:33:\"_wc_offline_payment_methods_group\";i:3;s:4:\"bacs\";i:4;s:6:\"cheque\";i:5;s:3:\"cod\";i:6;s:9:\"wayforpay\";i:7;}', 'auto'),
(584, 'woocommerce_custom_orders_table_created', 'yes', 'auto'),
(591, 'wc_remote_inbox_notifications_stored_state', 'O:8:\"stdClass\":2:{s:22:\"there_were_no_products\";b:1;s:22:\"there_are_now_products\";b:0;}', 'off'),
(592, 'woocommerce_coming_soon', 'yes', 'auto'),
(593, 'woocommerce_store_pages_only', 'yes', 'auto'),
(594, 'woocommerce_email_improvements_enabled_count', '1', 'auto'),
(595, 'woocommerce_email_improvements_first_enabled_at', '2025-12-13 09:13:26', 'auto'),
(596, 'woocommerce_email_improvements_last_enabled_at', '2025-12-13 09:13:26', 'auto'),
(597, 'woocommerce_email_improvements_default_enabled', 'yes', 'auto'),
(598, 'woocommerce_back_in_stock_allow_signups', 'yes', 'auto'),
(599, 'woocommerce_initial_installed_version', '10.4.2', 'off'),
(602, 'jetpack_options', 'a:1:{s:14:\"last_heartbeat\";i:1765617205;}', 'auto'),
(604, 'wc_blocks_db_schema_version', '260', 'auto'),
(609, 'woocommerce_checkout_phone_field', 'optional', 'auto'),
(610, 'woocommerce_checkout_company_field', 'hidden', 'auto'),
(611, 'woocommerce_checkout_address_2_field', 'optional', 'auto');
INSERT INTO `wp_options` (`option_id`, `option_name`, `option_value`, `autoload`) VALUES
(615, 'woocommerce_marketplace_suggestions', 'a:2:{s:11:\"suggestions\";a:27:{i:0;a:1:{s:21:\"recommendations-count\";i:5;}i:1;a:4:{s:4:\"slug\";s:28:\"product-edit-meta-tab-header\";s:7:\"context\";a:1:{i:0;s:28:\"product-edit-meta-tab-header\";}s:5:\"title\";s:22:\"Recommended extensions\";s:13:\"allow-dismiss\";b:0;}i:2;a:7:{s:4:\"slug\";s:39:\"product-edit-meta-tab-footer-browse-all\";s:7:\"context\";a:1:{i:0;s:28:\"product-edit-meta-tab-footer\";}s:9:\"link-text\";s:21:\"Discover more options\";s:3:\"url\";s:64:\"https://woocommerce.com/product-category/woocommerce-extensions/\";s:7:\"iam-url\";s:55:\"admin.php?page=wc-admin&tab=extensions&path=/extensions\";s:8:\"promoted\";s:31:\"category-woocommerce-extensions\";s:13:\"allow-dismiss\";b:0;}i:3;a:4:{s:4:\"slug\";s:19:\"orders-empty-header\";s:7:\"context\";a:1:{i:0;s:24:\"orders-list-empty-header\";}s:5:\"title\";s:20:\"Tools for your store\";s:13:\"allow-dismiss\";b:0;}i:4;a:7:{s:4:\"slug\";s:30:\"orders-empty-footer-browse-all\";s:7:\"context\";a:1:{i:0;s:24:\"orders-list-empty-footer\";}s:9:\"link-text\";s:21:\"Discover more options\";s:3:\"url\";s:64:\"https://woocommerce.com/product-category/woocommerce-extensions/\";s:7:\"iam-url\";s:55:\"admin.php?page=wc-admin&tab=extensions&path=/extensions\";s:8:\"promoted\";s:31:\"category-woocommerce-extensions\";s:13:\"allow-dismiss\";b:0;}i:5;a:4:{s:4:\"slug\";s:35:\"products-empty-header-product-types\";s:7:\"context\";a:1:{i:0;s:26:\"products-list-empty-header\";}s:5:\"title\";s:23:\"Other types of products\";s:13:\"allow-dismiss\";b:0;}i:6;a:7:{s:4:\"slug\";s:32:\"products-empty-footer-browse-all\";s:7:\"context\";a:1:{i:0;s:26:\"products-list-empty-footer\";}s:9:\"link-text\";s:21:\"Discover more options\";s:3:\"url\";s:64:\"https://woocommerce.com/product-category/woocommerce-extensions/\";s:7:\"iam-url\";s:55:\"admin.php?page=wc-admin&tab=extensions&path=/extensions\";s:8:\"promoted\";s:31:\"category-woocommerce-extensions\";s:13:\"allow-dismiss\";b:0;}i:7;a:9:{s:4:\"slug\";s:42:\"orders-list-empty-body-table-rate-shipping\";s:7:\"context\";s:22:\"orders-list-empty-body\";s:7:\"product\";s:19:\"table-rate-shipping\";s:4:\"icon\";s:101:\"https://woocommerce.com/wp-content/uploads/2012/07/Table_Rate_Shipping_icon-marketplace-160x160-2.png\";s:5:\"title\";s:19:\"Table Rate Shipping\";s:4:\"copy\";s:123:\"Advanced, flexible shipping. Define multiple shipping rates based on location, price, weight, shipping class or item count.\";s:11:\"button-text\";s:10:\"Learn More\";s:3:\"url\";s:53:\"https://woocommerce.com/products/table-rate-shipping/\";s:9:\"is_pinned\";b:1;}i:8;a:9:{s:4:\"slug\";s:56:\"orders-list-empty-body-conditional-shipping-and-payments\";s:7:\"context\";s:22:\"orders-list-empty-body\";s:7:\"product\";s:33:\"conditional-shipping-and-payments\";s:4:\"icon\";s:111:\"https://woocommerce.com/wp-content/uploads/2015/03/Conditional_Shipping_Payments_icon-marketplace-160x160-1.png\";s:5:\"title\";s:33:\"Conditional Shipping and Payments\";s:4:\"copy\";s:91:\"Use conditional logic to restrict the shipping and payment options available on your store.\";s:11:\"button-text\";s:10:\"Learn More\";s:3:\"url\";s:67:\"https://woocommerce.com/products/conditional-shipping-and-payments/\";s:9:\"is_pinned\";b:1;}i:9;a:9:{s:4:\"slug\";s:40:\"orders-list-empty-body-shipment-tracking\";s:7:\"context\";s:22:\"orders-list-empty-body\";s:7:\"product\";s:17:\"shipment-tracking\";s:4:\"icon\";s:99:\"https://woocommerce.com/wp-content/uploads/2012/05/Shipment_Tracking_icon-marketplace-160x160-2.png\";s:5:\"title\";s:17:\"Shipment Tracking\";s:4:\"copy\";s:49:\"Add shipment tracking information to your orders.\";s:11:\"button-text\";s:10:\"Learn More\";s:3:\"url\";s:51:\"https://woocommerce.com/products/shipment-tracking/\";s:9:\"is_pinned\";b:1;}i:10;a:8:{s:4:\"slug\";s:31:\"orders-list-empty-body-printful\";s:7:\"context\";s:22:\"orders-list-empty-body\";s:7:\"product\";s:8:\"printful\";s:4:\"icon\";s:77:\"https://woocommerce.com/wp-content/uploads/2024/07/Printful_Logo_icon_1-1.jpg\";s:5:\"title\";s:25:\"Printful: Print on Demand\";s:4:\"copy\";s:127:\"Sell custom embroidery and print items without inventory or upfront costs. Start or grow your ecommerce business with Printful!\";s:11:\"button-text\";s:10:\"Learn More\";s:3:\"url\";s:42:\"https://woocommerce.com/products/printful/\";}i:11;a:8:{s:4:\"slug\";s:46:\"orders-list-empty-body-shipstation-integration\";s:7:\"context\";s:22:\"orders-list-empty-body\";s:7:\"product\";s:23:\"shipstation-integration\";s:4:\"icon\";s:73:\"https://woocommerce.com/wp-content/uploads/2012/08/ShipStation-Icon-1.png\";s:5:\"title\";s:11:\"ShipStation\";s:4:\"copy\";s:113:\"Ship your WooCommerce orders with confidence, save on top carriers, and automate your processes with ShipStation.\";s:11:\"button-text\";s:10:\"Learn More\";s:3:\"url\";s:57:\"https://woocommerce.com/products/shipstation-integration/\";}i:12;a:8:{s:4:\"slug\";s:31:\"orders-list-empty-body-shipping\";s:7:\"context\";s:22:\"orders-list-empty-body\";s:7:\"product\";s:8:\"shipping\";s:4:\"icon\";s:76:\"https://woocommerce.com/wp-content/uploads/2017/06/icon-shipping_160x160.png\";s:5:\"title\";s:20:\"WooCommerce Shipping\";s:4:\"copy\";s:167:\"Print USPS, UPS, and DHL labels right from your WooCommerce dashboard and instantly save on shipping. WooCommerce Shipping is free to use and saves you time and money.\";s:11:\"button-text\";s:10:\"Learn More\";s:3:\"url\";s:42:\"https://woocommerce.com/products/shipping/\";}i:13;a:8:{s:4:\"slug\";s:61:\"orders-list-empty-body-woocommerce-advanced-shipping-packages\";s:7:\"context\";s:22:\"orders-list-empty-body\";s:7:\"product\";s:38:\"woocommerce-advanced-shipping-packages\";s:4:\"icon\";s:96:\"https://woocommerce.com/wp-content/uploads/2016/10/advanced-shipping-packages-icon-160x160-2.png\";s:5:\"title\";s:26:\"Advanced Shipping Packages\";s:4:\"copy\";s:79:\"Split your cart into separate packages, with dedicated shipping configurations.\";s:11:\"button-text\";s:10:\"Learn More\";s:3:\"url\";s:72:\"https://woocommerce.com/products/woocommerce-advanced-shipping-packages/\";}i:14;a:8:{s:4:\"slug\";s:53:\"orders-list-empty-body-order-tracking-for-woocommerce\";s:7:\"context\";s:22:\"orders-list-empty-body\";s:7:\"product\";s:30:\"order-tracking-for-woocommerce\";s:4:\"icon\";s:85:\"https://woocommerce.com/wp-content/uploads/2021/11/Order-Tracking-for-WooCommerce.png\";s:5:\"title\";s:14:\"Order Tracking\";s:4:\"copy\";s:75:\"Share order statuses and shipment tracking information with your customers.\";s:11:\"button-text\";s:10:\"Learn More\";s:3:\"url\";s:64:\"https://woocommerce.com/products/order-tracking-for-woocommerce/\";}i:15;a:8:{s:4:\"slug\";s:53:\"orders-list-empty-body-envia-shipping-and-fulfillment\";s:7:\"context\";s:22:\"orders-list-empty-body\";s:7:\"product\";s:30:\"envia-shipping-and-fulfillment\";s:4:\"icon\";s:84:\"https://woocommerce.com/wp-content/uploads/2022/09/icono-envia-color160x160.png?w=80\";s:5:\"title\";s:30:\"Envia Shipping and Fulfillment\";s:4:\"copy\";s:57:\"Streamline shipping worldwide with Envia for WooCommerce.\";s:11:\"button-text\";s:10:\"Learn More\";s:3:\"url\";s:64:\"https://woocommerce.com/products/envia-shipping-and-fulfillment/\";}i:16;a:8:{s:4:\"slug\";s:44:\"orders-list-empty-body-weight-based-shipping\";s:7:\"context\";s:22:\"orders-list-empty-body\";s:7:\"product\";s:21:\"weight-based-shipping\";s:4:\"icon\";s:85:\"https://woocommerce.com/wp-content/uploads/2024/09/Weight-based-Shipping-Fee-icon.png\";s:5:\"title\";s:21:\"Weight Based Shipping\";s:4:\"copy\";s:197:\"Add weight based shipping methods and rates. Trigger your weight-based shipping methods based on various conditions, like cart amount, user roles, products, categories, weight, dimensions and more.\";s:11:\"button-text\";s:10:\"Learn More\";s:3:\"url\";s:55:\"https://woocommerce.com/products/weight-based-shipping/\";}i:17;a:9:{s:4:\"slug\";s:42:\"product-edit-meta-tab-body-product-add-ons\";s:7:\"context\";s:26:\"product-edit-meta-tab-body\";s:7:\"product\";s:15:\"product-add-ons\";s:4:\"icon\";s:96:\"https://woocommerce.com/wp-content/uploads/2013/05/Product_Addons_icon-marketplace-160x160-2.png\";s:5:\"title\";s:15:\"Product Add-Ons\";s:4:\"copy\";s:94:\"Offer add-ons like gift wrapping, special messages or other special options for your products.\";s:11:\"button-text\";s:10:\"Learn More\";s:3:\"url\";s:49:\"https://woocommerce.com/products/product-add-ons/\";s:9:\"is_pinned\";b:1;}i:18;a:9:{s:4:\"slug\";s:42:\"product-edit-meta-tab-body-product-bundles\";s:7:\"context\";s:26:\"product-edit-meta-tab-body\";s:7:\"product\";s:15:\"product-bundles\";s:4:\"icon\";s:97:\"https://woocommerce.com/wp-content/uploads/2012/07/Product_Bundles_icon-marketplace-160x160-2.png\";s:5:\"title\";s:15:\"Product Bundles\";s:4:\"copy\";s:84:\"Offer personalized product bundles, bulk discount packages, and assembled products.\";s:11:\"button-text\";s:10:\"Learn More\";s:3:\"url\";s:49:\"https://woocommerce.com/products/product-bundles/\";s:9:\"is_pinned\";b:1;}i:19;a:9:{s:4:\"slug\";s:47:\"product-edit-meta-tab-body-woocommerce-bookings\";s:7:\"context\";s:26:\"product-edit-meta-tab-body\";s:7:\"product\";s:20:\"woocommerce-bookings\";s:4:\"icon\";s:90:\"https://woocommerce.com/wp-content/uploads/2014/05/Bookings_icon-marketplace-160x160-1.png\";s:5:\"title\";s:20:\"WooCommerce Bookings\";s:4:\"copy\";s:101:\"Allow customers to book appointments, make reservations, or rent equipment without leaving your site.\";s:11:\"button-text\";s:10:\"Learn More\";s:3:\"url\";s:54:\"https://woocommerce.com/products/woocommerce-bookings/\";s:9:\"is_pinned\";b:1;}i:20;a:9:{s:4:\"slug\";s:52:\"product-edit-meta-tab-body-woocommerce-subscriptions\";s:7:\"context\";s:26:\"product-edit-meta-tab-body\";s:7:\"product\";s:25:\"woocommerce-subscriptions\";s:4:\"icon\";s:99:\"https://woocommerce.com/wp-content/uploads/2012/09/Woo_Subscriptions_icon-marketplace-160x160-2.png\";s:5:\"title\";s:25:\"WooCommerce Subscriptions\";s:4:\"copy\";s:98:\"Let customers subscribe to your products or services and pay on a weekly, monthly or annual basis.\";s:11:\"button-text\";s:10:\"Learn More\";s:3:\"url\";s:59:\"https://woocommerce.com/products/woocommerce-subscriptions/\";s:9:\"is_pinned\";b:1;}i:21;a:9:{s:4:\"slug\";s:45:\"product-edit-meta-tab-body-composite-products\";s:7:\"context\";s:26:\"product-edit-meta-tab-body\";s:7:\"product\";s:18:\"composite-products\";s:4:\"icon\";s:100:\"https://woocommerce.com/wp-content/uploads/2013/06/Composite_Products_icon-marketplace-160x160-1.png\";s:5:\"title\";s:18:\"Composite Products\";s:4:\"copy\";s:85:\"Create product kit builders and custom product configurators using existing products.\";s:11:\"button-text\";s:10:\"Learn More\";s:3:\"url\";s:52:\"https://woocommerce.com/products/composite-products/\";s:9:\"is_pinned\";b:1;}i:22;a:8:{s:4:\"slug\";s:35:\"product-edit-meta-tab-body-printful\";s:7:\"context\";s:26:\"product-edit-meta-tab-body\";s:7:\"product\";s:8:\"printful\";s:4:\"icon\";s:77:\"https://woocommerce.com/wp-content/uploads/2024/07/Printful_Logo_icon_1-1.jpg\";s:5:\"title\";s:25:\"Printful: Print on Demand\";s:4:\"copy\";s:127:\"Sell custom embroidery and print items without inventory or upfront costs. Start or grow your ecommerce business with Printful!\";s:11:\"button-text\";s:10:\"Learn More\";s:3:\"url\";s:42:\"https://woocommerce.com/products/printful/\";}i:23;a:8:{s:4:\"slug\";s:49:\"product-edit-meta-tab-body-invoice-payment-option\";s:7:\"context\";s:26:\"product-edit-meta-tab-body\";s:7:\"product\";s:22:\"invoice-payment-option\";s:4:\"icon\";s:83:\"https://woocommerce.com/wp-content/uploads/2021/08/invoice-payment-gateway.png?w=80\";s:5:\"title\";s:22:\"Invoice Payment Option\";s:4:\"copy\";s:237:\"Order Now and Pay Later! Allow your customers to select invoice payment option during checkout to place orders. Add conditions to show invoice payment options for specific products, categories, countries, cart total, user roles and more.\";s:11:\"button-text\";s:10:\"Learn More\";s:3:\"url\";s:56:\"https://woocommerce.com/products/invoice-payment-option/\";}i:24;a:8:{s:4:\"slug\";s:56:\"product-edit-meta-tab-body-configurable-products-builder\";s:7:\"context\";s:26:\"product-edit-meta-tab-body\";s:7:\"product\";s:29:\"configurable-products-builder\";s:4:\"icon\";s:88:\"https://woocommerce.com/wp-content/uploads/2024/09/WooCommerce-configurable-products.png\";s:5:\"title\";s:29:\"Configurable Products Builder\";s:4:\"copy\";s:340:\"Add composite product configurator to your store! Allow customers to build personalize product using your existing products catalog. Support conditional logic, multiple layouts, 5 pricing types, quantity limits and more. Suitable for selling configurable products like custom computers, bikes, sports gear, cameras and similar product kits.\";s:11:\"button-text\";s:10:\"Learn More\";s:3:\"url\";s:63:\"https://woocommerce.com/products/configurable-products-builder/\";}i:25;a:8:{s:4:\"slug\";s:41:\"product-edit-meta-tab-body-product-badges\";s:7:\"context\";s:26:\"product-edit-meta-tab-body\";s:7:\"product\";s:14:\"product-badges\";s:4:\"icon\";s:75:\"https://woocommerce.com/wp-content/uploads/2020/10/Kestrel-product-logo.png\";s:5:\"title\";s:14:\"Product Badges\";s:4:\"copy\";s:71:\"Highlight urgency, perks, or availability right on your product images.\";s:11:\"button-text\";s:10:\"Learn More\";s:3:\"url\";s:48:\"https://woocommerce.com/products/product-badges/\";}i:26;a:8:{s:4:\"slug\";s:58:\"product-edit-meta-tab-body-eu-energy-label-for-woocommerce\";s:7:\"context\";s:26:\"product-edit-meta-tab-body\";s:7:\"product\";s:31:\"eu-energy-label-for-woocommerce\";s:4:\"icon\";s:75:\"https://woocommerce.com/wp-content/uploads/2021/09/Eu-Energy-Label-Icon.png\";s:5:\"title\";s:15:\"EU Energy Label\";s:4:\"copy\";s:190:\"Easily add official EU Energy Labels to WooCommerce products. Stay compliant with EU regulations, improve transparency, and boost customer trust. Simple setup and fully customizable display.\";s:11:\"button-text\";s:10:\"Learn More\";s:3:\"url\";s:65:\"https://woocommerce.com/products/eu-energy-label-for-woocommerce/\";}}s:7:\"updated\";i:1765617218;}', 'off'),
(620, 'woocommerce_onboarding_profile_progress', 'a:1:{s:29:\"core_profiler_completed_steps\";a:2:{s:12:\"intro-opt-in\";a:1:{s:12:\"completed_at\";s:20:\"2025-12-13T09:14:17Z\";}s:17:\"skip-guided-setup\";a:1:{s:12:\"completed_at\";s:20:\"2025-12-13T09:14:41Z\";}}}', 'auto'),
(621, 'woocommerce_allow_tracking_first_optin', '1765617258', 'auto'),
(622, 'woocommerce_allow_tracking_last_modified', '1765617258', 'auto'),
(623, 'wc_has_tracked_default_theme', '1', 'auto'),
(626, 'woocommerce_onboarding_profile', 'a:1:{s:7:\"skipped\";b:1;}', 'auto'),
(627, 'woocommerce_private_link', 'no', 'auto'),
(628, 'woocommerce_share_key', 'l7eWO64PEH1A285eZOu02MYsOYYMWYQ9', 'auto'),
(636, 'as_has_wp_comment_logs', 'no', 'on'),
(637, 'woocommerce_tracker_last_send', '1765617307', 'auto'),
(644, 'woocommerce_payments_provider_state_snapshots', 'a:0:{}', 'off'),
(668, 'jetpack_connection_active_plugins', 'a:1:{s:11:\"woocommerce\";a:1:{s:4:\"name\";s:11:\"WooCommerce\";}}', 'auto'),
(671, 'woocommerce_wayforpay_settings', 'a:9:{s:7:\"enabled\";s:3:\"yes\";s:5:\"title\";s:18:\"Internet acquiring\";s:11:\"description\";s:87:\"Pay securely by Credit or Debit Card or Internet Banking through wayforpay.com service.\";s:16:\"merchant_account\";s:13:\"test_merch_n1\";s:10:\"secret_key\";s:24:\"flk3409refn54t54t*FNJRET\";s:8:\"showlogo\";s:3:\"yes\";s:9:\"returnUrl\";s:0:\"\";s:11:\"returnUrl_m\";s:0:\"\";s:10:\"serviceUrl\";s:0:\"\";}', 'on'),
(672, 'woocommerce_ces_tracks_queue', 'a:0:{}', 'auto'),
(674, 'woocommerce_clear_ces_tracks_queue_for_page', '', 'auto'),
(675, 'woocommerce_ces_shown_for_actions', 'a:1:{i:0;s:15:\"settings_change\";}', 'auto'),
(678, 'woocommerce_task_list_tracked_completed_tasks', 'a:1:{i:0;s:8:\"payments\";}', 'auto'),
(812, 'awesometheme_user_logins_synced_v2', '1', 'auto'),
(1033, 'duplicator_version_plugin', '1.5.14', 'auto'),
(1035, 'duplicator_install_info', 'a:3:{s:7:\"version\";s:6:\"1.5.14\";s:4:\"time\";i:1766823661;s:10:\"updateTime\";i:1766823661;}', 'off'),
(1036, 'duplicator_uninstall_package', '1', 'auto'),
(1037, 'duplicator_uninstall_settings', '1', 'auto'),
(1038, 'duplicator_settings', 'a:20:{s:7:\"version\";s:6:\"1.5.14\";s:18:\"uninstall_settings\";b:1;s:15:\"uninstall_files\";b:1;s:13:\"package_debug\";b:0;s:23:\"email_summary_frequency\";s:6:\"weekly\";s:9:\"amNotices\";b:1;s:17:\"package_mysqldump\";b:1;s:22:\"package_mysqldump_path\";s:0:\"\";s:24:\"package_phpdump_qrylimit\";s:3:\"100\";s:17:\"package_zip_flush\";b:0;s:19:\"installer_name_mode\";s:6:\"simple\";s:16:\"storage_position\";s:6:\"wpcont\";s:20:\"storage_htaccess_off\";b:0;s:18:\"archive_build_mode\";i:2;s:17:\"skip_archive_scan\";b:0;s:21:\"unhook_third_party_js\";b:0;s:22:\"unhook_third_party_css\";b:0;s:17:\"active_package_id\";i:2;s:14:\"usage_tracking\";b:0;i:0;b:0;}', 'auto'),
(1040, 'duplicator_notifications', 'a:4:{s:6:\"update\";i:1766903187;s:4:\"feed\";a:0:{}s:6:\"events\";a:0:{}s:9:\"dismissed\";a:0:{}}', 'auto'),
(1041, 'duplicator_package_active', 'O:11:\"DUP_Package\":23:{s:7:\"Created\";s:19:\"2025-12-28 14:07:13\";s:7:\"Version\";s:6:\"1.5.14\";s:9:\"VersionWP\";s:3:\"6.9\";s:9:\"VersionDB\";s:5:\"8.4.6\";s:10:\"VersionPHP\";s:6:\"8.4.13\";s:9:\"VersionOS\";s:5:\"WINNT\";s:2:\"ID\";N;s:4:\"Name\";s:15:\"20251227_myshop\";s:4:\"Hash\";s:35:\"202373cf65cc065a2757_20251228140713\";s:8:\"NameHash\";s:51:\"20251227_myshop_202373cf65cc065a2757_20251228140713\";s:4:\"Type\";i:0;s:5:\"Notes\";s:0:\"\";s:8:\"ScanFile\";s:61:\"20251227_myshop_202373cf65cc065a2757_20251228140713_scan.json\";s:10:\"TimerStart\";i:-1;s:7:\"Runtime\";N;s:7:\"ExeSize\";N;s:7:\"ZipSize\";N;s:6:\"Status\";i:0;s:6:\"WPUser\";N;s:7:\"Archive\";O:11:\"DUP_Archive\":26:{s:10:\"FilterDirs\";s:0:\"\";s:11:\"FilterFiles\";s:0:\"\";s:10:\"FilterExts\";s:0:\"\";s:13:\"FilterDirsAll\";a:0:{}s:14:\"FilterFilesAll\";a:0:{}s:13:\"FilterExtsAll\";a:0:{}s:8:\"FilterOn\";i:0;s:12:\"ExportOnlyDB\";i:0;s:4:\"File\";N;s:6:\"Format\";s:3:\"ZIP\";s:7:\"PackDir\";s:27:\"/var/www/html/ppfc/teslenko\";s:4:\"Size\";i:0;s:4:\"Dirs\";a:0:{}s:9:\"dirsCount\";i:698;s:5:\"Files\";a:0:{}s:10:\"filesCount\";i:5498;s:10:\"FilterInfo\";O:23:\"DUP_Archive_Filter_Info\":8:{s:4:\"Dirs\";O:34:\"DUP_Archive_Filter_Scope_Directory\":6:{s:4:\"Core\";a:0:{}s:6:\"Global\";a:0:{}s:8:\"Instance\";a:0:{}s:7:\"Warning\";a:0:{}s:10:\"Unreadable\";a:0:{}s:10:\"AddonSites\";a:0:{}}s:5:\"Files\";O:29:\"DUP_Archive_Filter_Scope_File\":7:{s:4:\"Core\";a:0:{}s:6:\"Global\";a:0:{}s:8:\"Instance\";a:0:{}s:7:\"Warning\";a:0:{}s:10:\"Unreadable\";a:0:{}s:10:\"AddonSites\";a:0:{}s:4:\"Size\";a:0:{}}s:4:\"Exts\";O:29:\"DUP_Archive_Filter_Scope_Base\":3:{s:4:\"Core\";a:0:{}s:6:\"Global\";a:0:{}s:8:\"Instance\";a:0:{}}s:9:\"UDirCount\";i:0;s:10:\"UFileCount\";i:0;s:9:\"UExtCount\";i:0;s:8:\"TreeSize\";a:0:{}s:11:\"TreeWarning\";a:0:{}}s:14:\"RecursiveLinks\";a:0:{}s:10:\"file_count\";i:-1;s:10:\"\0*\0Package\";O:11:\"DUP_Package\":23:{s:7:\"Created\";s:19:\"2025-12-28 14:07:13\";s:7:\"Version\";s:6:\"1.5.14\";s:9:\"VersionWP\";s:3:\"6.9\";s:9:\"VersionDB\";s:5:\"8.4.6\";s:10:\"VersionPHP\";s:6:\"8.4.13\";s:9:\"VersionOS\";s:5:\"WINNT\";s:2:\"ID\";N;s:4:\"Name\";s:15:\"20251227_myshop\";s:4:\"Hash\";s:35:\"202373cf65cc065a2757_20251228140713\";s:8:\"NameHash\";s:51:\"20251227_myshop_202373cf65cc065a2757_20251228140713\";s:4:\"Type\";i:0;s:5:\"Notes\";s:0:\"\";s:8:\"ScanFile\";N;s:10:\"TimerStart\";i:-1;s:7:\"Runtime\";N;s:7:\"ExeSize\";N;s:7:\"ZipSize\";N;s:6:\"Status\";i:0;s:6:\"WPUser\";N;s:7:\"Archive\";r:21;s:9:\"Installer\";O:13:\"DUP_Installer\":15:{s:4:\"File\";N;s:4:\"Size\";i:0;s:10:\"OptsDBHost\";s:0:\"\";s:10:\"OptsDBPort\";s:0:\"\";s:10:\"OptsDBName\";s:0:\"\";s:10:\"OptsDBUser\";s:0:\"\";s:13:\"OptsDBCharset\";s:0:\"\";s:15:\"OptsDBCollation\";s:0:\"\";s:12:\"OptsSecureOn\";i:0;s:14:\"OptsSecurePass\";s:0:\"\";s:13:\"numFilesAdded\";i:0;s:12:\"numDirsAdded\";i:0;s:10:\"\0*\0Package\";r:65;s:17:\"\0*\0origFileManger\";N;s:32:\"\0DUP_Installer\0configTransformer\";O:44:\"Duplicator\\Libs\\WpConfig\\WPConfigTransformer\":3:{s:17:\"\0*\0wp_config_path\";s:41:\"/var/www/html/ppfc/teslenko/wp-config.php\";s:16:\"\0*\0wp_config_src\";N;s:13:\"\0*\0wp_configs\";a:0:{}}}s:8:\"Database\";O:12:\"DUP_Database\":15:{s:4:\"Type\";s:5:\"MySQL\";s:4:\"Size\";N;s:4:\"File\";N;s:4:\"Path\";N;s:12:\"FilterTables\";s:0:\"\";s:8:\"FilterOn\";i:0;s:4:\"Name\";N;s:10:\"Compatible\";s:0:\"\";s:8:\"Comments\";s:28:\"MySQL Community Server - GPL\";s:19:\"sameNameTableExists\";N;s:4:\"info\";O:16:\"DUP_DatabaseInfo\":23:{s:9:\"buildMode\";s:3:\"PHP\";s:11:\"charSetList\";a:0:{}s:13:\"collationList\";a:0:{}s:10:\"engineList\";a:0:{}s:17:\"isTablesUpperCase\";b:0;s:15:\"isNameUpperCase\";b:0;s:4:\"name\";s:0:\"\";s:15:\"tablesBaseCount\";i:0;s:16:\"tablesFinalCount\";i:0;s:20:\"muFilteredTableCount\";i:0;s:14:\"tablesRowCount\";i:0;s:16:\"tablesSizeOnDisk\";i:0;s:10:\"tablesList\";a:0:{}s:19:\"lowerCaseTableNames\";i:0;s:8:\"dbEngine\";s:0:\"\";s:7:\"version\";i:0;s:14:\"versionComment\";i:0;s:9:\"viewCount\";i:0;s:9:\"procCount\";i:0;s:9:\"funcCount\";i:0;s:11:\"triggerList\";a:0:{}s:33:\"\0DUP_DatabaseInfo\0intFieldsStruct\";a:0:{}s:42:\"\0DUP_DatabaseInfo\0indexProcessedSchemaSize\";a:0:{}}s:10:\"\0*\0Package\";r:65;s:24:\"\0DUP_Database\0tempDbPath\";N;s:23:\"\0DUP_Database\0EOFMarker\";s:0:\"\";s:26:\"\0DUP_Database\0networkFlush\";b:0;}s:13:\"BuildProgress\";O:18:\"DUP_Build_Progress\":12:{s:17:\"thread_start_time\";N;s:11:\"initialized\";b:0;s:15:\"installer_built\";b:0;s:15:\"archive_started\";b:0;s:20:\"archive_has_database\";b:0;s:13:\"archive_built\";b:0;s:21:\"database_script_built\";b:0;s:6:\"failed\";b:0;s:7:\"retries\";i:0;s:14:\"build_failures\";a:0:{}s:19:\"validation_failures\";a:0:{}s:27:\"\0DUP_Build_Progress\0package\";r:65;}}s:29:\"\0DUP_Archive\0tmpFilterDirsAll\";a:0:{}s:24:\"\0DUP_Archive\0wpCorePaths\";a:3:{i:0;s:36:\"/var/www/html/ppfc/teslenko/wp-admin\";i:1;s:39:\"/var/www/html/ppfc/teslenko/wp-includes\";i:2;s:48:\"/var/www/html/ppfc/teslenko/wp-content/languages\";}s:29:\"\0DUP_Archive\0wpCoreExactPaths\";a:7:{i:0;s:27:\"/var/www/html/ppfc/teslenko\";i:1;s:27:\"/var/www/html/ppfc/teslenko\";i:2;s:38:\"/var/www/html/ppfc/teslenko/wp-content\";i:3;s:46:\"/var/www/html/ppfc/teslenko/wp-content/uploads\";i:4;s:46:\"/var/www/html/ppfc/teslenko/wp-content/plugins\";i:5;s:49:\"/var/www/html/ppfc/teslenko/wp-content/mu-plugins\";i:6;s:45:\"/var/www/html/ppfc/teslenko/wp-content/themes\";}s:31:\"\0DUP_Archive\0relativeFiltersDir\";a:2:{i:0;s:59:\"/var/www/html/ppfc/teslenko/wp-content/backups-dup-lite/tmp\";i:1;s:15:\"backups-dup-pro\";}s:24:\"\0DUP_Archive\0listFileObj\";N;s:23:\"\0DUP_Archive\0listDirObj\";N;}s:9:\"Installer\";r:86;s:8:\"Database\";r:105;s:13:\"BuildProgress\";r:144;}', 'auto'),
(1042, 'duplicator_email_summary_info', '{\"CL_-=_-=\":\"Duplicator\\\\Utils\\\\Email\\\\EmailSummary\",\"manualPackageIds\":[1],\"failedPackageIds\":[]}', 'auto'),
(1110, 'options_phone_main', '+380 (95) 410-08-30', 'off'),
(1111, '_options_phone_main', 'field_694ff62735df2', 'off'),
(1112, 'options_email_main', 'teslenkopasha5@gmail.com', 'off'),
(1113, '_options_email_main', 'field_694ff744e10c8', 'off'),
(1114, 'options_header_promo_text', 'безкоштовна доставка по Україні', 'off'),
(1115, '_options_header_promo_text', 'field_694ff78ce10c9', 'off'),
(1116, 'options_address_text', 'м. Полтава, вул. Юліана Матвійчука', 'off'),
(1117, '_options_address_text', 'field_694ff7a608fec', 'off'),
(1118, 'options_work_schedule', 'Пн-Нд: 9:00 - 21:00', 'off'),
(1119, '_options_work_schedule', 'field_694ff7be08fed', 'off'),
(1120, 'options_social_facebook', 'https://developers.facebook.com/', 'off'),
(1121, '_options_social_facebook', 'field_694ff7d308fee', 'off'),
(1122, 'options_social_instagram', 'https://developers.facebook.com/docs/instagram', 'off'),
(1123, '_options_social_instagram', 'field_694ff7ec08fef', 'off'),
(1124, 'options_social_telegram', 'https://core.telegram.org/', 'off'),
(1125, '_options_social_telegram', 'field_694ff80108ff0', 'off'),
(1126, 'options_social_youtube', 'https://developers.google.com/youtube', 'off'),
(1127, '_options_social_youtube', 'field_694ff81608ff1', 'off'),
(1128, 'options_site_brand_name', 'Mobile Store', 'off'),
(1129, '_options_site_brand_name', 'field_694ffbf7aee9c', 'off'),
(1188, 'category_children', 'a:0:{}', 'auto'),
(1211, 'nav_menu_options', 'a:2:{i:0;b:0;s:8:\"auto_add\";a:0:{}}', 'off'),
(1229, 'duplicator_pro_exe_safe_mode', '0', 'yes'),
(1230, 'duplicator_activate_plugins_after_installation', 'a:0:{}', 'yes'),
(1232, 'duplicator_migration_data', '{\n    \"plugin\": \"dup-lite\",\n    \"installerVersion\": \"1.5.14\",\n    \"installType\": -1,\n    \"logicModes\": [\n        \"CLASSIC\"\n    ],\n    \"template\": \"base\",\n    \"restoreBackupMode\": false,\n    \"recoveryMode\": false,\n    \"archivePath\": \"\\/var\\/www\\/html\\/ppfc\\/teslenko\\/20251227_myshop_202373cf65cc065a2757_20251228140713_archive.zip\",\n    \"packageHash\": \"202373c-28140713\",\n    \"installerPath\": \"\\/var\\/www\\/html\\/ppfc\\/teslenko\\/installer.php\",\n    \"installerBootLog\": \"\\/var\\/www\\/html\\/ppfc\\/teslenko\\/dup-installer-bootlog__7d0f980-28140713.txt\",\n    \"installerLog\": \"\\/var\\/www\\/html\\/ppfc\\/teslenko\\/dup-installer\\/dup-installer-log__7d0f980-28140713.txt\",\n    \"dupInstallerPath\": \"\\/var\\/www\\/html\\/ppfc\\/teslenko\\/dup-installer\",\n    \"origFileFolderPath\": \"\\/var\\/www\\/html\\/ppfc\\/teslenko\\/dup-installer\\/original_files_202373c-28140713\",\n    \"safeMode\": 0,\n    \"cleanInstallerFiles\": true,\n    \"licenseType\": 0,\n    \"phpVersion\": \"8.4.13\",\n    \"archiveType\": \"zip\",\n    \"siteSize\": 51028788,\n    \"siteNumFiles\": 6196,\n    \"siteDbSize\": 5439488,\n    \"siteDBNumTables\": 51,\n    \"components\": [\n        \"package_component_db\",\n        \"package_component_core\",\n        \"package_component_plugins\",\n        \"package_component_themes\",\n        \"package_component_uploads\",\n        \"package_component_other\"\n    ],\n    \"ustatIdentifier\": \"\",\n    \"time\": 1766933769\n}', 'no'),
(1233, '_transient_wp_core_block_css_files', 'a:2:{s:7:\"version\";s:3:\"6.9\";s:5:\"files\";a:584:{i:0;s:31:\"accordion-heading/style-rtl.css\";i:1;s:35:\"accordion-heading/style-rtl.min.css\";i:2;s:27:\"accordion-heading/style.css\";i:3;s:31:\"accordion-heading/style.min.css\";i:4;s:28:\"accordion-item/style-rtl.css\";i:5;s:32:\"accordion-item/style-rtl.min.css\";i:6;s:24:\"accordion-item/style.css\";i:7;s:28:\"accordion-item/style.min.css\";i:8;s:29:\"accordion-panel/style-rtl.css\";i:9;s:33:\"accordion-panel/style-rtl.min.css\";i:10;s:25:\"accordion-panel/style.css\";i:11;s:29:\"accordion-panel/style.min.css\";i:12;s:23:\"accordion/style-rtl.css\";i:13;s:27:\"accordion/style-rtl.min.css\";i:14;s:19:\"accordion/style.css\";i:15;s:23:\"accordion/style.min.css\";i:16;s:23:\"archives/editor-rtl.css\";i:17;s:27:\"archives/editor-rtl.min.css\";i:18;s:19:\"archives/editor.css\";i:19;s:23:\"archives/editor.min.css\";i:20;s:22:\"archives/style-rtl.css\";i:21;s:26:\"archives/style-rtl.min.css\";i:22;s:18:\"archives/style.css\";i:23;s:22:\"archives/style.min.css\";i:24;s:20:\"audio/editor-rtl.css\";i:25;s:24:\"audio/editor-rtl.min.css\";i:26;s:16:\"audio/editor.css\";i:27;s:20:\"audio/editor.min.css\";i:28;s:19:\"audio/style-rtl.css\";i:29;s:23:\"audio/style-rtl.min.css\";i:30;s:15:\"audio/style.css\";i:31;s:19:\"audio/style.min.css\";i:32;s:19:\"audio/theme-rtl.css\";i:33;s:23:\"audio/theme-rtl.min.css\";i:34;s:15:\"audio/theme.css\";i:35;s:19:\"audio/theme.min.css\";i:36;s:21:\"avatar/editor-rtl.css\";i:37;s:25:\"avatar/editor-rtl.min.css\";i:38;s:17:\"avatar/editor.css\";i:39;s:21:\"avatar/editor.min.css\";i:40;s:20:\"avatar/style-rtl.css\";i:41;s:24:\"avatar/style-rtl.min.css\";i:42;s:16:\"avatar/style.css\";i:43;s:20:\"avatar/style.min.css\";i:44;s:21:\"button/editor-rtl.css\";i:45;s:25:\"button/editor-rtl.min.css\";i:46;s:17:\"button/editor.css\";i:47;s:21:\"button/editor.min.css\";i:48;s:20:\"button/style-rtl.css\";i:49;s:24:\"button/style-rtl.min.css\";i:50;s:16:\"button/style.css\";i:51;s:20:\"button/style.min.css\";i:52;s:22:\"buttons/editor-rtl.css\";i:53;s:26:\"buttons/editor-rtl.min.css\";i:54;s:18:\"buttons/editor.css\";i:55;s:22:\"buttons/editor.min.css\";i:56;s:21:\"buttons/style-rtl.css\";i:57;s:25:\"buttons/style-rtl.min.css\";i:58;s:17:\"buttons/style.css\";i:59;s:21:\"buttons/style.min.css\";i:60;s:22:\"calendar/style-rtl.css\";i:61;s:26:\"calendar/style-rtl.min.css\";i:62;s:18:\"calendar/style.css\";i:63;s:22:\"calendar/style.min.css\";i:64;s:25:\"categories/editor-rtl.css\";i:65;s:29:\"categories/editor-rtl.min.css\";i:66;s:21:\"categories/editor.css\";i:67;s:25:\"categories/editor.min.css\";i:68;s:24:\"categories/style-rtl.css\";i:69;s:28:\"categories/style-rtl.min.css\";i:70;s:20:\"categories/style.css\";i:71;s:24:\"categories/style.min.css\";i:72;s:19:\"code/editor-rtl.css\";i:73;s:23:\"code/editor-rtl.min.css\";i:74;s:15:\"code/editor.css\";i:75;s:19:\"code/editor.min.css\";i:76;s:18:\"code/style-rtl.css\";i:77;s:22:\"code/style-rtl.min.css\";i:78;s:14:\"code/style.css\";i:79;s:18:\"code/style.min.css\";i:80;s:18:\"code/theme-rtl.css\";i:81;s:22:\"code/theme-rtl.min.css\";i:82;s:14:\"code/theme.css\";i:83;s:18:\"code/theme.min.css\";i:84;s:22:\"columns/editor-rtl.css\";i:85;s:26:\"columns/editor-rtl.min.css\";i:86;s:18:\"columns/editor.css\";i:87;s:22:\"columns/editor.min.css\";i:88;s:21:\"columns/style-rtl.css\";i:89;s:25:\"columns/style-rtl.min.css\";i:90;s:17:\"columns/style.css\";i:91;s:21:\"columns/style.min.css\";i:92;s:33:\"comment-author-name/style-rtl.css\";i:93;s:37:\"comment-author-name/style-rtl.min.css\";i:94;s:29:\"comment-author-name/style.css\";i:95;s:33:\"comment-author-name/style.min.css\";i:96;s:29:\"comment-content/style-rtl.css\";i:97;s:33:\"comment-content/style-rtl.min.css\";i:98;s:25:\"comment-content/style.css\";i:99;s:29:\"comment-content/style.min.css\";i:100;s:26:\"comment-date/style-rtl.css\";i:101;s:30:\"comment-date/style-rtl.min.css\";i:102;s:22:\"comment-date/style.css\";i:103;s:26:\"comment-date/style.min.css\";i:104;s:31:\"comment-edit-link/style-rtl.css\";i:105;s:35:\"comment-edit-link/style-rtl.min.css\";i:106;s:27:\"comment-edit-link/style.css\";i:107;s:31:\"comment-edit-link/style.min.css\";i:108;s:32:\"comment-reply-link/style-rtl.css\";i:109;s:36:\"comment-reply-link/style-rtl.min.css\";i:110;s:28:\"comment-reply-link/style.css\";i:111;s:32:\"comment-reply-link/style.min.css\";i:112;s:30:\"comment-template/style-rtl.css\";i:113;s:34:\"comment-template/style-rtl.min.css\";i:114;s:26:\"comment-template/style.css\";i:115;s:30:\"comment-template/style.min.css\";i:116;s:42:\"comments-pagination-numbers/editor-rtl.css\";i:117;s:46:\"comments-pagination-numbers/editor-rtl.min.css\";i:118;s:38:\"comments-pagination-numbers/editor.css\";i:119;s:42:\"comments-pagination-numbers/editor.min.css\";i:120;s:34:\"comments-pagination/editor-rtl.css\";i:121;s:38:\"comments-pagination/editor-rtl.min.css\";i:122;s:30:\"comments-pagination/editor.css\";i:123;s:34:\"comments-pagination/editor.min.css\";i:124;s:33:\"comments-pagination/style-rtl.css\";i:125;s:37:\"comments-pagination/style-rtl.min.css\";i:126;s:29:\"comments-pagination/style.css\";i:127;s:33:\"comments-pagination/style.min.css\";i:128;s:29:\"comments-title/editor-rtl.css\";i:129;s:33:\"comments-title/editor-rtl.min.css\";i:130;s:25:\"comments-title/editor.css\";i:131;s:29:\"comments-title/editor.min.css\";i:132;s:23:\"comments/editor-rtl.css\";i:133;s:27:\"comments/editor-rtl.min.css\";i:134;s:19:\"comments/editor.css\";i:135;s:23:\"comments/editor.min.css\";i:136;s:22:\"comments/style-rtl.css\";i:137;s:26:\"comments/style-rtl.min.css\";i:138;s:18:\"comments/style.css\";i:139;s:22:\"comments/style.min.css\";i:140;s:20:\"cover/editor-rtl.css\";i:141;s:24:\"cover/editor-rtl.min.css\";i:142;s:16:\"cover/editor.css\";i:143;s:20:\"cover/editor.min.css\";i:144;s:19:\"cover/style-rtl.css\";i:145;s:23:\"cover/style-rtl.min.css\";i:146;s:15:\"cover/style.css\";i:147;s:19:\"cover/style.min.css\";i:148;s:22:\"details/editor-rtl.css\";i:149;s:26:\"details/editor-rtl.min.css\";i:150;s:18:\"details/editor.css\";i:151;s:22:\"details/editor.min.css\";i:152;s:21:\"details/style-rtl.css\";i:153;s:25:\"details/style-rtl.min.css\";i:154;s:17:\"details/style.css\";i:155;s:21:\"details/style.min.css\";i:156;s:20:\"embed/editor-rtl.css\";i:157;s:24:\"embed/editor-rtl.min.css\";i:158;s:16:\"embed/editor.css\";i:159;s:20:\"embed/editor.min.css\";i:160;s:19:\"embed/style-rtl.css\";i:161;s:23:\"embed/style-rtl.min.css\";i:162;s:15:\"embed/style.css\";i:163;s:19:\"embed/style.min.css\";i:164;s:19:\"embed/theme-rtl.css\";i:165;s:23:\"embed/theme-rtl.min.css\";i:166;s:15:\"embed/theme.css\";i:167;s:19:\"embed/theme.min.css\";i:168;s:19:\"file/editor-rtl.css\";i:169;s:23:\"file/editor-rtl.min.css\";i:170;s:15:\"file/editor.css\";i:171;s:19:\"file/editor.min.css\";i:172;s:18:\"file/style-rtl.css\";i:173;s:22:\"file/style-rtl.min.css\";i:174;s:14:\"file/style.css\";i:175;s:18:\"file/style.min.css\";i:176;s:23:\"footnotes/style-rtl.css\";i:177;s:27:\"footnotes/style-rtl.min.css\";i:178;s:19:\"footnotes/style.css\";i:179;s:23:\"footnotes/style.min.css\";i:180;s:23:\"freeform/editor-rtl.css\";i:181;s:27:\"freeform/editor-rtl.min.css\";i:182;s:19:\"freeform/editor.css\";i:183;s:23:\"freeform/editor.min.css\";i:184;s:22:\"gallery/editor-rtl.css\";i:185;s:26:\"gallery/editor-rtl.min.css\";i:186;s:18:\"gallery/editor.css\";i:187;s:22:\"gallery/editor.min.css\";i:188;s:21:\"gallery/style-rtl.css\";i:189;s:25:\"gallery/style-rtl.min.css\";i:190;s:17:\"gallery/style.css\";i:191;s:21:\"gallery/style.min.css\";i:192;s:21:\"gallery/theme-rtl.css\";i:193;s:25:\"gallery/theme-rtl.min.css\";i:194;s:17:\"gallery/theme.css\";i:195;s:21:\"gallery/theme.min.css\";i:196;s:20:\"group/editor-rtl.css\";i:197;s:24:\"group/editor-rtl.min.css\";i:198;s:16:\"group/editor.css\";i:199;s:20:\"group/editor.min.css\";i:200;s:19:\"group/style-rtl.css\";i:201;s:23:\"group/style-rtl.min.css\";i:202;s:15:\"group/style.css\";i:203;s:19:\"group/style.min.css\";i:204;s:19:\"group/theme-rtl.css\";i:205;s:23:\"group/theme-rtl.min.css\";i:206;s:15:\"group/theme.css\";i:207;s:19:\"group/theme.min.css\";i:208;s:21:\"heading/style-rtl.css\";i:209;s:25:\"heading/style-rtl.min.css\";i:210;s:17:\"heading/style.css\";i:211;s:21:\"heading/style.min.css\";i:212;s:19:\"html/editor-rtl.css\";i:213;s:23:\"html/editor-rtl.min.css\";i:214;s:15:\"html/editor.css\";i:215;s:19:\"html/editor.min.css\";i:216;s:20:\"image/editor-rtl.css\";i:217;s:24:\"image/editor-rtl.min.css\";i:218;s:16:\"image/editor.css\";i:219;s:20:\"image/editor.min.css\";i:220;s:19:\"image/style-rtl.css\";i:221;s:23:\"image/style-rtl.min.css\";i:222;s:15:\"image/style.css\";i:223;s:19:\"image/style.min.css\";i:224;s:19:\"image/theme-rtl.css\";i:225;s:23:\"image/theme-rtl.min.css\";i:226;s:15:\"image/theme.css\";i:227;s:19:\"image/theme.min.css\";i:228;s:29:\"latest-comments/style-rtl.css\";i:229;s:33:\"latest-comments/style-rtl.min.css\";i:230;s:25:\"latest-comments/style.css\";i:231;s:29:\"latest-comments/style.min.css\";i:232;s:27:\"latest-posts/editor-rtl.css\";i:233;s:31:\"latest-posts/editor-rtl.min.css\";i:234;s:23:\"latest-posts/editor.css\";i:235;s:27:\"latest-posts/editor.min.css\";i:236;s:26:\"latest-posts/style-rtl.css\";i:237;s:30:\"latest-posts/style-rtl.min.css\";i:238;s:22:\"latest-posts/style.css\";i:239;s:26:\"latest-posts/style.min.css\";i:240;s:18:\"list/style-rtl.css\";i:241;s:22:\"list/style-rtl.min.css\";i:242;s:14:\"list/style.css\";i:243;s:18:\"list/style.min.css\";i:244;s:22:\"loginout/style-rtl.css\";i:245;s:26:\"loginout/style-rtl.min.css\";i:246;s:18:\"loginout/style.css\";i:247;s:22:\"loginout/style.min.css\";i:248;s:19:\"math/editor-rtl.css\";i:249;s:23:\"math/editor-rtl.min.css\";i:250;s:15:\"math/editor.css\";i:251;s:19:\"math/editor.min.css\";i:252;s:18:\"math/style-rtl.css\";i:253;s:22:\"math/style-rtl.min.css\";i:254;s:14:\"math/style.css\";i:255;s:18:\"math/style.min.css\";i:256;s:25:\"media-text/editor-rtl.css\";i:257;s:29:\"media-text/editor-rtl.min.css\";i:258;s:21:\"media-text/editor.css\";i:259;s:25:\"media-text/editor.min.css\";i:260;s:24:\"media-text/style-rtl.css\";i:261;s:28:\"media-text/style-rtl.min.css\";i:262;s:20:\"media-text/style.css\";i:263;s:24:\"media-text/style.min.css\";i:264;s:19:\"more/editor-rtl.css\";i:265;s:23:\"more/editor-rtl.min.css\";i:266;s:15:\"more/editor.css\";i:267;s:19:\"more/editor.min.css\";i:268;s:30:\"navigation-link/editor-rtl.css\";i:269;s:34:\"navigation-link/editor-rtl.min.css\";i:270;s:26:\"navigation-link/editor.css\";i:271;s:30:\"navigation-link/editor.min.css\";i:272;s:29:\"navigation-link/style-rtl.css\";i:273;s:33:\"navigation-link/style-rtl.min.css\";i:274;s:25:\"navigation-link/style.css\";i:275;s:29:\"navigation-link/style.min.css\";i:276;s:33:\"navigation-submenu/editor-rtl.css\";i:277;s:37:\"navigation-submenu/editor-rtl.min.css\";i:278;s:29:\"navigation-submenu/editor.css\";i:279;s:33:\"navigation-submenu/editor.min.css\";i:280;s:25:\"navigation/editor-rtl.css\";i:281;s:29:\"navigation/editor-rtl.min.css\";i:282;s:21:\"navigation/editor.css\";i:283;s:25:\"navigation/editor.min.css\";i:284;s:24:\"navigation/style-rtl.css\";i:285;s:28:\"navigation/style-rtl.min.css\";i:286;s:20:\"navigation/style.css\";i:287;s:24:\"navigation/style.min.css\";i:288;s:23:\"nextpage/editor-rtl.css\";i:289;s:27:\"nextpage/editor-rtl.min.css\";i:290;s:19:\"nextpage/editor.css\";i:291;s:23:\"nextpage/editor.min.css\";i:292;s:24:\"page-list/editor-rtl.css\";i:293;s:28:\"page-list/editor-rtl.min.css\";i:294;s:20:\"page-list/editor.css\";i:295;s:24:\"page-list/editor.min.css\";i:296;s:23:\"page-list/style-rtl.css\";i:297;s:27:\"page-list/style-rtl.min.css\";i:298;s:19:\"page-list/style.css\";i:299;s:23:\"page-list/style.min.css\";i:300;s:24:\"paragraph/editor-rtl.css\";i:301;s:28:\"paragraph/editor-rtl.min.css\";i:302;s:20:\"paragraph/editor.css\";i:303;s:24:\"paragraph/editor.min.css\";i:304;s:23:\"paragraph/style-rtl.css\";i:305;s:27:\"paragraph/style-rtl.min.css\";i:306;s:19:\"paragraph/style.css\";i:307;s:23:\"paragraph/style.min.css\";i:308;s:35:\"post-author-biography/style-rtl.css\";i:309;s:39:\"post-author-biography/style-rtl.min.css\";i:310;s:31:\"post-author-biography/style.css\";i:311;s:35:\"post-author-biography/style.min.css\";i:312;s:30:\"post-author-name/style-rtl.css\";i:313;s:34:\"post-author-name/style-rtl.min.css\";i:314;s:26:\"post-author-name/style.css\";i:315;s:30:\"post-author-name/style.min.css\";i:316;s:25:\"post-author/style-rtl.css\";i:317;s:29:\"post-author/style-rtl.min.css\";i:318;s:21:\"post-author/style.css\";i:319;s:25:\"post-author/style.min.css\";i:320;s:33:\"post-comments-count/style-rtl.css\";i:321;s:37:\"post-comments-count/style-rtl.min.css\";i:322;s:29:\"post-comments-count/style.css\";i:323;s:33:\"post-comments-count/style.min.css\";i:324;s:33:\"post-comments-form/editor-rtl.css\";i:325;s:37:\"post-comments-form/editor-rtl.min.css\";i:326;s:29:\"post-comments-form/editor.css\";i:327;s:33:\"post-comments-form/editor.min.css\";i:328;s:32:\"post-comments-form/style-rtl.css\";i:329;s:36:\"post-comments-form/style-rtl.min.css\";i:330;s:28:\"post-comments-form/style.css\";i:331;s:32:\"post-comments-form/style.min.css\";i:332;s:32:\"post-comments-link/style-rtl.css\";i:333;s:36:\"post-comments-link/style-rtl.min.css\";i:334;s:28:\"post-comments-link/style.css\";i:335;s:32:\"post-comments-link/style.min.css\";i:336;s:26:\"post-content/style-rtl.css\";i:337;s:30:\"post-content/style-rtl.min.css\";i:338;s:22:\"post-content/style.css\";i:339;s:26:\"post-content/style.min.css\";i:340;s:23:\"post-date/style-rtl.css\";i:341;s:27:\"post-date/style-rtl.min.css\";i:342;s:19:\"post-date/style.css\";i:343;s:23:\"post-date/style.min.css\";i:344;s:27:\"post-excerpt/editor-rtl.css\";i:345;s:31:\"post-excerpt/editor-rtl.min.css\";i:346;s:23:\"post-excerpt/editor.css\";i:347;s:27:\"post-excerpt/editor.min.css\";i:348;s:26:\"post-excerpt/style-rtl.css\";i:349;s:30:\"post-excerpt/style-rtl.min.css\";i:350;s:22:\"post-excerpt/style.css\";i:351;s:26:\"post-excerpt/style.min.css\";i:352;s:34:\"post-featured-image/editor-rtl.css\";i:353;s:38:\"post-featured-image/editor-rtl.min.css\";i:354;s:30:\"post-featured-image/editor.css\";i:355;s:34:\"post-featured-image/editor.min.css\";i:356;s:33:\"post-featured-image/style-rtl.css\";i:357;s:37:\"post-featured-image/style-rtl.min.css\";i:358;s:29:\"post-featured-image/style.css\";i:359;s:33:\"post-featured-image/style.min.css\";i:360;s:34:\"post-navigation-link/style-rtl.css\";i:361;s:38:\"post-navigation-link/style-rtl.min.css\";i:362;s:30:\"post-navigation-link/style.css\";i:363;s:34:\"post-navigation-link/style.min.css\";i:364;s:27:\"post-template/style-rtl.css\";i:365;s:31:\"post-template/style-rtl.min.css\";i:366;s:23:\"post-template/style.css\";i:367;s:27:\"post-template/style.min.css\";i:368;s:24:\"post-terms/style-rtl.css\";i:369;s:28:\"post-terms/style-rtl.min.css\";i:370;s:20:\"post-terms/style.css\";i:371;s:24:\"post-terms/style.min.css\";i:372;s:31:\"post-time-to-read/style-rtl.css\";i:373;s:35:\"post-time-to-read/style-rtl.min.css\";i:374;s:27:\"post-time-to-read/style.css\";i:375;s:31:\"post-time-to-read/style.min.css\";i:376;s:24:\"post-title/style-rtl.css\";i:377;s:28:\"post-title/style-rtl.min.css\";i:378;s:20:\"post-title/style.css\";i:379;s:24:\"post-title/style.min.css\";i:380;s:26:\"preformatted/style-rtl.css\";i:381;s:30:\"preformatted/style-rtl.min.css\";i:382;s:22:\"preformatted/style.css\";i:383;s:26:\"preformatted/style.min.css\";i:384;s:24:\"pullquote/editor-rtl.css\";i:385;s:28:\"pullquote/editor-rtl.min.css\";i:386;s:20:\"pullquote/editor.css\";i:387;s:24:\"pullquote/editor.min.css\";i:388;s:23:\"pullquote/style-rtl.css\";i:389;s:27:\"pullquote/style-rtl.min.css\";i:390;s:19:\"pullquote/style.css\";i:391;s:23:\"pullquote/style.min.css\";i:392;s:23:\"pullquote/theme-rtl.css\";i:393;s:27:\"pullquote/theme-rtl.min.css\";i:394;s:19:\"pullquote/theme.css\";i:395;s:23:\"pullquote/theme.min.css\";i:396;s:39:\"query-pagination-numbers/editor-rtl.css\";i:397;s:43:\"query-pagination-numbers/editor-rtl.min.css\";i:398;s:35:\"query-pagination-numbers/editor.css\";i:399;s:39:\"query-pagination-numbers/editor.min.css\";i:400;s:31:\"query-pagination/editor-rtl.css\";i:401;s:35:\"query-pagination/editor-rtl.min.css\";i:402;s:27:\"query-pagination/editor.css\";i:403;s:31:\"query-pagination/editor.min.css\";i:404;s:30:\"query-pagination/style-rtl.css\";i:405;s:34:\"query-pagination/style-rtl.min.css\";i:406;s:26:\"query-pagination/style.css\";i:407;s:30:\"query-pagination/style.min.css\";i:408;s:25:\"query-title/style-rtl.css\";i:409;s:29:\"query-title/style-rtl.min.css\";i:410;s:21:\"query-title/style.css\";i:411;s:25:\"query-title/style.min.css\";i:412;s:25:\"query-total/style-rtl.css\";i:413;s:29:\"query-total/style-rtl.min.css\";i:414;s:21:\"query-total/style.css\";i:415;s:25:\"query-total/style.min.css\";i:416;s:20:\"query/editor-rtl.css\";i:417;s:24:\"query/editor-rtl.min.css\";i:418;s:16:\"query/editor.css\";i:419;s:20:\"query/editor.min.css\";i:420;s:19:\"quote/style-rtl.css\";i:421;s:23:\"quote/style-rtl.min.css\";i:422;s:15:\"quote/style.css\";i:423;s:19:\"quote/style.min.css\";i:424;s:19:\"quote/theme-rtl.css\";i:425;s:23:\"quote/theme-rtl.min.css\";i:426;s:15:\"quote/theme.css\";i:427;s:19:\"quote/theme.min.css\";i:428;s:23:\"read-more/style-rtl.css\";i:429;s:27:\"read-more/style-rtl.min.css\";i:430;s:19:\"read-more/style.css\";i:431;s:23:\"read-more/style.min.css\";i:432;s:18:\"rss/editor-rtl.css\";i:433;s:22:\"rss/editor-rtl.min.css\";i:434;s:14:\"rss/editor.css\";i:435;s:18:\"rss/editor.min.css\";i:436;s:17:\"rss/style-rtl.css\";i:437;s:21:\"rss/style-rtl.min.css\";i:438;s:13:\"rss/style.css\";i:439;s:17:\"rss/style.min.css\";i:440;s:21:\"search/editor-rtl.css\";i:441;s:25:\"search/editor-rtl.min.css\";i:442;s:17:\"search/editor.css\";i:443;s:21:\"search/editor.min.css\";i:444;s:20:\"search/style-rtl.css\";i:445;s:24:\"search/style-rtl.min.css\";i:446;s:16:\"search/style.css\";i:447;s:20:\"search/style.min.css\";i:448;s:20:\"search/theme-rtl.css\";i:449;s:24:\"search/theme-rtl.min.css\";i:450;s:16:\"search/theme.css\";i:451;s:20:\"search/theme.min.css\";i:452;s:24:\"separator/editor-rtl.css\";i:453;s:28:\"separator/editor-rtl.min.css\";i:454;s:20:\"separator/editor.css\";i:455;s:24:\"separator/editor.min.css\";i:456;s:23:\"separator/style-rtl.css\";i:457;s:27:\"separator/style-rtl.min.css\";i:458;s:19:\"separator/style.css\";i:459;s:23:\"separator/style.min.css\";i:460;s:23:\"separator/theme-rtl.css\";i:461;s:27:\"separator/theme-rtl.min.css\";i:462;s:19:\"separator/theme.css\";i:463;s:23:\"separator/theme.min.css\";i:464;s:24:\"shortcode/editor-rtl.css\";i:465;s:28:\"shortcode/editor-rtl.min.css\";i:466;s:20:\"shortcode/editor.css\";i:467;s:24:\"shortcode/editor.min.css\";i:468;s:24:\"site-logo/editor-rtl.css\";i:469;s:28:\"site-logo/editor-rtl.min.css\";i:470;s:20:\"site-logo/editor.css\";i:471;s:24:\"site-logo/editor.min.css\";i:472;s:23:\"site-logo/style-rtl.css\";i:473;s:27:\"site-logo/style-rtl.min.css\";i:474;s:19:\"site-logo/style.css\";i:475;s:23:\"site-logo/style.min.css\";i:476;s:27:\"site-tagline/editor-rtl.css\";i:477;s:31:\"site-tagline/editor-rtl.min.css\";i:478;s:23:\"site-tagline/editor.css\";i:479;s:27:\"site-tagline/editor.min.css\";i:480;s:26:\"site-tagline/style-rtl.css\";i:481;s:30:\"site-tagline/style-rtl.min.css\";i:482;s:22:\"site-tagline/style.css\";i:483;s:26:\"site-tagline/style.min.css\";i:484;s:25:\"site-title/editor-rtl.css\";i:485;s:29:\"site-title/editor-rtl.min.css\";i:486;s:21:\"site-title/editor.css\";i:487;s:25:\"site-title/editor.min.css\";i:488;s:24:\"site-title/style-rtl.css\";i:489;s:28:\"site-title/style-rtl.min.css\";i:490;s:20:\"site-title/style.css\";i:491;s:24:\"site-title/style.min.css\";i:492;s:26:\"social-link/editor-rtl.css\";i:493;s:30:\"social-link/editor-rtl.min.css\";i:494;s:22:\"social-link/editor.css\";i:495;s:26:\"social-link/editor.min.css\";i:496;s:27:\"social-links/editor-rtl.css\";i:497;s:31:\"social-links/editor-rtl.min.css\";i:498;s:23:\"social-links/editor.css\";i:499;s:27:\"social-links/editor.min.css\";i:500;s:26:\"social-links/style-rtl.css\";i:501;s:30:\"social-links/style-rtl.min.css\";i:502;s:22:\"social-links/style.css\";i:503;s:26:\"social-links/style.min.css\";i:504;s:21:\"spacer/editor-rtl.css\";i:505;s:25:\"spacer/editor-rtl.min.css\";i:506;s:17:\"spacer/editor.css\";i:507;s:21:\"spacer/editor.min.css\";i:508;s:20:\"spacer/style-rtl.css\";i:509;s:24:\"spacer/style-rtl.min.css\";i:510;s:16:\"spacer/style.css\";i:511;s:20:\"spacer/style.min.css\";i:512;s:20:\"table/editor-rtl.css\";i:513;s:24:\"table/editor-rtl.min.css\";i:514;s:16:\"table/editor.css\";i:515;s:20:\"table/editor.min.css\";i:516;s:19:\"table/style-rtl.css\";i:517;s:23:\"table/style-rtl.min.css\";i:518;s:15:\"table/style.css\";i:519;s:19:\"table/style.min.css\";i:520;s:19:\"table/theme-rtl.css\";i:521;s:23:\"table/theme-rtl.min.css\";i:522;s:15:\"table/theme.css\";i:523;s:19:\"table/theme.min.css\";i:524;s:24:\"tag-cloud/editor-rtl.css\";i:525;s:28:\"tag-cloud/editor-rtl.min.css\";i:526;s:20:\"tag-cloud/editor.css\";i:527;s:24:\"tag-cloud/editor.min.css\";i:528;s:23:\"tag-cloud/style-rtl.css\";i:529;s:27:\"tag-cloud/style-rtl.min.css\";i:530;s:19:\"tag-cloud/style.css\";i:531;s:23:\"tag-cloud/style.min.css\";i:532;s:28:\"template-part/editor-rtl.css\";i:533;s:32:\"template-part/editor-rtl.min.css\";i:534;s:24:\"template-part/editor.css\";i:535;s:28:\"template-part/editor.min.css\";i:536;s:27:\"template-part/theme-rtl.css\";i:537;s:31:\"template-part/theme-rtl.min.css\";i:538;s:23:\"template-part/theme.css\";i:539;s:27:\"template-part/theme.min.css\";i:540;s:24:\"term-count/style-rtl.css\";i:541;s:28:\"term-count/style-rtl.min.css\";i:542;s:20:\"term-count/style.css\";i:543;s:24:\"term-count/style.min.css\";i:544;s:30:\"term-description/style-rtl.css\";i:545;s:34:\"term-description/style-rtl.min.css\";i:546;s:26:\"term-description/style.css\";i:547;s:30:\"term-description/style.min.css\";i:548;s:23:\"term-name/style-rtl.css\";i:549;s:27:\"term-name/style-rtl.min.css\";i:550;s:19:\"term-name/style.css\";i:551;s:23:\"term-name/style.min.css\";i:552;s:28:\"term-template/editor-rtl.css\";i:553;s:32:\"term-template/editor-rtl.min.css\";i:554;s:24:\"term-template/editor.css\";i:555;s:28:\"term-template/editor.min.css\";i:556;s:27:\"term-template/style-rtl.css\";i:557;s:31:\"term-template/style-rtl.min.css\";i:558;s:23:\"term-template/style.css\";i:559;s:27:\"term-template/style.min.css\";i:560;s:27:\"text-columns/editor-rtl.css\";i:561;s:31:\"text-columns/editor-rtl.min.css\";i:562;s:23:\"text-columns/editor.css\";i:563;s:27:\"text-columns/editor.min.css\";i:564;s:26:\"text-columns/style-rtl.css\";i:565;s:30:\"text-columns/style-rtl.min.css\";i:566;s:22:\"text-columns/style.css\";i:567;s:26:\"text-columns/style.min.css\";i:568;s:19:\"verse/style-rtl.css\";i:569;s:23:\"verse/style-rtl.min.css\";i:570;s:15:\"verse/style.css\";i:571;s:19:\"verse/style.min.css\";i:572;s:20:\"video/editor-rtl.css\";i:573;s:24:\"video/editor-rtl.min.css\";i:574;s:16:\"video/editor.css\";i:575;s:20:\"video/editor.min.css\";i:576;s:19:\"video/style-rtl.css\";i:577;s:23:\"video/style-rtl.min.css\";i:578;s:15:\"video/style.css\";i:579;s:19:\"video/style.min.css\";i:580;s:19:\"video/theme-rtl.css\";i:581;s:23:\"video/theme-rtl.min.css\";i:582;s:15:\"video/theme.css\";i:583;s:19:\"video/theme.min.css\";}}', 'on'),
(1234, '_site_transient_timeout_wp_theme_files_patterns-6307c092fe41add7709354e11ecbf297', '1766935570', 'off');
INSERT INTO `wp_options` (`option_id`, `option_name`, `option_value`, `autoload`) VALUES
(1235, '_site_transient_wp_theme_files_patterns-6307c092fe41add7709354e11ecbf297', 'a:2:{s:7:\"version\";s:5:\"1.0.0\";s:8:\"patterns\";a:0:{}}', 'off'),
(1236, '_transient_wp_styles_for_blocks', 'a:2:{s:4:\"hash\";s:32:\"4ad6ed4956ef7f814db220c22a123393\";s:6:\"blocks\";a:6:{s:11:\"core/button\";s:0:\"\";s:14:\"core/site-logo\";s:0:\"\";s:18:\"core/post-template\";s:120:\":where(.wp-block-post-template.is-layout-flex){gap: 1.25em;}:where(.wp-block-post-template.is-layout-grid){gap: 1.25em;}\";s:18:\"core/term-template\";s:120:\":where(.wp-block-term-template.is-layout-flex){gap: 1.25em;}:where(.wp-block-term-template.is-layout-grid){gap: 1.25em;}\";s:12:\"core/columns\";s:102:\":where(.wp-block-columns.is-layout-flex){gap: 2em;}:where(.wp-block-columns.is-layout-grid){gap: 2em;}\";s:14:\"core/pullquote\";s:69:\":root :where(.wp-block-pullquote){font-size: 1.5em;line-height: 1.6;}\";}}', 'on'),
(1238, '_site_transient_update_core', 'O:8:\"stdClass\":4:{s:7:\"updates\";a:1:{i:0;O:8:\"stdClass\":10:{s:8:\"response\";s:6:\"latest\";s:8:\"download\";s:57:\"https://downloads.wordpress.org/release/wordpress-6.9.zip\";s:6:\"locale\";s:5:\"en_US\";s:8:\"packages\";O:8:\"stdClass\":5:{s:4:\"full\";s:57:\"https://downloads.wordpress.org/release/wordpress-6.9.zip\";s:10:\"no_content\";s:68:\"https://downloads.wordpress.org/release/wordpress-6.9-no-content.zip\";s:11:\"new_bundled\";s:69:\"https://downloads.wordpress.org/release/wordpress-6.9-new-bundled.zip\";s:7:\"partial\";s:0:\"\";s:8:\"rollback\";s:0:\"\";}s:7:\"current\";s:3:\"6.9\";s:7:\"version\";s:3:\"6.9\";s:11:\"php_version\";s:6:\"7.2.24\";s:13:\"mysql_version\";s:5:\"5.5.5\";s:11:\"new_bundled\";s:3:\"6.7\";s:15:\"partial_version\";s:0:\"\";}}s:12:\"last_checked\";i:1766934074;s:15:\"version_checked\";s:3:\"6.9\";s:12:\"translations\";a:0:{}}', 'off'),
(1240, '_transient_timeout_acf_plugin_updates', '1767106874', 'off'),
(1241, '_transient_acf_plugin_updates', 'a:5:{s:7:\"plugins\";a:1:{s:34:\"advanced-custom-fields-pro/acf.php\";a:11:{s:4:\"slug\";s:26:\"advanced-custom-fields-pro\";s:6:\"plugin\";s:34:\"advanced-custom-fields-pro/acf.php\";s:11:\"new_version\";s:7:\"6.7.0.2\";s:3:\"url\";s:36:\"https://www.advancedcustomfields.com\";s:6:\"tested\";s:3:\"6.9\";s:7:\"package\";s:0:\"\";s:5:\"icons\";a:1:{s:7:\"default\";s:64:\"https://connect.advancedcustomfields.com/assets/icon-256x256.png\";}s:7:\"banners\";a:2:{s:3:\"low\";s:66:\"https://connect.advancedcustomfields.com/assets/banner-772x250.jpg\";s:4:\"high\";s:67:\"https://connect.advancedcustomfields.com/assets/banner-1544x500.jpg\";}s:8:\"requires\";s:3:\"6.2\";s:12:\"requires_php\";s:3:\"7.4\";s:12:\"release_date\";s:8:\"20251211\";}}s:9:\"no_update\";a:0:{}s:10:\"expiration\";i:172800;s:6:\"status\";i:1;s:7:\"checked\";a:1:{s:34:\"advanced-custom-fields-pro/acf.php\";s:5:\"6.2.7\";}}', 'off'),
(1242, '_site_transient_timeout_theme_roots', '1766936096', 'off'),
(1243, '_site_transient_theme_roots', 'a:3:{s:12:\"awesometheme\";s:7:\"/themes\";s:16:\"twentytwentyfive\";s:7:\"/themes\";s:16:\"twentytwentyfour\";s:7:\"/themes\";}', 'off'),
(1246, 'duplicator_plugin_data_stats', '{\n    \"lastSendTime\": 0,\n    \"identifier\": \"dOQt8JGGWpdDBYnWZVO1S1hexApzY5Q+NewgkHGk.xpK\",\n    \"plugin\": \"dup-lite\",\n    \"pluginStatus\": \"active\",\n    \"buildCount\": 0,\n    \"buildLastDate\": 0,\n    \"buildFailedCount\": 0,\n    \"buildFailedLastDate\": 0,\n    \"siteSizeMB\": 0,\n    \"siteNumFiles\": 0,\n    \"siteDbSizeMB\": 0,\n    \"siteDbNumTables\": 0\n}', 'auto'),
(1248, '_site_transient_wp_plugin_dependencies_plugin_data', 'a:0:{}', 'off'),
(1249, '_site_transient_timeout_poptags_40cd750bba9870f18aada2478b24840a', '1766944913', 'off'),
(1250, '_site_transient_poptags_40cd750bba9870f18aada2478b24840a', 'O:8:\"stdClass\":100:{s:11:\"woocommerce\";a:3:{s:4:\"name\";s:11:\"woocommerce\";s:4:\"slug\";s:11:\"woocommerce\";s:5:\"count\";i:7882;}s:6:\"widget\";a:3:{s:4:\"name\";s:6:\"widget\";s:4:\"slug\";s:6:\"widget\";s:5:\"count\";i:4950;}s:4:\"post\";a:3:{s:4:\"name\";s:4:\"post\";s:4:\"slug\";s:4:\"post\";s:5:\"count\";i:2799;}s:5:\"admin\";a:3:{s:4:\"name\";s:5:\"admin\";s:4:\"slug\";s:5:\"admin\";s:5:\"count\";i:2790;}s:3:\"seo\";a:3:{s:4:\"name\";s:3:\"seo\";s:4:\"slug\";s:3:\"seo\";s:5:\"count\";i:2175;}s:5:\"posts\";a:3:{s:4:\"name\";s:5:\"posts\";s:4:\"slug\";s:5:\"posts\";s:5:\"count\";i:2158;}s:9:\"shortcode\";a:3:{s:4:\"name\";s:9:\"shortcode\";s:4:\"slug\";s:9:\"shortcode\";s:5:\"count\";i:2145;}s:8:\"comments\";a:3:{s:4:\"name\";s:8:\"comments\";s:4:\"slug\";s:8:\"comments\";s:5:\"count\";i:1974;}s:9:\"ecommerce\";a:3:{s:4:\"name\";s:9:\"ecommerce\";s:4:\"slug\";s:9:\"ecommerce\";s:5:\"count\";i:1712;}s:6:\"images\";a:3:{s:4:\"name\";s:6:\"images\";s:4:\"slug\";s:6:\"images\";s:5:\"count\";i:1666;}s:5:\"image\";a:3:{s:4:\"name\";s:5:\"image\";s:4:\"slug\";s:5:\"image\";s:5:\"count\";i:1626;}s:6:\"google\";a:3:{s:4:\"name\";s:6:\"google\";s:4:\"slug\";s:6:\"google\";s:5:\"count\";i:1562;}s:8:\"facebook\";a:3:{s:4:\"name\";s:8:\"facebook\";s:4:\"slug\";s:8:\"facebook\";s:5:\"count\";i:1518;}s:7:\"twitter\";a:3:{s:4:\"name\";s:7:\"twitter\";s:4:\"slug\";s:7:\"twitter\";s:5:\"count\";i:1516;}s:5:\"email\";a:3:{s:4:\"name\";s:5:\"email\";s:4:\"slug\";s:5:\"email\";s:5:\"count\";i:1515;}s:8:\"security\";a:3:{s:4:\"name\";s:8:\"security\";s:4:\"slug\";s:8:\"security\";s:5:\"count\";i:1419;}s:7:\"gallery\";a:3:{s:4:\"name\";s:7:\"gallery\";s:4:\"slug\";s:7:\"gallery\";s:5:\"count\";i:1376;}s:7:\"sidebar\";a:3:{s:4:\"name\";s:7:\"sidebar\";s:4:\"slug\";s:7:\"sidebar\";s:5:\"count\";i:1319;}s:5:\"login\";a:3:{s:4:\"name\";s:5:\"login\";s:4:\"slug\";s:5:\"login\";s:5:\"count\";i:1288;}s:6:\"social\";a:3:{s:4:\"name\";s:6:\"social\";s:4:\"slug\";s:6:\"social\";s:5:\"count\";i:1185;}s:4:\"page\";a:3:{s:4:\"name\";s:4:\"page\";s:4:\"slug\";s:4:\"page\";s:5:\"count\";i:1161;}s:9:\"analytics\";a:3:{s:4:\"name\";s:9:\"analytics\";s:4:\"slug\";s:9:\"analytics\";s:5:\"count\";i:1099;}s:5:\"block\";a:3:{s:4:\"name\";s:5:\"block\";s:4:\"slug\";s:5:\"block\";s:5:\"count\";i:1093;}s:7:\"payment\";a:3:{s:4:\"name\";s:7:\"payment\";s:4:\"slug\";s:7:\"payment\";s:5:\"count\";i:1092;}s:9:\"gutenberg\";a:3:{s:4:\"name\";s:9:\"gutenberg\";s:4:\"slug\";s:9:\"gutenberg\";s:5:\"count\";i:1085;}s:5:\"video\";a:3:{s:4:\"name\";s:5:\"video\";s:4:\"slug\";s:5:\"video\";s:5:\"count\";i:1075;}s:10:\"e-commerce\";a:3:{s:4:\"name\";s:10:\"e-commerce\";s:4:\"slug\";s:10:\"e-commerce\";s:5:\"count\";i:1052;}s:9:\"elementor\";a:3:{s:4:\"name\";s:9:\"elementor\";s:4:\"slug\";s:9:\"elementor\";s:5:\"count\";i:1051;}s:7:\"widgets\";a:3:{s:4:\"name\";s:7:\"widgets\";s:4:\"slug\";s:7:\"widgets\";s:5:\"count\";i:1013;}s:7:\"content\";a:3:{s:4:\"name\";s:7:\"content\";s:4:\"slug\";s:7:\"content\";s:5:\"count\";i:994;}s:15:\"payment-gateway\";a:3:{s:4:\"name\";s:15:\"payment gateway\";s:4:\"slug\";s:15:\"payment-gateway\";s:5:\"count\";i:965;}s:6:\"slider\";a:3:{s:4:\"name\";s:6:\"slider\";s:4:\"slug\";s:6:\"slider\";s:5:\"count\";i:957;}s:5:\"links\";a:3:{s:4:\"name\";s:5:\"links\";s:4:\"slug\";s:5:\"links\";s:5:\"count\";i:940;}s:4:\"spam\";a:3:{s:4:\"name\";s:4:\"spam\";s:4:\"slug\";s:4:\"spam\";s:5:\"count\";i:936;}s:4:\"form\";a:3:{s:4:\"name\";s:4:\"form\";s:4:\"slug\";s:4:\"form\";s:5:\"count\";i:916;}s:5:\"media\";a:3:{s:4:\"name\";s:5:\"media\";s:4:\"slug\";s:5:\"media\";s:5:\"count\";i:913;}s:6:\"search\";a:3:{s:4:\"name\";s:6:\"search\";s:4:\"slug\";s:6:\"search\";s:5:\"count\";i:871;}s:2:\"ai\";a:3:{s:4:\"name\";s:2:\"AI\";s:4:\"slug\";s:2:\"ai\";s:5:\"count\";i:840;}s:6:\"editor\";a:3:{s:4:\"name\";s:6:\"editor\";s:4:\"slug\";s:6:\"editor\";s:5:\"count\";i:826;}s:12:\"contact-form\";a:3:{s:4:\"name\";s:12:\"contact form\";s:4:\"slug\";s:12:\"contact-form\";s:5:\"count\";i:796;}s:10:\"buddypress\";a:3:{s:4:\"name\";s:10:\"buddypress\";s:4:\"slug\";s:10:\"buddypress\";s:5:\"count\";i:786;}s:4:\"menu\";a:3:{s:4:\"name\";s:4:\"menu\";s:4:\"slug\";s:4:\"menu\";s:5:\"count\";i:778;}s:3:\"rss\";a:3:{s:4:\"name\";s:3:\"rss\";s:4:\"slug\";s:3:\"rss\";s:5:\"count\";i:773;}s:5:\"embed\";a:3:{s:4:\"name\";s:5:\"embed\";s:4:\"slug\";s:5:\"embed\";s:5:\"count\";i:767;}s:5:\"pages\";a:3:{s:4:\"name\";s:5:\"pages\";s:4:\"slug\";s:5:\"pages\";s:5:\"count\";i:758;}s:11:\"performance\";a:3:{s:4:\"name\";s:11:\"performance\";s:4:\"slug\";s:11:\"performance\";s:5:\"count\";i:735;}s:4:\"feed\";a:3:{s:4:\"name\";s:4:\"feed\";s:4:\"slug\";s:4:\"feed\";s:5:\"count\";i:724;}s:4:\"chat\";a:3:{s:4:\"name\";s:4:\"chat\";s:4:\"slug\";s:4:\"chat\";s:5:\"count\";i:711;}s:8:\"category\";a:3:{s:4:\"name\";s:8:\"category\";s:4:\"slug\";s:8:\"category\";s:5:\"count\";i:710;}s:4:\"ajax\";a:3:{s:4:\"name\";s:4:\"ajax\";s:4:\"slug\";s:4:\"ajax\";s:5:\"count\";i:706;}s:3:\"api\";a:3:{s:4:\"name\";s:3:\"api\";s:4:\"slug\";s:3:\"api\";s:5:\"count\";i:704;}s:8:\"shipping\";a:3:{s:4:\"name\";s:8:\"shipping\";s:4:\"slug\";s:8:\"shipping\";s:5:\"count\";i:702;}s:7:\"youtube\";a:3:{s:4:\"name\";s:7:\"youtube\";s:4:\"slug\";s:7:\"youtube\";s:5:\"count\";i:680;}s:9:\"marketing\";a:3:{s:4:\"name\";s:9:\"marketing\";s:4:\"slug\";s:9:\"marketing\";s:5:\"count\";i:666;}s:6:\"jquery\";a:3:{s:4:\"name\";s:6:\"jquery\";s:4:\"slug\";s:6:\"jquery\";s:5:\"count\";i:665;}s:9:\"dashboard\";a:3:{s:4:\"name\";s:9:\"dashboard\";s:4:\"slug\";s:9:\"dashboard\";s:5:\"count\";i:661;}s:14:\"contact-form-7\";a:3:{s:4:\"name\";s:14:\"contact form 7\";s:4:\"slug\";s:14:\"contact-form-7\";s:5:\"count\";i:659;}s:9:\"affiliate\";a:3:{s:4:\"name\";s:9:\"affiliate\";s:4:\"slug\";s:9:\"affiliate\";s:5:\"count\";i:656;}s:10:\"responsive\";a:3:{s:4:\"name\";s:10:\"responsive\";s:4:\"slug\";s:10:\"responsive\";s:5:\"count\";i:652;}s:3:\"css\";a:3:{s:4:\"name\";s:3:\"css\";s:4:\"slug\";s:3:\"css\";s:5:\"count\";i:640;}s:5:\"forms\";a:3:{s:4:\"name\";s:5:\"forms\";s:4:\"slug\";s:5:\"forms\";s:5:\"count\";i:630;}s:4:\"link\";a:3:{s:4:\"name\";s:4:\"link\";s:4:\"slug\";s:4:\"link\";s:5:\"count\";i:626;}s:6:\"events\";a:3:{s:4:\"name\";s:6:\"events\";s:4:\"slug\";s:6:\"events\";s:5:\"count\";i:623;}s:7:\"contact\";a:3:{s:4:\"name\";s:7:\"contact\";s:4:\"slug\";s:7:\"contact\";s:5:\"count\";i:618;}s:10:\"javascript\";a:3:{s:4:\"name\";s:10:\"javascript\";s:4:\"slug\";s:10:\"javascript\";s:5:\"count\";i:616;}s:6:\"blocks\";a:3:{s:4:\"name\";s:6:\"blocks\";s:4:\"slug\";s:6:\"blocks\";s:5:\"count\";i:615;}s:5:\"share\";a:3:{s:4:\"name\";s:5:\"share\";s:4:\"slug\";s:5:\"share\";s:5:\"count\";i:612;}s:3:\"ads\";a:3:{s:4:\"name\";s:3:\"ads\";s:4:\"slug\";s:3:\"ads\";s:5:\"count\";i:600;}s:5:\"popup\";a:3:{s:4:\"name\";s:5:\"popup\";s:4:\"slug\";s:5:\"popup\";s:5:\"count\";i:591;}s:8:\"payments\";a:3:{s:4:\"name\";s:8:\"payments\";s:4:\"slug\";s:8:\"payments\";s:5:\"count\";i:590;}s:8:\"calendar\";a:3:{s:4:\"name\";s:8:\"calendar\";s:4:\"slug\";s:8:\"calendar\";s:5:\"count\";i:589;}s:6:\"custom\";a:3:{s:4:\"name\";s:6:\"custom\";s:4:\"slug\";s:6:\"custom\";s:5:\"count\";i:581;}s:5:\"theme\";a:3:{s:4:\"name\";s:5:\"theme\";s:4:\"slug\";s:5:\"theme\";s:5:\"count\";i:581;}s:7:\"comment\";a:3:{s:4:\"name\";s:7:\"comment\";s:4:\"slug\";s:7:\"comment\";s:5:\"count\";i:577;}s:10:\"categories\";a:3:{s:4:\"name\";s:10:\"categories\";s:4:\"slug\";s:10:\"categories\";s:5:\"count\";i:572;}s:6:\"button\";a:3:{s:4:\"name\";s:6:\"button\";s:4:\"slug\";s:6:\"button\";s:5:\"count\";i:564;}s:8:\"checkout\";a:3:{s:4:\"name\";s:8:\"checkout\";s:4:\"slug\";s:8:\"checkout\";s:5:\"count\";i:546;}s:4:\"user\";a:3:{s:4:\"name\";s:4:\"user\";s:4:\"slug\";s:4:\"user\";s:5:\"count\";i:539;}s:5:\"users\";a:3:{s:4:\"name\";s:5:\"users\";s:4:\"slug\";s:5:\"users\";s:5:\"count\";i:535;}s:4:\"tags\";a:3:{s:4:\"name\";s:4:\"tags\";s:4:\"slug\";s:4:\"tags\";s:5:\"count\";i:533;}s:10:\"newsletter\";a:3:{s:4:\"name\";s:10:\"newsletter\";s:4:\"slug\";s:10:\"newsletter\";s:5:\"count\";i:532;}s:10:\"navigation\";a:3:{s:4:\"name\";s:10:\"navigation\";s:4:\"slug\";s:10:\"navigation\";s:5:\"count\";i:530;}s:8:\"tracking\";a:3:{s:4:\"name\";s:8:\"tracking\";s:4:\"slug\";s:8:\"tracking\";s:5:\"count\";i:529;}s:12:\"social-media\";a:3:{s:4:\"name\";s:12:\"social media\";s:4:\"slug\";s:12:\"social-media\";s:5:\"count\";i:513;}s:6:\"mobile\";a:3:{s:4:\"name\";s:6:\"mobile\";s:4:\"slug\";s:6:\"mobile\";s:5:\"count\";i:511;}s:7:\"gateway\";a:3:{s:4:\"name\";s:7:\"gateway\";s:4:\"slug\";s:7:\"gateway\";s:5:\"count\";i:491;}s:8:\"redirect\";a:3:{s:4:\"name\";s:8:\"redirect\";s:4:\"slug\";s:8:\"redirect\";s:5:\"count\";i:488;}s:6:\"import\";a:3:{s:4:\"name\";s:6:\"import\";s:4:\"slug\";s:6:\"import\";s:5:\"count\";i:487;}s:12:\"notification\";a:3:{s:4:\"name\";s:12:\"notification\";s:4:\"slug\";s:12:\"notification\";s:5:\"count\";i:484;}s:5:\"stats\";a:3:{s:4:\"name\";s:5:\"stats\";s:4:\"slug\";s:5:\"stats\";s:5:\"count\";i:472;}s:10:\"statistics\";a:3:{s:4:\"name\";s:10:\"statistics\";s:4:\"slug\";s:10:\"statistics\";s:5:\"count\";i:470;}s:9:\"slideshow\";a:3:{s:4:\"name\";s:9:\"slideshow\";s:4:\"slug\";s:9:\"slideshow\";s:5:\"count\";i:463;}s:7:\"chatbot\";a:3:{s:4:\"name\";s:7:\"chatbot\";s:4:\"slug\";s:7:\"chatbot\";s:5:\"count\";i:463;}s:5:\"cache\";a:3:{s:4:\"name\";s:5:\"cache\";s:4:\"slug\";s:5:\"cache\";s:5:\"count\";i:457;}s:5:\"photo\";a:3:{s:4:\"name\";s:5:\"photo\";s:4:\"slug\";s:5:\"photo\";s:5:\"count\";i:457;}s:4:\"news\";a:3:{s:4:\"name\";s:4:\"news\";s:4:\"slug\";s:4:\"news\";s:5:\"count\";i:444;}s:8:\"products\";a:3:{s:4:\"name\";s:8:\"products\";s:4:\"slug\";s:8:\"products\";s:5:\"count\";i:436;}s:6:\"photos\";a:3:{s:4:\"name\";s:6:\"photos\";s:4:\"slug\";s:6:\"photos\";s:5:\"count\";i:433;}s:4:\"code\";a:3:{s:4:\"name\";s:4:\"code\";s:4:\"slug\";s:4:\"code\";s:5:\"count\";i:429;}s:10:\"shortcodes\";a:3:{s:4:\"name\";s:10:\"shortcodes\";s:4:\"slug\";s:10:\"shortcodes\";s:5:\"count\";i:427;}}', 'off'),
(1252, '_site_transient_update_plugins', 'O:8:\"stdClass\":5:{s:12:\"last_checked\";i:1766934132;s:8:\"response\";a:1:{s:34:\"advanced-custom-fields-pro/acf.php\";O:8:\"stdClass\":11:{s:4:\"slug\";s:26:\"advanced-custom-fields-pro\";s:6:\"plugin\";s:34:\"advanced-custom-fields-pro/acf.php\";s:11:\"new_version\";s:7:\"6.7.0.2\";s:3:\"url\";s:36:\"https://www.advancedcustomfields.com\";s:6:\"tested\";s:3:\"6.9\";s:7:\"package\";s:0:\"\";s:5:\"icons\";a:1:{s:7:\"default\";s:64:\"https://connect.advancedcustomfields.com/assets/icon-256x256.png\";}s:7:\"banners\";a:2:{s:3:\"low\";s:66:\"https://connect.advancedcustomfields.com/assets/banner-772x250.jpg\";s:4:\"high\";s:67:\"https://connect.advancedcustomfields.com/assets/banner-1544x500.jpg\";}s:8:\"requires\";s:3:\"6.2\";s:12:\"requires_php\";s:3:\"7.4\";s:12:\"release_date\";s:8:\"20251211\";}}s:12:\"translations\";a:0:{}s:9:\"no_update\";a:5:{s:30:\"advanced-custom-fields/acf.php\";O:8:\"stdClass\":10:{s:2:\"id\";s:36:\"w.org/plugins/advanced-custom-fields\";s:4:\"slug\";s:22:\"advanced-custom-fields\";s:6:\"plugin\";s:30:\"advanced-custom-fields/acf.php\";s:11:\"new_version\";s:5:\"6.7.0\";s:3:\"url\";s:53:\"https://wordpress.org/plugins/advanced-custom-fields/\";s:7:\"package\";s:71:\"https://downloads.wordpress.org/plugin/advanced-custom-fields.6.7.0.zip\";s:5:\"icons\";a:2:{s:2:\"1x\";s:67:\"https://ps.w.org/advanced-custom-fields/assets/icon.svg?rev=3207824\";s:3:\"svg\";s:67:\"https://ps.w.org/advanced-custom-fields/assets/icon.svg?rev=3207824\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:78:\"https://ps.w.org/advanced-custom-fields/assets/banner-1544x500.jpg?rev=3374528\";s:2:\"1x\";s:77:\"https://ps.w.org/advanced-custom-fields/assets/banner-772x250.jpg?rev=3374528\";}s:11:\"banners_rtl\";a:0:{}s:8:\"requires\";s:3:\"6.2\";}s:19:\"akismet/akismet.php\";O:8:\"stdClass\":10:{s:2:\"id\";s:21:\"w.org/plugins/akismet\";s:4:\"slug\";s:7:\"akismet\";s:6:\"plugin\";s:19:\"akismet/akismet.php\";s:11:\"new_version\";s:3:\"5.6\";s:3:\"url\";s:38:\"https://wordpress.org/plugins/akismet/\";s:7:\"package\";s:54:\"https://downloads.wordpress.org/plugin/akismet.5.6.zip\";s:5:\"icons\";a:2:{s:2:\"2x\";s:60:\"https://ps.w.org/akismet/assets/icon-256x256.png?rev=2818463\";s:2:\"1x\";s:60:\"https://ps.w.org/akismet/assets/icon-128x128.png?rev=2818463\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:63:\"https://ps.w.org/akismet/assets/banner-1544x500.png?rev=2900731\";s:2:\"1x\";s:62:\"https://ps.w.org/akismet/assets/banner-772x250.png?rev=2900731\";}s:11:\"banners_rtl\";a:0:{}s:8:\"requires\";s:3:\"5.8\";}s:25:\"duplicator/duplicator.php\";O:8:\"stdClass\":10:{s:2:\"id\";s:24:\"w.org/plugins/duplicator\";s:4:\"slug\";s:10:\"duplicator\";s:6:\"plugin\";s:25:\"duplicator/duplicator.php\";s:11:\"new_version\";s:6:\"1.5.14\";s:3:\"url\";s:41:\"https://wordpress.org/plugins/duplicator/\";s:7:\"package\";s:60:\"https://downloads.wordpress.org/plugin/duplicator.1.5.14.zip\";s:5:\"icons\";a:2:{s:2:\"2x\";s:63:\"https://ps.w.org/duplicator/assets/icon-256x256.png?rev=2906985\";s:2:\"1x\";s:63:\"https://ps.w.org/duplicator/assets/icon-128x128.png?rev=2906985\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:66:\"https://ps.w.org/duplicator/assets/banner-1544x500.png?rev=2906985\";s:2:\"1x\";s:65:\"https://ps.w.org/duplicator/assets/banner-772x250.png?rev=2906985\";}s:11:\"banners_rtl\";a:0:{}s:8:\"requires\";s:3:\"5.3\";}s:9:\"hello.php\";O:8:\"stdClass\":10:{s:2:\"id\";s:25:\"w.org/plugins/hello-dolly\";s:4:\"slug\";s:11:\"hello-dolly\";s:6:\"plugin\";s:9:\"hello.php\";s:11:\"new_version\";s:5:\"1.7.2\";s:3:\"url\";s:42:\"https://wordpress.org/plugins/hello-dolly/\";s:7:\"package\";s:60:\"https://downloads.wordpress.org/plugin/hello-dolly.1.7.2.zip\";s:5:\"icons\";a:2:{s:2:\"2x\";s:64:\"https://ps.w.org/hello-dolly/assets/icon-256x256.jpg?rev=2052855\";s:2:\"1x\";s:64:\"https://ps.w.org/hello-dolly/assets/icon-128x128.jpg?rev=2052855\";}s:7:\"banners\";a:2:{s:2:\"2x\";s:67:\"https://ps.w.org/hello-dolly/assets/banner-1544x500.jpg?rev=2645582\";s:2:\"1x\";s:66:\"https://ps.w.org/hello-dolly/assets/banner-772x250.jpg?rev=2052855\";}s:11:\"banners_rtl\";a:0:{}s:8:\"requires\";s:3:\"4.6\";}s:39:\"wp-file-manager/file_folder_manager.php\";O:8:\"stdClass\":10:{s:2:\"id\";s:29:\"w.org/plugins/wp-file-manager\";s:4:\"slug\";s:15:\"wp-file-manager\";s:6:\"plugin\";s:39:\"wp-file-manager/file_folder_manager.php\";s:11:\"new_version\";s:5:\"8.0.2\";s:3:\"url\";s:46:\"https://wordpress.org/plugins/wp-file-manager/\";s:7:\"package\";s:58:\"https://downloads.wordpress.org/plugin/wp-file-manager.zip\";s:5:\"icons\";a:1:{s:2:\"1x\";s:68:\"https://ps.w.org/wp-file-manager/assets/icon-128x128.png?rev=2491299\";}s:7:\"banners\";a:1:{s:2:\"1x\";s:70:\"https://ps.w.org/wp-file-manager/assets/banner-772x250.jpg?rev=2491299\";}s:11:\"banners_rtl\";a:0:{}s:8:\"requires\";s:3:\"4.0\";}}s:7:\"checked\";a:6:{s:30:\"advanced-custom-fields/acf.php\";s:5:\"6.7.0\";s:34:\"advanced-custom-fields-pro/acf.php\";s:5:\"6.2.7\";s:19:\"akismet/akismet.php\";s:3:\"5.6\";s:25:\"duplicator/duplicator.php\";s:6:\"1.5.14\";s:9:\"hello.php\";s:5:\"1.7.2\";s:39:\"wp-file-manager/file_folder_manager.php\";s:5:\"8.0.2\";}}', 'off'),
(1253, 'fm_key', '6jm3CKBuvUf2GQyqpZIbXYRAh', 'auto'),
(1254, '_transient_timeout_filemanager_cancel_lk_popup_10', '1769526196', 'off'),
(1255, '_transient_filemanager_cancel_lk_popup_10', 'filemanager_cancel_lk_popup_10', 'off'),
(1256, 'filemanager_email_verified_10', 'yes', 'auto'),
(1257, '_site_transient_update_themes', 'O:8:\"stdClass\":5:{s:12:\"last_checked\";i:1766934296;s:7:\"checked\";a:3:{s:12:\"awesometheme\";s:5:\"1.0.0\";s:16:\"twentytwentyfive\";s:3:\"1.4\";s:16:\"twentytwentyfour\";s:3:\"1.4\";}s:8:\"response\";a:0:{}s:9:\"no_update\";a:2:{s:16:\"twentytwentyfive\";a:6:{s:5:\"theme\";s:16:\"twentytwentyfive\";s:11:\"new_version\";s:3:\"1.4\";s:3:\"url\";s:46:\"https://wordpress.org/themes/twentytwentyfive/\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/theme/twentytwentyfive.1.4.zip\";s:8:\"requires\";s:3:\"6.7\";s:12:\"requires_php\";s:3:\"7.2\";}s:16:\"twentytwentyfour\";a:6:{s:5:\"theme\";s:16:\"twentytwentyfour\";s:11:\"new_version\";s:3:\"1.4\";s:3:\"url\";s:46:\"https://wordpress.org/themes/twentytwentyfour/\";s:7:\"package\";s:62:\"https://downloads.wordpress.org/theme/twentytwentyfour.1.4.zip\";s:8:\"requires\";s:3:\"6.4\";s:12:\"requires_php\";s:3:\"7.0\";}}s:12:\"translations\";a:0:{}}', 'off');

-- --------------------------------------------------------

--
-- Table structure for table `wp_postmeta`
--

CREATE TABLE `wp_postmeta` (
  `meta_id` bigint UNSIGNED NOT NULL,
  `post_id` bigint UNSIGNED NOT NULL DEFAULT '0',
  `meta_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_postmeta`
--

INSERT INTO `wp_postmeta` (`meta_id`, `post_id`, `meta_key`, `meta_value`) VALUES
(10, 9, '_edit_lock', '1765529466:1'),
(14, 9, '_edit_last', '1'),
(15, 9, 'xiomi_price', '120'),
(16, 9, '_xiomi_price', 'field_693aa41a782a7'),
(26, 12, '_edit_last', '1'),
(27, 12, '_edit_lock', '1766926564:1'),
(28, 18, '_edit_last', '1'),
(29, 18, '_edit_lock', '1766845400:1'),
(33, 20, '_wp_attached_file', '2025/12/w_600.avif'),
(34, 20, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:556;s:6:\"height\";i:660;s:4:\"file\";s:18:\"2025/12/w_600.avif\";s:8:\"filesize\";i:62848;s:5:\"sizes\";a:2:{s:6:\"medium\";a:5:{s:4:\"file\";s:18:\"w_600-253x300.avif\";s:5:\"width\";i:253;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/avif\";s:8:\"filesize\";i:13838;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:18:\"w_600-150x150.avif\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/avif\";s:8:\"filesize\";i:5130;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(35, 9, '_thumbnail_id', '20'),
(36, 9, '_acf_changed', '1'),
(37, 9, 'price', '59999'),
(38, 9, '_price', 'field_693aaa07657f3'),
(39, 9, 'brand', 'Asus (ROG Phone, Zenfone)'),
(40, 9, '_brand', 'field_693aaa5e0da1a'),
(41, 9, 'screen_size', '6.78'),
(42, 9, '_screen_size', 'field_693aaab613ab2'),
(43, 9, 'resolution_and_refresh_rate', '2400 x 1080 (FHD+), 185 Hz LTPO AMOLED'),
(44, 9, '_resolution_and_refresh_rate', 'field_693ac1482f80f'),
(45, 9, 'processor', 'Qualcomm Snapdragon 8 Elite'),
(46, 9, '_processor', 'field_693ac1d39cfe6'),
(47, 9, 'ram', '16 GB / 24 GB LPDDR5X'),
(48, 9, '_ram', 'field_693ac1fde740b'),
(49, 9, 'internal_storage', '512 GB / 1 TB UFS 4.0'),
(50, 9, '_internal_storage', 'field_693ac24332999'),
(51, 9, 'main_camera', '50 MP (Sony Lytia 700) + 13 MP (Ultrawide) + 32 MP (Telephoto 3x)'),
(52, 9, '_main_camera', 'field_693ac25598aa6'),
(53, 9, 'front_camera', '32 MP RGBW'),
(54, 9, '_front_camera', 'field_693ac262d0971'),
(55, 9, 'battery', '5800 mAh, 65W HyperCharge'),
(56, 9, '_battery', 'field_693ac2782337e'),
(57, 9, 'operating_system', 'Android 15 (ROG UI)'),
(58, 9, '_operating_system', 'field_693ac28529c5d'),
(59, 9, 'networks_and_connectivity', '5G, Wi-Fi 7, Bluetooth 5.4, NFC, GPS, 3.5mm jack'),
(60, 9, '_networks_and_connectivity', 'field_693ac2b503d64'),
(61, 37, '_wp_page_template', 'page-about.php'),
(62, 38, '_wp_page_template', 'page-delivery.php'),
(63, 39, '_wp_page_template', 'page-contacts.php'),
(64, 40, '_wp_page_template', 'page-cart.php'),
(65, 41, '_wp_page_template', 'page-checkout.php'),
(66, 42, '_wp_page_template', 'page-login.php'),
(67, 43, '_wp_page_template', 'page-privacy.php'),
(68, 48, '_edit_last', '1'),
(69, 48, '_edit_lock', '1765622033:1'),
(70, 48, 'price', '57999'),
(71, 48, '_price', 'field_693aaa07657f3'),
(72, 48, 'brand', 'Samsung'),
(73, 48, '_brand', 'field_693aaa5e0da1a'),
(74, 48, 'screen_size', '6.9'),
(75, 48, '_screen_size', 'field_693aaab613ab2'),
(76, 48, 'resolution_and_refresh_rate', '3120x1440 (QHD+), 120 Гц Dynamic AMOLED 2X (LTPO)'),
(77, 48, '_resolution_and_refresh_rate', 'field_693ac1482f80f'),
(78, 48, 'processor', 'Qualcomm Snapdragon 8 Elite (4.47 ГГц)'),
(79, 48, '_processor', 'field_693ac1d39cfe6'),
(80, 48, 'ram', '12 GB / 16 GB LPDDR5X'),
(81, 48, '_ram', 'field_693ac1fde740b'),
(82, 48, 'internal_storage', '256 GB / 512 GB / 1 TB UFS 4.0'),
(83, 48, '_internal_storage', 'field_693ac24332999'),
(84, 48, 'main_camera', 'Квадрокамера: 200 MP (Ширококутна) + 50 MP (Ультраширококутна) + 50 MP (Перископ-телеоб\'єктив, 5х зум) + 10 MP (Телеоб\'єктив, 3х зум)'),
(85, 48, '_main_camera', 'field_693ac25598aa6'),
(86, 48, 'front_camera', '12 MP, f/2.2'),
(87, 48, '_front_camera', 'field_693ac262d0971'),
(88, 48, 'battery', '5000 mAh, швидка зарядка 45W'),
(89, 48, '_battery', 'field_693ac2782337e'),
(90, 48, 'operating_system', 'Android 15 (One UI 7)'),
(91, 48, '_operating_system', 'field_693ac28529c5d'),
(92, 48, 'networks_and_connectivity', '5G, Wi-Fi 7 (802.11be), Bluetooth 5.4, NFC, GPS, UWB'),
(93, 48, '_networks_and_connectivity', 'field_693ac2b503d64'),
(94, 49, '_wp_attached_file', '2025/12/S25-Ultra-Titanium-Black.webp'),
(95, 49, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:1500;s:6:\"height\";i:1500;s:4:\"file\";s:37:\"2025/12/S25-Ultra-Titanium-Black.webp\";s:8:\"filesize\";i:93222;s:5:\"sizes\";a:6:{s:6:\"medium\";a:5:{s:4:\"file\";s:37:\"S25-Ultra-Titanium-Black-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:7774;}s:5:\"large\";a:5:{s:4:\"file\";s:39:\"S25-Ultra-Titanium-Black-1024x1024.webp\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:32616;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:37:\"S25-Ultra-Titanium-Black-150x150.webp\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:3504;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:37:\"S25-Ultra-Titanium-Black-768x768.webp\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:22746;}s:10:\"phone-card\";a:5:{s:4:\"file\";s:37:\"S25-Ultra-Titanium-Black-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:7774;}s:12:\"phone-single\";a:5:{s:4:\"file\";s:37:\"S25-Ultra-Titanium-Black-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:16414;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(96, 48, '_thumbnail_id', '49'),
(98, 48, 'in_stock', '1'),
(99, 48, '_in_stock', 'field_693bd7ad5fd01'),
(100, 9, 'in_stock', '1'),
(101, 9, '_in_stock', 'field_693bd7ad5fd01'),
(102, 58, '_wp_page_template', 'page-my-account.php'),
(108, 64, '_edit_lock', '1766858916:1'),
(109, 64, '_edit_last', '1'),
(113, 71, '_edit_lock', '1765549768:1'),
(114, 71, '_edit_last', '1'),
(115, 71, 'discount_type', '1'),
(116, 71, '_discount_type', 'field_693c1dfd8013f'),
(117, 71, 'discount_amount', '10'),
(118, 71, '_discount_amount', 'field_693c1e734667b'),
(119, 71, 'minimum_order_amount', '0'),
(120, 71, '_minimum_order_amount', 'field_693c1e8f1ea24'),
(121, 71, 'maximum_usage', '100'),
(122, 71, '_maximum_usage', 'field_693c1eaec84eb'),
(123, 71, 'end_date', '20251231'),
(124, 71, '_end_date', 'field_693c1ec6002e8'),
(125, 71, 'activity', '1'),
(126, 71, '_activity', 'field_693c1eef5184e'),
(127, 73, '_edit_lock', '1765549804:1'),
(128, 73, '_edit_last', '1'),
(132, 71, '_promo_discount_type', 'percent'),
(133, 71, '_promo_discount_value', '10'),
(134, 71, '_promo_min_order', '0'),
(135, 71, '_promo_max_uses', '100'),
(136, 71, '_promo_expiry_date', '2025-12-31'),
(137, 71, '_promo_is_active', '1'),
(159, 73, '_wp_trash_meta_status', 'publish'),
(160, 73, '_wp_trash_meta_time', '1765549951'),
(161, 73, '_wp_desired_post_slug', 'post_type_693c23efc426f'),
(162, 80, '_wp_page_template', 'page-payment.php'),
(163, 81, '_wp_page_template', 'page-payment-result.php'),
(164, 71, '_promo_current_uses', '14'),
(165, 58, '_edit_lock', '1766918996:1'),
(166, 86, '_wp_attached_file', 'woocommerce-placeholder.webp'),
(167, 86, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:1200;s:6:\"height\";i:1200;s:4:\"file\";s:28:\"woocommerce-placeholder.webp\";s:8:\"filesize\";i:9892;s:5:\"sizes\";a:6:{s:6:\"medium\";a:5:{s:4:\"file\";s:36:\"woocommerce-placeholder-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:1362;}s:5:\"large\";a:5:{s:4:\"file\";s:38:\"woocommerce-placeholder-1024x1024.webp\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:6032;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:36:\"woocommerce-placeholder-150x150.webp\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:662;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:36:\"woocommerce-placeholder-768x768.webp\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:4240;}s:10:\"phone-card\";a:5:{s:4:\"file\";s:36:\"woocommerce-placeholder-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:1362;}s:12:\"phone-single\";a:5:{s:4:\"file\";s:36:\"woocommerce-placeholder-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:3162;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(171, 146, '_edit_lock', '1765716644:1'),
(172, 146, '_edit_last', '1'),
(173, 147, '_wp_attached_file', '2025/12/iphone-15-pro-max-nat-tit-01-1600x1600-1.webp'),
(174, 147, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:1600;s:6:\"height\";i:1600;s:4:\"file\";s:53:\"2025/12/iphone-15-pro-max-nat-tit-01-1600x1600-1.webp\";s:8:\"filesize\";i:147166;s:5:\"sizes\";a:7:{s:6:\"medium\";a:5:{s:4:\"file\";s:53:\"iphone-15-pro-max-nat-tit-01-1600x1600-1-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:8438;}s:5:\"large\";a:5:{s:4:\"file\";s:55:\"iphone-15-pro-max-nat-tit-01-1600x1600-1-1024x1024.webp\";s:5:\"width\";i:1024;s:6:\"height\";i:1024;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:69620;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:53:\"iphone-15-pro-max-nat-tit-01-1600x1600-1-150x150.webp\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:2538;}s:12:\"medium_large\";a:5:{s:4:\"file\";s:53:\"iphone-15-pro-max-nat-tit-01-1600x1600-1-768x768.webp\";s:5:\"width\";i:768;s:6:\"height\";i:768;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:46336;}s:9:\"1536x1536\";a:5:{s:4:\"file\";s:55:\"iphone-15-pro-max-nat-tit-01-1600x1600-1-1536x1536.webp\";s:5:\"width\";i:1536;s:6:\"height\";i:1536;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:122128;}s:10:\"phone-card\";a:5:{s:4:\"file\";s:53:\"iphone-15-pro-max-nat-tit-01-1600x1600-1-300x300.webp\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:8438;}s:12:\"phone-single\";a:5:{s:4:\"file\";s:53:\"iphone-15-pro-max-nat-tit-01-1600x1600-1-600x600.webp\";s:5:\"width\";i:600;s:6:\"height\";i:600;s:9:\"mime-type\";s:10:\"image/webp\";s:8:\"filesize\";i:31316;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(175, 146, '_thumbnail_id', '148'),
(176, 146, 'price', '53499'),
(177, 146, '_price', 'field_693aaa07657f3'),
(178, 146, 'brand', 'Apple (iPhone)'),
(179, 146, '_brand', 'field_693aaa5e0da1a'),
(180, 146, 'screen_size', '6.7'),
(181, 146, '_screen_size', 'field_693aaab613ab2'),
(182, 146, 'resolution_and_refresh_rate', '2796x1290, 120 Гц (ProMotion)'),
(183, 146, '_resolution_and_refresh_rate', 'field_693ac1482f80f'),
(184, 146, 'processor', 'Apple A17 Pro'),
(185, 146, '_processor', 'field_693ac1d39cfe6'),
(186, 146, 'ram', '8 ГБ'),
(187, 146, '_ram', 'field_693ac1fde740b'),
(188, 146, 'internal_storage', '256 ГБ'),
(189, 146, '_internal_storage', 'field_693ac24332999'),
(190, 146, 'main_camera', '48 Мп + 12 Мп + 12 Мп (LiDAR)'),
(191, 146, '_main_camera', 'field_693ac25598aa6'),
(192, 146, 'front_camera', '12 Мп (TrueDepth)'),
(193, 146, '_front_camera', 'field_693ac262d0971'),
(194, 146, 'battery', '4441 мАг'),
(195, 146, '_battery', 'field_693ac2782337e'),
(196, 146, 'operating_system', 'iOS 17'),
(197, 146, '_operating_system', 'field_693ac28529c5d'),
(198, 146, 'networks_and_connectivity', '5G, Wi-Fi 6E, Bluetooth 5.3, NFC, GPS, USB-C 3.0'),
(199, 146, '_networks_and_connectivity', 'field_693ac2b503d64'),
(200, 146, 'in_stock', '0'),
(201, 146, '_in_stock', 'field_693bd7ad5fd01'),
(202, 148, '_wp_attached_file', '2025/12/iphone-15-pro-max-nat-tit-01-1600x1600-removebg-preview.png'),
(203, 148, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:500;s:6:\"height\";i:500;s:4:\"file\";s:67:\"2025/12/iphone-15-pro-max-nat-tit-01-1600x1600-removebg-preview.png\";s:8:\"filesize\";i:274010;s:5:\"sizes\";a:3:{s:6:\"medium\";a:5:{s:4:\"file\";s:67:\"iphone-15-pro-max-nat-tit-01-1600x1600-removebg-preview-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:94265;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:67:\"iphone-15-pro-max-nat-tit-01-1600x1600-removebg-preview-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:28142;}s:10:\"phone-card\";a:5:{s:4:\"file\";s:67:\"iphone-15-pro-max-nat-tit-01-1600x1600-removebg-preview-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:94265;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(211, 154, '_edit_lock', '1766339689:1'),
(214, 157, '_wp_attached_file', '2025/12/1111_12_1_1-removebg-preview.png'),
(215, 157, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:434;s:6:\"height\";i:494;s:4:\"file\";s:40:\"2025/12/1111_12_1_1-removebg-preview.png\";s:8:\"filesize\";i:134604;s:5:\"sizes\";a:3:{s:6:\"medium\";a:5:{s:4:\"file\";s:40:\"1111_12_1_1-removebg-preview-264x300.png\";s:5:\"width\";i:264;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:50850;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:40:\"1111_12_1_1-removebg-preview-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:18155;}s:10:\"phone-card\";a:5:{s:4:\"file\";s:40:\"1111_12_1_1-removebg-preview-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:51151;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(243, 158, '_wp_attached_file', '2025/12/6344905338_smartfon-xiaomi-redmi-removebg-preview.png'),
(244, 158, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:434;s:6:\"height\";i:494;s:4:\"file\";s:61:\"2025/12/6344905338_smartfon-xiaomi-redmi-removebg-preview.png\";s:8:\"filesize\";i:146181;s:5:\"sizes\";a:3:{s:6:\"medium\";a:5:{s:4:\"file\";s:61:\"6344905338_smartfon-xiaomi-redmi-removebg-preview-264x300.png\";s:5:\"width\";i:264;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:54777;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:61:\"6344905338_smartfon-xiaomi-redmi-removebg-preview-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:19227;}s:10:\"phone-card\";a:5:{s:4:\"file\";s:61:\"6344905338_smartfon-xiaomi-redmi-removebg-preview-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:55172;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(245, 159, '_wp_attached_file', '2025/12/2539467-removebg-preview.png'),
(246, 159, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:444;s:6:\"height\";i:561;s:4:\"file\";s:36:\"2025/12/2539467-removebg-preview.png\";s:8:\"filesize\";i:222403;s:5:\"sizes\";a:3:{s:6:\"medium\";a:5:{s:4:\"file\";s:36:\"2539467-removebg-preview-237x300.png\";s:5:\"width\";i:237;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:61822;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:36:\"2539467-removebg-preview-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:22345;}s:10:\"phone-card\";a:5:{s:4:\"file\";s:36:\"2539467-removebg-preview-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:70575;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(250, 160, '_edit_lock', '1766822856:1'),
(251, 161, '_edit_lock', '1766822495:1'),
(252, 161, '_edit_last', '1'),
(253, 162, '_wp_attached_file', '2025/12/240313080013965107-removebg-preview.png'),
(254, 162, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:500;s:6:\"height\";i:500;s:4:\"file\";s:47:\"2025/12/240313080013965107-removebg-preview.png\";s:8:\"filesize\";i:222746;s:5:\"sizes\";a:3:{s:6:\"medium\";a:5:{s:4:\"file\";s:47:\"240313080013965107-removebg-preview-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:70886;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:47:\"240313080013965107-removebg-preview-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:20746;}s:10:\"phone-card\";a:5:{s:4:\"file\";s:47:\"240313080013965107-removebg-preview-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:70886;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(255, 161, '_thumbnail_id', '162'),
(256, 161, 'price', '11000'),
(257, 161, '_price', 'field_693aaa07657f3'),
(258, 161, 'brand', 'Vivo'),
(259, 161, '_brand', 'field_693aaa5e0da1a'),
(260, 161, 'screen_size', '6.78'),
(261, 161, '_screen_size', 'field_693aaab613ab2'),
(262, 161, 'resolution_and_refresh_rate', '2800x1260 (1.5K), 120 Гц'),
(263, 161, '_resolution_and_refresh_rate', 'field_693ac1482f80f'),
(264, 161, 'processor', 'Qualcomm Snapdragon 778G 5G'),
(265, 161, '_processor', 'field_693ac1d39cfe6'),
(266, 161, 'ram', '8 ГБ'),
(267, 161, '_ram', 'field_693ac1fde740b'),
(268, 161, 'internal_storage', '256 ГБ'),
(269, 161, '_internal_storage', 'field_693ac24332999'),
(270, 161, 'main_camera', '50 Мп (OIS) + 8 Мп + 2 Мп'),
(271, 161, '_main_camera', 'field_693ac25598aa6'),
(272, 161, 'front_camera', '50 Мп (з автофокусом)'),
(273, 161, '_front_camera', 'field_693ac262d0971'),
(274, 161, 'battery', '4600 мАг (FlashCharge 80 Вт)'),
(275, 161, '_battery', 'field_693ac2782337e'),
(276, 161, 'operating_system', 'Android 13 (Funtouch OS 13)'),
(277, 161, '_operating_system', 'field_693ac28529c5d'),
(278, 161, 'networks_and_connectivity', '5G, Wi-Fi 6, Bluetooth 5.2, NFC'),
(279, 161, '_networks_and_connectivity', 'field_693ac2b503d64'),
(280, 161, 'in_stock', '1'),
(281, 161, '_in_stock', 'field_693bd7ad5fd01'),
(282, 160, '_edit_last', '1'),
(283, 163, '_wp_attached_file', '2025/12/549672712-removebg-preview.png'),
(284, 163, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:577;s:6:\"height\";i:433;s:4:\"file\";s:38:\"2025/12/549672712-removebg-preview.png\";s:8:\"filesize\";i:231510;s:5:\"sizes\";a:3:{s:6:\"medium\";a:5:{s:4:\"file\";s:38:\"549672712-removebg-preview-300x225.png\";s:5:\"width\";i:300;s:6:\"height\";i:225;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:59842;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:38:\"549672712-removebg-preview-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:29609;}s:10:\"phone-card\";a:5:{s:4:\"file\";s:38:\"549672712-removebg-preview-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:95996;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(285, 160, '_thumbnail_id', '163'),
(286, 160, 'price', '12499'),
(287, 160, '_price', 'field_693aaa07657f3'),
(288, 160, 'brand', 'OPPO'),
(289, 160, '_brand', 'field_693aaa5e0da1a'),
(290, 160, 'screen_size', '6.7'),
(291, 160, '_screen_size', 'field_693aaab613ab2'),
(292, 160, 'resolution_and_refresh_rate', '2412x1080 (FHD+), 120 Гц'),
(293, 160, '_resolution_and_refresh_rate', 'field_693ac1482f80f'),
(294, 160, 'processor', 'MediaTek Dimensity 7050'),
(295, 160, '_processor', 'field_693ac1d39cfe6'),
(296, 160, 'ram', '8 ГБ'),
(297, 160, '_ram', 'field_693ac1fde740b'),
(298, 160, 'internal_storage', '256 ГБ'),
(299, 160, '_internal_storage', 'field_693ac24332999'),
(300, 160, 'main_camera', '64 Мп + 8 Мп + 2 Мп'),
(301, 160, '_main_camera', 'field_693ac25598aa6'),
(302, 160, 'front_camera', '32 Мп'),
(303, 160, '_front_camera', 'field_693ac262d0971'),
(304, 160, 'battery', '5000 мАг'),
(305, 160, '_battery', 'field_693ac2782337e'),
(306, 160, 'operating_system', 'Android 14 (ColorOS 14)'),
(307, 160, '_operating_system', 'field_693ac28529c5d'),
(308, 160, 'networks_and_connectivity', '5G, Wi-Fi 6, Bluetooth 5.2, NFC'),
(309, 160, '_networks_and_connectivity', 'field_693ac2b503d64'),
(310, 160, 'in_stock', '1'),
(311, 160, '_in_stock', 'field_693bd7ad5fd01'),
(312, 164, '_edit_lock', '1766823011:1'),
(313, 164, '_edit_last', '1'),
(314, 165, '_wp_attached_file', '2025/12/img_0_60_9784_0_1_E3LuKp-removebg-preview.png'),
(315, 165, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:500;s:6:\"height\";i:500;s:4:\"file\";s:53:\"2025/12/img_0_60_9784_0_1_E3LuKp-removebg-preview.png\";s:8:\"filesize\";i:237146;s:5:\"sizes\";a:3:{s:6:\"medium\";a:5:{s:4:\"file\";s:53:\"img_0_60_9784_0_1_E3LuKp-removebg-preview-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:84066;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:53:\"img_0_60_9784_0_1_E3LuKp-removebg-preview-150x150.png\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:27181;}s:10:\"phone-card\";a:5:{s:4:\"file\";s:53:\"img_0_60_9784_0_1_E3LuKp-removebg-preview-300x300.png\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:9:\"image/png\";s:8:\"filesize\";i:84066;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"0\";s:8:\"keywords\";a:0:{}}}'),
(316, 164, '_thumbnail_id', '165'),
(317, 164, 'price', '15999'),
(318, 164, '_price', 'field_693aaa07657f3'),
(319, 164, 'brand', 'OnePlus'),
(320, 164, '_brand', 'field_693aaa5e0da1a'),
(321, 164, 'screen_size', '6.74'),
(322, 164, '_screen_size', 'field_693aaab613ab2'),
(323, 164, 'resolution_and_refresh_rate', '2772x1240 (1.5K), 120 Гц'),
(324, 164, '_resolution_and_refresh_rate', 'field_693ac1482f80f'),
(325, 164, 'processor', 'MediaTek Dimensity 9000'),
(326, 164, '_processor', 'field_693ac1d39cfe6'),
(327, 164, 'ram', '16 ГБ'),
(328, 164, '_ram', 'field_693ac1fde740b'),
(329, 164, 'internal_storage', '256 ГБ'),
(330, 164, '_internal_storage', 'field_693ac24332999'),
(331, 164, 'main_camera', '50 Мп (Sony IMX890, OIS) + 8 Мп + 2 Мп'),
(332, 164, '_main_camera', 'field_693ac25598aa6'),
(333, 164, 'front_camera', '16 Мп'),
(334, 164, '_front_camera', 'field_693ac262d0971'),
(335, 164, 'battery', '5000 мАг (SuperVOOC 80 Вт)'),
(336, 164, '_battery', 'field_693ac2782337e'),
(337, 164, 'operating_system', 'Android 13 (OxygenOS 13.1)'),
(338, 164, '_operating_system', 'field_693ac28529c5d'),
(339, 164, 'networks_and_connectivity', '5G, Wi-Fi 6, Bluetooth 5.3, NFC, IR Blaster'),
(340, 164, '_networks_and_connectivity', 'field_693ac2b503d64'),
(341, 164, 'in_stock', '1'),
(342, 164, '_in_stock', 'field_693bd7ad5fd01'),
(345, 167, '_edit_lock', '1766823142:1'),
(346, 167, '_edit_last', '1'),
(347, 167, '_promo_discount_type', 'percent'),
(348, 167, '_promo_discount_value', '20'),
(349, 167, '_promo_min_order', '2000'),
(350, 167, '_promo_max_uses', '100'),
(351, 167, '_promo_expiry_date', '2026-01-11'),
(352, 167, '_promo_is_active', '1'),
(356, 168, '_edit_lock', '1766823239:1'),
(357, 168, '_edit_last', '1'),
(358, 168, '_promo_discount_type', 'fixed'),
(359, 168, '_promo_discount_value', '200'),
(360, 168, '_promo_min_order', '1500'),
(361, 168, '_promo_max_uses', '0'),
(362, 168, '_promo_expiry_date', ''),
(363, 168, '_promo_is_active', '1'),
(364, 169, '_edit_lock', '1766823312:1'),
(365, 169, '_edit_last', '1'),
(366, 169, '_promo_discount_type', 'percent'),
(367, 169, '_promo_discount_value', '15'),
(368, 169, '_promo_min_order', '3000'),
(369, 169, '_promo_max_uses', '0'),
(370, 169, '_promo_expiry_date', '2026-01-14'),
(371, 169, '_promo_is_active', '1'),
(372, 170, '_edit_lock', '1766823393:1'),
(373, 170, '_edit_last', '1'),
(374, 170, '_promo_discount_type', 'percent'),
(375, 170, '_promo_discount_value', '50'),
(376, 170, '_promo_min_order', '0'),
(377, 170, '_promo_max_uses', '0'),
(378, 170, '_promo_expiry_date', '2024-11-30'),
(379, 170, '_promo_is_active', '0'),
(380, 43, '_edit_lock', '1766930663:1'),
(383, 174, '_edit_lock', '1766844917:1'),
(384, 176, '_edit_lock', '1766903299:1'),
(385, 176, '_edit_last', '1'),
(386, 177, '_edit_lock', '1766848030:1'),
(387, 178, '_edit_lock', '1766926697:1'),
(388, 178, '_edit_last', '1'),
(389, 189, '_edit_lock', '1766861742:1'),
(390, 189, '_edit_last', '1'),
(391, 37, '_edit_lock', '1766919013:1'),
(392, 202, '_wp_attached_file', '2025/12/img.jpg'),
(393, 202, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:600;s:6:\"height\";i:400;s:4:\"file\";s:15:\"2025/12/img.jpg\";s:8:\"filesize\";i:22135;s:5:\"sizes\";a:3:{s:6:\"medium\";a:5:{s:4:\"file\";s:15:\"img-300x200.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:200;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:8513;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:15:\"img-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:4418;}s:10:\"phone-card\";a:5:{s:4:\"file\";s:15:\"img-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:10447;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"1\";s:8:\"keywords\";a:0:{}}}'),
(394, 37, '_edit_last', '1'),
(395, 37, 'hero_title', 'Про Mobile Store'),
(396, 37, '_hero_title', 'field_695006e9eb6ea'),
(397, 37, 'hero_desc', 'Ми — команда ентузіастів, які обожнюють технології та прагнуть зробити їх доступними для кожного.\r\n\r\nMobile Store працює з 2020 року і за цей час ми допомогли тисячам клієнтів обрати ідеальний смартфон. Ми віримо, що правильний телефон — це не просто гаджет, а помічник у повсякденному житті.'),
(398, 37, '_hero_desc', 'field_69500779e6a57'),
(399, 37, 'hero_image', '202'),
(400, 37, '_hero_image', 'field_6950079293cc8'),
(401, 37, 'stats_list_0_stat_number', '5+'),
(402, 37, '_stats_list_0_stat_number', 'field_6950082d009ef'),
(403, 37, 'stats_list_0_stat_label', 'Років досвіду'),
(404, 37, '_stats_list_0_stat_label', 'field_6950086aab8de'),
(405, 37, 'stats_list_1_stat_number', '10K+'),
(406, 37, '_stats_list_1_stat_number', 'field_6950082d009ef'),
(407, 37, 'stats_list_1_stat_label', 'Задоволених клієнтів'),
(408, 37, '_stats_list_1_stat_label', 'field_6950086aab8de'),
(409, 37, 'stats_list_2_stat_number', '15+'),
(410, 37, '_stats_list_2_stat_number', 'field_6950082d009ef'),
(411, 37, 'stats_list_2_stat_label', 'Брендів у каталозі'),
(412, 37, '_stats_list_2_stat_label', 'field_6950086aab8de'),
(413, 37, 'stats_list_3_stat_number', '24/7'),
(414, 37, '_stats_list_3_stat_number', 'field_6950082d009ef'),
(415, 37, 'stats_list_3_stat_label', 'Підтримка клієнтів'),
(416, 37, '_stats_list_3_stat_label', 'field_6950086aab8de'),
(417, 37, 'stats_list', '4'),
(418, 37, '_stats_list', 'field_695007c2d389c'),
(419, 37, 'values_list', '3'),
(420, 37, '_values_list', 'field_695008949efc2'),
(421, 203, 'hero_title', 'Про Mobile Store'),
(422, 203, '_hero_title', 'field_695006e9eb6ea'),
(423, 203, 'hero_desc', 'Ми — команда ентузіастів, які обожнюють технології та прагнуть зробити їх доступними для кожного.\r\n\r\nMobile Store працює з 2020 року і за цей час ми допомогли тисячам клієнтів обрати ідеальний смартфон. Ми віримо, що правильний телефон — це не просто гаджет, а помічник у повсякденному житті.'),
(424, 203, '_hero_desc', 'field_69500779e6a57'),
(425, 203, 'hero_image', '202'),
(426, 203, '_hero_image', 'field_6950079293cc8'),
(427, 203, 'stats_list_0_stat_number', '5+'),
(428, 203, '_stats_list_0_stat_number', 'field_6950082d009ef'),
(429, 203, 'stats_list_0_stat_label', 'Років досвіду'),
(430, 203, '_stats_list_0_stat_label', 'field_6950086aab8de'),
(431, 203, 'stats_list_1_stat_number', '10K+'),
(432, 203, '_stats_list_1_stat_number', 'field_6950082d009ef'),
(433, 203, 'stats_list_1_stat_label', 'Задоволених клієнтів'),
(434, 203, '_stats_list_1_stat_label', 'field_6950086aab8de'),
(435, 203, 'stats_list_2_stat_number', '15+'),
(436, 203, '_stats_list_2_stat_number', 'field_6950082d009ef'),
(437, 203, 'stats_list_2_stat_label', 'Брендів у каталозі'),
(438, 203, '_stats_list_2_stat_label', 'field_6950086aab8de'),
(439, 203, 'stats_list_3_stat_number', '24/7'),
(440, 203, '_stats_list_3_stat_number', 'field_6950082d009ef'),
(441, 203, 'stats_list_3_stat_label', 'Підтримка клієнтів'),
(442, 203, '_stats_list_3_stat_label', 'field_6950086aab8de'),
(443, 203, 'stats_list', '4'),
(444, 203, '_stats_list', 'field_695007c2d389c'),
(445, 203, 'values_list', ''),
(446, 203, '_values_list', 'field_695008949efc2'),
(447, 37, 'values_list_0_val_icon', 'bi-shield-check'),
(448, 37, '_values_list_0_val_icon', 'field_695008ae9efc3'),
(449, 37, 'values_list_0_val_title', 'Якість'),
(450, 37, '_values_list_0_val_title', 'field_695008cd9efc4'),
(451, 37, 'values_list_0_val_desc', 'Продаємо тільки оригінальну продукцію з офіційною гарантією від виробника.'),
(452, 37, '_values_list_0_val_desc', 'field_695008de9efc5'),
(453, 37, 'values_list_1_val_icon', 'bi-heart'),
(454, 37, '_values_list_1_val_icon', 'field_695008ae9efc3'),
(455, 37, 'values_list_1_val_title', 'Турбота'),
(456, 37, '_values_list_1_val_title', 'field_695008cd9efc4'),
(457, 37, 'values_list_1_val_desc', 'Індивідуальний підхід до кожного клієнта та допомога у виборі найкращого рішення.'),
(458, 37, '_values_list_1_val_desc', 'field_695008de9efc5'),
(459, 37, 'values_list_2_val_icon', 'bi-lightning-charge'),
(460, 37, '_values_list_2_val_icon', 'field_695008ae9efc3'),
(461, 37, 'values_list_2_val_title', 'Швидкість'),
(462, 37, '_values_list_2_val_title', 'field_695008cd9efc4'),
(463, 37, 'values_list_2_val_desc', 'Швидка обробка замовлень та доставка по всій Україні за 1-2 дні.'),
(464, 37, '_values_list_2_val_desc', 'field_695008de9efc5'),
(465, 204, 'hero_title', 'Про Mobile Store'),
(466, 204, '_hero_title', 'field_695006e9eb6ea'),
(467, 204, 'hero_desc', 'Ми — команда ентузіастів, які обожнюють технології та прагнуть зробити їх доступними для кожного.\r\n\r\nMobile Store працює з 2020 року і за цей час ми допомогли тисячам клієнтів обрати ідеальний смартфон. Ми віримо, що правильний телефон — це не просто гаджет, а помічник у повсякденному житті.'),
(468, 204, '_hero_desc', 'field_69500779e6a57'),
(469, 204, 'hero_image', '202'),
(470, 204, '_hero_image', 'field_6950079293cc8'),
(471, 204, 'stats_list_0_stat_number', '5+'),
(472, 204, '_stats_list_0_stat_number', 'field_6950082d009ef'),
(473, 204, 'stats_list_0_stat_label', 'Років досвіду'),
(474, 204, '_stats_list_0_stat_label', 'field_6950086aab8de'),
(475, 204, 'stats_list_1_stat_number', '10K+'),
(476, 204, '_stats_list_1_stat_number', 'field_6950082d009ef'),
(477, 204, 'stats_list_1_stat_label', 'Задоволених клієнтів'),
(478, 204, '_stats_list_1_stat_label', 'field_6950086aab8de'),
(479, 204, 'stats_list_2_stat_number', '15+'),
(480, 204, '_stats_list_2_stat_number', 'field_6950082d009ef'),
(481, 204, 'stats_list_2_stat_label', 'Брендів у каталозі'),
(482, 204, '_stats_list_2_stat_label', 'field_6950086aab8de'),
(483, 204, 'stats_list_3_stat_number', '24/7'),
(484, 204, '_stats_list_3_stat_number', 'field_6950082d009ef'),
(485, 204, 'stats_list_3_stat_label', 'Підтримка клієнтів'),
(486, 204, '_stats_list_3_stat_label', 'field_6950086aab8de'),
(487, 204, 'stats_list', '4'),
(488, 204, '_stats_list', 'field_695007c2d389c'),
(489, 204, 'values_list', '3'),
(490, 204, '_values_list', 'field_695008949efc2'),
(491, 204, 'values_list_0_val_icon', 'bi-shield-check'),
(492, 204, '_values_list_0_val_icon', 'field_695008ae9efc3'),
(493, 204, 'values_list_0_val_title', 'Якість'),
(494, 204, '_values_list_0_val_title', 'field_695008cd9efc4'),
(495, 204, 'values_list_0_val_desc', 'Продаємо тільки оригінальну продукцію з офіційною гарантією від виробника.'),
(496, 204, '_values_list_0_val_desc', 'field_695008de9efc5'),
(497, 204, 'values_list_1_val_icon', 'bi-heart'),
(498, 204, '_values_list_1_val_icon', 'field_695008ae9efc3'),
(499, 204, 'values_list_1_val_title', 'Турбота'),
(500, 204, '_values_list_1_val_title', 'field_695008cd9efc4'),
(501, 204, 'values_list_1_val_desc', 'Індивідуальний підхід до кожного клієнта та допомога у виборі найкращого рішення.'),
(502, 204, '_values_list_1_val_desc', 'field_695008de9efc5'),
(503, 204, 'values_list_2_val_icon', 'bi-lightning-charge'),
(504, 204, '_values_list_2_val_icon', 'field_695008ae9efc3'),
(505, 204, 'values_list_2_val_title', 'Швидкість'),
(506, 204, '_values_list_2_val_title', 'field_695008cd9efc4'),
(507, 204, 'values_list_2_val_desc', 'Швидка обробка замовлень та доставка по всій Україні за 1-2 дні.'),
(508, 204, '_values_list_2_val_desc', 'field_695008de9efc5'),
(512, 205, '_edit_lock', '1766856772:1'),
(513, 205, '_edit_last', '1'),
(517, 220, '_edit_lock', '1766934182:10'),
(518, 220, '_edit_last', '1'),
(519, 220, '_wp_page_template', 'default'),
(520, 222, '_wp_attached_file', '2025/12/photo-1511707171634-5f897ff02aa9.jpg'),
(521, 222, '_wp_attachment_metadata', 'a:6:{s:5:\"width\";i:500;s:6:\"height\";i:500;s:4:\"file\";s:44:\"2025/12/photo-1511707171634-5f897ff02aa9.jpg\";s:8:\"filesize\";i:37644;s:5:\"sizes\";a:3:{s:6:\"medium\";a:5:{s:4:\"file\";s:44:\"photo-1511707171634-5f897ff02aa9-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:15512;}s:9:\"thumbnail\";a:5:{s:4:\"file\";s:44:\"photo-1511707171634-5f897ff02aa9-150x150.jpg\";s:5:\"width\";i:150;s:6:\"height\";i:150;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:5505;}s:10:\"phone-card\";a:5:{s:4:\"file\";s:44:\"photo-1511707171634-5f897ff02aa9-300x300.jpg\";s:5:\"width\";i:300;s:6:\"height\";i:300;s:9:\"mime-type\";s:10:\"image/jpeg\";s:8:\"filesize\";i:15512;}}s:10:\"image_meta\";a:12:{s:8:\"aperture\";s:1:\"0\";s:6:\"credit\";s:0:\"\";s:6:\"camera\";s:0:\"\";s:7:\"caption\";s:0:\"\";s:17:\"created_timestamp\";s:1:\"0\";s:9:\"copyright\";s:0:\"\";s:12:\"focal_length\";s:1:\"0\";s:3:\"iso\";s:1:\"0\";s:13:\"shutter_speed\";s:1:\"0\";s:5:\"title\";s:0:\"\";s:11:\"orientation\";s:1:\"1\";s:8:\"keywords\";a:0:{}}}'),
(522, 220, 'home_hero_title', 'Mobile Store'),
(523, 220, '_home_hero_title', 'field_69501184daa36'),
(524, 220, 'home_hero_desc', 'Обери свій ідеальний смартфон з нашого каталогу. Тільки оригінальні товари з офіційною гарантією!'),
(525, 220, '_home_hero_desc', 'field_695012669c92b'),
(526, 220, 'home_hero_image', '222'),
(527, 220, '_home_hero_image', 'field_695012869c92c'),
(528, 220, 'home_features_0_feature_icon', 'bi-truck'),
(529, 220, '_home_features_0_feature_icon', 'field_6950131701c7f'),
(530, 220, 'home_features_0_feature_title', 'Безкоштовна доставка'),
(531, 220, '_home_features_0_feature_title', 'field_6950132901c80'),
(532, 220, 'home_features_0_feature_subtitle', 'По всій Україні'),
(533, 220, '_home_features_0_feature_subtitle', 'field_6950133d01c81'),
(534, 220, 'home_features_1_feature_icon', 'bi-shield-check'),
(535, 220, '_home_features_1_feature_icon', 'field_6950131701c7f'),
(536, 220, 'home_features_1_feature_title', 'Гарантія 12 місяців'),
(537, 220, '_home_features_1_feature_title', 'field_6950132901c80'),
(538, 220, 'home_features_1_feature_subtitle', 'Офіційна гарантія'),
(539, 220, '_home_features_1_feature_subtitle', 'field_6950133d01c81'),
(540, 220, 'home_features_2_feature_icon', 'bi-credit-card'),
(541, 220, '_home_features_2_feature_icon', 'field_6950131701c7f'),
(542, 220, 'home_features_2_feature_title', 'Зручна оплата'),
(543, 220, '_home_features_2_feature_title', 'field_6950132901c80'),
(544, 220, 'home_features_2_feature_subtitle', 'Карткою або накладений'),
(545, 220, '_home_features_2_feature_subtitle', 'field_6950133d01c81'),
(546, 220, 'home_features_3_feature_icon', 'bi-arrow-repeat'),
(547, 220, '_home_features_3_feature_icon', 'field_6950131701c7f'),
(548, 220, 'home_features_3_feature_title', '14 днів на повернення'),
(549, 220, '_home_features_3_feature_title', 'field_6950132901c80'),
(550, 220, 'home_features_3_feature_subtitle', 'Без зайвих питань'),
(551, 220, '_home_features_3_feature_subtitle', 'field_6950133d01c81'),
(552, 220, 'home_features', '4'),
(553, 220, '_home_features', 'field_695012ee01c7e'),
(554, 220, 'home_latest_title', 'Новинки'),
(555, 220, '_home_latest_title', 'field_695013e2514fa'),
(556, 220, 'home_why_us_0_why_icon', 'bi-award'),
(557, 220, '_home_why_us_0_why_icon', 'field_695014346b812'),
(558, 220, 'home_why_us_0_why_title', 'Тільки оригінал'),
(559, 220, '_home_why_us_0_why_title', 'field_695014436b813'),
(560, 220, 'home_why_us_0_why_desc', 'Ми працюємо напряму з офіційними дистриб\'юторами та гарантуємо оригінальність кожного товару.'),
(561, 220, '_home_why_us_0_why_desc', 'field_6950145c6b814'),
(562, 220, 'home_why_us_1_why_icon', 'bi-headset'),
(563, 220, '_home_why_us_1_why_icon', 'field_695014346b812'),
(564, 220, 'home_why_us_1_why_title', 'Експертна підтримка'),
(565, 220, '_home_why_us_1_why_title', 'field_695014436b813'),
(566, 220, 'home_why_us_1_why_desc', 'Наші консультанти допоможуть вам обрати ідеальний смартфон під ваші потреби та бюджет.'),
(567, 220, '_home_why_us_1_why_desc', 'field_6950145c6b814'),
(568, 220, 'home_why_us_2_why_icon', 'bi-cash-coin'),
(569, 220, '_home_why_us_2_why_icon', 'field_695014346b812'),
(570, 220, 'home_why_us_2_why_title', 'Найкращі ціни'),
(571, 220, '_home_why_us_2_why_title', 'field_695014436b813'),
(572, 220, 'home_why_us_2_why_desc', 'Постійний моніторинг цін конкурентів дозволяє нам пропонувати найвигідніші умови.'),
(573, 220, '_home_why_us_2_why_desc', 'field_6950145c6b814'),
(574, 220, 'home_why_us', '3'),
(575, 220, '_home_why_us', 'field_695014156b811'),
(576, 220, 'newsletter_title', 'Підпишіться на новини'),
(577, 220, '_newsletter_title', 'field_6950147380cec'),
(578, 220, 'newsletter_desc', 'Отримуйте інформацію про новинки та ексклюзивні пропозиції першими!'),
(579, 220, '_newsletter_desc', 'field_695014a180ced'),
(580, 223, 'home_hero_title', 'Mobile Store'),
(581, 223, '_home_hero_title', 'field_69501184daa36'),
(582, 223, 'home_hero_desc', 'Обери свій ідеальний смартфон з нашого каталогу. Тільки оригінальні товари з офіційною гарантією!'),
(583, 223, '_home_hero_desc', 'field_695012669c92b'),
(584, 223, 'home_hero_image', '222'),
(585, 223, '_home_hero_image', 'field_695012869c92c'),
(586, 223, 'home_features_0_feature_icon', 'bi-truck'),
(587, 223, '_home_features_0_feature_icon', 'field_6950131701c7f'),
(588, 223, 'home_features_0_feature_title', 'Безкоштовна доставка'),
(589, 223, '_home_features_0_feature_title', 'field_6950132901c80'),
(590, 223, 'home_features_0_feature_subtitle', 'По всій Україні'),
(591, 223, '_home_features_0_feature_subtitle', 'field_6950133d01c81'),
(592, 223, 'home_features_1_feature_icon', 'bi-shield-check'),
(593, 223, '_home_features_1_feature_icon', 'field_6950131701c7f'),
(594, 223, 'home_features_1_feature_title', 'Гарантія 12 місяців'),
(595, 223, '_home_features_1_feature_title', 'field_6950132901c80'),
(596, 223, 'home_features_1_feature_subtitle', 'Офіційна гарантія'),
(597, 223, '_home_features_1_feature_subtitle', 'field_6950133d01c81'),
(598, 223, 'home_features_2_feature_icon', 'bi-credit-card'),
(599, 223, '_home_features_2_feature_icon', 'field_6950131701c7f'),
(600, 223, 'home_features_2_feature_title', 'Зручна оплата'),
(601, 223, '_home_features_2_feature_title', 'field_6950132901c80'),
(602, 223, 'home_features_2_feature_subtitle', 'Карткою або накладений'),
(603, 223, '_home_features_2_feature_subtitle', 'field_6950133d01c81'),
(604, 223, 'home_features_3_feature_icon', 'bi-arrow-repeat'),
(605, 223, '_home_features_3_feature_icon', 'field_6950131701c7f'),
(606, 223, 'home_features_3_feature_title', '14 днів на повернення'),
(607, 223, '_home_features_3_feature_title', 'field_6950132901c80'),
(608, 223, 'home_features_3_feature_subtitle', 'Без зайвих питань'),
(609, 223, '_home_features_3_feature_subtitle', 'field_6950133d01c81'),
(610, 223, 'home_features', '4'),
(611, 223, '_home_features', 'field_695012ee01c7e'),
(612, 223, 'home_latest_title', 'Новинки'),
(613, 223, '_home_latest_title', 'field_695013e2514fa'),
(614, 223, 'home_why_us_0_why_icon', 'bi-award'),
(615, 223, '_home_why_us_0_why_icon', 'field_695014346b812'),
(616, 223, 'home_why_us_0_why_title', 'Тільки оригінал'),
(617, 223, '_home_why_us_0_why_title', 'field_695014436b813'),
(618, 223, 'home_why_us_0_why_desc', 'Ми працюємо напряму з офіційними дистриб\'юторами та гарантуємо оригінальність кожного товару.'),
(619, 223, '_home_why_us_0_why_desc', 'field_6950145c6b814'),
(620, 223, 'home_why_us_1_why_icon', 'bi-headset'),
(621, 223, '_home_why_us_1_why_icon', 'field_695014346b812'),
(622, 223, 'home_why_us_1_why_title', 'Експертна підтримка'),
(623, 223, '_home_why_us_1_why_title', 'field_695014436b813'),
(624, 223, 'home_why_us_1_why_desc', 'Наші консультанти допоможуть вам обрати ідеальний смартфон під ваші потреби та бюджет.'),
(625, 223, '_home_why_us_1_why_desc', 'field_6950145c6b814'),
(626, 223, 'home_why_us_2_why_icon', 'bi-cash-coin'),
(627, 223, '_home_why_us_2_why_icon', 'field_695014346b812'),
(628, 223, 'home_why_us_2_why_title', 'Найкращі ціни'),
(629, 223, '_home_why_us_2_why_title', 'field_695014436b813'),
(630, 223, 'home_why_us_2_why_desc', 'Постійний моніторинг цін конкурентів дозволяє нам пропонувати найвигідніші умови.'),
(631, 223, '_home_why_us_2_why_desc', 'field_6950145c6b814'),
(632, 223, 'home_why_us', '3'),
(633, 223, '_home_why_us', 'field_695014156b811'),
(634, 223, 'newsletter_title', 'Підпишіться на новини'),
(635, 223, '_newsletter_title', 'field_6950147380cec'),
(636, 223, 'newsletter_desc', 'Отримуйте інформацію про новинки та ексклюзивні пропозиції першими!'),
(637, 223, '_newsletter_desc', 'field_695014a180ced'),
(638, 224, 'home_hero_title', 'Mobile Store'),
(639, 224, '_home_hero_title', 'field_69501184daa36'),
(640, 224, 'home_hero_desc', 'Ваш надійний партнер у світі мобільних технологій. Ми пропонуємо найкращі смартфони за найкращими цінами.'),
(641, 224, '_home_hero_desc', 'field_695012669c92b'),
(642, 224, 'home_hero_image', '222'),
(643, 224, '_home_hero_image', 'field_695012869c92c'),
(644, 224, 'home_features_0_feature_icon', 'bi-truck'),
(645, 224, '_home_features_0_feature_icon', 'field_6950131701c7f'),
(646, 224, 'home_features_0_feature_title', 'Безкоштовна доставка'),
(647, 224, '_home_features_0_feature_title', 'field_6950132901c80'),
(648, 224, 'home_features_0_feature_subtitle', 'По всій Україні'),
(649, 224, '_home_features_0_feature_subtitle', 'field_6950133d01c81'),
(650, 224, 'home_features_1_feature_icon', 'bi-shield-check'),
(651, 224, '_home_features_1_feature_icon', 'field_6950131701c7f'),
(652, 224, 'home_features_1_feature_title', 'Гарантія 12 місяців'),
(653, 224, '_home_features_1_feature_title', 'field_6950132901c80'),
(654, 224, 'home_features_1_feature_subtitle', 'Офіційна гарантія'),
(655, 224, '_home_features_1_feature_subtitle', 'field_6950133d01c81'),
(656, 224, 'home_features_2_feature_icon', 'bi-credit-card'),
(657, 224, '_home_features_2_feature_icon', 'field_6950131701c7f'),
(658, 224, 'home_features_2_feature_title', 'Зручна оплата'),
(659, 224, '_home_features_2_feature_title', 'field_6950132901c80'),
(660, 224, 'home_features_2_feature_subtitle', 'Карткою або накладений'),
(661, 224, '_home_features_2_feature_subtitle', 'field_6950133d01c81'),
(662, 224, 'home_features_3_feature_icon', 'bi-arrow-repeat'),
(663, 224, '_home_features_3_feature_icon', 'field_6950131701c7f'),
(664, 224, 'home_features_3_feature_title', '14 днів на повернення'),
(665, 224, '_home_features_3_feature_title', 'field_6950132901c80'),
(666, 224, 'home_features_3_feature_subtitle', 'Без зайвих питань'),
(667, 224, '_home_features_3_feature_subtitle', 'field_6950133d01c81'),
(668, 224, 'home_features', '4'),
(669, 224, '_home_features', 'field_695012ee01c7e'),
(670, 224, 'home_latest_title', 'Новинки'),
(671, 224, '_home_latest_title', 'field_695013e2514fa'),
(672, 224, 'home_why_us_0_why_icon', 'bi-award'),
(673, 224, '_home_why_us_0_why_icon', 'field_695014346b812'),
(674, 224, 'home_why_us_0_why_title', 'Тільки оригінал'),
(675, 224, '_home_why_us_0_why_title', 'field_695014436b813'),
(676, 224, 'home_why_us_0_why_desc', 'Ми працюємо напряму з офіційними дистриб\'юторами та гарантуємо оригінальність кожного товару.'),
(677, 224, '_home_why_us_0_why_desc', 'field_6950145c6b814'),
(678, 224, 'home_why_us_1_why_icon', 'bi-headset'),
(679, 224, '_home_why_us_1_why_icon', 'field_695014346b812'),
(680, 224, 'home_why_us_1_why_title', 'Експертна підтримка'),
(681, 224, '_home_why_us_1_why_title', 'field_695014436b813'),
(682, 224, 'home_why_us_1_why_desc', 'Наші консультанти допоможуть вам обрати ідеальний смартфон під ваші потреби та бюджет.'),
(683, 224, '_home_why_us_1_why_desc', 'field_6950145c6b814'),
(684, 224, 'home_why_us_2_why_icon', 'bi-cash-coin'),
(685, 224, '_home_why_us_2_why_icon', 'field_695014346b812'),
(686, 224, 'home_why_us_2_why_title', 'Найкращі ціни'),
(687, 224, '_home_why_us_2_why_title', 'field_695014436b813'),
(688, 224, 'home_why_us_2_why_desc', 'Постійний моніторинг цін конкурентів дозволяє нам пропонувати найвигідніші умови.'),
(689, 224, '_home_why_us_2_why_desc', 'field_6950145c6b814'),
(690, 224, 'home_why_us', '3'),
(691, 224, '_home_why_us', 'field_695014156b811'),
(692, 224, 'newsletter_title', 'Підпишіться на новини'),
(693, 224, '_newsletter_title', 'field_6950147380cec'),
(694, 224, 'newsletter_desc', 'Отримуйте інформацію про новинки та ексклюзивні пропозиції першими!'),
(695, 224, '_newsletter_desc', 'field_695014a180ced'),
(696, 225, 'home_hero_title', 'Mobile Store'),
(697, 225, '_home_hero_title', 'field_69501184daa36'),
(698, 225, 'home_hero_desc', 'Обери свій ідеальний смартфон з нашого каталогу. Тільки оригінальні товари з офіційною гарантією!'),
(699, 225, '_home_hero_desc', 'field_695012669c92b'),
(700, 225, 'home_hero_image', '222'),
(701, 225, '_home_hero_image', 'field_695012869c92c'),
(702, 225, 'home_features_0_feature_icon', 'bi-truck'),
(703, 225, '_home_features_0_feature_icon', 'field_6950131701c7f'),
(704, 225, 'home_features_0_feature_title', 'Безкоштовна доставка'),
(705, 225, '_home_features_0_feature_title', 'field_6950132901c80'),
(706, 225, 'home_features_0_feature_subtitle', 'По всій Україні'),
(707, 225, '_home_features_0_feature_subtitle', 'field_6950133d01c81'),
(708, 225, 'home_features_1_feature_icon', 'bi-shield-check'),
(709, 225, '_home_features_1_feature_icon', 'field_6950131701c7f'),
(710, 225, 'home_features_1_feature_title', 'Гарантія 12 місяців'),
(711, 225, '_home_features_1_feature_title', 'field_6950132901c80'),
(712, 225, 'home_features_1_feature_subtitle', 'Офіційна гарантія'),
(713, 225, '_home_features_1_feature_subtitle', 'field_6950133d01c81'),
(714, 225, 'home_features_2_feature_icon', 'bi-credit-card'),
(715, 225, '_home_features_2_feature_icon', 'field_6950131701c7f'),
(716, 225, 'home_features_2_feature_title', 'Зручна оплата'),
(717, 225, '_home_features_2_feature_title', 'field_6950132901c80'),
(718, 225, 'home_features_2_feature_subtitle', 'Карткою або накладений'),
(719, 225, '_home_features_2_feature_subtitle', 'field_6950133d01c81'),
(720, 225, 'home_features_3_feature_icon', 'bi-arrow-repeat'),
(721, 225, '_home_features_3_feature_icon', 'field_6950131701c7f'),
(722, 225, 'home_features_3_feature_title', '14 днів на повернення'),
(723, 225, '_home_features_3_feature_title', 'field_6950132901c80'),
(724, 225, 'home_features_3_feature_subtitle', 'Без зайвих питань'),
(725, 225, '_home_features_3_feature_subtitle', 'field_6950133d01c81'),
(726, 225, 'home_features', '4'),
(727, 225, '_home_features', 'field_695012ee01c7e'),
(728, 225, 'home_latest_title', 'Новинки'),
(729, 225, '_home_latest_title', 'field_695013e2514fa'),
(730, 225, 'home_why_us_0_why_icon', 'bi-award'),
(731, 225, '_home_why_us_0_why_icon', 'field_695014346b812'),
(732, 225, 'home_why_us_0_why_title', 'Тільки оригінал');
INSERT INTO `wp_postmeta` (`meta_id`, `post_id`, `meta_key`, `meta_value`) VALUES
(733, 225, '_home_why_us_0_why_title', 'field_695014436b813'),
(734, 225, 'home_why_us_0_why_desc', 'Ми працюємо напряму з офіційними дистриб\'юторами та гарантуємо оригінальність кожного товару.'),
(735, 225, '_home_why_us_0_why_desc', 'field_6950145c6b814'),
(736, 225, 'home_why_us_1_why_icon', 'bi-headset'),
(737, 225, '_home_why_us_1_why_icon', 'field_695014346b812'),
(738, 225, 'home_why_us_1_why_title', 'Експертна підтримка'),
(739, 225, '_home_why_us_1_why_title', 'field_695014436b813'),
(740, 225, 'home_why_us_1_why_desc', 'Наші консультанти допоможуть вам обрати ідеальний смартфон під ваші потреби та бюджет.'),
(741, 225, '_home_why_us_1_why_desc', 'field_6950145c6b814'),
(742, 225, 'home_why_us_2_why_icon', 'bi-cash-coin'),
(743, 225, '_home_why_us_2_why_icon', 'field_695014346b812'),
(744, 225, 'home_why_us_2_why_title', 'Найкращі ціни'),
(745, 225, '_home_why_us_2_why_title', 'field_695014436b813'),
(746, 225, 'home_why_us_2_why_desc', 'Постійний моніторинг цін конкурентів дозволяє нам пропонувати найвигідніші умови.'),
(747, 225, '_home_why_us_2_why_desc', 'field_6950145c6b814'),
(748, 225, 'home_why_us', '3'),
(749, 225, '_home_why_us', 'field_695014156b811'),
(750, 225, 'newsletter_title', 'Підпишіться на новини'),
(751, 225, '_newsletter_title', 'field_6950147380cec'),
(752, 225, 'newsletter_desc', 'Отримуйте інформацію про новинки та ексклюзивні пропозиції першими!'),
(753, 225, '_newsletter_desc', 'field_695014a180ced'),
(755, 40, '_edit_lock', '1766918983:1'),
(756, 226, '_edit_lock', '1766859640:1'),
(757, 226, '_edit_last', '1'),
(758, 38, '_edit_lock', '1766918974:1'),
(759, 38, '_edit_last', '1'),
(760, 38, 'delivery_title', 'Доставка та оплата'),
(761, 38, '_delivery_title', 'field_6950213e201f9'),
(762, 38, 'delivery_subtitle', 'Ми прагнемо зробити процес покупки максимально зручним для вас'),
(763, 38, '_delivery_subtitle', 'field_695021ed3a6a5'),
(764, 38, 'delivery_methods_0_method_icon', 'bi-box-seam'),
(765, 38, '_delivery_methods_0_method_icon', 'field_6950222b4611a'),
(766, 38, 'delivery_methods_0_method_name', 'Нова Пошта'),
(767, 38, '_delivery_methods_0_method_name', 'field_695022440c543'),
(768, 38, 'delivery_methods_0_method_desc', 'Доставка у відділення або поштомат'),
(769, 38, '_delivery_methods_0_method_desc', 'field_695022550c544'),
(770, 38, 'delivery_methods_0_method_details', '1-2 дні по Україні\r\nБезкоштовна доставка'),
(771, 38, '_delivery_methods_0_method_details', 'field_6950226e0c545'),
(772, 38, 'delivery_methods_1_method_icon', 'bi-person-walking'),
(773, 38, '_delivery_methods_1_method_icon', 'field_6950222b4611a'),
(774, 38, 'delivery_methods_1_method_name', 'Кур\'єрська доставка'),
(775, 38, '_delivery_methods_1_method_name', 'field_695022440c543'),
(776, 38, 'delivery_methods_1_method_desc', 'Нова Пошта кур\'єр до дверей'),
(777, 38, '_delivery_methods_1_method_desc', 'field_695022550c544'),
(778, 38, 'delivery_methods_1_method_details', '1-2 дні по Україні\r\nБезкоштовна доставка'),
(779, 38, '_delivery_methods_1_method_details', 'field_6950226e0c545'),
(780, 38, 'delivery_methods_2_method_icon', 'bi-envelope'),
(781, 38, '_delivery_methods_2_method_icon', 'field_6950222b4611a'),
(782, 38, 'delivery_methods_2_method_name', 'Укрпошта'),
(783, 38, '_delivery_methods_2_method_name', 'field_695022440c543'),
(784, 38, 'delivery_methods_2_method_desc', 'Доставка у поштове відділення'),
(785, 38, '_delivery_methods_2_method_desc', 'field_695022550c544'),
(786, 38, 'delivery_methods_2_method_details', '3-5 днів по Україні\r\nБезкоштовна доставка'),
(787, 38, '_delivery_methods_2_method_details', 'field_6950226e0c545'),
(788, 38, 'delivery_methods_3_method_icon', 'bi-shop'),
(789, 38, '_delivery_methods_3_method_icon', 'field_6950222b4611a'),
(790, 38, 'delivery_methods_3_method_name', 'Самовивіз'),
(791, 38, '_delivery_methods_3_method_name', 'field_695022440c543'),
(792, 38, 'delivery_methods_3_method_desc', 'З нашого магазину в Полтаві'),
(793, 38, '_delivery_methods_3_method_desc', 'field_695022550c544'),
(794, 38, 'delivery_methods_3_method_details', 'Безкоштовно\r\nм. Полтава, вул. Юліана Матвійчука'),
(795, 38, '_delivery_methods_3_method_details', 'field_6950226e0c545'),
(796, 38, 'delivery_methods', '4'),
(797, 38, '_delivery_methods', 'field_6950220a46119'),
(798, 38, 'payment_methods_0_pay_icon', 'bi-cash-coin'),
(799, 38, '_payment_methods_0_pay_icon', 'field_695022cdc3e2c'),
(800, 38, 'payment_methods_0_pay_name', 'Накладений платіж'),
(801, 38, '_payment_methods_0_pay_name', 'field_695022dec3e2d'),
(802, 38, 'payment_methods_0_pay_desc', 'Оплата при отриманні на пошті'),
(803, 38, '_payment_methods_0_pay_desc', 'field_695022eec3e2e'),
(804, 38, 'payment_methods_0_pay_details', 'Готівкою або карткою\r\nКомісія Нової Пошти: 2% + 20 грн'),
(805, 38, '_payment_methods_0_pay_details', 'field_6950230ac3e2f'),
(806, 38, 'payment_methods_1_pay_icon', 'bi-credit-card-2-front'),
(807, 38, '_payment_methods_1_pay_icon', 'field_695022cdc3e2c'),
(808, 38, 'payment_methods_1_pay_name', 'Оплата карткою'),
(809, 38, '_payment_methods_1_pay_name', 'field_695022dec3e2d'),
(810, 38, 'payment_methods_1_pay_desc', 'Visa / MasterCard онлайн'),
(811, 38, '_payment_methods_1_pay_desc', 'field_695022eec3e2e'),
(812, 38, 'payment_methods_1_pay_details', 'Без комісії\r\nМиттєве підтвердження\r\nЗахищений платіж'),
(813, 38, '_payment_methods_1_pay_details', 'field_6950230ac3e2f'),
(814, 38, 'payment_methods_2_pay_icon', 'bi-wallet2'),
(815, 38, '_payment_methods_2_pay_icon', 'field_695022cdc3e2c'),
(816, 38, 'payment_methods_2_pay_name', 'LiqPay'),
(817, 38, '_payment_methods_2_pay_name', 'field_695022dec3e2d'),
(818, 38, 'payment_methods_2_pay_desc', 'Оплата через сервіс LiqPay від ПриватБанку'),
(819, 38, '_payment_methods_2_pay_desc', 'field_695022eec3e2e'),
(820, 38, 'payment_methods_2_pay_details', 'Без комісії\r\nGoogle Pay / Apple Pay'),
(821, 38, '_payment_methods_2_pay_details', 'field_6950230ac3e2f'),
(822, 38, 'payment_methods_3_pay_icon', 'bi-shield-check'),
(823, 38, '_payment_methods_3_pay_icon', 'field_695022cdc3e2c'),
(824, 38, 'payment_methods_3_pay_name', 'Безпечні покупки'),
(825, 38, '_payment_methods_3_pay_name', 'field_695022dec3e2d'),
(826, 38, 'payment_methods_3_pay_desc', 'Ваша безпека — наш пріоритет'),
(827, 38, '_payment_methods_3_pay_desc', 'field_695022eec3e2e'),
(828, 38, 'payment_methods_3_pay_details', 'Офіційна гарантія на всі товари\r\nТільки оригінальна продукція'),
(829, 38, '_payment_methods_3_pay_details', 'field_6950230ac3e2f'),
(830, 38, 'payment_methods', '4'),
(831, 38, '_payment_methods', 'field_695022b6c3e2b'),
(832, 38, 'faq_list', '3'),
(833, 38, '_faq_list', 'field_6950232982a29'),
(834, 242, 'delivery_title', 'Доставка та оплата'),
(835, 242, '_delivery_title', 'field_6950213e201f9'),
(836, 242, 'delivery_subtitle', 'Ми прагнемо зробити процес покупки максимально зручним для вас'),
(837, 242, '_delivery_subtitle', 'field_695021ed3a6a5'),
(838, 242, 'delivery_methods_0_method_icon', 'bi-box-seam'),
(839, 242, '_delivery_methods_0_method_icon', 'field_6950222b4611a'),
(840, 242, 'delivery_methods_0_method_name', 'Нова Пошта'),
(841, 242, '_delivery_methods_0_method_name', 'field_695022440c543'),
(842, 242, 'delivery_methods_0_method_desc', 'Доставка у відділення або поштомат'),
(843, 242, '_delivery_methods_0_method_desc', 'field_695022550c544'),
(844, 242, 'delivery_methods_0_method_details', '1-2 дні по Україні\r\nБезкоштовна доставка'),
(845, 242, '_delivery_methods_0_method_details', 'field_6950226e0c545'),
(846, 242, 'delivery_methods_1_method_icon', 'bi-person-walking'),
(847, 242, '_delivery_methods_1_method_icon', 'field_6950222b4611a'),
(848, 242, 'delivery_methods_1_method_name', 'Кур\'єрська доставка'),
(849, 242, '_delivery_methods_1_method_name', 'field_695022440c543'),
(850, 242, 'delivery_methods_1_method_desc', 'Нова Пошта кур\'єр до дверей'),
(851, 242, '_delivery_methods_1_method_desc', 'field_695022550c544'),
(852, 242, 'delivery_methods_1_method_details', '1-2 дні по Україні\r\nБезкоштовна доставка'),
(853, 242, '_delivery_methods_1_method_details', 'field_6950226e0c545'),
(854, 242, 'delivery_methods_2_method_icon', 'bi-envelope'),
(855, 242, '_delivery_methods_2_method_icon', 'field_6950222b4611a'),
(856, 242, 'delivery_methods_2_method_name', 'Укрпошта'),
(857, 242, '_delivery_methods_2_method_name', 'field_695022440c543'),
(858, 242, 'delivery_methods_2_method_desc', 'Доставка у поштове відділення'),
(859, 242, '_delivery_methods_2_method_desc', 'field_695022550c544'),
(860, 242, 'delivery_methods_2_method_details', '3-5 днів по Україні\r\nБезкоштовна доставка'),
(861, 242, '_delivery_methods_2_method_details', 'field_6950226e0c545'),
(862, 242, 'delivery_methods_3_method_icon', 'bi-shop'),
(863, 242, '_delivery_methods_3_method_icon', 'field_6950222b4611a'),
(864, 242, 'delivery_methods_3_method_name', 'Самовивіз'),
(865, 242, '_delivery_methods_3_method_name', 'field_695022440c543'),
(866, 242, 'delivery_methods_3_method_desc', 'З нашого магазину в Полтаві'),
(867, 242, '_delivery_methods_3_method_desc', 'field_695022550c544'),
(868, 242, 'delivery_methods_3_method_details', 'Безкоштовно\r\nм. Полтава, вул. Юліана Матвійчука'),
(869, 242, '_delivery_methods_3_method_details', 'field_6950226e0c545'),
(870, 242, 'delivery_methods', '4'),
(871, 242, '_delivery_methods', 'field_6950220a46119'),
(872, 242, 'payment_methods_0_pay_icon', 'bi-cash-coin'),
(873, 242, '_payment_methods_0_pay_icon', 'field_695022cdc3e2c'),
(874, 242, 'payment_methods_0_pay_name', 'Накладений платіж'),
(875, 242, '_payment_methods_0_pay_name', 'field_695022dec3e2d'),
(876, 242, 'payment_methods_0_pay_desc', 'Оплата при отриманні на пошті'),
(877, 242, '_payment_methods_0_pay_desc', 'field_695022eec3e2e'),
(878, 242, 'payment_methods_0_pay_details', 'Готівкою або карткою\r\nКомісія Нової Пошти: 2% + 20 грн'),
(879, 242, '_payment_methods_0_pay_details', 'field_6950230ac3e2f'),
(880, 242, 'payment_methods_1_pay_icon', 'bi-credit-card-2-front'),
(881, 242, '_payment_methods_1_pay_icon', 'field_695022cdc3e2c'),
(882, 242, 'payment_methods_1_pay_name', 'Оплата карткою'),
(883, 242, '_payment_methods_1_pay_name', 'field_695022dec3e2d'),
(884, 242, 'payment_methods_1_pay_desc', 'Visa / MasterCard онлайн'),
(885, 242, '_payment_methods_1_pay_desc', 'field_695022eec3e2e'),
(886, 242, 'payment_methods_1_pay_details', 'Без комісії\r\nМиттєве підтвердження\r\nЗахищений платіж'),
(887, 242, '_payment_methods_1_pay_details', 'field_6950230ac3e2f'),
(888, 242, 'payment_methods_2_pay_icon', 'bi-wallet2'),
(889, 242, '_payment_methods_2_pay_icon', 'field_695022cdc3e2c'),
(890, 242, 'payment_methods_2_pay_name', 'LiqPay'),
(891, 242, '_payment_methods_2_pay_name', 'field_695022dec3e2d'),
(892, 242, 'payment_methods_2_pay_desc', 'Оплата через сервіс LiqPay від ПриватБанку'),
(893, 242, '_payment_methods_2_pay_desc', 'field_695022eec3e2e'),
(894, 242, 'payment_methods_2_pay_details', 'Без комісії\r\nGoogle Pay / Apple Pay'),
(895, 242, '_payment_methods_2_pay_details', 'field_6950230ac3e2f'),
(896, 242, 'payment_methods_3_pay_icon', 'bi-shield-check'),
(897, 242, '_payment_methods_3_pay_icon', 'field_695022cdc3e2c'),
(898, 242, 'payment_methods_3_pay_name', 'Безпечні покупки'),
(899, 242, '_payment_methods_3_pay_name', 'field_695022dec3e2d'),
(900, 242, 'payment_methods_3_pay_desc', 'Ваша безпека — наш пріоритет'),
(901, 242, '_payment_methods_3_pay_desc', 'field_695022eec3e2e'),
(902, 242, 'payment_methods_3_pay_details', 'Офіційна гарантія на всі товари\r\nТільки оригінальна продукція'),
(903, 242, '_payment_methods_3_pay_details', 'field_6950230ac3e2f'),
(904, 242, 'payment_methods', '4'),
(905, 242, '_payment_methods', 'field_695022b6c3e2b'),
(906, 242, 'faq_list', ''),
(907, 242, '_faq_list', 'field_6950232982a29'),
(908, 38, 'faq_list_0_faq_question', 'Як швидко доставляють замовлення?'),
(909, 38, '_faq_list_0_faq_question', 'field_6950234282a2a'),
(910, 38, 'faq_list_0_faq_answer', 'Стандартна доставка Новою Поштою займає 1-2 робочі дні. Замовлення, оформлені до 14:00, відправляємо того ж дня.'),
(911, 38, '_faq_list_0_faq_answer', 'field_6950235582a2b'),
(912, 38, 'faq_list_1_faq_question', 'Чи можна оглянути товар перед оплатою?'),
(913, 38, '_faq_list_1_faq_question', 'field_6950234282a2a'),
(914, 38, 'faq_list_1_faq_answer', 'Так, при виборі накладеного платежу ви можете оглянути та перевірити товар на пошті перед оплатою.'),
(915, 38, '_faq_list_1_faq_answer', 'field_6950235582a2b'),
(916, 38, 'faq_list_2_faq_question', 'Чи є гарантія на товари?'),
(917, 38, '_faq_list_2_faq_question', 'field_6950234282a2a'),
(918, 38, 'faq_list_2_faq_answer', 'Всі товари мають офіційну гарантію від виробника — 12 місяців. Додатково ми надаємо 14 днів на повернення або обмін.'),
(919, 38, '_faq_list_2_faq_answer', 'field_6950235582a2b'),
(920, 243, 'delivery_title', 'Доставка та оплата'),
(921, 243, '_delivery_title', 'field_6950213e201f9'),
(922, 243, 'delivery_subtitle', 'Ми прагнемо зробити процес покупки максимально зручним для вас'),
(923, 243, '_delivery_subtitle', 'field_695021ed3a6a5'),
(924, 243, 'delivery_methods_0_method_icon', 'bi-box-seam'),
(925, 243, '_delivery_methods_0_method_icon', 'field_6950222b4611a'),
(926, 243, 'delivery_methods_0_method_name', 'Нова Пошта'),
(927, 243, '_delivery_methods_0_method_name', 'field_695022440c543'),
(928, 243, 'delivery_methods_0_method_desc', 'Доставка у відділення або поштомат'),
(929, 243, '_delivery_methods_0_method_desc', 'field_695022550c544'),
(930, 243, 'delivery_methods_0_method_details', '1-2 дні по Україні\r\nБезкоштовна доставка'),
(931, 243, '_delivery_methods_0_method_details', 'field_6950226e0c545'),
(932, 243, 'delivery_methods_1_method_icon', 'bi-person-walking'),
(933, 243, '_delivery_methods_1_method_icon', 'field_6950222b4611a'),
(934, 243, 'delivery_methods_1_method_name', 'Кур\'єрська доставка'),
(935, 243, '_delivery_methods_1_method_name', 'field_695022440c543'),
(936, 243, 'delivery_methods_1_method_desc', 'Нова Пошта кур\'єр до дверей'),
(937, 243, '_delivery_methods_1_method_desc', 'field_695022550c544'),
(938, 243, 'delivery_methods_1_method_details', '1-2 дні по Україні\r\nБезкоштовна доставка'),
(939, 243, '_delivery_methods_1_method_details', 'field_6950226e0c545'),
(940, 243, 'delivery_methods_2_method_icon', 'bi-envelope'),
(941, 243, '_delivery_methods_2_method_icon', 'field_6950222b4611a'),
(942, 243, 'delivery_methods_2_method_name', 'Укрпошта'),
(943, 243, '_delivery_methods_2_method_name', 'field_695022440c543'),
(944, 243, 'delivery_methods_2_method_desc', 'Доставка у поштове відділення'),
(945, 243, '_delivery_methods_2_method_desc', 'field_695022550c544'),
(946, 243, 'delivery_methods_2_method_details', '3-5 днів по Україні\r\nБезкоштовна доставка'),
(947, 243, '_delivery_methods_2_method_details', 'field_6950226e0c545'),
(948, 243, 'delivery_methods_3_method_icon', 'bi-shop'),
(949, 243, '_delivery_methods_3_method_icon', 'field_6950222b4611a'),
(950, 243, 'delivery_methods_3_method_name', 'Самовивіз'),
(951, 243, '_delivery_methods_3_method_name', 'field_695022440c543'),
(952, 243, 'delivery_methods_3_method_desc', 'З нашого магазину в Полтаві'),
(953, 243, '_delivery_methods_3_method_desc', 'field_695022550c544'),
(954, 243, 'delivery_methods_3_method_details', 'Безкоштовно\r\nм. Полтава, вул. Юліана Матвійчука'),
(955, 243, '_delivery_methods_3_method_details', 'field_6950226e0c545'),
(956, 243, 'delivery_methods', '4'),
(957, 243, '_delivery_methods', 'field_6950220a46119'),
(958, 243, 'payment_methods_0_pay_icon', 'bi-cash-coin'),
(959, 243, '_payment_methods_0_pay_icon', 'field_695022cdc3e2c'),
(960, 243, 'payment_methods_0_pay_name', 'Накладений платіж'),
(961, 243, '_payment_methods_0_pay_name', 'field_695022dec3e2d'),
(962, 243, 'payment_methods_0_pay_desc', 'Оплата при отриманні на пошті'),
(963, 243, '_payment_methods_0_pay_desc', 'field_695022eec3e2e'),
(964, 243, 'payment_methods_0_pay_details', 'Готівкою або карткою\r\nКомісія Нової Пошти: 2% + 20 грн'),
(965, 243, '_payment_methods_0_pay_details', 'field_6950230ac3e2f'),
(966, 243, 'payment_methods_1_pay_icon', 'bi-credit-card-2-front'),
(967, 243, '_payment_methods_1_pay_icon', 'field_695022cdc3e2c'),
(968, 243, 'payment_methods_1_pay_name', 'Оплата карткою'),
(969, 243, '_payment_methods_1_pay_name', 'field_695022dec3e2d'),
(970, 243, 'payment_methods_1_pay_desc', 'Visa / MasterCard онлайн'),
(971, 243, '_payment_methods_1_pay_desc', 'field_695022eec3e2e'),
(972, 243, 'payment_methods_1_pay_details', 'Без комісії\r\nМиттєве підтвердження\r\nЗахищений платіж'),
(973, 243, '_payment_methods_1_pay_details', 'field_6950230ac3e2f'),
(974, 243, 'payment_methods_2_pay_icon', 'bi-wallet2'),
(975, 243, '_payment_methods_2_pay_icon', 'field_695022cdc3e2c'),
(976, 243, 'payment_methods_2_pay_name', 'LiqPay'),
(977, 243, '_payment_methods_2_pay_name', 'field_695022dec3e2d'),
(978, 243, 'payment_methods_2_pay_desc', 'Оплата через сервіс LiqPay від ПриватБанку'),
(979, 243, '_payment_methods_2_pay_desc', 'field_695022eec3e2e'),
(980, 243, 'payment_methods_2_pay_details', 'Без комісії\r\nGoogle Pay / Apple Pay'),
(981, 243, '_payment_methods_2_pay_details', 'field_6950230ac3e2f'),
(982, 243, 'payment_methods_3_pay_icon', 'bi-shield-check'),
(983, 243, '_payment_methods_3_pay_icon', 'field_695022cdc3e2c'),
(984, 243, 'payment_methods_3_pay_name', 'Безпечні покупки'),
(985, 243, '_payment_methods_3_pay_name', 'field_695022dec3e2d'),
(986, 243, 'payment_methods_3_pay_desc', 'Ваша безпека — наш пріоритет'),
(987, 243, '_payment_methods_3_pay_desc', 'field_695022eec3e2e'),
(988, 243, 'payment_methods_3_pay_details', 'Офіційна гарантія на всі товари\r\nТільки оригінальна продукція'),
(989, 243, '_payment_methods_3_pay_details', 'field_6950230ac3e2f'),
(990, 243, 'payment_methods', '4'),
(991, 243, '_payment_methods', 'field_695022b6c3e2b'),
(992, 243, 'faq_list', '3'),
(993, 243, '_faq_list', 'field_6950232982a29'),
(994, 243, 'faq_list_0_faq_question', 'Як швидко доставляють замовлення?'),
(995, 243, '_faq_list_0_faq_question', 'field_6950234282a2a'),
(996, 243, 'faq_list_0_faq_answer', 'Стандартна доставка Новою Поштою займає 1-2 робочі дні. Замовлення, оформлені до 14:00, відправляємо того ж дня.'),
(997, 243, '_faq_list_0_faq_answer', 'field_6950235582a2b'),
(998, 243, 'faq_list_1_faq_question', 'Чи можна оглянути товар перед оплатою?'),
(999, 243, '_faq_list_1_faq_question', 'field_6950234282a2a'),
(1000, 243, 'faq_list_1_faq_answer', 'Так, при виборі накладеного платежу ви можете оглянути та перевірити товар на пошті перед оплатою.'),
(1001, 243, '_faq_list_1_faq_answer', 'field_6950235582a2b'),
(1002, 243, 'faq_list_2_faq_question', 'Чи є гарантія на товари?'),
(1003, 243, '_faq_list_2_faq_question', 'field_6950234282a2a'),
(1004, 243, 'faq_list_2_faq_answer', 'Всі товари мають офіційну гарантію від виробника — 12 місяців. Додатково ми надаємо 14 днів на повернення або обмін.'),
(1005, 243, '_faq_list_2_faq_answer', 'field_6950235582a2b'),
(1006, 244, '_edit_lock', '1766861361:1'),
(1007, 244, '_edit_last', '1'),
(1008, 39, '_edit_lock', '1766918978:1'),
(1009, 39, '_edit_last', '1'),
(1010, 39, 'contacts_title', 'Зв\'яжіться з нами'),
(1011, 39, '_contacts_title', 'field_695026b73d856'),
(1012, 39, 'contacts_subtitle', 'Маєте питання? Ми завжди раді допомогти!'),
(1013, 39, '_contacts_subtitle', 'field_695026ed3d857'),
(1014, 39, 'contacts_address', 'м. Полтава, вул. Юліана Матвійчука'),
(1015, 39, '_contacts_address', 'field_695027053d858'),
(1016, 39, 'contacts_schedule', 'Пн-Нд: 9:00 - 21:00'),
(1017, 39, '_contacts_schedule', 'field_6950271a3d859'),
(1018, 39, 'contacts_socials_0_soc_icon', 'bi-facebook'),
(1019, 39, '_contacts_socials_0_soc_icon', 'field_6950274e3d85b'),
(1020, 39, 'contacts_socials_0_soc_url', 'https://facebook.com'),
(1021, 39, '_contacts_socials_0_soc_url', 'field_6950275d3d85c'),
(1022, 39, 'contacts_socials_1_soc_icon', 'bi-instagram'),
(1023, 39, '_contacts_socials_1_soc_icon', 'field_6950274e3d85b'),
(1024, 39, 'contacts_socials_1_soc_url', 'https://instagram.com'),
(1025, 39, '_contacts_socials_1_soc_url', 'field_6950275d3d85c'),
(1026, 39, 'contacts_socials_2_soc_icon', 'bi-telegram'),
(1027, 39, '_contacts_socials_2_soc_icon', 'field_6950274e3d85b'),
(1028, 39, 'contacts_socials_2_soc_url', 'https://telegram.org'),
(1029, 39, '_contacts_socials_2_soc_url', 'field_6950275d3d85c'),
(1030, 39, 'contacts_socials_3_soc_icon', 'bi-youtube'),
(1031, 39, '_contacts_socials_3_soc_icon', 'field_6950274e3d85b'),
(1032, 39, 'contacts_socials_3_soc_url', 'https://youtube.com'),
(1033, 39, '_contacts_socials_3_soc_url', 'field_6950275d3d85c'),
(1034, 39, 'contacts_socials', '4'),
(1035, 39, '_contacts_socials', 'field_695027333d85a'),
(1036, 39, 'contacts_map_code', '<iframe src=\"https://www.google.com/maps/embed?pb=!1m14!1m8!1m3!1d1997.0906669531707!2d34.542128!3d49.589238!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x40d82f577ce5d57f%3A0xb8f1c2b07fd187a4!2sYuliana%20Matviichuka%20St%2C%20Poltava%2C%20Poltavs&#39;ka%20oblast%2C%20Ukraine%2C%2036000!5e1!3m2!1sen!2sus!4v1766861112201!5m2!1sen!2sus\" width=\"600\" height=\"450\" style=\"border:0;\" allowfullscreen=\"\" loading=\"lazy\" referrerpolicy=\"no-referrer-when-downgrade\"></iframe>'),
(1037, 39, '_contacts_map_code', 'field_6950278ea5d96'),
(1038, 253, 'contacts_title', 'Зв\'яжіться з нами'),
(1039, 253, '_contacts_title', 'field_695026b73d856'),
(1040, 253, 'contacts_subtitle', 'Маєте питання? Ми завжди раді допомогти!'),
(1041, 253, '_contacts_subtitle', 'field_695026ed3d857'),
(1042, 253, 'contacts_address', 'м. Полтава, вул. Юліана Матвійчука'),
(1043, 253, '_contacts_address', 'field_695027053d858'),
(1044, 253, 'contacts_schedule', 'Пн-Нд: 9:00 - 21:00'),
(1045, 253, '_contacts_schedule', 'field_6950271a3d859'),
(1046, 253, 'contacts_socials_0_soc_icon', 'bi-facebook'),
(1047, 253, '_contacts_socials_0_soc_icon', 'field_6950274e3d85b'),
(1048, 253, 'contacts_socials_0_soc_url', 'https://facebook.com'),
(1049, 253, '_contacts_socials_0_soc_url', 'field_6950275d3d85c'),
(1050, 253, 'contacts_socials_1_soc_icon', 'bi-instagram'),
(1051, 253, '_contacts_socials_1_soc_icon', 'field_6950274e3d85b'),
(1052, 253, 'contacts_socials_1_soc_url', 'https://instagram.com'),
(1053, 253, '_contacts_socials_1_soc_url', 'field_6950275d3d85c'),
(1054, 253, 'contacts_socials_2_soc_icon', 'bi-telegram'),
(1055, 253, '_contacts_socials_2_soc_icon', 'field_6950274e3d85b'),
(1056, 253, 'contacts_socials_2_soc_url', 'https://telegram.org'),
(1057, 253, '_contacts_socials_2_soc_url', 'field_6950275d3d85c'),
(1058, 253, 'contacts_socials_3_soc_icon', 'bi-youtube'),
(1059, 253, '_contacts_socials_3_soc_icon', 'field_6950274e3d85b'),
(1060, 253, 'contacts_socials_3_soc_url', 'https://youtube.com'),
(1061, 253, '_contacts_socials_3_soc_url', 'field_6950275d3d85c'),
(1062, 253, 'contacts_socials', '4'),
(1063, 253, '_contacts_socials', 'field_695027333d85a'),
(1064, 253, 'contacts_map_code', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d2585.343068696803!2d34.54877737658514!3d49.58963297144026!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x40d82f9392237893%3A0x629543c726354452!2z0LLRg9C70LjRhtGPINCu0LvRltCw0L3QsCDQnNCw0YLQstGW0LnRh9GD0LrQsCwg0J_QvtC70YLQsNCy0LAsINCf0L7Qu9GC0LDQstGB0YzQutCwINC-0LHQu9Cw0YHRgtGMLCAzNjAwMA!5e0!3m2!1suk!2sua!4v1709999999999!5m2!1suk!2sua\" width=\"100%\" height=\"450\" style=\"border:0;\" allowfullscreen=\"\" loading=\"lazy'),
(1065, 253, '_contacts_map_code', 'field_6950278ea5d96'),
(1066, 254, 'contacts_title', 'Зв\'яжіться з нами'),
(1067, 254, '_contacts_title', 'field_695026b73d856'),
(1068, 254, 'contacts_subtitle', 'Маєте питання? Ми завжди раді допомогти!'),
(1069, 254, '_contacts_subtitle', 'field_695026ed3d857'),
(1070, 254, 'contacts_address', 'м. Полтава, вул. Юліана Матвійчука'),
(1071, 254, '_contacts_address', 'field_695027053d858'),
(1072, 254, 'contacts_schedule', 'Пн-Нд: 9:00 - 21:00'),
(1073, 254, '_contacts_schedule', 'field_6950271a3d859'),
(1074, 254, 'contacts_socials_0_soc_icon', 'bi-facebook'),
(1075, 254, '_contacts_socials_0_soc_icon', 'field_6950274e3d85b'),
(1076, 254, 'contacts_socials_0_soc_url', 'https://facebook.com'),
(1077, 254, '_contacts_socials_0_soc_url', 'field_6950275d3d85c'),
(1078, 254, 'contacts_socials_1_soc_icon', 'bi-instagram'),
(1079, 254, '_contacts_socials_1_soc_icon', 'field_6950274e3d85b'),
(1080, 254, 'contacts_socials_1_soc_url', 'https://instagram.com'),
(1081, 254, '_contacts_socials_1_soc_url', 'field_6950275d3d85c'),
(1082, 254, 'contacts_socials_2_soc_icon', 'bi-telegram'),
(1083, 254, '_contacts_socials_2_soc_icon', 'field_6950274e3d85b'),
(1084, 254, 'contacts_socials_2_soc_url', 'https://telegram.org'),
(1085, 254, '_contacts_socials_2_soc_url', 'field_6950275d3d85c'),
(1086, 254, 'contacts_socials_3_soc_icon', 'bi-youtube'),
(1087, 254, '_contacts_socials_3_soc_icon', 'field_6950274e3d85b'),
(1088, 254, 'contacts_socials_3_soc_url', 'https://youtube.com'),
(1089, 254, '_contacts_socials_3_soc_url', 'field_6950275d3d85c'),
(1090, 254, 'contacts_socials', '4'),
(1091, 254, '_contacts_socials', 'field_695027333d85a'),
(1092, 254, 'contacts_map_code', '<iframe src=\"https://www.google.com/maps/embed?pb=!1m14!1m8!1m3!1d1997.0906669531707!2d34.542128!3d49.589238!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x40d82f577ce5d57f%3A0xb8f1c2b07fd187a4!2sYuliana%20Matviichuka%20St%2C%20Poltava%2C%20Poltavs&#39;ka%20oblast%2C%20Ukraine%2C%2036000!5e1!3m2!1sen!2sus!4v1766861112201!5m2!1sen!2sus\" width=\"600\" height=\"450\" style=\"border:0;\" allowfullscreen=\"\" loading=\"lazy\" referrerpolicy=\"no-referrer-when-downgrade\"></iframe>'),
(1093, 254, '_contacts_map_code', 'field_6950278ea5d96'),
(1094, 256, '_edit_lock', '1766905153:1'),
(1095, 256, '_edit_last', '1'),
(1096, 58, '_edit_last', '1'),
(1097, 58, 'menu_title_dashboard', 'Панель керування'),
(1098, 58, '_menu_title_dashboard', 'field_6950d178d747d'),
(1099, 58, 'menu_title_profile', 'Мій профіль'),
(1100, 58, '_menu_title_profile', 'field_6950d1f323aeb'),
(1101, 58, 'menu_title_orders', 'Мої замовлення'),
(1102, 58, '_menu_title_orders', 'field_6950d20323aec'),
(1103, 58, 'menu_title_wishlist', 'Список бажань'),
(1104, 58, '_menu_title_wishlist', 'field_6950d21623aed'),
(1105, 58, 'menu_title_security', 'Безпека'),
(1106, 58, '_menu_title_security', 'field_6950d22223aee'),
(1107, 58, 'dashboard_welcome_text', 'Це ваш особистий кабінет, де ви можете керувати своїм профілем, переглядати замовлення та налаштування.'),
(1108, 58, '_dashboard_welcome_text', 'field_6950d24022215'),
(1109, 58, 'msg_no_orders_title', 'Замовлень поки немає'),
(1110, 58, '_msg_no_orders_title', 'field_6950d24f22216'),
(1111, 58, 'msg_no_orders_text', 'Коли ви зробите замовлення, воно з\'явиться тут'),
(1112, 58, '_msg_no_orders_text', 'field_6950d25f22217'),
(1113, 58, 'msg_wishlist_empty_title', 'Список бажань порожній'),
(1114, 58, '_msg_wishlist_empty_title', 'field_6950d26e22218'),
(1115, 58, 'msg_wishlist_empty_text', 'Додавайте товари до списку бажань натискаючи на ❤️'),
(1116, 58, '_msg_wishlist_empty_text', 'field_6950d28022219'),
(1117, 267, 'menu_title_dashboard', 'Панель керування'),
(1118, 267, '_menu_title_dashboard', 'field_6950d178d747d'),
(1119, 267, 'menu_title_profile', 'Мій профіль'),
(1120, 267, '_menu_title_profile', 'field_6950d1f323aeb'),
(1121, 267, 'menu_title_orders', 'Мої замовлення'),
(1122, 267, '_menu_title_orders', 'field_6950d20323aec'),
(1123, 267, 'menu_title_wishlist', 'Список бажань'),
(1124, 267, '_menu_title_wishlist', 'field_6950d21623aed'),
(1125, 267, 'menu_title_security', 'Безпека'),
(1126, 267, '_menu_title_security', 'field_6950d22223aee'),
(1127, 267, 'dashboard_welcome_text', 'Це ваш особистий кабінет, де ви можете керувати своїм профілем, переглядати замовлення та налаштування.'),
(1128, 267, '_dashboard_welcome_text', 'field_6950d24022215'),
(1129, 267, 'msg_no_orders_title', 'Замовлень поки немає'),
(1130, 267, '_msg_no_orders_title', 'field_6950d24f22216'),
(1131, 267, 'msg_no_orders_text', 'Коли ви зробите замовлення, воно з\'явиться тут'),
(1132, 267, '_msg_no_orders_text', 'field_6950d25f22217'),
(1133, 267, 'msg_wishlist_empty_title', 'Список бажань порожній'),
(1134, 267, '_msg_wishlist_empty_title', 'field_6950d26e22218'),
(1135, 267, 'msg_wishlist_empty_text', 'Додавайте товари до списку бажань натискаючи на ❤️'),
(1136, 267, '_msg_wishlist_empty_text', 'field_6950d28022219'),
(1137, 268, 'menu_title_dashboard', 'Панель керування'),
(1138, 268, '_menu_title_dashboard', 'field_6950d178d747d'),
(1139, 268, 'menu_title_profile', 'Профіль'),
(1140, 268, '_menu_title_profile', 'field_6950d1f323aeb'),
(1141, 268, 'menu_title_orders', 'Замовлення'),
(1142, 268, '_menu_title_orders', 'field_6950d20323aec'),
(1143, 268, 'menu_title_wishlist', 'Список бажань'),
(1144, 268, '_menu_title_wishlist', 'field_6950d21623aed'),
(1145, 268, 'menu_title_security', 'Безпека'),
(1146, 268, '_menu_title_security', 'field_6950d22223aee'),
(1147, 268, 'dashboard_welcome_text', 'Це ваш особистий кабінет, де ви можете керувати своїм профілем, переглядати замовлення та налаштування.'),
(1148, 268, '_dashboard_welcome_text', 'field_6950d24022215'),
(1149, 268, 'msg_no_orders_title', 'Замовлень поки немає'),
(1150, 268, '_msg_no_orders_title', 'field_6950d24f22216'),
(1151, 268, 'msg_no_orders_text', 'Коли ви зробите замовлення, воно з\'явиться тут'),
(1152, 268, '_msg_no_orders_text', 'field_6950d25f22217'),
(1153, 268, 'msg_wishlist_empty_title', 'Список бажань порожній'),
(1154, 268, '_msg_wishlist_empty_title', 'field_6950d26e22218'),
(1155, 268, 'msg_wishlist_empty_text', 'Додавайте товари до списку бажань натискаючи на ❤️'),
(1156, 268, '_msg_wishlist_empty_text', 'field_6950d28022219'),
(1157, 269, 'menu_title_dashboard', 'Панель керування'),
(1158, 269, '_menu_title_dashboard', 'field_6950d178d747d'),
(1159, 269, 'menu_title_profile', 'Мій профіль'),
(1160, 269, '_menu_title_profile', 'field_6950d1f323aeb'),
(1161, 269, 'menu_title_orders', 'Мої замовлення'),
(1162, 269, '_menu_title_orders', 'field_6950d20323aec'),
(1163, 269, 'menu_title_wishlist', 'Список бажань'),
(1164, 269, '_menu_title_wishlist', 'field_6950d21623aed'),
(1165, 269, 'menu_title_security', 'Безпека'),
(1166, 269, '_menu_title_security', 'field_6950d22223aee'),
(1167, 269, 'dashboard_welcome_text', 'Це ваш особистий кабінет, де ви можете керувати своїм профілем, переглядати замовлення та налаштування.'),
(1168, 269, '_dashboard_welcome_text', 'field_6950d24022215'),
(1169, 269, 'msg_no_orders_title', 'Замовлень поки немає'),
(1170, 269, '_msg_no_orders_title', 'field_6950d24f22216'),
(1171, 269, 'msg_no_orders_text', 'Коли ви зробите замовлення, воно з\'явиться тут'),
(1172, 269, '_msg_no_orders_text', 'field_6950d25f22217'),
(1173, 269, 'msg_wishlist_empty_title', 'Список бажань порожній'),
(1174, 269, '_msg_wishlist_empty_title', 'field_6950d26e22218'),
(1175, 269, 'msg_wishlist_empty_text', 'Додавайте товари до списку бажань натискаючи на ❤️'),
(1176, 269, '_msg_wishlist_empty_text', 'field_6950d28022219'),
(1177, 270, '_edit_lock', '1766907775:1'),
(1178, 270, '_edit_last', '1'),
(1179, 40, '_edit_last', '1'),
(1180, 40, 'login_section_title', 'Для використання кошика потрібно увійти'),
(1181, 40, '_login_section_title', 'field_6950dc9f693d8'),
(1182, 40, 'login_section_text', 'Увійдіть у свій акаунт або зареєструйтесь, щоб додавати товари до кошика та оформлювати замовлення.'),
(1183, 40, '_login_section_text', 'field_6950dcae693d9'),
(1184, 40, 'login_section_btn_login_label', 'Увійти'),
(1185, 40, '_login_section_btn_login_label', 'field_6950dcbc693da'),
(1186, 40, 'login_section_btn_register_label', 'Реєстрація'),
(1187, 40, '_login_section_btn_register_label', 'field_6950dccb693db'),
(1188, 40, 'login_section', ''),
(1189, 40, '_login_section', 'field_6950dc69693d7'),
(1190, 40, 'empty_section_title', 'Ваш кошик порожній'),
(1191, 40, '_empty_section_title', 'field_6950dcf8d2fe8'),
(1192, 40, 'empty_section_text', 'Перегляньте наш каталог та додайте товари до кошика'),
(1193, 40, '_empty_section_text', 'field_6950dd08d2fe9'),
(1194, 40, 'empty_section_btn_label', 'Перейти до каталогу'),
(1195, 40, '_empty_section_btn_label', 'field_6950dd1ed2fea'),
(1196, 40, 'empty_section', ''),
(1197, 40, '_empty_section', 'field_6950dce3d2fe7'),
(1198, 40, 'ui_labels_page_title', 'Кошик'),
(1199, 40, '_ui_labels_page_title', 'field_6950dd6fe2bf0'),
(1200, 40, 'ui_labels_btn_continue', 'Продовжити покупки'),
(1201, 40, '_ui_labels_btn_continue', 'field_6950dd7ce2bf1'),
(1202, 40, 'ui_labels_btn_clear', 'Очистити кошик'),
(1203, 40, '_ui_labels_btn_clear', 'field_6950dd8be2bf2'),
(1204, 40, 'ui_labels_btn_checkout', 'Оформити замовлення'),
(1205, 40, '_ui_labels_btn_checkout', 'field_6950dd9ae2bf3'),
(1206, 40, 'ui_labels_summary_title', 'Підсумок замовлення'),
(1207, 40, '_ui_labels_summary_title', 'field_6950ddaae2bf4'),
(1208, 40, 'ui_labels_promo_title', 'Промокод'),
(1209, 40, '_ui_labels_promo_title', 'field_6950ddbce2bf5'),
(1210, 40, 'ui_labels_promo_placeholder', 'Введіть промокод'),
(1211, 40, '_ui_labels_promo_placeholder', 'field_6950ddcbe2bf6'),
(1212, 40, 'ui_labels_promo_btn_apply', 'Застосувати'),
(1213, 40, '_ui_labels_promo_btn_apply', 'field_6950dddbe2bf7'),
(1214, 40, 'ui_labels', ''),
(1215, 40, '_ui_labels', 'field_6950dd58e2bef'),
(1216, 290, 'login_section_title', 'Для використання кошика потрібно увійти'),
(1217, 290, '_login_section_title', 'field_6950dc9f693d8'),
(1218, 290, 'login_section_text', 'Увійдіть у свій акаунт або зареєструйтесь, щоб додавати товари до кошика та оформлювати замовлення.'),
(1219, 290, '_login_section_text', 'field_6950dcae693d9'),
(1220, 290, 'login_section_btn_login_label', 'Увійти'),
(1221, 290, '_login_section_btn_login_label', 'field_6950dcbc693da'),
(1222, 290, 'login_section_btn_register_label', 'Реєстрація'),
(1223, 290, '_login_section_btn_register_label', 'field_6950dccb693db'),
(1224, 290, 'login_section', ''),
(1225, 290, '_login_section', 'field_6950dc69693d7'),
(1226, 290, 'empty_section_title', 'Ваш кошик порожній'),
(1227, 290, '_empty_section_title', 'field_6950dcf8d2fe8'),
(1228, 290, 'empty_section_text', 'Перегляньте наш каталог та додайте товари до кошика'),
(1229, 290, '_empty_section_text', 'field_6950dd08d2fe9'),
(1230, 290, 'empty_section_btn_label', 'Перейти до каталогу'),
(1231, 290, '_empty_section_btn_label', 'field_6950dd1ed2fea'),
(1232, 290, 'empty_section', ''),
(1233, 290, '_empty_section', 'field_6950dce3d2fe7'),
(1234, 290, 'ui_labels_page_title', 'Кошик'),
(1235, 290, '_ui_labels_page_title', 'field_6950dd6fe2bf0'),
(1236, 290, 'ui_labels_btn_continue', 'Продовжити покупки'),
(1237, 290, '_ui_labels_btn_continue', 'field_6950dd7ce2bf1'),
(1238, 290, 'ui_labels_btn_clear', 'Очистити кошик'),
(1239, 290, '_ui_labels_btn_clear', 'field_6950dd8be2bf2'),
(1240, 290, 'ui_labels_btn_checkout', 'Оформити замовлення'),
(1241, 290, '_ui_labels_btn_checkout', 'field_6950dd9ae2bf3'),
(1242, 290, 'ui_labels_summary_title', 'Підсумок замовлення'),
(1243, 290, '_ui_labels_summary_title', 'field_6950ddaae2bf4'),
(1244, 290, 'ui_labels_promo_title', 'Промокод'),
(1245, 290, '_ui_labels_promo_title', 'field_6950ddbce2bf5'),
(1246, 290, 'ui_labels_promo_placeholder', 'Введіть промокод'),
(1247, 290, '_ui_labels_promo_placeholder', 'field_6950ddcbe2bf6'),
(1248, 290, 'ui_labels_promo_btn_apply', 'Застосувати'),
(1249, 290, '_ui_labels_promo_btn_apply', 'field_6950dddbe2bf7'),
(1250, 290, 'ui_labels', ''),
(1251, 290, '_ui_labels', 'field_6950dd58e2bef'),
(1252, 41, '_edit_lock', '1766919002:1'),
(1253, 291, '_edit_lock', '1766910031:1'),
(1254, 291, '_edit_last', '1'),
(1255, 80, '_edit_lock', '1766918992:1'),
(1256, 81, '_edit_lock', '1766919030:1'),
(1257, 41, '_edit_last', '1'),
(1258, 41, 'pickup_address', 'м. Полтава, вул. Юліана Матвійчука'),
(1259, 41, '_pickup_address', 'field_6950e01327978'),
(1260, 41, 'cod_commission_text', 'Комісія Нової Пошти: 2% + 20 грн'),
(1261, 41, '_cod_commission_text', 'field_6950e4d30589d'),
(1262, 41, 'privacy_policy_page', '43'),
(1263, 41, '_privacy_policy_page', 'field_6950e4e10589e'),
(1264, 41, 'checkout_page_title', 'Оформлення замовлення'),
(1265, 41, '_checkout_page_title', 'field_6950e5160589f'),
(1266, 296, 'pickup_address', 'м. Полтава, вул. Юліана Матвійчука'),
(1267, 296, '_pickup_address', 'field_6950e01327978'),
(1268, 296, 'cod_commission_text', 'Комісія Нової Пошти: 2% + 20 грн'),
(1269, 296, '_cod_commission_text', 'field_6950e4d30589d'),
(1270, 296, 'privacy_policy_page', '43'),
(1271, 296, '_privacy_policy_page', 'field_6950e4e10589e'),
(1272, 296, 'checkout_page_title', 'Оформлення замовлення'),
(1273, 296, '_checkout_page_title', 'field_6950e5160589f'),
(1274, 297, '_edit_lock', '1766911768:1'),
(1275, 297, '_edit_last', '1'),
(1276, 80, '_edit_last', '1'),
(1277, 80, 'payment_ui_error_title', 'Замовлення не знайдено'),
(1278, 80, '_payment_ui_error_title', 'field_6950ec1864584'),
(1279, 80, 'payment_ui_error_desc', 'Перевірте номер замовлення або оформіть нове.'),
(1280, 80, '_payment_ui_error_desc', 'field_6950ec2c64585'),
(1281, 80, 'payment_ui_error_btn', 'Перейти до каталогу'),
(1282, 80, '_payment_ui_error_btn', 'field_6950ec4464586'),
(1283, 80, 'payment_ui_paid_title', 'Замовлення вже оплачено'),
(1284, 80, '_payment_ui_paid_title', 'field_6950ec5564587'),
(1285, 80, 'payment_ui_paid_desc', 'Дякуємо за покупку!'),
(1286, 80, '_payment_ui_paid_desc', 'field_6950ec6864588'),
(1287, 80, 'payment_ui_paid_btn', 'Переглянути деталі'),
(1288, 80, '_payment_ui_paid_btn', 'field_6950ec8664589'),
(1289, 80, 'payment_ui_card_header', 'Оплата замовлення'),
(1290, 80, '_payment_ui_card_header', 'field_6950ecb76458a'),
(1291, 80, 'payment_ui_label_order_num', 'Номер замовлення'),
(1292, 80, '_payment_ui_label_order_num', 'field_6950ecc66458b'),
(1293, 80, 'payment_ui_label_items', 'Товари:'),
(1294, 80, '_payment_ui_label_items', 'field_6950ece56458c'),
(1295, 80, 'payment_ui_label_discount', 'Знижка'),
(1296, 80, '_payment_ui_label_discount', 'field_6950ecf36458d'),
(1297, 80, 'payment_ui_label_total', 'До сплати:'),
(1298, 80, '_payment_ui_label_total', 'field_6950ed0a6458e'),
(1299, 80, 'payment_ui_info_title', 'Безпечна оплата LiqPay'),
(1300, 80, '_payment_ui_info_title', 'field_6950ed1e6458f'),
(1301, 80, 'payment_ui_info_text', 'Ви будете перенаправлені на захищену сторінку оплати LiqPay.'),
(1302, 80, '_payment_ui_info_text', 'field_6950ed2a64590'),
(1303, 80, 'payment_ui_back_btn', 'Повернутися'),
(1304, 80, '_payment_ui_back_btn', 'field_6950ed4164591'),
(1305, 80, 'payment_ui_secure_footer', 'Безпечна оплата'),
(1306, 80, '_payment_ui_secure_footer', 'field_6950ed4f64592'),
(1307, 80, 'payment_ui', ''),
(1308, 80, '_payment_ui', 'field_6950eb65d0ccc'),
(1309, 314, 'payment_ui_error_title', 'Замовлення не знайдено'),
(1310, 314, '_payment_ui_error_title', 'field_6950ec1864584'),
(1311, 314, 'payment_ui_error_desc', 'Перевірте номер замовлення або оформіть нове.'),
(1312, 314, '_payment_ui_error_desc', 'field_6950ec2c64585'),
(1313, 314, 'payment_ui_error_btn', 'Перейти до каталогу'),
(1314, 314, '_payment_ui_error_btn', 'field_6950ec4464586'),
(1315, 314, 'payment_ui_paid_title', 'Замовлення вже оплачено'),
(1316, 314, '_payment_ui_paid_title', 'field_6950ec5564587'),
(1317, 314, 'payment_ui_paid_desc', 'Дякуємо за покупку!'),
(1318, 314, '_payment_ui_paid_desc', 'field_6950ec6864588'),
(1319, 314, 'payment_ui_paid_btn', 'Переглянути деталі'),
(1320, 314, '_payment_ui_paid_btn', 'field_6950ec8664589'),
(1321, 314, 'payment_ui_card_header', 'Оплата замовлення'),
(1322, 314, '_payment_ui_card_header', 'field_6950ecb76458a'),
(1323, 314, 'payment_ui_label_order_num', 'Номер замовлення'),
(1324, 314, '_payment_ui_label_order_num', 'field_6950ecc66458b'),
(1325, 314, 'payment_ui_label_items', 'Товари:'),
(1326, 314, '_payment_ui_label_items', 'field_6950ece56458c'),
(1327, 314, 'payment_ui_label_discount', 'Знижка'),
(1328, 314, '_payment_ui_label_discount', 'field_6950ecf36458d'),
(1329, 314, 'payment_ui_label_total', 'До сплати:'),
(1330, 314, '_payment_ui_label_total', 'field_6950ed0a6458e'),
(1331, 314, 'payment_ui_info_title', 'Безпечна оплата LiqPay'),
(1332, 314, '_payment_ui_info_title', 'field_6950ed1e6458f'),
(1333, 314, 'payment_ui_info_text', 'Ви будете перенаправлені на захищену сторінку оплати LiqPay.'),
(1334, 314, '_payment_ui_info_text', 'field_6950ed2a64590'),
(1335, 314, 'payment_ui_back_btn', 'Повернутися'),
(1336, 314, '_payment_ui_back_btn', 'field_6950ed4164591'),
(1337, 314, 'payment_ui_secure_footer', 'Безпечна оплата'),
(1338, 314, '_payment_ui_secure_footer', 'field_6950ed4f64592'),
(1339, 314, 'payment_ui', ''),
(1340, 314, '_payment_ui', 'field_6950eb65d0ccc'),
(1341, 315, '_edit_lock', '1766913275:1'),
(1342, 315, '_edit_last', '1'),
(1343, 81, '_edit_last', '1'),
(1344, 81, 'error_title', 'Замовлення не знайдено'),
(1345, 81, '_error_title', 'field_6950efc3f7e64'),
(1346, 81, 'error_desc', 'Можливо, ви перейшли за застарілим посиланням.'),
(1347, 81, '_error_desc', 'field_6950f16b40280'),
(1348, 81, 'error_btn', 'На головну'),
(1349, 81, '_error_btn', 'field_6950f17c40281'),
(1350, 81, 'declined_title', 'Оплата не пройшла'),
(1351, 81, '_declined_title', 'field_6950f18e40282'),
(1352, 81, 'declined_desc', 'На жаль, оплата була відхилена. Спробуйте ще раз або оберіть інший спосіб оплати.'),
(1353, 81, '_declined_desc', 'field_6950f1a040283'),
(1354, 81, 'declined_btn_retry', 'Спробувати знову'),
(1355, 81, '_declined_btn_retry', 'field_6950f1b340284'),
(1356, 81, 'declined_btn_change', 'Змінити спосіб оплати'),
(1357, 81, '_declined_btn_change', 'field_6950f1d040285'),
(1358, 81, 'success_paid_title', 'Оплата успішна!'),
(1359, 81, '_success_paid_title', 'field_6950f1de40286'),
(1360, 81, 'success_order_title', 'Замовлення прийнято!'),
(1361, 81, '_success_order_title', 'field_6950f1f840287'),
(1362, 81, 'success_cod_desc', 'Ви обрали оплату при отриманні. Очікуйте дзвінок від менеджера.'),
(1363, 81, '_success_cod_desc', 'field_6950f20840288'),
(1364, 81, 'success_thank_you', 'Дякуємо за ваше замовлення!'),
(1365, 81, '_success_thank_you', 'field_6950f21b40289'),
(1366, 81, 'details_header', 'Деталі замовлення'),
(1367, 81, '_details_header', 'field_6950f23593a96'),
(1368, 81, 'label_products', 'Товари:'),
(1369, 81, '_label_products', 'field_6950f24893a97'),
(1370, 81, 'label_discount', 'Знижка:'),
(1371, 81, '_label_discount', 'field_6950f25993a98'),
(1372, 81, 'label_total', 'Всього:'),
(1373, 81, '_label_total', 'field_6950f26c93a99'),
(1374, 81, 'label_payment', 'Спосіб оплати:'),
(1375, 81, '_label_payment', 'field_6950f27b93a9a'),
(1376, 81, 'badge_paid', 'Оплачено'),
(1377, 81, '_badge_paid', 'field_6950f28793a9b'),
(1378, 81, 'label_delivery', 'Доставка:'),
(1379, 81, '_label_delivery', 'field_6950f29993a9c'),
(1380, 81, 'btn_my_orders', 'Мої замовлення'),
(1381, 81, '_btn_my_orders', 'field_6950f2a793a9d'),
(1382, 81, 'btn_continue', 'Продовжити покупки'),
(1383, 81, '_btn_continue', 'field_6950f2b793a9e'),
(1384, 81, 'pending_title', 'Очікує оплати'),
(1385, 81, '_pending_title', 'field_6950f2d24a692'),
(1386, 81, 'pending_suffix', 'створено, але оплата ще не підтверджена.'),
(1387, 81, '_pending_suffix', 'field_6950f2de4a693'),
(1388, 81, 'pending_btn_pay', 'Оплатити зараз'),
(1389, 81, '_pending_btn_pay', 'field_6950f2f14a694'),
(1390, 81, 'pending_btn_home', 'На головну'),
(1391, 81, '_pending_btn_home', 'field_6950f2fd4a695'),
(1392, 81, 'default_title', 'Статус замовлення'),
(1393, 81, '_default_title', 'field_6950f30e4a696'),
(1394, 81, 'default_btn', 'На головну'),
(1395, 81, '_default_btn', 'field_6950f3224a697'),
(1396, 342, 'error_title', 'Замовлення не знайдено'),
(1397, 342, '_error_title', 'field_6950efc3f7e64'),
(1398, 342, 'error_desc', 'Можливо, ви перейшли за застарілим посиланням.'),
(1399, 342, '_error_desc', 'field_6950f16b40280'),
(1400, 342, 'error_btn', 'На головну'),
(1401, 342, '_error_btn', 'field_6950f17c40281'),
(1402, 342, 'declined_title', 'Оплата не пройшла'),
(1403, 342, '_declined_title', 'field_6950f18e40282'),
(1404, 342, 'declined_desc', 'На жаль, оплата була відхилена. Спробуйте ще раз або оберіть інший спосіб оплати.'),
(1405, 342, '_declined_desc', 'field_6950f1a040283'),
(1406, 342, 'declined_btn_retry', 'Спробувати знову'),
(1407, 342, '_declined_btn_retry', 'field_6950f1b340284'),
(1408, 342, 'declined_btn_change', 'Змінити спосіб оплати'),
(1409, 342, '_declined_btn_change', 'field_6950f1d040285'),
(1410, 342, 'success_paid_title', 'Оплата успішна!'),
(1411, 342, '_success_paid_title', 'field_6950f1de40286'),
(1412, 342, 'success_order_title', 'Замовлення прийнято!'),
(1413, 342, '_success_order_title', 'field_6950f1f840287'),
(1414, 342, 'success_cod_desc', 'Ви обрали оплату при отриманні. Очікуйте дзвінок від менеджера.'),
(1415, 342, '_success_cod_desc', 'field_6950f20840288'),
(1416, 342, 'success_thank_you', 'Дякуємо за ваше замовлення!'),
(1417, 342, '_success_thank_you', 'field_6950f21b40289'),
(1418, 342, 'details_header', 'Деталі замовлення'),
(1419, 342, '_details_header', 'field_6950f23593a96'),
(1420, 342, 'label_products', 'Товари:'),
(1421, 342, '_label_products', 'field_6950f24893a97'),
(1422, 342, 'label_discount', 'Знижка:'),
(1423, 342, '_label_discount', 'field_6950f25993a98'),
(1424, 342, 'label_total', 'Всього:'),
(1425, 342, '_label_total', 'field_6950f26c93a99'),
(1426, 342, 'label_payment', 'Спосіб оплати:'),
(1427, 342, '_label_payment', 'field_6950f27b93a9a'),
(1428, 342, 'badge_paid', 'Оплачено'),
(1429, 342, '_badge_paid', 'field_6950f28793a9b'),
(1430, 342, 'label_delivery', 'Доставка:'),
(1431, 342, '_label_delivery', 'field_6950f29993a9c'),
(1432, 342, 'btn_my_orders', 'Мої замовлення'),
(1433, 342, '_btn_my_orders', 'field_6950f2a793a9d'),
(1434, 342, 'btn_continue', 'Продовжити покупки'),
(1435, 342, '_btn_continue', 'field_6950f2b793a9e'),
(1436, 342, 'pending_title', 'Очікує оплати'),
(1437, 342, '_pending_title', 'field_6950f2d24a692'),
(1438, 342, 'pending_suffix', 'створено, але оплата ще не підтверджена.'),
(1439, 342, '_pending_suffix', 'field_6950f2de4a693'),
(1440, 342, 'pending_btn_pay', 'Оплатити зараз'),
(1441, 342, '_pending_btn_pay', 'field_6950f2f14a694'),
(1442, 342, 'pending_btn_home', 'На головну'),
(1443, 342, '_pending_btn_home', 'field_6950f2fd4a695'),
(1444, 342, 'default_title', 'Статус замовлення'),
(1445, 342, '_default_title', 'field_6950f30e4a696'),
(1446, 342, 'default_btn', 'На головну'),
(1447, 342, '_default_btn', 'field_6950f3224a697'),
(1448, 42, '_edit_lock', '1766918970:1'),
(1470, 350, '_edit_lock', '1766914160:1'),
(1471, 350, '_edit_last', '1'),
(1472, 42, '_edit_last', '1'),
(1473, 42, 'auth_tab_login_label', 'Вхід'),
(1474, 42, '_auth_tab_login_label', 'field_6950f797b7231'),
(1475, 42, 'auth_tab_register_label', 'Реєстрація'),
(1476, 42, '_auth_tab_register_label', 'field_6950f8680b4e9'),
(1477, 42, 'auth_login_title', 'Вхід в акаунт'),
(1478, 42, '_auth_login_title', 'field_6950f8740b4ea'),
(1479, 42, 'auth_login_btn_text', 'Увійти'),
(1480, 42, '_auth_login_btn_text', 'field_6950f88a0b4eb'),
(1481, 42, 'auth_no_account_text', 'Немає акаунту?'),
(1482, 42, '_auth_no_account_text', 'field_6950f8980b4ec'),
(1483, 42, 'auth_link_to_register_text', 'Зареєструватися'),
(1484, 42, '_auth_link_to_register_text', 'field_6950f8a70b4ed'),
(1485, 42, 'auth_register_title', 'Створити акаунт'),
(1486, 42, '_auth_register_title', 'field_6950f8b90b4ee'),
(1487, 42, 'auth_register_btn_text', 'Зареєструватися'),
(1488, 42, '_auth_register_btn_text', 'field_6950f8cb0b4ef'),
(1489, 42, 'auth_has_account_text', 'Вже є акаунт?'),
(1490, 42, '_auth_has_account_text', 'field_6950f8d90b4f0'),
(1491, 42, 'auth_link_to_login_text', 'Увійти'),
(1492, 42, '_auth_link_to_login_text', 'field_6950f8e70b4f1'),
(1493, 361, 'auth_tab_login_label', ''),
(1494, 361, '_auth_tab_login_label', 'field_6950f797b7231'),
(1495, 361, 'auth_tab_register_label', ''),
(1496, 361, '_auth_tab_register_label', 'field_6950f8680b4e9'),
(1497, 361, 'auth_login_title', ''),
(1498, 361, '_auth_login_title', 'field_6950f8740b4ea'),
(1499, 361, 'auth_login_btn_text', ''),
(1500, 361, '_auth_login_btn_text', 'field_6950f88a0b4eb'),
(1501, 361, 'auth_no_account_text', ''),
(1502, 361, '_auth_no_account_text', 'field_6950f8980b4ec'),
(1503, 361, 'auth_link_to_register_text', ''),
(1504, 361, '_auth_link_to_register_text', 'field_6950f8a70b4ed'),
(1505, 361, 'auth_register_title', ''),
(1506, 361, '_auth_register_title', 'field_6950f8b90b4ee'),
(1507, 361, 'auth_register_btn_text', ''),
(1508, 361, '_auth_register_btn_text', 'field_6950f8cb0b4ef'),
(1509, 361, 'auth_has_account_text', ''),
(1510, 361, '_auth_has_account_text', 'field_6950f8d90b4f0'),
(1511, 361, 'auth_link_to_login_text', ''),
(1512, 361, '_auth_link_to_login_text', 'field_6950f8e70b4f1'),
(1513, 362, 'auth_tab_login_label', 'Вхід'),
(1514, 362, '_auth_tab_login_label', 'field_6950f797b7231'),
(1515, 362, 'auth_tab_register_label', 'Реєстрація'),
(1516, 362, '_auth_tab_register_label', 'field_6950f8680b4e9'),
(1517, 362, 'auth_login_title', ''),
(1518, 362, '_auth_login_title', 'field_6950f8740b4ea'),
(1519, 362, 'auth_login_btn_text', ''),
(1520, 362, '_auth_login_btn_text', 'field_6950f88a0b4eb'),
(1521, 362, 'auth_no_account_text', ''),
(1522, 362, '_auth_no_account_text', 'field_6950f8980b4ec'),
(1523, 362, 'auth_link_to_register_text', ''),
(1524, 362, '_auth_link_to_register_text', 'field_6950f8a70b4ed'),
(1525, 362, 'auth_register_title', ''),
(1526, 362, '_auth_register_title', 'field_6950f8b90b4ee'),
(1527, 362, 'auth_register_btn_text', ''),
(1528, 362, '_auth_register_btn_text', 'field_6950f8cb0b4ef'),
(1529, 362, 'auth_has_account_text', ''),
(1530, 362, '_auth_has_account_text', 'field_6950f8d90b4f0'),
(1531, 362, 'auth_link_to_login_text', ''),
(1532, 362, '_auth_link_to_login_text', 'field_6950f8e70b4f1'),
(1533, 363, 'auth_tab_login_label', 'Вхід'),
(1534, 363, '_auth_tab_login_label', 'field_6950f797b7231'),
(1535, 363, 'auth_tab_register_label', 'Реєстрація'),
(1536, 363, '_auth_tab_register_label', 'field_6950f8680b4e9'),
(1537, 363, 'auth_login_title', 'Вхід в акаунт'),
(1538, 363, '_auth_login_title', 'field_6950f8740b4ea'),
(1539, 363, 'auth_login_btn_text', 'Увійти'),
(1540, 363, '_auth_login_btn_text', 'field_6950f88a0b4eb'),
(1541, 363, 'auth_no_account_text', 'Немає акаунту?'),
(1542, 363, '_auth_no_account_text', 'field_6950f8980b4ec'),
(1543, 363, 'auth_link_to_register_text', 'Зареєструватися'),
(1544, 363, '_auth_link_to_register_text', 'field_6950f8a70b4ed'),
(1545, 363, 'auth_register_title', 'Створити акаунт'),
(1546, 363, '_auth_register_title', 'field_6950f8b90b4ee'),
(1547, 363, 'auth_register_btn_text', 'Зареєструватися'),
(1548, 363, '_auth_register_btn_text', 'field_6950f8cb0b4ef'),
(1549, 363, 'auth_has_account_text', 'Вже є акаунт?'),
(1550, 363, '_auth_has_account_text', 'field_6950f8d90b4f0'),
(1551, 363, 'auth_link_to_login_text', 'Увійти'),
(1552, 363, '_auth_link_to_login_text', 'field_6950f8e70b4f1'),
(1553, 364, '_edit_lock', '1766930807:1'),
(1554, 364, '_edit_last', '1'),
(1555, 43, '_edit_last', '1'),
(1556, 43, 'privacy_main_title', 'Політика конфіденційності'),
(1557, 43, '_privacy_main_title', 'field_6950fb59d4ae5'),
(1558, 43, 'privacy_update_label', 'Останнє оновлення:'),
(1559, 43, '_privacy_update_label', 'field_6950fc1de637a'),
(1560, 43, 'privacy_sections_0_sec_title', '1. Загальні положення');
INSERT INTO `wp_postmeta` (`meta_id`, `post_id`, `meta_key`, `meta_value`) VALUES
(1561, 43, '_privacy_sections_0_sec_title', 'field_6950fc4fe637c'),
(1562, 43, 'privacy_sections_0_sec_content', 'Ця Політика конфіденційності описує, як Mobile Store (далі — \"ми\", \"наш сайт\") збирає, використовує та захищає персональні дані користувачів нашого веб-сайту.\r\n\r\nВикористовуючи наш сайт, ви погоджуєтесь з умовами цієї Політики конфіденційності.'),
(1563, 43, '_privacy_sections_0_sec_content', 'field_6950fc5ee637d'),
(1564, 43, 'privacy_sections_1_sec_title', '2. Які дані ми збираємо'),
(1565, 43, '_privacy_sections_1_sec_title', 'field_6950fc4fe637c'),
(1566, 43, 'privacy_sections_1_sec_content', '<p>Ми можемо збирати наступну інформацію:</p>\r\n<ul>\r\n<li><strong>Контактні дані:</strong> ім\'я, прізвище, email, номер телефону</li>\r\n<li><strong>Адресні дані:</strong> адреса доставки (місто, відділення пошти)</li>\r\n<li><strong>Дані замовлень:</strong> історія покупок, обрані товари</li>\r\n<li><strong>Технічні дані:</strong> IP-адреса, тип браузера, операційна система</li>\r\n<li><strong>Cookies:</strong> файли cookie для покращення роботи сайту</li>\r\n</ul>'),
(1567, 43, '_privacy_sections_1_sec_content', 'field_6950fc5ee637d'),
(1568, 43, 'privacy_sections_2_sec_title', '3. Як ми використовуємо ваші дані'),
(1569, 43, '_privacy_sections_2_sec_title', 'field_6950fc4fe637c'),
(1570, 43, 'privacy_sections_2_sec_content', '<p>Зібрані дані використовуються для:</p>\r\n<ul>\r\n<li>Обробки та доставки замовлень</li>\r\n<li>Зв\'язку з вами щодо замовлень</li>\r\n<li>Покращення якості обслуговування</li>\r\n<li>Надсилання маркетингових повідомлень (за вашою згодою)</li>\r\n<li>Аналізу відвідуваності сайту</li>\r\n<li>Запобігання шахрайству</li>\r\n</ul>'),
(1571, 43, '_privacy_sections_2_sec_content', 'field_6950fc5ee637d'),
(1572, 43, 'privacy_sections_3_sec_title', '4. Захист даних'),
(1573, 43, '_privacy_sections_3_sec_title', 'field_6950fc4fe637c'),
(1574, 43, 'privacy_sections_3_sec_content', '<p>Ми вживаємо всіх необхідних заходів для захисту ваших персональних даних:</p>\r\n<ul>\r\n<li>Використання SSL-сертифіката для шифрування даних</li>\r\n<li>Обмежений доступ до персональних даних</li>\r\n<li>Регулярне оновлення систем безпеки</li>\r\n<li>Безпечне зберігання даних на захищених серверах</li>\r\n</ul>'),
(1575, 43, '_privacy_sections_3_sec_content', 'field_6950fc5ee637d'),
(1576, 43, 'privacy_sections_4_sec_title', '5. Передача даних третім особам'),
(1577, 43, '_privacy_sections_4_sec_title', 'field_6950fc4fe637c'),
(1578, 43, 'privacy_sections_4_sec_content', '<p>Ми не продаємо та не передаємо ваші персональні дані третім особам, за винятком наступних випадків:</p>\r\n<ul>\r\n<li><strong>Служби доставки:</strong> для виконання замовлення (Нова Пошта, Укрпошта)</li>\r\n<li><strong>Платіжні системи:</strong> для обробки оплати</li>\r\n<li><strong>Законодавчі вимоги:</strong> за запитом правоохоронних органів</li>\r\n</ul>'),
(1579, 43, '_privacy_sections_4_sec_content', 'field_6950fc5ee637d'),
(1580, 43, 'privacy_sections_5_sec_title', '6. Файли Cookie'),
(1581, 43, '_privacy_sections_5_sec_title', 'field_6950fc4fe637c'),
(1582, 43, 'privacy_sections_5_sec_content', '<p>Наш сайт використовує файли cookie для:</p>\r\n<ul>\r\n<li>Збереження товарів у кошику</li>\r\n<li>Запам\'ятовування ваших налаштувань</li>\r\n<li>Аналізу відвідуваності сайту</li>\r\n</ul>\r\n<p>Ви можете відключити cookie у налаштуваннях браузера, але це може вплинути на функціональність сайту.</p>'),
(1583, 43, '_privacy_sections_5_sec_content', 'field_6950fc5ee637d'),
(1584, 43, 'privacy_sections_6_sec_title', '7. Ваші права'),
(1585, 43, '_privacy_sections_6_sec_title', 'field_6950fc4fe637c'),
(1586, 43, 'privacy_sections_6_sec_content', '<p>Ви маєте право:</p>\r\n<ul>\r\n<li>Отримати інформацію про ваші персональні дані</li>\r\n<li>Виправити неточні дані</li>\r\n<li>Видалити ваші персональні дані</li>\r\n<li>Відмовитися від маркетингових розсилок</li>\r\n<li>Подати скаргу до контролюючого органу</li>\r\n</ul>'),
(1587, 43, '_privacy_sections_6_sec_content', 'field_6950fc5ee637d'),
(1588, 43, 'privacy_sections_7_sec_title', '8. Зміни до Політики'),
(1589, 43, '_privacy_sections_7_sec_title', 'field_6950fc4fe637c'),
(1590, 43, 'privacy_sections_7_sec_content', '<p>Ми залишаємо за собою право оновлювати цю Політику конфіденційності. Про суттєві зміни ми повідомимо на нашому сайті.</p>'),
(1591, 43, '_privacy_sections_7_sec_content', 'field_6950fc5ee637d'),
(1592, 43, 'privacy_sections', '8'),
(1593, 43, '_privacy_sections', 'field_6950fc2be637b'),
(1594, 43, 'privacy_contact_title', '9. Контакти'),
(1595, 43, '_privacy_contact_title', 'field_6950fc878b189'),
(1596, 43, 'privacy_contact_intro', 'Якщо у вас є питання щодо Політики конфіденційності, зв\'яжіться з нами:'),
(1597, 43, '_privacy_contact_intro', 'field_6950fc978b18a'),
(1598, 43, 'privacy_email', 'teslenkopasha5@gmail.com'),
(1599, 43, '_privacy_email', 'field_6950fca78b18b'),
(1600, 43, 'privacy_phone', '+380 (95) 410-08-30'),
(1601, 43, '_privacy_phone', 'field_6950fcb48b18c'),
(1602, 43, 'privacy_address', 'м. Полтава, вул. Юліана Матвійчука'),
(1603, 43, '_privacy_address', 'field_6950fcc88b18d'),
(1604, 375, 'privacy_main_title', 'Політика конфіденційності'),
(1605, 375, '_privacy_main_title', 'field_6950fb59d4ae5'),
(1606, 375, 'privacy_update_label', 'Останнє оновлення:'),
(1607, 375, '_privacy_update_label', 'field_6950fc1de637a'),
(1608, 375, 'privacy_sections_0_sec_title', '1. Загальні положення'),
(1609, 375, '_privacy_sections_0_sec_title', 'field_6950fc4fe637c'),
(1610, 375, 'privacy_sections_0_sec_content', '&lt;p&gt;Ця Політика конфіденційності описує, як Mobile Store (далі — \"ми\", \"наш сайт\") збирає, використовує та захищає персональні дані користувачів нашого веб-сайту.&lt;/p&gt;\r\n&lt;p&gt;Використовуючи наш сайт, ви погоджуєтесь з умовами цієї Політики конфіденційності.&lt;/p&gt;'),
(1611, 375, '_privacy_sections_0_sec_content', 'field_6950fc5ee637d'),
(1612, 375, 'privacy_sections_1_sec_title', '2. Які дані ми збираємо'),
(1613, 375, '_privacy_sections_1_sec_title', 'field_6950fc4fe637c'),
(1614, 375, 'privacy_sections_1_sec_content', '&lt;p&gt;Ми можемо збирати наступну інформацію:&lt;/p&gt;\r\n&lt;ul&gt;\r\n&lt;li&gt;&lt;strong&gt;Контактні дані:&lt;/strong&gt; ім\'я, прізвище, email, номер телефону&lt;/li&gt;\r\n&lt;li&gt;&lt;strong&gt;Адресні дані:&lt;/strong&gt; адреса доставки (місто, відділення пошти)&lt;/li&gt;\r\n&lt;li&gt;&lt;strong&gt;Дані замовлень:&lt;/strong&gt; історія покупок, обрані товари&lt;/li&gt;\r\n&lt;li&gt;&lt;strong&gt;Технічні дані:&lt;/strong&gt; IP-адреса, тип браузера, операційна система&lt;/li&gt;\r\n&lt;li&gt;&lt;strong&gt;Cookies:&lt;/strong&gt; файли cookie для покращення роботи сайту&lt;/li&gt;\r\n&lt;/ul&gt;'),
(1615, 375, '_privacy_sections_1_sec_content', 'field_6950fc5ee637d'),
(1616, 375, 'privacy_sections_2_sec_title', '3. Як ми використовуємо ваші дані'),
(1617, 375, '_privacy_sections_2_sec_title', 'field_6950fc4fe637c'),
(1618, 375, 'privacy_sections_2_sec_content', '&lt;p&gt;Зібрані дані використовуються для:&lt;/p&gt;\r\n&lt;ul&gt;\r\n&lt;li&gt;Обробки та доставки замовлень&lt;/li&gt;\r\n&lt;li&gt;Зв\'язку з вами щодо замовлень&lt;/li&gt;\r\n&lt;li&gt;Покращення якості обслуговування&lt;/li&gt;\r\n&lt;li&gt;Надсилання маркетингових повідомлень (за вашою згодою)&lt;/li&gt;\r\n&lt;li&gt;Аналізу відвідуваності сайту&lt;/li&gt;\r\n&lt;li&gt;Запобігання шахрайству&lt;/li&gt;\r\n&lt;/ul&gt;'),
(1619, 375, '_privacy_sections_2_sec_content', 'field_6950fc5ee637d'),
(1620, 375, 'privacy_sections_3_sec_title', '4. Захист даних'),
(1621, 375, '_privacy_sections_3_sec_title', 'field_6950fc4fe637c'),
(1622, 375, 'privacy_sections_3_sec_content', '&lt;p&gt;Ми вживаємо всіх необхідних заходів для захисту ваших персональних даних:&lt;/p&gt;\r\n&lt;ul&gt;\r\n&lt;li&gt;Використання SSL-сертифіката для шифрування даних&lt;/li&gt;\r\n&lt;li&gt;Обмежений доступ до персональних даних&lt;/li&gt;\r\n&lt;li&gt;Регулярне оновлення систем безпеки&lt;/li&gt;\r\n&lt;li&gt;Безпечне зберігання даних на захищених серверах&lt;/li&gt;\r\n&lt;/ul&gt;'),
(1623, 375, '_privacy_sections_3_sec_content', 'field_6950fc5ee637d'),
(1624, 375, 'privacy_sections_4_sec_title', '5. Передача даних третім особам'),
(1625, 375, '_privacy_sections_4_sec_title', 'field_6950fc4fe637c'),
(1626, 375, 'privacy_sections_4_sec_content', '&lt;p&gt;Ми не продаємо та не передаємо ваші персональні дані третім особам, за винятком наступних випадків:&lt;/p&gt;\r\n&lt;ul&gt;\r\n&lt;li&gt;&lt;strong&gt;Служби доставки:&lt;/strong&gt; для виконання замовлення (Нова Пошта, Укрпошта)&lt;/li&gt;\r\n&lt;li&gt;&lt;strong&gt;Платіжні системи:&lt;/strong&gt; для обробки оплати&lt;/li&gt;\r\n&lt;li&gt;&lt;strong&gt;Законодавчі вимоги:&lt;/strong&gt; за запитом правоохоронних органів&lt;/li&gt;\r\n&lt;/ul&gt;'),
(1627, 375, '_privacy_sections_4_sec_content', 'field_6950fc5ee637d'),
(1628, 375, 'privacy_sections_5_sec_title', '6. Файли Cookie'),
(1629, 375, '_privacy_sections_5_sec_title', 'field_6950fc4fe637c'),
(1630, 375, 'privacy_sections_5_sec_content', '&lt;p&gt;Наш сайт використовує файли cookie для:&lt;/p&gt;\r\n&lt;ul&gt;\r\n&lt;li&gt;Збереження товарів у кошику&lt;/li&gt;\r\n&lt;li&gt;Запам\'ятовування ваших налаштувань&lt;/li&gt;\r\n&lt;li&gt;Аналізу відвідуваності сайту&lt;/li&gt;\r\n&lt;/ul&gt;\r\n&lt;p&gt;Ви можете відключити cookie у налаштуваннях браузера, але це може вплинути на функціональність сайту.&lt;/p&gt;'),
(1631, 375, '_privacy_sections_5_sec_content', 'field_6950fc5ee637d'),
(1632, 375, 'privacy_sections_6_sec_title', '7. Ваші права'),
(1633, 375, '_privacy_sections_6_sec_title', 'field_6950fc4fe637c'),
(1634, 375, 'privacy_sections_6_sec_content', '&lt;p&gt;Ви маєте право:&lt;/p&gt;\r\n&lt;ul&gt;\r\n&lt;li&gt;Отримати інформацію про ваші персональні дані&lt;/li&gt;\r\n&lt;li&gt;Виправити неточні дані&lt;/li&gt;\r\n&lt;li&gt;Видалити ваші персональні дані&lt;/li&gt;\r\n&lt;li&gt;Відмовитися від маркетингових розсилок&lt;/li&gt;\r\n&lt;li&gt;Подати скаргу до контролюючого органу&lt;/li&gt;\r\n&lt;/ul&gt;'),
(1635, 375, '_privacy_sections_6_sec_content', 'field_6950fc5ee637d'),
(1636, 375, 'privacy_sections_7_sec_title', '8. Зміни до Політики'),
(1637, 375, '_privacy_sections_7_sec_title', 'field_6950fc4fe637c'),
(1638, 375, 'privacy_sections_7_sec_content', '&lt;p&gt;Ми залишаємо за собою право оновлювати цю Політику конфіденційності. Про суттєві зміни ми повідомимо на нашому сайті.&lt;/p&gt;'),
(1639, 375, '_privacy_sections_7_sec_content', 'field_6950fc5ee637d'),
(1640, 375, 'privacy_sections', '8'),
(1641, 375, '_privacy_sections', 'field_6950fc2be637b'),
(1642, 375, 'privacy_contact_title', '9. Контакти'),
(1643, 375, '_privacy_contact_title', 'field_6950fc878b189'),
(1644, 375, 'privacy_contact_intro', 'Якщо у вас є питання щодо Політики конфіденційності, зв\'яжіться з нами:'),
(1645, 375, '_privacy_contact_intro', 'field_6950fc978b18a'),
(1646, 375, 'privacy_email', 'teslenkopasha5@gmail.com'),
(1647, 375, '_privacy_email', 'field_6950fca78b18b'),
(1648, 375, 'privacy_phone', '+380 (95) 410-08-30'),
(1649, 375, '_privacy_phone', 'field_6950fcb48b18c'),
(1650, 375, 'privacy_address', 'м. Полтава, вул. Юліана Матвійчука'),
(1651, 375, '_privacy_address', 'field_6950fcc88b18d'),
(1652, 376, 'privacy_main_title', 'Політика конфіденційності'),
(1653, 376, '_privacy_main_title', 'field_6950fb59d4ae5'),
(1654, 376, 'privacy_update_label', 'Останнє оновлення:'),
(1655, 376, '_privacy_update_label', 'field_6950fc1de637a'),
(1656, 376, 'privacy_sections_0_sec_title', '1. Загальні положення'),
(1657, 376, '_privacy_sections_0_sec_title', 'field_6950fc4fe637c'),
(1658, 376, 'privacy_sections_0_sec_content', '<p>Ця Політика конфіденційності описує, як Mobile Store (далі — \"ми\", \"наш сайт\") збирає, використовує та захищає персональні дані користувачів нашого веб-сайту.</p>\r\n<p>Використовуючи наш сайт, ви погоджуєтесь з умовами цієї Політики конфіденційності.</p>'),
(1659, 376, '_privacy_sections_0_sec_content', 'field_6950fc5ee637d'),
(1660, 376, 'privacy_sections_1_sec_title', '2. Які дані ми збираємо'),
(1661, 376, '_privacy_sections_1_sec_title', 'field_6950fc4fe637c'),
(1662, 376, 'privacy_sections_1_sec_content', '&lt;p&gt;Ми можемо збирати наступну інформацію:&lt;/p&gt;\r\n&lt;ul&gt;\r\n&lt;li&gt;&lt;strong&gt;Контактні дані:&lt;/strong&gt; ім\'я, прізвище, email, номер телефону&lt;/li&gt;\r\n&lt;li&gt;&lt;strong&gt;Адресні дані:&lt;/strong&gt; адреса доставки (місто, відділення пошти)&lt;/li&gt;\r\n&lt;li&gt;&lt;strong&gt;Дані замовлень:&lt;/strong&gt; історія покупок, обрані товари&lt;/li&gt;\r\n&lt;li&gt;&lt;strong&gt;Технічні дані:&lt;/strong&gt; IP-адреса, тип браузера, операційна система&lt;/li&gt;\r\n&lt;li&gt;&lt;strong&gt;Cookies:&lt;/strong&gt; файли cookie для покращення роботи сайту&lt;/li&gt;\r\n&lt;/ul&gt;'),
(1663, 376, '_privacy_sections_1_sec_content', 'field_6950fc5ee637d'),
(1664, 376, 'privacy_sections_2_sec_title', '3. Як ми використовуємо ваші дані'),
(1665, 376, '_privacy_sections_2_sec_title', 'field_6950fc4fe637c'),
(1666, 376, 'privacy_sections_2_sec_content', '&lt;p&gt;Зібрані дані використовуються для:&lt;/p&gt;\r\n&lt;ul&gt;\r\n&lt;li&gt;Обробки та доставки замовлень&lt;/li&gt;\r\n&lt;li&gt;Зв\'язку з вами щодо замовлень&lt;/li&gt;\r\n&lt;li&gt;Покращення якості обслуговування&lt;/li&gt;\r\n&lt;li&gt;Надсилання маркетингових повідомлень (за вашою згодою)&lt;/li&gt;\r\n&lt;li&gt;Аналізу відвідуваності сайту&lt;/li&gt;\r\n&lt;li&gt;Запобігання шахрайству&lt;/li&gt;\r\n&lt;/ul&gt;'),
(1667, 376, '_privacy_sections_2_sec_content', 'field_6950fc5ee637d'),
(1668, 376, 'privacy_sections_3_sec_title', '4. Захист даних'),
(1669, 376, '_privacy_sections_3_sec_title', 'field_6950fc4fe637c'),
(1670, 376, 'privacy_sections_3_sec_content', '&lt;p&gt;Ми вживаємо всіх необхідних заходів для захисту ваших персональних даних:&lt;/p&gt;\r\n&lt;ul&gt;\r\n&lt;li&gt;Використання SSL-сертифіката для шифрування даних&lt;/li&gt;\r\n&lt;li&gt;Обмежений доступ до персональних даних&lt;/li&gt;\r\n&lt;li&gt;Регулярне оновлення систем безпеки&lt;/li&gt;\r\n&lt;li&gt;Безпечне зберігання даних на захищених серверах&lt;/li&gt;\r\n&lt;/ul&gt;'),
(1671, 376, '_privacy_sections_3_sec_content', 'field_6950fc5ee637d'),
(1672, 376, 'privacy_sections_4_sec_title', '5. Передача даних третім особам'),
(1673, 376, '_privacy_sections_4_sec_title', 'field_6950fc4fe637c'),
(1674, 376, 'privacy_sections_4_sec_content', '&lt;p&gt;Ми не продаємо та не передаємо ваші персональні дані третім особам, за винятком наступних випадків:&lt;/p&gt;\r\n&lt;ul&gt;\r\n&lt;li&gt;&lt;strong&gt;Служби доставки:&lt;/strong&gt; для виконання замовлення (Нова Пошта, Укрпошта)&lt;/li&gt;\r\n&lt;li&gt;&lt;strong&gt;Платіжні системи:&lt;/strong&gt; для обробки оплати&lt;/li&gt;\r\n&lt;li&gt;&lt;strong&gt;Законодавчі вимоги:&lt;/strong&gt; за запитом правоохоронних органів&lt;/li&gt;\r\n&lt;/ul&gt;'),
(1675, 376, '_privacy_sections_4_sec_content', 'field_6950fc5ee637d'),
(1676, 376, 'privacy_sections_5_sec_title', '6. Файли Cookie'),
(1677, 376, '_privacy_sections_5_sec_title', 'field_6950fc4fe637c'),
(1678, 376, 'privacy_sections_5_sec_content', '&lt;p&gt;Наш сайт використовує файли cookie для:&lt;/p&gt;\r\n&lt;ul&gt;\r\n&lt;li&gt;Збереження товарів у кошику&lt;/li&gt;\r\n&lt;li&gt;Запам\'ятовування ваших налаштувань&lt;/li&gt;\r\n&lt;li&gt;Аналізу відвідуваності сайту&lt;/li&gt;\r\n&lt;/ul&gt;\r\n&lt;p&gt;Ви можете відключити cookie у налаштуваннях браузера, але це може вплинути на функціональність сайту.&lt;/p&gt;'),
(1679, 376, '_privacy_sections_5_sec_content', 'field_6950fc5ee637d'),
(1680, 376, 'privacy_sections_6_sec_title', '7. Ваші права'),
(1681, 376, '_privacy_sections_6_sec_title', 'field_6950fc4fe637c'),
(1682, 376, 'privacy_sections_6_sec_content', '&lt;p&gt;Ви маєте право:&lt;/p&gt;\r\n&lt;ul&gt;\r\n&lt;li&gt;Отримати інформацію про ваші персональні дані&lt;/li&gt;\r\n&lt;li&gt;Виправити неточні дані&lt;/li&gt;\r\n&lt;li&gt;Видалити ваші персональні дані&lt;/li&gt;\r\n&lt;li&gt;Відмовитися від маркетингових розсилок&lt;/li&gt;\r\n&lt;li&gt;Подати скаргу до контролюючого органу&lt;/li&gt;\r\n&lt;/ul&gt;'),
(1683, 376, '_privacy_sections_6_sec_content', 'field_6950fc5ee637d'),
(1684, 376, 'privacy_sections_7_sec_title', '8. Зміни до Політики'),
(1685, 376, '_privacy_sections_7_sec_title', 'field_6950fc4fe637c'),
(1686, 376, 'privacy_sections_7_sec_content', '&lt;p&gt;Ми залишаємо за собою право оновлювати цю Політику конфіденційності. Про суттєві зміни ми повідомимо на нашому сайті.&lt;/p&gt;'),
(1687, 376, '_privacy_sections_7_sec_content', 'field_6950fc5ee637d'),
(1688, 376, 'privacy_sections', '8'),
(1689, 376, '_privacy_sections', 'field_6950fc2be637b'),
(1690, 376, 'privacy_contact_title', '9. Контакти'),
(1691, 376, '_privacy_contact_title', 'field_6950fc878b189'),
(1692, 376, 'privacy_contact_intro', 'Якщо у вас є питання щодо Політики конфіденційності, зв\'яжіться з нами:'),
(1693, 376, '_privacy_contact_intro', 'field_6950fc978b18a'),
(1694, 376, 'privacy_email', 'teslenkopasha5@gmail.com'),
(1695, 376, '_privacy_email', 'field_6950fca78b18b'),
(1696, 376, 'privacy_phone', '+380 (95) 410-08-30'),
(1697, 376, '_privacy_phone', 'field_6950fcb48b18c'),
(1698, 376, 'privacy_address', 'м. Полтава, вул. Юліана Матвійчука'),
(1699, 376, '_privacy_address', 'field_6950fcc88b18d'),
(1700, 377, 'privacy_main_title', 'Політика конфіденційності'),
(1701, 377, '_privacy_main_title', 'field_6950fb59d4ae5'),
(1702, 377, 'privacy_update_label', 'Останнє оновлення:'),
(1703, 377, '_privacy_update_label', 'field_6950fc1de637a'),
(1704, 377, 'privacy_sections_0_sec_title', '1. Загальні положення'),
(1705, 377, '_privacy_sections_0_sec_title', 'field_6950fc4fe637c'),
(1706, 377, 'privacy_sections_0_sec_content', 'Ця Політика конфіденційності описує, як Mobile Store (далі — \"ми\", \"наш сайт\") збирає, використовує та захищає персональні дані користувачів нашого веб-сайту.\r\n\r\nВикористовуючи наш сайт, ви погоджуєтесь з умовами цієї Політики конфіденційності.'),
(1707, 377, '_privacy_sections_0_sec_content', 'field_6950fc5ee637d'),
(1708, 377, 'privacy_sections_1_sec_title', '2. Які дані ми збираємо'),
(1709, 377, '_privacy_sections_1_sec_title', 'field_6950fc4fe637c'),
(1710, 377, 'privacy_sections_1_sec_content', '<p>Ми можемо збирати наступну інформацію:</p>\r\n<ul>\r\n<li><strong>Контактні дані:</strong> ім\'я, прізвище, email, номер телефону</li>\r\n<li><strong>Адресні дані:</strong> адреса доставки (місто, відділення пошти)</li>\r\n<li><strong>Дані замовлень:</strong> історія покупок, обрані товари</li>\r\n<li><strong>Технічні дані:</strong> IP-адреса, тип браузера, операційна система</li>\r\n<li><strong>Cookies:</strong> файли cookie для покращення роботи сайту</li>\r\n</ul>'),
(1711, 377, '_privacy_sections_1_sec_content', 'field_6950fc5ee637d'),
(1712, 377, 'privacy_sections_2_sec_title', '3. Як ми використовуємо ваші дані'),
(1713, 377, '_privacy_sections_2_sec_title', 'field_6950fc4fe637c'),
(1714, 377, 'privacy_sections_2_sec_content', '<p>Зібрані дані використовуються для:</p>\r\n<ul>\r\n<li>Обробки та доставки замовлень</li>\r\n<li>Зв\'язку з вами щодо замовлень</li>\r\n<li>Покращення якості обслуговування</li>\r\n<li>Надсилання маркетингових повідомлень (за вашою згодою)</li>\r\n<li>Аналізу відвідуваності сайту</li>\r\n<li>Запобігання шахрайству</li>\r\n</ul>'),
(1715, 377, '_privacy_sections_2_sec_content', 'field_6950fc5ee637d'),
(1716, 377, 'privacy_sections_3_sec_title', '4. Захист даних'),
(1717, 377, '_privacy_sections_3_sec_title', 'field_6950fc4fe637c'),
(1718, 377, 'privacy_sections_3_sec_content', '<p>Ми вживаємо всіх необхідних заходів для захисту ваших персональних даних:</p>\r\n<ul>\r\n<li>Використання SSL-сертифіката для шифрування даних</li>\r\n<li>Обмежений доступ до персональних даних</li>\r\n<li>Регулярне оновлення систем безпеки</li>\r\n<li>Безпечне зберігання даних на захищених серверах</li>\r\n</ul>'),
(1719, 377, '_privacy_sections_3_sec_content', 'field_6950fc5ee637d'),
(1720, 377, 'privacy_sections_4_sec_title', '5. Передача даних третім особам'),
(1721, 377, '_privacy_sections_4_sec_title', 'field_6950fc4fe637c'),
(1722, 377, 'privacy_sections_4_sec_content', '<p>Ми не продаємо та не передаємо ваші персональні дані третім особам, за винятком наступних випадків:</p>\r\n<ul>\r\n<li><strong>Служби доставки:</strong> для виконання замовлення (Нова Пошта, Укрпошта)</li>\r\n<li><strong>Платіжні системи:</strong> для обробки оплати</li>\r\n<li><strong>Законодавчі вимоги:</strong> за запитом правоохоронних органів</li>\r\n</ul>'),
(1723, 377, '_privacy_sections_4_sec_content', 'field_6950fc5ee637d'),
(1724, 377, 'privacy_sections_5_sec_title', '6. Файли Cookie'),
(1725, 377, '_privacy_sections_5_sec_title', 'field_6950fc4fe637c'),
(1726, 377, 'privacy_sections_5_sec_content', '<p>Наш сайт використовує файли cookie для:</p>\r\n<ul>\r\n<li>Збереження товарів у кошику</li>\r\n<li>Запам\'ятовування ваших налаштувань</li>\r\n<li>Аналізу відвідуваності сайту</li>\r\n</ul>\r\n<p>Ви можете відключити cookie у налаштуваннях браузера, але це може вплинути на функціональність сайту.</p>'),
(1727, 377, '_privacy_sections_5_sec_content', 'field_6950fc5ee637d'),
(1728, 377, 'privacy_sections_6_sec_title', '7. Ваші права'),
(1729, 377, '_privacy_sections_6_sec_title', 'field_6950fc4fe637c'),
(1730, 377, 'privacy_sections_6_sec_content', '<p>Ви маєте право:</p>\r\n<ul>\r\n<li>Отримати інформацію про ваші персональні дані</li>\r\n<li>Виправити неточні дані</li>\r\n<li>Видалити ваші персональні дані</li>\r\n<li>Відмовитися від маркетингових розсилок</li>\r\n<li>Подати скаргу до контролюючого органу</li>\r\n</ul>'),
(1731, 377, '_privacy_sections_6_sec_content', 'field_6950fc5ee637d'),
(1732, 377, 'privacy_sections_7_sec_title', '8. Зміни до Політики'),
(1733, 377, '_privacy_sections_7_sec_title', 'field_6950fc4fe637c'),
(1734, 377, 'privacy_sections_7_sec_content', '<p>Ми залишаємо за собою право оновлювати цю Політику конфіденційності. Про суттєві зміни ми повідомимо на нашому сайті.</p>'),
(1735, 377, '_privacy_sections_7_sec_content', 'field_6950fc5ee637d'),
(1736, 377, 'privacy_sections', '8'),
(1737, 377, '_privacy_sections', 'field_6950fc2be637b'),
(1738, 377, 'privacy_contact_title', '9. Контакти'),
(1739, 377, '_privacy_contact_title', 'field_6950fc878b189'),
(1740, 377, 'privacy_contact_intro', 'Якщо у вас є питання щодо Політики конфіденційності, зв\'яжіться з нами:'),
(1741, 377, '_privacy_contact_intro', 'field_6950fc978b18a'),
(1742, 377, 'privacy_email', 'teslenkopasha5@gmail.com'),
(1743, 377, '_privacy_email', 'field_6950fca78b18b'),
(1744, 377, 'privacy_phone', '+380 (95) 410-08-30'),
(1745, 377, '_privacy_phone', 'field_6950fcb48b18c'),
(1746, 377, 'privacy_address', 'м. Полтава, вул. Юліана Матвійчука'),
(1747, 377, '_privacy_address', 'field_6950fcc88b18d'),
(1748, 378, '_menu_item_type', 'post_type'),
(1749, 378, '_menu_item_menu_item_parent', '0'),
(1750, 378, '_menu_item_object_id', '220'),
(1751, 378, '_menu_item_object', 'page'),
(1752, 378, '_menu_item_target', ''),
(1753, 378, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(1754, 378, '_menu_item_xfn', ''),
(1755, 378, '_menu_item_url', ''),
(1756, 378, '_menu_item_orphaned', '1766917141'),
(1757, 379, '_menu_item_type', 'post_type'),
(1758, 379, '_menu_item_menu_item_parent', '0'),
(1759, 379, '_menu_item_object_id', '220'),
(1760, 379, '_menu_item_object', 'page'),
(1761, 379, '_menu_item_target', ''),
(1762, 379, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(1763, 379, '_menu_item_xfn', ''),
(1764, 379, '_menu_item_url', ''),
(1766, 380, '_menu_item_type', 'post_type'),
(1767, 380, '_menu_item_menu_item_parent', '0'),
(1768, 380, '_menu_item_object_id', '42'),
(1769, 380, '_menu_item_object', 'page'),
(1770, 380, '_menu_item_target', ''),
(1771, 380, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(1772, 380, '_menu_item_xfn', ''),
(1773, 380, '_menu_item_url', ''),
(1775, 381, '_menu_item_type', 'post_type'),
(1776, 381, '_menu_item_menu_item_parent', '0'),
(1777, 381, '_menu_item_object_id', '38'),
(1778, 381, '_menu_item_object', 'page'),
(1779, 381, '_menu_item_target', ''),
(1780, 381, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(1781, 381, '_menu_item_xfn', ''),
(1782, 381, '_menu_item_url', ''),
(1784, 382, '_menu_item_type', 'post_type'),
(1785, 382, '_menu_item_menu_item_parent', '0'),
(1786, 382, '_menu_item_object_id', '39'),
(1787, 382, '_menu_item_object', 'page'),
(1788, 382, '_menu_item_target', ''),
(1789, 382, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(1790, 382, '_menu_item_xfn', ''),
(1791, 382, '_menu_item_url', ''),
(1793, 383, '_menu_item_type', 'post_type'),
(1794, 383, '_menu_item_menu_item_parent', '0'),
(1795, 383, '_menu_item_object_id', '40'),
(1796, 383, '_menu_item_object', 'page'),
(1797, 383, '_menu_item_target', ''),
(1798, 383, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(1799, 383, '_menu_item_xfn', ''),
(1800, 383, '_menu_item_url', ''),
(1802, 384, '_menu_item_type', 'post_type'),
(1803, 384, '_menu_item_menu_item_parent', '0'),
(1804, 384, '_menu_item_object_id', '58'),
(1805, 384, '_menu_item_object', 'page'),
(1806, 384, '_menu_item_target', ''),
(1807, 384, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(1808, 384, '_menu_item_xfn', ''),
(1809, 384, '_menu_item_url', ''),
(1811, 385, '_menu_item_type', 'post_type'),
(1812, 385, '_menu_item_menu_item_parent', '0'),
(1813, 385, '_menu_item_object_id', '37'),
(1814, 385, '_menu_item_object', 'page'),
(1815, 385, '_menu_item_target', ''),
(1816, 385, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(1817, 385, '_menu_item_xfn', ''),
(1818, 385, '_menu_item_url', ''),
(1820, 386, '_menu_item_type', 'custom'),
(1821, 386, '_menu_item_menu_item_parent', '0'),
(1822, 386, '_menu_item_object_id', '386'),
(1823, 386, '_menu_item_object', 'custom'),
(1824, 386, '_menu_item_target', ''),
(1825, 386, '_menu_item_classes', 'a:1:{i:0;s:0:\"\";}'),
(1826, 386, '_menu_item_xfn', ''),
(1827, 386, '_menu_item_url', '/phones/'),
(1829, 387, '_edit_lock', '1766926876:1'),
(1830, 388, '_edit_lock', '1766926912:1'),
(1831, 389, '_edit_lock', '1766927015:1');

-- --------------------------------------------------------

--
-- Table structure for table `wp_posts`
--

CREATE TABLE `wp_posts` (
  `ID` bigint UNSIGNED NOT NULL,
  `post_author` bigint UNSIGNED NOT NULL DEFAULT '0',
  `post_date` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_date_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_excerpt` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'publish',
  `comment_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'open',
  `ping_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'open',
  `post_password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `post_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `to_ping` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `pinged` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_modified_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `post_content_filtered` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `post_parent` bigint UNSIGNED NOT NULL DEFAULT '0',
  `guid` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `menu_order` int NOT NULL DEFAULT '0',
  `post_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'post',
  `post_mime_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `comment_count` bigint NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_posts`
--

INSERT INTO `wp_posts` (`ID`, `post_author`, `post_date`, `post_date_gmt`, `post_content`, `post_title`, `post_excerpt`, `post_status`, `comment_status`, `ping_status`, `post_password`, `post_name`, `to_ping`, `pinged`, `post_modified`, `post_modified_gmt`, `post_content_filtered`, `post_parent`, `guid`, `menu_order`, `post_type`, `post_mime_type`, `comment_count`) VALUES
(1, 1, '2025-12-11 07:39:08', '2025-12-11 07:39:08', '<!-- wp:paragraph -->\n<p>Welcome to WordPress. This is your first post. Edit or delete it, then start writing!</p>\n<!-- /wp:paragraph -->', 'Hello world!', '', 'publish', 'open', 'open', '', 'hello-world', '', '', '2025-12-11 07:39:08', '2025-12-11 07:39:08', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=1', 0, 'post', '', 1),
(5, 1, '2025-12-11 07:40:17', '2025-12-11 07:40:17', '<!-- wp:page-list /-->', 'Navigation', '', 'publish', 'closed', 'closed', '', 'navigation', '', '', '2025-12-11 07:40:17', '2025-12-11 07:40:17', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=5', 0, 'wp_navigation', '', 0),
(9, 1, '2025-12-11 10:54:42', '2025-12-11 10:54:42', 'Потужний ігровий смартфон з процесором Snapdragon 8 Elite, дисплеєм 185 Гц та унікальним матричним дисплеєм AniMe Vision на задній панелі. Ідеальний вибір для мобільного геймінгу без компромісів.', 'Asus ROG Phone 9 pro', '', 'publish', 'closed', 'closed', '', 'asus-rog-phone-9-pro', '', '', '2025-12-12 08:53:29', '2025-12-12 08:53:29', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=phone&#038;p=9', 0, 'phone', '', 0),
(12, 1, '2025-12-11 11:26:12', '2025-12-11 11:26:12', 'a:9:{s:8:\"location\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:9:\"post_type\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:5:\"phone\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";s:12:\"show_in_rest\";i:0;s:13:\"display_title\";s:0:\"\";}', 'Product Details', 'product-details', 'publish', 'closed', 'closed', '', 'group_693aaa06c3f47', '', '', '2025-12-12 08:52:28', '2025-12-12 08:52:28', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field-group&#038;p=12', 0, 'acf-field-group', '', 0),
(13, 1, '2025-12-11 11:26:12', '2025-12-11 11:26:12', 'a:14:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:6:\"number\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:3:\"min\";s:0:\"\";s:3:\"max\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:4:\"step\";s:0:\"\";s:7:\"prepend\";s:6:\"грн\";s:6:\"append\";s:0:\"\";}', 'Price', 'price', 'publish', 'closed', 'closed', '', 'field_693aaa07657f3', '', '', '2025-12-11 13:16:31', '2025-12-11 13:16:31', '', 12, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&#038;p=13', 0, 'acf-field', '', 0),
(14, 1, '2025-12-11 11:27:15', '2025-12-11 11:27:15', 'a:17:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:6:\"select\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:7:\"choices\";a:18:{s:14:\"Apple (iPhone)\";s:14:\"Apple (iPhone)\";s:7:\"Samsung\";s:7:\"Samsung\";s:6:\"Xiaomi\";s:6:\"Xiaomi\";s:6:\"Huawei\";s:6:\"Huawei\";s:5:\"Honor\";s:5:\"Honor\";s:6:\"Realme\";s:6:\"Realme\";s:4:\"OPPO\";s:4:\"OPPO\";s:4:\"Vivo\";s:4:\"Vivo\";s:7:\"OnePlus\";s:7:\"OnePlus\";s:14:\"Google (Pixel)\";s:14:\"Google (Pixel)\";s:13:\"Sony (Xperia)\";s:13:\"Sony (Xperia)\";s:8:\"Motorola\";s:8:\"Motorola\";s:18:\"Nokia (HMD Global)\";s:18:\"Nokia (HMD Global)\";s:3:\"ZTE\";s:3:\"ZTE\";s:25:\"Asus (ROG Phone, Zenfone)\";s:25:\"Asus (ROG Phone, Zenfone)\";s:5:\"Tecno\";s:5:\"Tecno\";s:7:\"Infinix\";s:7:\"Infinix\";s:7:\"Nothing\";s:7:\"Nothing\";}s:13:\"default_value\";b:0;s:13:\"return_format\";s:5:\"value\";s:8:\"multiple\";i:0;s:10:\"allow_null\";i:0;s:17:\"allow_in_bindings\";i:0;s:2:\"ui\";i:0;s:4:\"ajax\";i:0;s:11:\"placeholder\";s:0:\"\";s:14:\"create_options\";i:0;s:12:\"save_options\";i:0;}', 'Brand', 'brand', 'publish', 'closed', 'closed', '', 'field_693aaa5e0da1a', '', '', '2025-12-11 12:55:42', '2025-12-11 12:55:42', '', 12, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&#038;p=14', 1, 'acf-field', '', 0),
(15, 1, '2025-12-11 11:28:49', '2025-12-11 11:28:49', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Screen Size', 'screen_size', 'publish', 'closed', 'closed', '', 'field_693aaab613ab2', '', '', '2025-12-11 11:28:49', '2025-12-11 11:28:49', '', 12, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=15', 2, 'acf-field', '', 0),
(18, 1, '2025-12-11 11:36:30', '2025-12-11 11:36:30', 'a:35:{s:9:\"post_type\";s:5:\"phone\";s:22:\"advanced_configuration\";b:1;s:13:\"import_source\";s:0:\"\";s:11:\"import_date\";s:0:\"\";s:6:\"labels\";a:33:{s:4:\"name\";s:6:\"Phones\";s:13:\"singular_name\";s:5:\"Phone\";s:9:\"menu_name\";s:6:\"Phones\";s:9:\"all_items\";s:10:\"All Phones\";s:9:\"edit_item\";s:10:\"Edit Phone\";s:9:\"view_item\";s:10:\"View Phone\";s:10:\"view_items\";s:11:\"View Phones\";s:12:\"add_new_item\";s:13:\"Add New Phone\";s:7:\"add_new\";s:13:\"Add New Phone\";s:8:\"new_item\";s:9:\"New Phone\";s:17:\"parent_item_colon\";s:13:\"Parent Phone:\";s:12:\"search_items\";s:13:\"Search Phones\";s:9:\"not_found\";s:15:\"No phones found\";s:18:\"not_found_in_trash\";s:24:\"No phones found in Trash\";s:8:\"archives\";s:14:\"Phone Archives\";s:10:\"attributes\";s:16:\"Phone Attributes\";s:14:\"featured_image\";s:0:\"\";s:18:\"set_featured_image\";s:0:\"\";s:21:\"remove_featured_image\";s:0:\"\";s:18:\"use_featured_image\";s:0:\"\";s:16:\"insert_into_item\";s:17:\"Insert into phone\";s:21:\"uploaded_to_this_item\";s:22:\"Uploaded to this phone\";s:17:\"filter_items_list\";s:18:\"Filter phones list\";s:14:\"filter_by_date\";s:21:\"Filter phones by date\";s:21:\"items_list_navigation\";s:22:\"Phones list navigation\";s:10:\"items_list\";s:11:\"Phones list\";s:14:\"item_published\";s:16:\"Phone published.\";s:24:\"item_published_privately\";s:26:\"Phone published privately.\";s:22:\"item_reverted_to_draft\";s:24:\"Phone reverted to draft.\";s:14:\"item_scheduled\";s:16:\"Phone scheduled.\";s:12:\"item_updated\";s:14:\"Phone updated.\";s:9:\"item_link\";s:10:\"Phone Link\";s:21:\"item_link_description\";s:18:\"A link to a phone.\";}s:11:\"description\";s:0:\"\";s:6:\"public\";b:1;s:12:\"hierarchical\";b:0;s:19:\"exclude_from_search\";b:0;s:18:\"publicly_queryable\";b:1;s:7:\"show_ui\";b:1;s:12:\"show_in_menu\";b:1;s:17:\"admin_menu_parent\";s:0:\"\";s:17:\"show_in_admin_bar\";b:1;s:17:\"show_in_nav_menus\";b:1;s:12:\"show_in_rest\";b:1;s:9:\"rest_base\";s:0:\"\";s:14:\"rest_namespace\";s:5:\"wp/v2\";s:21:\"rest_controller_class\";s:24:\"WP_REST_Posts_Controller\";s:13:\"menu_position\";s:0:\"\";s:9:\"menu_icon\";a:2:{s:4:\"type\";s:9:\"dashicons\";s:5:\"value\";s:20:\"dashicons-smartphone\";}s:19:\"rename_capabilities\";b:0;s:24:\"singular_capability_name\";s:4:\"post\";s:22:\"plural_capability_name\";s:5:\"posts\";s:8:\"supports\";a:4:{i:0;s:5:\"title\";i:1;s:6:\"editor\";i:2;s:9:\"thumbnail\";i:3;s:13:\"custom-fields\";}s:10:\"taxonomies\";s:0:\"\";s:11:\"has_archive\";b:0;s:16:\"has_archive_slug\";s:0:\"\";s:7:\"rewrite\";a:4:{s:17:\"permalink_rewrite\";s:13:\"post_type_key\";s:10:\"with_front\";s:1:\"1\";s:5:\"feeds\";s:1:\"0\";s:5:\"pages\";s:1:\"1\";}s:9:\"query_var\";s:13:\"post_type_key\";s:14:\"query_var_name\";s:0:\"\";s:10:\"can_export\";b:1;s:16:\"delete_with_user\";b:0;s:20:\"register_meta_box_cb\";s:0:\"\";s:16:\"enter_title_here\";s:0:\"\";}', 'Phones', 'phones', 'publish', 'closed', 'closed', '', 'post_type_693aac9cccc28', '', '', '2025-12-11 11:36:30', '2025-12-11 11:36:30', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-post-type&#038;p=18', 0, 'acf-post-type', '', 0),
(20, 1, '2025-12-11 11:41:07', '2025-12-11 11:41:07', '', 'w_600', '', 'inherit', 'open', 'closed', '', 'w_600', '', '', '2025-12-11 11:41:07', '2025-12-11 11:41:07', '', 9, 'http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/2025/12/w_600.avif', 0, 'attachment', 'image/avif', 0),
(25, 1, '2025-12-11 13:04:35', '2025-12-11 13:04:35', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Resolution and refresh rate', 'resolution_and_refresh_rate', 'publish', 'closed', 'closed', '', 'field_693ac1482f80f', '', '', '2025-12-11 13:04:35', '2025-12-11 13:04:35', '', 12, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=25', 3, 'acf-field', '', 0),
(28, 1, '2025-12-11 13:07:04', '2025-12-11 13:07:04', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Processor', 'processor', 'publish', 'closed', 'closed', '', 'field_693ac1d39cfe6', '', '', '2025-12-11 13:07:04', '2025-12-11 13:07:04', '', 12, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=28', 4, 'acf-field', '', 0),
(29, 1, '2025-12-11 13:07:17', '2025-12-11 13:07:17', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'RAM', 'ram', 'publish', 'closed', 'closed', '', 'field_693ac1fde740b', '', '', '2025-12-11 13:07:17', '2025-12-11 13:07:17', '', 12, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=29', 5, 'acf-field', '', 0),
(30, 1, '2025-12-11 13:08:31', '2025-12-11 13:08:31', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Internal storage', 'internal_storage', 'publish', 'closed', 'closed', '', 'field_693ac24332999', '', '', '2025-12-11 13:08:31', '2025-12-11 13:08:31', '', 12, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=30', 6, 'acf-field', '', 0),
(31, 1, '2025-12-11 13:08:45', '2025-12-11 13:08:45', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Main camera', 'main_camera', 'publish', 'closed', 'closed', '', 'field_693ac25598aa6', '', '', '2025-12-11 13:08:45', '2025-12-11 13:08:45', '', 12, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=31', 7, 'acf-field', '', 0),
(32, 1, '2025-12-11 13:09:04', '2025-12-11 13:09:04', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Front camera', 'front_camera', 'publish', 'closed', 'closed', '', 'field_693ac262d0971', '', '', '2025-12-11 13:09:04', '2025-12-11 13:09:04', '', 12, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=32', 8, 'acf-field', '', 0),
(33, 1, '2025-12-11 13:09:20', '2025-12-11 13:09:20', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Battery', 'battery', 'publish', 'closed', 'closed', '', 'field_693ac2782337e', '', '', '2025-12-11 13:09:20', '2025-12-11 13:09:20', '', 12, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=33', 9, 'acf-field', '', 0),
(34, 1, '2025-12-11 13:09:35', '2025-12-11 13:09:35', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Operating system', 'operating_system', 'publish', 'closed', 'closed', '', 'field_693ac28529c5d', '', '', '2025-12-11 13:09:35', '2025-12-11 13:09:35', '', 12, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=34', 10, 'acf-field', '', 0),
(35, 1, '2025-12-11 13:10:21', '2025-12-11 13:10:21', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Networks and connectivity', 'networks_and_connectivity', 'publish', 'closed', 'closed', '', 'field_693ac2b503d64', '', '', '2025-12-11 13:10:21', '2025-12-11 13:10:21', '', 12, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=35', 11, 'acf-field', '', 0),
(37, 1, '2025-12-11 13:34:58', '2025-12-11 13:34:58', '', 'Про нас', '', 'publish', 'closed', 'closed', '', 'about', '', '', '2025-12-27 16:44:03', '2025-12-27 16:44:03', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?page_id=37', 0, 'page', '', 0),
(38, 1, '2025-12-11 13:34:58', '2025-12-11 13:34:58', '', 'Доставка', '', 'publish', 'closed', 'closed', '', 'delivery', '', '', '2025-12-27 18:30:00', '2025-12-27 18:30:00', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?page_id=38', 0, 'page', '', 0),
(39, 1, '2025-12-11 13:34:58', '2025-12-11 13:34:58', '', 'Контакти', '', 'publish', 'closed', 'closed', '', 'contacts', '', '', '2025-12-27 18:48:02', '2025-12-27 18:48:02', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?page_id=39', 0, 'page', '', 0),
(40, 1, '2025-12-11 13:34:58', '2025-12-11 13:34:58', '', 'Кошик', '', 'publish', 'closed', 'closed', '', 'cart', '', '', '2025-12-28 07:42:10', '2025-12-28 07:42:10', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?page_id=40', 0, 'page', '', 0),
(41, 1, '2025-12-11 13:34:58', '2025-12-11 13:34:58', '', 'Оформлення замовлення', '', 'publish', 'closed', 'closed', '', 'checkout', '', '', '2025-12-28 08:21:33', '2025-12-28 08:21:33', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?page_id=41', 0, 'page', '', 0),
(42, 1, '2025-12-11 13:34:58', '2025-12-11 13:34:58', '', 'Вхід та реєстрація', '', 'publish', 'closed', 'closed', '', 'login', '', '', '2025-12-28 09:40:23', '2025-12-28 09:40:23', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?page_id=42', 0, 'page', '', 0),
(43, 1, '2025-12-11 13:34:58', '2025-12-11 13:34:58', '', 'Політика конфіденційності', '', 'publish', 'closed', 'closed', '', 'privacy', '', '', '2025-12-28 09:58:26', '2025-12-28 09:58:26', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?page_id=43', 0, 'page', '', 0),
(48, 1, '2025-12-11 14:39:40', '2025-12-11 14:39:40', '<span class=\"citation-323 citation-end-323\">Ультра-флагман з титановою рамкою, вбудованим S Pen та найпотужнішою квадрокамерою на 200 МП.</span> <span class=\"citation-322 citation-end-322\">Нова ера Galaxy AI та неперевершена продуктивність завдяки процесору Snapdragon 8 Elite.</span>', 'Samsung Galaxy S25 Ultra', '', 'publish', 'closed', 'closed', '', 'samsung-galaxy-s25-ultra', '', '', '2025-12-13 10:36:16', '2025-12-13 10:36:16', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=phone&#038;p=48', 0, 'phone', '', 0),
(49, 1, '2025-12-11 14:41:17', '2025-12-11 14:41:17', '', 'S25-Ultra-Titanium-Black', '', 'inherit', 'open', 'closed', '', 's25-ultra-titanium-black', '', '', '2025-12-11 14:41:17', '2025-12-11 14:41:17', '', 48, 'http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/2025/12/S25-Ultra-Titanium-Black.webp', 0, 'attachment', 'image/webp', 0),
(57, 1, '2025-12-12 08:52:28', '2025-12-12 08:52:28', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:10:\"true_false\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:7:\"message\";s:0:\"\";s:13:\"default_value\";i:0;s:17:\"allow_in_bindings\";i:0;s:2:\"ui\";i:0;s:10:\"ui_on_text\";s:0:\"\";s:11:\"ui_off_text\";s:0:\"\";}', 'in_stock', 'in_stock', 'publish', 'closed', 'closed', '', 'field_693bd7ad5fd01', '', '', '2025-12-12 08:52:28', '2025-12-12 08:52:28', '', 12, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=57', 12, 'acf-field', '', 0),
(58, 1, '2025-12-12 09:22:42', '2025-12-12 09:22:42', '', 'Особистий кабінет', '', 'publish', 'closed', 'closed', '', 'my-account', '', '', '2025-12-28 06:58:23', '2025-12-28 06:58:23', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?page_id=58', 0, 'page', '', 0),
(64, 1, '2025-12-12 13:52:19', '2025-12-12 13:52:19', 'a:9:{s:8:\"location\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:9:\"post_type\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:11:\"promo-codes\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";s:12:\"show_in_rest\";i:0;s:13:\"display_title\";s:0:\"\";}', 'promo code details', 'promo-code-details', 'publish', 'closed', 'closed', '', 'group_693c1dfd6d565', '', '', '2025-12-27 18:10:35', '2025-12-27 18:10:35', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field-group&#038;p=64', 0, 'acf-field-group', '', 0),
(65, 1, '2025-12-12 13:52:19', '2025-12-12 13:52:19', 'a:14:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:6:\"number\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:3:\"min\";s:0:\"\";s:3:\"max\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:4:\"step\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'discount type', 'discount_type', 'publish', 'closed', 'closed', '', 'field_693c1dfd8013f', '', '', '2025-12-27 18:10:35', '2025-12-27 18:10:35', '', 64, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&#038;p=65', 0, 'acf-field', '', 0),
(66, 1, '2025-12-12 13:54:07', '2025-12-12 13:54:07', 'a:14:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:6:\"number\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:3:\"min\";s:0:\"\";s:3:\"max\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:4:\"step\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Discount amount', 'discount_amount', 'publish', 'closed', 'closed', '', 'field_693c1e734667b', '', '', '2025-12-27 18:10:35', '2025-12-27 18:10:35', '', 64, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&#038;p=66', 1, 'acf-field', '', 0),
(67, 1, '2025-12-12 13:54:37', '2025-12-12 13:54:37', 'a:14:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:6:\"number\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:3:\"min\";s:0:\"\";s:3:\"max\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:4:\"step\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Minimum order amount', 'minimum_order_amount', 'publish', 'closed', 'closed', '', 'field_693c1e8f1ea24', '', '', '2025-12-27 18:10:35', '2025-12-27 18:10:35', '', 64, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&#038;p=67', 2, 'acf-field', '', 0),
(68, 1, '2025-12-12 13:55:03', '2025-12-12 13:55:03', 'a:14:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:6:\"number\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:3:\"min\";s:0:\"\";s:3:\"max\";s:0:\"\";s:17:\"allow_in_bindings\";i:0;s:11:\"placeholder\";s:0:\"\";s:4:\"step\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Maximum usage', 'maximum_usage', 'publish', 'closed', 'closed', '', 'field_693c1eaec84eb', '', '', '2025-12-27 18:10:35', '2025-12-27 18:10:35', '', 64, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&#038;p=68', 3, 'acf-field', '', 0),
(69, 1, '2025-12-12 13:55:44', '2025-12-12 13:55:44', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:11:\"date_picker\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:14:\"display_format\";s:5:\"d/m/Y\";s:13:\"return_format\";s:5:\"d/m/Y\";s:9:\"first_day\";i:1;s:23:\"default_to_current_date\";i:0;s:17:\"allow_in_bindings\";i:0;}', 'End date', 'end_date', 'publish', 'closed', 'closed', '', 'field_693c1ec6002e8', '', '', '2025-12-27 18:10:35', '2025-12-27 18:10:35', '', 64, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&#038;p=69', 4, 'acf-field', '', 0),
(70, 1, '2025-12-12 13:56:05', '2025-12-12 13:56:05', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:10:\"true_false\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:7:\"message\";s:0:\"\";s:13:\"default_value\";i:0;s:17:\"allow_in_bindings\";i:0;s:2:\"ui\";i:0;s:10:\"ui_on_text\";s:0:\"\";s:11:\"ui_off_text\";s:0:\"\";}', 'Activity', 'activity', 'publish', 'closed', 'closed', '', 'field_693c1eef5184e', '', '', '2025-12-27 18:10:35', '2025-12-27 18:10:35', '', 64, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&#038;p=70', 5, 'acf-field', '', 0),
(71, 1, '2025-12-12 14:11:35', '2025-12-12 14:11:35', '', 'WELCOME10', '', 'publish', 'closed', 'closed', '', 'welcome10', '', '', '2025-12-12 14:31:15', '2025-12-12 14:31:15', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=promo_code&#038;p=71', 0, 'promo_code', '', 0),
(73, 1, '2025-12-12 14:17:34', '2025-12-12 14:17:34', 'a:35:{s:9:\"post_type\";s:11:\"promo-codes\";s:22:\"advanced_configuration\";b:0;s:13:\"import_source\";s:0:\"\";s:11:\"import_date\";s:0:\"\";s:6:\"labels\";a:33:{s:4:\"name\";s:10:\"promo code\";s:13:\"singular_name\";s:11:\"promo codes\";s:9:\"menu_name\";s:10:\"promo code\";s:9:\"all_items\";s:14:\"All promo code\";s:9:\"edit_item\";s:16:\"Edit promo codes\";s:9:\"view_item\";s:16:\"View promo codes\";s:10:\"view_items\";s:15:\"View promo code\";s:12:\"add_new_item\";s:19:\"Add New promo codes\";s:7:\"add_new\";s:19:\"Add New promo codes\";s:8:\"new_item\";s:15:\"New promo codes\";s:17:\"parent_item_colon\";s:19:\"Parent promo codes:\";s:12:\"search_items\";s:17:\"Search promo code\";s:9:\"not_found\";s:19:\"No promo code found\";s:18:\"not_found_in_trash\";s:28:\"No promo code found in Trash\";s:8:\"archives\";s:20:\"promo codes Archives\";s:10:\"attributes\";s:22:\"promo codes Attributes\";s:14:\"featured_image\";s:0:\"\";s:18:\"set_featured_image\";s:0:\"\";s:21:\"remove_featured_image\";s:0:\"\";s:18:\"use_featured_image\";s:0:\"\";s:16:\"insert_into_item\";s:23:\"Insert into promo codes\";s:21:\"uploaded_to_this_item\";s:28:\"Uploaded to this promo codes\";s:17:\"filter_items_list\";s:22:\"Filter promo code list\";s:14:\"filter_by_date\";s:25:\"Filter promo code by date\";s:21:\"items_list_navigation\";s:26:\"promo code list navigation\";s:10:\"items_list\";s:15:\"promo code list\";s:14:\"item_published\";s:22:\"promo codes published.\";s:24:\"item_published_privately\";s:32:\"promo codes published privately.\";s:22:\"item_reverted_to_draft\";s:30:\"promo codes reverted to draft.\";s:14:\"item_scheduled\";s:22:\"promo codes scheduled.\";s:12:\"item_updated\";s:20:\"promo codes updated.\";s:9:\"item_link\";s:16:\"promo codes Link\";s:21:\"item_link_description\";s:24:\"A link to a promo codes.\";}s:11:\"description\";s:0:\"\";s:6:\"public\";b:1;s:12:\"hierarchical\";b:0;s:19:\"exclude_from_search\";b:0;s:18:\"publicly_queryable\";b:1;s:7:\"show_ui\";b:1;s:12:\"show_in_menu\";b:1;s:17:\"admin_menu_parent\";s:0:\"\";s:17:\"show_in_admin_bar\";b:1;s:17:\"show_in_nav_menus\";b:1;s:12:\"show_in_rest\";b:1;s:9:\"rest_base\";s:0:\"\";s:14:\"rest_namespace\";s:5:\"wp/v2\";s:21:\"rest_controller_class\";s:24:\"WP_REST_Posts_Controller\";s:13:\"menu_position\";s:0:\"\";s:9:\"menu_icon\";a:2:{s:4:\"type\";s:9:\"dashicons\";s:5:\"value\";s:20:\"dashicons-admin-post\";}s:19:\"rename_capabilities\";b:0;s:24:\"singular_capability_name\";s:4:\"post\";s:22:\"plural_capability_name\";s:5:\"posts\";s:8:\"supports\";a:4:{i:0;s:5:\"title\";i:1;s:6:\"editor\";i:2;s:9:\"thumbnail\";i:3;s:13:\"custom-fields\";}s:10:\"taxonomies\";s:0:\"\";s:11:\"has_archive\";b:0;s:16:\"has_archive_slug\";s:0:\"\";s:7:\"rewrite\";a:4:{s:17:\"permalink_rewrite\";s:13:\"post_type_key\";s:10:\"with_front\";s:1:\"1\";s:5:\"feeds\";s:1:\"0\";s:5:\"pages\";s:1:\"1\";}s:9:\"query_var\";s:13:\"post_type_key\";s:14:\"query_var_name\";s:0:\"\";s:10:\"can_export\";b:1;s:16:\"delete_with_user\";b:0;s:20:\"register_meta_box_cb\";s:0:\"\";s:16:\"enter_title_here\";s:0:\"\";}', 'promo code', 'promo-code', 'trash', 'closed', 'closed', '', 'post_type_693c23efc426f__trashed', '', '', '2025-12-12 14:32:31', '2025-12-12 14:32:31', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-post-type&#038;p=73', 0, 'acf-post-type', '', 0),
(80, 1, '2025-12-12 15:23:21', '2025-12-12 15:23:21', '', 'Оплата', '', 'publish', 'closed', 'closed', '', 'payment', '', '', '2025-12-28 08:47:28', '2025-12-28 08:47:28', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/payment/', 0, 'page', '', 0),
(81, 1, '2025-12-12 15:23:21', '2025-12-12 15:23:21', '', 'Результат оплати', '', 'publish', 'closed', 'closed', '', 'payment-result', '', '', '2025-12-28 09:15:50', '2025-12-28 09:15:50', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/payment-result/', 0, 'page', '', 0),
(86, 1, '2025-12-13 09:13:10', '2025-12-13 09:13:10', '', 'woocommerce-placeholder', '', 'inherit', 'open', 'closed', '', 'woocommerce-placeholder', '', '', '2025-12-13 09:13:10', '2025-12-13 09:13:10', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/2025/12/woocommerce-placeholder.webp', 0, 'attachment', 'image/webp', 0),
(92, 1, '2025-12-13 09:14:41', '2025-12-13 09:14:41', '{\"fontFamily\":\"Inter, sans-serif\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/inter/inter.svg\"}', 'Inter', '', 'publish', 'closed', 'closed', '', 'inter', '', '', '2025-12-13 09:14:41', '2025-12-13 09:14:41', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/inter/', 0, 'wp_font_family', '', 0),
(93, 1, '2025-12-13 09:14:41', '2025-12-13 09:14:41', '{\"fontFamily\":\"\\\"Bodoni Moda\\\", serif\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/bodoni-moda/bodoni-moda.svg\"}', 'Bodoni Moda', '', 'publish', 'closed', 'closed', '', 'bodoni-moda', '', '', '2025-12-13 09:14:41', '2025-12-13 09:14:41', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/bodoni-moda/', 0, 'wp_font_family', '', 0),
(94, 1, '2025-12-13 09:14:41', '2025-12-13 09:14:41', '{\"fontFamily\":\"Overpass, sans-serif\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/overpass/overpass.svg\"}', 'Overpass', '', 'publish', 'closed', 'closed', '', 'overpass', '', '', '2025-12-13 09:14:41', '2025-12-13 09:14:41', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/overpass/', 0, 'wp_font_family', '', 0),
(95, 1, '2025-12-13 09:14:41', '2025-12-13 09:14:41', '{\"fontFamily\":\"\\\"Albert Sans\\\", sans-serif\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/albert-sans/albert-sans.svg\"}', 'Albert Sans', '', 'publish', 'closed', 'closed', '', 'albert-sans', '', '', '2025-12-13 09:14:41', '2025-12-13 09:14:41', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/albert-sans/', 0, 'wp_font_family', '', 0),
(96, 1, '2025-12-13 09:14:41', '2025-12-13 09:14:41', '{\"fontFamily\":\"Lora, serif\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/lora/lora.svg\"}', 'Lora', '', 'publish', 'closed', 'closed', '', 'lora', '', '', '2025-12-13 09:14:41', '2025-12-13 09:14:41', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/lora/', 0, 'wp_font_family', '', 0),
(97, 1, '2025-12-13 09:14:41', '2025-12-13 09:14:41', '{\"fontFamily\":\"Montserrat, sans-serif\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/montserrat/montserrat.svg\"}', 'Montserrat', '', 'publish', 'closed', 'closed', '', 'montserrat', '', '', '2025-12-13 09:14:41', '2025-12-13 09:14:41', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/montserrat/', 0, 'wp_font_family', '', 0),
(98, 1, '2025-12-13 09:14:41', '2025-12-13 09:14:41', '{\"fontFamily\":\"Arvo, serif\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/arvo/arvo.svg\"}', 'Arvo', '', 'publish', 'closed', 'closed', '', 'arvo', '', '', '2025-12-13 09:14:41', '2025-12-13 09:14:41', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/arvo/', 0, 'wp_font_family', '', 0),
(99, 1, '2025-12-13 09:14:41', '2025-12-13 09:14:41', '{\"fontFamily\":\"Rubik, sans-serif\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/rubik/rubik.svg\"}', 'Rubik', '', 'publish', 'closed', 'closed', '', 'rubik', '', '', '2025-12-13 09:14:41', '2025-12-13 09:14:41', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/rubik/', 0, 'wp_font_family', '', 0),
(100, 1, '2025-12-13 09:14:41', '2025-12-13 09:14:41', '{\"fontFamily\":\"Newsreader, serif\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/newsreader/newsreader.svg\"}', 'Newsreader', '', 'publish', 'closed', 'closed', '', 'newsreader', '', '', '2025-12-13 09:14:41', '2025-12-13 09:14:41', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/newsreader/', 0, 'wp_font_family', '', 0),
(101, 1, '2025-12-13 09:14:41', '2025-12-13 09:14:41', '{\"fontFamily\":\"Cormorant, serif\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/cormorant/cormorant.svg\"}', 'Cormorant', '', 'publish', 'closed', 'closed', '', 'cormorant', '', '', '2025-12-13 09:14:41', '2025-12-13 09:14:41', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/cormorant/', 0, 'wp_font_family', '', 0),
(102, 1, '2025-12-13 09:14:41', '2025-12-13 09:14:41', '{\"fontFamily\":\"\\\"Work Sans\\\", sans-serif\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/work-sans/work-sans.svg\"}', 'Work Sans', '', 'publish', 'closed', 'closed', '', 'work-sans', '', '', '2025-12-13 09:14:41', '2025-12-13 09:14:41', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/work-sans/', 0, 'wp_font_family', '', 0),
(103, 1, '2025-12-13 09:14:41', '2025-12-13 09:14:41', '{\"fontFamily\":\"Raleway, sans-serif\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/raleway/raleway.svg\"}', 'Raleway', '', 'publish', 'closed', 'closed', '', 'raleway', '', '', '2025-12-13 09:14:41', '2025-12-13 09:14:41', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/raleway/', 0, 'wp_font_family', '', 0),
(104, 1, '2025-12-13 09:14:42', '2025-12-13 09:14:42', '{\"fontFamily\":\"Inter\",\"fontStyle\":\"normal\",\"fontWeight\":\"400\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/UcCO3FwrK3iLTeHuS_nVMrMxCp50SjIw2boKoduKmMEVuLyfMZ1rib2Bg-4.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/inter/inter-400-normal.svg\"}', 'inter;normal;400;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'internormal400100u0-10ffff', '', '', '2025-12-13 09:14:42', '2025-12-13 09:14:42', '', 92, 'http://ready-for-feedback3.com/ppfc/teslenko/internormal400100u0-10ffff/', 0, 'wp_font_face', '', 0),
(105, 1, '2025-12-13 09:14:42', '2025-12-13 09:14:42', '{\"fontFamily\":\"Inter\",\"fontStyle\":\"normal\",\"fontWeight\":\"500\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/UcCO3FwrK3iLTeHuS_nVMrMxCp50SjIw2boKoduKmMEVuI6fMZ1rib2Bg-4.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/inter/inter-500-normal.svg\"}', 'inter;normal;500;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'internormal500100u0-10ffff', '', '', '2025-12-13 09:14:42', '2025-12-13 09:14:42', '', 92, 'http://ready-for-feedback3.com/ppfc/teslenko/internormal500100u0-10ffff/', 0, 'wp_font_face', '', 0),
(106, 1, '2025-12-13 09:14:43', '2025-12-13 09:14:43', '{\"fontFamily\":\"Inter\",\"fontStyle\":\"normal\",\"fontWeight\":\"600\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/UcCO3FwrK3iLTeHuS_nVMrMxCp50SjIw2boKoduKmMEVuGKYMZ1rib2Bg-4.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/inter/inter-600-normal.svg\"}', 'inter;normal;600;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'internormal600100u0-10ffff', '', '', '2025-12-13 09:14:43', '2025-12-13 09:14:43', '', 92, 'http://ready-for-feedback3.com/ppfc/teslenko/internormal600100u0-10ffff/', 0, 'wp_font_face', '', 0),
(107, 1, '2025-12-13 09:14:43', '2025-12-13 09:14:43', '{\"fontFamily\":\"Inter\",\"fontStyle\":\"italic\",\"fontWeight\":\"400\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/UcCM3FwrK3iLTcvneQg7Ca725JhhKnNqk4j1ebLhAm8SrXTc2dthiJ-Ek-7MeA.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/inter/inter-400-italic.svg\"}', 'inter;italic;400;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'interitalic400100u0-10ffff', '', '', '2025-12-13 09:14:43', '2025-12-13 09:14:43', '', 92, 'http://ready-for-feedback3.com/ppfc/teslenko/interitalic400100u0-10ffff/', 0, 'wp_font_face', '', 0),
(108, 1, '2025-12-13 09:14:44', '2025-12-13 09:14:44', '{\"fontFamily\":\"Inter\",\"fontStyle\":\"italic\",\"fontWeight\":\"500\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/UcCM3FwrK3iLTcvneQg7Ca725JhhKnNqk4j1ebLhAm8SrXTc69thiJ-Ek-7MeA.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/inter/inter-500-italic.svg\"}', 'inter;italic;500;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'interitalic500100u0-10ffff', '', '', '2025-12-13 09:14:44', '2025-12-13 09:14:44', '', 92, 'http://ready-for-feedback3.com/ppfc/teslenko/interitalic500100u0-10ffff/', 0, 'wp_font_face', '', 0),
(109, 1, '2025-12-13 09:14:45', '2025-12-13 09:14:45', '{\"fontFamily\":\"Inter\",\"fontStyle\":\"italic\",\"fontWeight\":\"600\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/UcCM3FwrK3iLTcvneQg7Ca725JhhKnNqk4j1ebLhAm8SrXTcB9xhiJ-Ek-7MeA.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/inter/inter-600-italic.svg\"}', 'inter;italic;600;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'interitalic600100u0-10ffff', '', '', '2025-12-13 09:14:45', '2025-12-13 09:14:45', '', 92, 'http://ready-for-feedback3.com/ppfc/teslenko/interitalic600100u0-10ffff/', 0, 'wp_font_face', '', 0),
(110, 1, '2025-12-13 09:14:45', '2025-12-13 09:14:45', '{\"fontFamily\":\"\\\"Bodoni Moda\\\"\",\"fontStyle\":\"normal\",\"fontWeight\":\"400\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/aFT67PxzY382XsXX63LUYL6GYFcan6NJrKp-VPjfJMShrpsGFUt8oU7awIVytVjMYwE.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/bodoni-moda/bodoni-moda-400-normal.svg\"}', 'bodoni moda;normal;400;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'bodoni-modanormal400100u0-10ffff', '', '', '2025-12-13 09:14:45', '2025-12-13 09:14:45', '', 93, 'http://ready-for-feedback3.com/ppfc/teslenko/bodoni-modanormal400100u0-10ffff/', 0, 'wp_font_face', '', 0),
(111, 1, '2025-12-13 09:14:46', '2025-12-13 09:14:46', '{\"fontFamily\":\"\\\"Bodoni Moda\\\"\",\"fontStyle\":\"italic\",\"fontWeight\":\"400\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/aFT07PxzY382XsXX63LUYJSPUqb0pL6OQqxrZLnVbvZedvJtj-V7tIaZKMN4tHrJcwHqoQ.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/bodoni-moda/bodoni-moda-400-italic.svg\"}', 'bodoni moda;italic;400;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'bodoni-modaitalic400100u0-10ffff', '', '', '2025-12-13 09:14:46', '2025-12-13 09:14:46', '', 93, 'http://ready-for-feedback3.com/ppfc/teslenko/bodoni-modaitalic400100u0-10ffff/', 0, 'wp_font_face', '', 0),
(112, 1, '2025-12-13 09:14:46', '2025-12-13 09:14:46', '{\"fontFamily\":\"Overpass\",\"fontStyle\":\"normal\",\"fontWeight\":\"300\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/qFda35WCmI96Ajtm83upeyoaX6QPnlo6ovPrPJCLtce-og.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/overpass/overpass-300-normal.svg\"}', 'overpass;normal;300;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'overpassnormal300100u0-10ffff', '', '', '2025-12-13 09:14:46', '2025-12-13 09:14:46', '', 94, 'http://ready-for-feedback3.com/ppfc/teslenko/overpassnormal300100u0-10ffff/', 0, 'wp_font_face', '', 0),
(113, 1, '2025-12-13 09:14:46', '2025-12-13 09:14:46', '{\"fontFamily\":\"Overpass\",\"fontStyle\":\"normal\",\"fontWeight\":\"400\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/qFda35WCmI96Ajtm83upeyoaX6QPnlo6_PPrPJCLtce-og.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/overpass/overpass-400-normal.svg\"}', 'overpass;normal;400;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'overpassnormal400100u0-10ffff', '', '', '2025-12-13 09:14:46', '2025-12-13 09:14:46', '', 94, 'http://ready-for-feedback3.com/ppfc/teslenko/overpassnormal400100u0-10ffff/', 0, 'wp_font_face', '', 0),
(114, 1, '2025-12-13 09:14:47', '2025-12-13 09:14:47', '{\"fontFamily\":\"Overpass\",\"fontStyle\":\"italic\",\"fontWeight\":\"300\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/qFdU35WCmI96Ajtm81GgSdXCNs-VMF0vNLBdepqKl8Kuosgz.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/overpass/overpass-300-italic.svg\"}', 'overpass;italic;300;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'overpassitalic300100u0-10ffff', '', '', '2025-12-13 09:14:47', '2025-12-13 09:14:47', '', 94, 'http://ready-for-feedback3.com/ppfc/teslenko/overpassitalic300100u0-10ffff/', 0, 'wp_font_face', '', 0),
(115, 1, '2025-12-13 09:14:48', '2025-12-13 09:14:48', '{\"fontFamily\":\"Overpass\",\"fontStyle\":\"italic\",\"fontWeight\":\"400\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/qFdU35WCmI96Ajtm81GgSdXCNs-VMF0vNLADepqKl8Kuosgz.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/overpass/overpass-400-italic.svg\"}', 'overpass;italic;400;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'overpassitalic400100u0-10ffff', '', '', '2025-12-13 09:14:48', '2025-12-13 09:14:48', '', 94, 'http://ready-for-feedback3.com/ppfc/teslenko/overpassitalic400100u0-10ffff/', 0, 'wp_font_face', '', 0),
(116, 1, '2025-12-13 09:14:48', '2025-12-13 09:14:48', '{\"fontFamily\":\"\\\"Albert Sans\\\"\",\"fontStyle\":\"normal\",\"fontWeight\":\"700\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/i7dZIFdwYjGaAMFtZd_QA3xXSKZqhr-TenSHTJT_qY32TxAj1g.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/albert-sans/albert-sans-700-normal.svg\"}', 'albert sans;normal;700;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'albert-sansnormal700100u0-10ffff', '', '', '2025-12-13 09:14:48', '2025-12-13 09:14:48', '', 95, 'http://ready-for-feedback3.com/ppfc/teslenko/albert-sansnormal700100u0-10ffff/', 0, 'wp_font_face', '', 0),
(117, 1, '2025-12-13 09:14:49', '2025-12-13 09:14:49', '{\"fontFamily\":\"\\\"Albert Sans\\\"\",\"fontStyle\":\"italic\",\"fontWeight\":\"700\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/i7dfIFdwYjGaAMFtZd_QA1Zeelmy79QJ1HOSY9Dw6If3bRUz1r5t.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/albert-sans/albert-sans-700-italic.svg\"}', 'albert sans;italic;700;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'albert-sansitalic700100u0-10ffff', '', '', '2025-12-13 09:14:49', '2025-12-13 09:14:49', '', 95, 'http://ready-for-feedback3.com/ppfc/teslenko/albert-sansitalic700100u0-10ffff/', 0, 'wp_font_face', '', 0),
(118, 1, '2025-12-13 09:14:50', '2025-12-13 09:14:50', '{\"fontFamily\":\"Lora\",\"fontStyle\":\"normal\",\"fontWeight\":\"400\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/0QI6MX1D_JOuGQbT0gvTJPa787weuyJDmKxemMeZ.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/lora/lora-400-normal.svg\"}', 'lora;normal;400;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'loranormal400100u0-10ffff', '', '', '2025-12-13 09:14:50', '2025-12-13 09:14:50', '', 96, 'http://ready-for-feedback3.com/ppfc/teslenko/loranormal400100u0-10ffff/', 0, 'wp_font_face', '', 0),
(119, 1, '2025-12-13 09:14:53', '2025-12-13 09:14:53', '{\"fontFamily\":\"Lora\",\"fontStyle\":\"italic\",\"fontWeight\":\"400\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/0QI8MX1D_JOuMw_hLdO6T2wV9KnW-MoFkq18ndeZzZ0.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/lora/lora-400-italic.svg\"}', 'lora;italic;400;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'loraitalic400100u0-10ffff', '', '', '2025-12-13 09:14:53', '2025-12-13 09:14:53', '', 96, 'http://ready-for-feedback3.com/ppfc/teslenko/loraitalic400100u0-10ffff/', 0, 'wp_font_face', '', 0),
(120, 1, '2025-12-13 09:14:53', '2025-12-13 09:14:53', '{\"fontFamily\":\"Montserrat\",\"fontStyle\":\"normal\",\"fontWeight\":\"500\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/JTUHjIg1_i6t8kCHKm4532VJOt5-QNFgpCtZ6Ew7Y3tcoqK5.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/montserrat/montserrat-500-normal.svg\"}', 'montserrat;normal;500;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'montserratnormal500100u0-10ffff', '', '', '2025-12-13 09:14:53', '2025-12-13 09:14:53', '', 97, 'http://ready-for-feedback3.com/ppfc/teslenko/montserratnormal500100u0-10ffff/', 0, 'wp_font_face', '', 0),
(121, 1, '2025-12-13 09:14:54', '2025-12-13 09:14:54', '{\"fontFamily\":\"Montserrat\",\"fontStyle\":\"normal\",\"fontWeight\":\"700\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/JTUHjIg1_i6t8kCHKm4532VJOt5-QNFgpCuM70w7Y3tcoqK5.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/montserrat/montserrat-700-normal.svg\"}', 'montserrat;normal;700;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'montserratnormal700100u0-10ffff', '', '', '2025-12-13 09:14:54', '2025-12-13 09:14:54', '', 97, 'http://ready-for-feedback3.com/ppfc/teslenko/montserratnormal700100u0-10ffff/', 0, 'wp_font_face', '', 0),
(122, 1, '2025-12-13 09:14:55', '2025-12-13 09:14:55', '{\"fontFamily\":\"Montserrat\",\"fontStyle\":\"italic\",\"fontWeight\":\"500\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/JTUFjIg1_i6t8kCHKm459Wx7xQYXK0vOoz6jq5Z9aXp-p7K5ILg.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/montserrat/montserrat-500-italic.svg\"}', 'montserrat;italic;500;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'montserratitalic500100u0-10ffff', '', '', '2025-12-13 09:14:55', '2025-12-13 09:14:55', '', 97, 'http://ready-for-feedback3.com/ppfc/teslenko/montserratitalic500100u0-10ffff/', 0, 'wp_font_face', '', 0),
(123, 1, '2025-12-13 09:14:55', '2025-12-13 09:14:55', '{\"fontFamily\":\"Montserrat\",\"fontStyle\":\"italic\",\"fontWeight\":\"700\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/JTUFjIg1_i6t8kCHKm459Wx7xQYXK0vOoz6jq0N6aXp-p7K5ILg.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/montserrat/montserrat-700-italic.svg\"}', 'montserrat;italic;700;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'montserratitalic700100u0-10ffff', '', '', '2025-12-13 09:14:55', '2025-12-13 09:14:55', '', 97, 'http://ready-for-feedback3.com/ppfc/teslenko/montserratitalic700100u0-10ffff/', 0, 'wp_font_face', '', 0),
(124, 1, '2025-12-13 09:14:55', '2025-12-13 09:14:55', '{\"fontFamily\":\"Arvo\",\"fontStyle\":\"normal\",\"fontWeight\":\"400\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/tDbD2oWUg0MKmSUa7Lzr7vs.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/arvo/arvo-400-normal.svg\"}', 'arvo;normal;400;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'arvonormal400100u0-10ffff', '', '', '2025-12-13 09:14:55', '2025-12-13 09:14:55', '', 98, 'http://ready-for-feedback3.com/ppfc/teslenko/arvonormal400100u0-10ffff/', 0, 'wp_font_face', '', 0),
(125, 1, '2025-12-13 09:14:56', '2025-12-13 09:14:56', '{\"fontFamily\":\"Arvo\",\"fontStyle\":\"italic\",\"fontWeight\":\"400\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/tDbN2oWUg0MKqSIQ7Z7u_vvijQ.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/arvo/arvo-400-italic.svg\"}', 'arvo;italic;400;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'arvoitalic400100u0-10ffff', '', '', '2025-12-13 09:14:56', '2025-12-13 09:14:56', '', 98, 'http://ready-for-feedback3.com/ppfc/teslenko/arvoitalic400100u0-10ffff/', 0, 'wp_font_face', '', 0),
(126, 1, '2025-12-13 09:14:56', '2025-12-13 09:14:56', '{\"fontFamily\":\"Rubik\",\"fontStyle\":\"normal\",\"fontWeight\":\"400\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/iJWZBXyIfDnIV5PNhY1KTN7Z-Yh-B4i1VU80V4bVkA.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/rubik/rubik-400-normal.svg\"}', 'rubik;normal;400;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'rubiknormal400100u0-10ffff', '', '', '2025-12-13 09:14:56', '2025-12-13 09:14:56', '', 99, 'http://ready-for-feedback3.com/ppfc/teslenko/rubiknormal400100u0-10ffff/', 0, 'wp_font_face', '', 0),
(127, 1, '2025-12-13 09:14:57', '2025-12-13 09:14:57', '{\"fontFamily\":\"Rubik\",\"fontStyle\":\"normal\",\"fontWeight\":\"800\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/iJWZBXyIfDnIV5PNhY1KTN7Z-Yh-h4-1VU80V4bVkA.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/rubik/rubik-800-normal.svg\"}', 'rubik;normal;800;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'rubiknormal800100u0-10ffff', '', '', '2025-12-13 09:14:57', '2025-12-13 09:14:57', '', 99, 'http://ready-for-feedback3.com/ppfc/teslenko/rubiknormal800100u0-10ffff/', 0, 'wp_font_face', '', 0),
(128, 1, '2025-12-13 09:14:57', '2025-12-13 09:14:57', '{\"fontFamily\":\"Rubik\",\"fontStyle\":\"italic\",\"fontWeight\":\"400\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/iJWbBXyIfDnIV7nEt3KSJbVDV49rz8tdE0U1dYPFkJ1O.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/rubik/rubik-400-italic.svg\"}', 'rubik;italic;400;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'rubikitalic400100u0-10ffff', '', '', '2025-12-13 09:14:57', '2025-12-13 09:14:57', '', 99, 'http://ready-for-feedback3.com/ppfc/teslenko/rubikitalic400100u0-10ffff/', 0, 'wp_font_face', '', 0),
(129, 1, '2025-12-13 09:14:58', '2025-12-13 09:14:58', '{\"fontFamily\":\"Rubik\",\"fontStyle\":\"italic\",\"fontWeight\":\"800\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/iJWbBXyIfDnIV7nEt3KSJbVDV49rz8vdFEU1dYPFkJ1O.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/rubik/rubik-800-italic.svg\"}', 'rubik;italic;800;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'rubikitalic800100u0-10ffff', '', '', '2025-12-13 09:14:58', '2025-12-13 09:14:58', '', 99, 'http://ready-for-feedback3.com/ppfc/teslenko/rubikitalic800100u0-10ffff/', 0, 'wp_font_face', '', 0);
INSERT INTO `wp_posts` (`ID`, `post_author`, `post_date`, `post_date_gmt`, `post_content`, `post_title`, `post_excerpt`, `post_status`, `comment_status`, `ping_status`, `post_password`, `post_name`, `to_ping`, `pinged`, `post_modified`, `post_modified_gmt`, `post_content_filtered`, `post_parent`, `guid`, `menu_order`, `post_type`, `post_mime_type`, `comment_count`) VALUES
(130, 1, '2025-12-13 09:14:58', '2025-12-13 09:14:58', '{\"fontFamily\":\"Newsreader\",\"fontStyle\":\"normal\",\"fontWeight\":\"400\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/cY9qfjOCX1hbuyalUrK49dLac06G1ZGsZBtoBCzBDXXD9JVF438weI_ACexEPjCggA.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/newsreader/newsreader-400-normal.svg\"}', 'newsreader;normal;400;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'newsreadernormal400100u0-10ffff', '', '', '2025-12-13 09:14:58', '2025-12-13 09:14:58', '', 100, 'http://ready-for-feedback3.com/ppfc/teslenko/newsreadernormal400100u0-10ffff/', 0, 'wp_font_face', '', 0),
(131, 1, '2025-12-13 09:14:59', '2025-12-13 09:14:59', '{\"fontFamily\":\"Newsreader\",\"fontStyle\":\"italic\",\"fontWeight\":\"400\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/cY9kfjOCX1hbuyalUrK439vogqC9yFZCYg7oRZaLP4obnf7fTXglsMwoT-ZFHDWwgECi.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/newsreader/newsreader-400-italic.svg\"}', 'newsreader;italic;400;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'newsreaderitalic400100u0-10ffff', '', '', '2025-12-13 09:14:59', '2025-12-13 09:14:59', '', 100, 'http://ready-for-feedback3.com/ppfc/teslenko/newsreaderitalic400100u0-10ffff/', 0, 'wp_font_face', '', 0),
(132, 1, '2025-12-13 09:14:59', '2025-12-13 09:14:59', '{\"fontFamily\":\"Cormorant\",\"fontStyle\":\"normal\",\"fontWeight\":\"400\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/H4c2BXOCl9bbnla_nHIA47NMUjsNbCVrFhFTQ7Fg7A2uwYs.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/cormorant/cormorant-400-normal.svg\"}', 'cormorant;normal;400;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'cormorantnormal400100u0-10ffff', '', '', '2025-12-13 09:14:59', '2025-12-13 09:14:59', '', 101, 'http://ready-for-feedback3.com/ppfc/teslenko/cormorantnormal400100u0-10ffff/', 0, 'wp_font_face', '', 0),
(133, 1, '2025-12-13 09:15:00', '2025-12-13 09:15:00', '{\"fontFamily\":\"Cormorant\",\"fontStyle\":\"normal\",\"fontWeight\":\"500\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/H4c2BXOCl9bbnla_nHIA47NMUjsNbCVrFiNTQ7Fg7A2uwYs.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/cormorant/cormorant-500-normal.svg\"}', 'cormorant;normal;500;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'cormorantnormal500100u0-10ffff', '', '', '2025-12-13 09:15:00', '2025-12-13 09:15:00', '', 101, 'http://ready-for-feedback3.com/ppfc/teslenko/cormorantnormal500100u0-10ffff/', 0, 'wp_font_face', '', 0),
(134, 1, '2025-12-13 09:15:01', '2025-12-13 09:15:01', '{\"fontFamily\":\"Cormorant\",\"fontStyle\":\"italic\",\"fontWeight\":\"400\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/H4c0BXOCl9bbnla_nHIq6oGzilJm9otsA9kQq_dq7S-r0YvxdA.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/cormorant/cormorant-400-italic.svg\"}', 'cormorant;italic;400;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'cormorantitalic400100u0-10ffff', '', '', '2025-12-13 09:15:01', '2025-12-13 09:15:01', '', 101, 'http://ready-for-feedback3.com/ppfc/teslenko/cormorantitalic400100u0-10ffff/', 0, 'wp_font_face', '', 0),
(135, 1, '2025-12-13 09:15:02', '2025-12-13 09:15:02', '{\"fontFamily\":\"Cormorant\",\"fontStyle\":\"italic\",\"fontWeight\":\"500\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/H4c0BXOCl9bbnla_nHIq6oGzilJm9otsA9kQmfdq7S-r0YvxdA.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/cormorant/cormorant-500-italic.svg\"}', 'cormorant;italic;500;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'cormorantitalic500100u0-10ffff', '', '', '2025-12-13 09:15:02', '2025-12-13 09:15:02', '', 101, 'http://ready-for-feedback3.com/ppfc/teslenko/cormorantitalic500100u0-10ffff/', 0, 'wp_font_face', '', 0),
(136, 1, '2025-12-13 09:15:03', '2025-12-13 09:15:03', '{\"fontFamily\":\"\\\"Work Sans\\\"\",\"fontStyle\":\"normal\",\"fontWeight\":\"400\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/QGY_z_wNahGAdqQ43RhVcIgYT2Xz5u32K0nXNi0Dp6_cOyA.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/work-sans/work-sans-400-normal.svg\"}', 'work sans;normal;400;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'work-sansnormal400100u0-10ffff', '', '', '2025-12-13 09:15:03', '2025-12-13 09:15:03', '', 102, 'http://ready-for-feedback3.com/ppfc/teslenko/work-sansnormal400100u0-10ffff/', 0, 'wp_font_face', '', 0),
(137, 1, '2025-12-13 09:15:03', '2025-12-13 09:15:03', '{\"fontFamily\":\"\\\"Work Sans\\\"\",\"fontStyle\":\"italic\",\"fontWeight\":\"400\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/QGY9z_wNahGAdqQ43Rh_ebrnlwyYfEPxPoGU3msJpo3ZKyDSQQ.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/work-sans/work-sans-400-italic.svg\"}', 'work sans;italic;400;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'work-sansitalic400100u0-10ffff', '', '', '2025-12-13 09:15:03', '2025-12-13 09:15:03', '', 102, 'http://ready-for-feedback3.com/ppfc/teslenko/work-sansitalic400100u0-10ffff/', 0, 'wp_font_face', '', 0),
(138, 1, '2025-12-13 09:15:04', '2025-12-13 09:15:04', '{\"fontFamily\":\"Raleway\",\"fontStyle\":\"normal\",\"fontWeight\":\"700\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/1Ptxg8zYS_SKggPN4iEgvnHyvveLxVs9pYCKNLA3JC9c.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/raleway/raleway-700-normal.svg\"}', 'raleway;normal;700;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'ralewaynormal700100u0-10ffff', '', '', '2025-12-13 09:15:04', '2025-12-13 09:15:04', '', 103, 'http://ready-for-feedback3.com/ppfc/teslenko/ralewaynormal700100u0-10ffff/', 0, 'wp_font_face', '', 0),
(139, 1, '2025-12-13 09:15:04', '2025-12-13 09:15:04', '{\"fontFamily\":\"Raleway\",\"fontStyle\":\"italic\",\"fontWeight\":\"700\",\"src\":\"http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/fonts/1Pt_g8zYS_SKggPNyCgSQamb1W0lwk4S4Y_LPrEVIT9c2c8.woff2\",\"preview\":\"https://s.w.org/images/fonts/wp-6.9/previews/raleway/raleway-700-italic.svg\"}', 'raleway;italic;700;100%;U+0-10FFFF', '', 'publish', 'closed', 'closed', '', 'ralewayitalic700100u0-10ffff', '', '', '2025-12-13 09:15:04', '2025-12-13 09:15:04', '', 103, 'http://ready-for-feedback3.com/ppfc/teslenko/ralewayitalic700100u0-10ffff/', 0, 'wp_font_face', '', 0),
(146, 1, '2025-12-13 14:51:49', '2025-12-13 14:51:49', 'Флагманський смартфон від Apple у новому корпусі з аерокосмічного титану. Оснащений найпотужнішим чіпом A17 Pro, який забезпечує неймовірну продуктивність у іграх та професійних завданнях. Нова кнопка Action Button, роз\'єм USB-C зі швидкістю передачі даних до 10 Гбіт/с та професійна система камер з 5-кратним оптичним зумом роблять цей смартфон найкращим вибором для творців контенту та вимогливих користувачів.', 'iPhone 15 Pro Max', '', 'publish', 'closed', 'closed', '', 'iphone-15-pro-max', '', '', '2025-12-13 16:06:50', '2025-12-13 16:06:50', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=phone&#038;p=146', 0, 'phone', '', 0),
(147, 1, '2025-12-13 14:51:33', '2025-12-13 14:51:33', '', 'iphone-15-pro-max-nat-tit-01-1600x1600', '', 'inherit', 'open', 'closed', '', 'iphone-15-pro-max-nat-tit-01-1600x1600', '', '', '2025-12-13 14:51:33', '2025-12-13 14:51:33', '', 146, 'http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/2025/12/iphone-15-pro-max-nat-tit-01-1600x1600-1.webp', 0, 'attachment', 'image/webp', 0),
(148, 1, '2025-12-13 16:06:13', '2025-12-13 16:06:13', '', 'iphone-15-pro-max-nat-tit-01-1600x1600-removebg-preview', '', 'inherit', 'open', 'closed', '', 'iphone-15-pro-max-nat-tit-01-1600x1600-removebg-preview', '', '', '2025-12-13 16:06:13', '2025-12-13 16:06:13', '', 146, 'http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/2025/12/iphone-15-pro-max-nat-tit-01-1600x1600-removebg-preview.png', 0, 'attachment', 'image/png', 0),
(154, 1, '2025-12-21 17:57:07', '0000-00-00 00:00:00', '', 'Auto Draft', '', 'auto-draft', 'open', 'open', '', '', '', '', '2025-12-21 17:57:07', '0000-00-00 00:00:00', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=154', 0, 'post', '', 0),
(155, 1, '2025-12-27 07:51:04', '0000-00-00 00:00:00', '', 'Auto Draft', '', 'auto-draft', 'closed', 'closed', '', '', '', '', '2025-12-27 07:51:04', '0000-00-00 00:00:00', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=phone&p=155', 0, 'phone', '', 0),
(157, 1, '2025-12-27 07:56:34', '2025-12-27 07:56:34', '', '1111_12_1_1-removebg-preview', '', 'inherit', 'open', 'closed', '', '1111_12_1_1-removebg-preview', '', '', '2025-12-27 07:56:34', '2025-12-27 07:56:34', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/2025/12/1111_12_1_1-removebg-preview.png', 0, 'attachment', 'image/png', 0),
(158, 1, '2025-12-27 07:58:15', '2025-12-27 07:58:15', '', '6344905338_smartfon-xiaomi-redmi-removebg-preview', '', 'inherit', 'open', 'closed', '', '6344905338_smartfon-xiaomi-redmi-removebg-preview', '', '', '2025-12-27 07:58:15', '2025-12-27 07:58:15', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/2025/12/6344905338_smartfon-xiaomi-redmi-removebg-preview.png', 0, 'attachment', 'image/png', 0),
(159, 1, '2025-12-27 07:59:50', '2025-12-27 07:59:50', '', '2539467-removebg-preview', '', 'inherit', 'open', 'closed', '', '2539467-removebg-preview', '', '', '2025-12-27 07:59:50', '2025-12-27 07:59:50', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/2025/12/2539467-removebg-preview.png', 0, 'attachment', 'image/png', 0),
(160, 1, '2025-12-27 08:07:35', '2025-12-27 08:07:35', 'Стильний смартфон із захистом від пилу та води IP65 та надміцним корпусом. Безрамковий AMOLED-дисплей з частотою 120 Гц, потрійна камера 64 Мп для деталізованих фото та швидка зарядка SUPERVOOC 67 Вт (повний заряд за 48 хв).', 'OPPO Reno11 F 5G', '', 'publish', 'closed', 'closed', '', 'oppo-reno11-f-5g', '', '', '2025-12-27 08:07:35', '2025-12-27 08:07:35', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=phone&#038;p=160', 0, 'phone', '', 0),
(161, 1, '2025-12-27 08:03:57', '2025-12-27 08:03:57', 'Елегантний смартфон з вигнутим 3D AMOLED-екраном та унікальним підсвічуванням Aura Light для ідеальних портретів навіть у темряві. Тонкий корпус (лише 7.46 мм), потужна селфі-камера з автофокусом та швидка зарядка 80 Вт (від 1% до 50% за 18 хв).', 'Vivo V29', '', 'publish', 'closed', 'closed', '', 'vivo-v29', '', '', '2025-12-27 08:03:57', '2025-12-27 08:03:57', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=phone&#038;p=161', 0, 'phone', '', 0),
(162, 1, '2025-12-27 08:03:46', '2025-12-27 08:03:46', '', '240313080013965107-removebg-preview', '', 'inherit', 'open', 'closed', '', '240313080013965107-removebg-preview', '', '', '2025-12-27 08:03:46', '2025-12-27 08:03:46', '', 161, 'http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/2025/12/240313080013965107-removebg-preview.png', 0, 'attachment', 'image/png', 0),
(163, 1, '2025-12-27 08:07:29', '2025-12-27 08:07:29', '', '549672712-removebg-preview', '', 'inherit', 'open', 'closed', '', '549672712-removebg-preview', '', '', '2025-12-27 08:07:29', '2025-12-27 08:07:29', '', 160, 'http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/2025/12/549672712-removebg-preview.png', 0, 'attachment', 'image/png', 0),
(164, 1, '2025-12-27 08:12:33', '2025-12-27 08:12:33', 'Смартфон з флагманською продуктивністю. Оснащений топовим сенсором камери Sony IMX890, надшвидким процесором Dimensity 9000 та фірмовим перемикачем режимів звуку Alert Slider. Дисплей з тонкими рамками та підтримка зарядки 80 Вт.', 'OnePlus Nord 3 5G', '', 'publish', 'closed', 'closed', '', 'oneplus-nord-3-5g', '', '', '2025-12-27 08:12:33', '2025-12-27 08:12:33', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=phone&#038;p=164', 0, 'phone', '', 0),
(165, 1, '2025-12-27 08:12:29', '2025-12-27 08:12:29', '', 'img_0_60_9784_0_1_E3LuKp-removebg-preview', '', 'inherit', 'open', 'closed', '', 'img_0_60_9784_0_1_e3lukp-removebg-preview', '', '', '2025-12-27 08:12:29', '2025-12-27 08:12:29', '', 164, 'http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/2025/12/img_0_60_9784_0_1_E3LuKp-removebg-preview.png', 0, 'attachment', 'image/png', 0),
(167, 1, '2025-12-27 08:14:43', '2025-12-27 08:14:43', '', 'NEWCLIENT10', '', 'publish', 'closed', 'closed', '', 'newclient10', '', '', '2025-12-27 08:14:43', '2025-12-27 08:14:43', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=promo_code&#038;p=167', 0, 'promo_code', '', 0),
(168, 1, '2025-12-27 08:16:22', '2025-12-27 08:16:22', '', 'START200', '', 'publish', 'closed', 'closed', '', 'start200', '', '', '2025-12-27 08:16:22', '2025-12-27 08:16:22', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=promo_code&#038;p=168', 0, 'promo_code', '', 0),
(169, 1, '2025-12-27 08:17:34', '2025-12-27 08:17:34', '', 'NEWYEAR2026', '', 'publish', 'closed', 'closed', '', 'newyear2026', '', '', '2025-12-27 08:17:34', '2025-12-27 08:17:34', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=promo_code&#038;p=169', 0, 'promo_code', '', 0),
(170, 1, '2025-12-27 08:18:56', '2025-12-27 08:18:56', '', 'BLACK_FRIDAY_2024', '', 'publish', 'closed', 'closed', '', 'black_friday_2024', '', '', '2025-12-27 08:18:56', '2025-12-27 08:18:56', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=promo_code&#038;p=170', 0, 'promo_code', '', 0),
(171, 1, '2025-12-27 08:44:21', '0000-00-00 00:00:00', '', 'Auto Draft', '', 'auto-draft', 'open', 'open', '', '', '', '', '2025-12-27 08:44:21', '0000-00-00 00:00:00', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=171', 0, 'post', '', 0),
(172, 1, '2025-12-27 13:25:10', '0000-00-00 00:00:00', '', 'Auto Draft', '', 'auto-draft', 'closed', 'closed', '', '', '', '', '2025-12-27 13:25:10', '0000-00-00 00:00:00', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=promo_code&p=172', 0, 'promo_code', '', 0),
(174, 1, '2025-12-27 14:15:15', '0000-00-00 00:00:00', '', 'Auto Draft', '', 'auto-draft', 'closed', 'closed', '', '', '', '', '2025-12-27 14:15:15', '0000-00-00 00:00:00', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-ui-options-page&p=174', 0, 'acf-ui-options-page', '', 0),
(176, 1, '2025-12-27 15:05:22', '2025-12-27 15:05:22', 'a:15:{s:10:\"page_title\";s:14:\"Theme Settings\";s:9:\"menu_slug\";s:14:\"theme-settings\";s:11:\"parent_slug\";s:4:\"none\";s:22:\"advanced_configuration\";i:0;s:8:\"icon_url\";s:0:\"\";s:10:\"menu_title\";s:0:\"\";s:8:\"position\";s:0:\"\";s:8:\"redirect\";i:0;s:11:\"description\";s:0:\"\";s:13:\"update_button\";s:6:\"Update\";s:15:\"updated_message\";s:15:\"Options Updated\";s:10:\"capability\";s:10:\"edit_posts\";s:12:\"data_storage\";s:7:\"options\";s:7:\"post_id\";s:0:\"\";s:8:\"autoload\";i:0;}', 'Theme Settings', 'theme-settings', 'publish', 'closed', 'closed', '', 'ui_options_page_694ff555b1134', '', '', '2025-12-27 15:05:22', '2025-12-27 15:05:22', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-ui-options-page&#038;p=176', 0, 'acf-ui-options-page', '', 0),
(177, 1, '2025-12-27 15:06:38', '0000-00-00 00:00:00', '', 'Auto Draft', '', 'auto-draft', 'closed', 'closed', '', '', '', '', '2025-12-27 15:06:38', '0000-00-00 00:00:00', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field-group&p=177', 0, 'acf-field-group', '', 0),
(178, 1, '2025-12-27 15:10:52', '2025-12-27 15:10:52', 'a:8:{s:8:\"location\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:12:\"options_page\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:14:\"theme-settings\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";s:12:\"show_in_rest\";i:0;}', 'General Settings', 'general-settings', 'publish', 'closed', 'closed', '', 'group_694ff6277d0f2', '', '', '2025-12-27 15:32:49', '2025-12-27 15:32:49', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field-group&#038;p=178', 0, 'acf-field-group', '', 0),
(179, 1, '2025-12-27 15:10:52', '2025-12-27 15:10:52', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Телефон', 'phone_main', 'publish', 'closed', 'closed', '', 'field_694ff62735df2', '', '', '2025-12-27 15:10:52', '2025-12-27 15:10:52', '', 178, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=179', 0, 'acf-field', '', 0),
(180, 1, '2025-12-27 15:13:35', '2025-12-27 15:13:35', 'a:10:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:5:\"email\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Email', 'email_main', 'publish', 'closed', 'closed', '', 'field_694ff744e10c8', '', '', '2025-12-27 15:13:35', '2025-12-27 15:13:35', '', 178, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=180', 1, 'acf-field', '', 0),
(181, 1, '2025-12-27 15:13:35', '2025-12-27 15:13:35', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Текст у шапці (про доставку)', 'header_promo_text', 'publish', 'closed', 'closed', '', 'field_694ff78ce10c9', '', '', '2025-12-27 15:13:35', '2025-12-27 15:13:35', '', 178, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=181', 2, 'acf-field', '', 0),
(182, 1, '2025-12-27 15:15:51', '2025-12-27 15:15:51', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Адреса (для футера)', 'address_text', 'publish', 'closed', 'closed', '', 'field_694ff7a608fec', '', '', '2025-12-27 15:15:51', '2025-12-27 15:15:51', '', 178, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=182', 3, 'acf-field', '', 0),
(183, 1, '2025-12-27 15:15:51', '2025-12-27 15:15:51', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Графік роботи', 'work_schedule', 'publish', 'closed', 'closed', '', 'field_694ff7be08fed', '', '', '2025-12-27 15:15:51', '2025-12-27 15:15:51', '', 178, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=183', 4, 'acf-field', '', 0),
(184, 1, '2025-12-27 15:15:51', '2025-12-27 15:15:51', 'a:8:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:3:\"url\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";}', 'Facebook посилання', 'social_facebook', 'publish', 'closed', 'closed', '', 'field_694ff7d308fee', '', '', '2025-12-27 15:15:51', '2025-12-27 15:15:51', '', 178, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=184', 5, 'acf-field', '', 0),
(185, 1, '2025-12-27 15:15:51', '2025-12-27 15:15:51', 'a:8:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:3:\"url\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";}', 'Instagram посилання', 'social_instagram', 'publish', 'closed', 'closed', '', 'field_694ff7ec08fef', '', '', '2025-12-27 15:15:51', '2025-12-27 15:15:51', '', 178, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=185', 6, 'acf-field', '', 0),
(186, 1, '2025-12-27 15:15:51', '2025-12-27 15:15:51', 'a:8:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:3:\"url\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";}', 'Telegram посилання', 'social_telegram', 'publish', 'closed', 'closed', '', 'field_694ff80108ff0', '', '', '2025-12-27 15:15:51', '2025-12-27 15:15:51', '', 178, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=186', 7, 'acf-field', '', 0),
(187, 1, '2025-12-27 15:15:51', '2025-12-27 15:15:51', 'a:8:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:3:\"url\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";}', 'YouTube посилання', 'social_youtube', 'publish', 'closed', 'closed', '', 'field_694ff81608ff1', '', '', '2025-12-27 15:16:04', '2025-12-27 15:16:04', '', 178, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&#038;p=187', 8, 'acf-field', '', 0),
(188, 1, '2025-12-27 15:32:49', '2025-12-27 15:32:49', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Назва магазину (Бренд)', 'site_brand_name', 'publish', 'closed', 'closed', '', 'field_694ffbf7aee9c', '', '', '2025-12-27 15:32:49', '2025-12-27 15:32:49', '', 178, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=188', 9, 'acf-field', '', 0),
(189, 1, '2025-12-27 16:20:14', '2025-12-27 16:20:14', 'a:8:{s:8:\"location\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:13:\"page_template\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:14:\"page-about.php\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";s:12:\"show_in_rest\";i:0;}', 'Template: About us', 'template-about-us', 'publish', 'closed', 'closed', '', 'group_695006e933aae', '', '', '2025-12-27 16:27:37', '2025-12-27 16:27:37', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field-group&#038;p=189', 0, 'acf-field-group', '', 0),
(190, 1, '2025-12-27 16:20:14', '2025-12-27 16:20:14', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок (Hero)', 'hero_title', 'publish', 'closed', 'closed', '', 'field_695006e9eb6ea', '', '', '2025-12-27 16:21:03', '2025-12-27 16:21:03', '', 189, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&#038;p=190', 0, 'acf-field', '', 0),
(191, 1, '2025-12-27 16:21:35', '2025-12-27 16:21:35', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:4:\"rows\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}', 'Опис (Hero)', 'hero_desc', 'publish', 'closed', 'closed', '', 'field_69500779e6a57', '', '', '2025-12-27 16:21:35', '2025-12-27 16:21:35', '', 189, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=191', 1, 'acf-field', '', 0),
(192, 1, '2025-12-27 16:22:19', '2025-12-27 16:22:19', 'a:16:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:5:\"image\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"return_format\";s:5:\"array\";s:7:\"library\";s:3:\"all\";s:9:\"min_width\";s:0:\"\";s:10:\"min_height\";s:0:\"\";s:8:\"min_size\";s:0:\"\";s:9:\"max_width\";s:0:\"\";s:10:\"max_height\";s:0:\"\";s:8:\"max_size\";s:0:\"\";s:10:\"mime_types\";s:0:\"\";s:12:\"preview_size\";s:6:\"medium\";}', 'Картинка', 'hero_image', 'publish', 'closed', 'closed', '', 'field_6950079293cc8', '', '', '2025-12-27 16:22:19', '2025-12-27 16:22:19', '', 189, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=192', 2, 'acf-field', '', 0),
(193, 1, '2025-12-27 16:22:58', '2025-12-27 16:22:58', 'a:13:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"repeater\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:6:\"layout\";s:5:\"table\";s:10:\"pagination\";i:0;s:3:\"min\";s:0:\"\";s:3:\"max\";s:0:\"\";s:9:\"collapsed\";s:0:\"\";s:12:\"button_label\";s:0:\"\";s:13:\"rows_per_page\";i:20;}', 'Статистика', 'stats_list', 'publish', 'closed', 'closed', '', 'field_695007c2d389c', '', '', '2025-12-27 16:22:58', '2025-12-27 16:22:58', '', 189, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=193', 3, 'acf-field', '', 0),
(195, 1, '2025-12-27 16:25:01', '2025-12-27 16:25:01', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:2:\"5+\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'stat_number', 'stat_number', 'publish', 'closed', 'closed', '', 'field_6950082d009ef', '', '', '2025-12-27 16:25:01', '2025-12-27 16:25:01', '', 193, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=195', 0, 'acf-field', '', 0),
(196, 1, '2025-12-27 16:25:31', '2025-12-27 16:25:31', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:25:\"Років досвіду\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'stat_label', 'stat_label', 'publish', 'closed', 'closed', '', 'field_6950086aab8de', '', '', '2025-12-27 16:25:31', '2025-12-27 16:25:31', '', 193, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=196', 1, 'acf-field', '', 0),
(197, 1, '2025-12-27 16:27:37', '2025-12-27 16:27:37', 'a:13:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"repeater\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:6:\"layout\";s:5:\"table\";s:10:\"pagination\";i:0;s:3:\"min\";s:0:\"\";s:3:\"max\";s:0:\"\";s:9:\"collapsed\";s:0:\"\";s:12:\"button_label\";s:0:\"\";s:13:\"rows_per_page\";i:20;}', 'Наші цінності', 'values_list', 'publish', 'closed', 'closed', '', 'field_695008949efc2', '', '', '2025-12-27 16:27:37', '2025-12-27 16:27:37', '', 189, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=197', 4, 'acf-field', '', 0),
(198, 1, '2025-12-27 16:27:37', '2025-12-27 16:27:37', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:15:\"bi-shield-check\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'val_icon', 'val_icon', 'publish', 'closed', 'closed', '', 'field_695008ae9efc3', '', '', '2025-12-27 16:27:37', '2025-12-27 16:27:37', '', 197, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=198', 0, 'acf-field', '', 0),
(199, 1, '2025-12-27 16:27:37', '2025-12-27 16:27:37', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:12:\"Якість\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'val_title', 'val_title', 'publish', 'closed', 'closed', '', 'field_695008cd9efc4', '', '', '2025-12-27 16:27:37', '2025-12-27 16:27:37', '', 197, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=199', 1, 'acf-field', '', 0),
(200, 1, '2025-12-27 16:27:37', '2025-12-27 16:27:37', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:25:\"Опис цінності\";s:9:\"maxlength\";s:0:\"\";s:4:\"rows\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}', 'val_desc', 'val_desc', 'publish', 'closed', 'closed', '', 'field_695008de9efc5', '', '', '2025-12-27 16:27:37', '2025-12-27 16:27:37', '', 197, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=200', 2, 'acf-field', '', 0),
(201, 1, '2025-12-27 16:28:43', '0000-00-00 00:00:00', '', 'Auto Draft', '', 'auto-draft', 'closed', 'closed', '', '', '', '', '2025-12-27 16:28:43', '0000-00-00 00:00:00', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=phone&p=201', 0, 'phone', '', 0),
(202, 1, '2025-12-27 16:40:53', '2025-12-27 16:40:53', '', 'img', '', 'inherit', 'open', 'closed', '', 'img', '', '', '2025-12-27 16:40:53', '2025-12-27 16:40:53', '', 37, 'http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/2025/12/img.jpg', 0, 'attachment', 'image/jpeg', 0),
(203, 1, '2025-12-27 16:42:10', '2025-12-27 16:42:10', '', 'Про нас', '', 'inherit', 'closed', 'closed', '', '37-revision-v1', '', '', '2025-12-27 16:42:10', '2025-12-27 16:42:10', '', 37, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=203', 0, 'revision', '', 0),
(204, 1, '2025-12-27 16:44:03', '2025-12-27 16:44:03', '', 'Про нас', '', 'inherit', 'closed', 'closed', '', '37-revision-v1', '', '', '2025-12-27 16:44:03', '2025-12-27 16:44:03', '', 37, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=204', 0, 'revision', '', 0),
(205, 1, '2025-12-27 17:07:48', '2025-12-27 17:07:48', 'a:8:{s:8:\"location\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:9:\"page_type\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:10:\"front_page\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";s:12:\"show_in_rest\";i:0;}', 'Template: Main page', 'template-main-page', 'publish', 'closed', 'closed', '', 'group_69501183f078a', '', '', '2025-12-27 17:17:43', '2025-12-27 17:17:43', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field-group&#038;p=205', 0, 'acf-field-group', '', 0),
(206, 1, '2025-12-27 17:07:48', '2025-12-27 17:07:48', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок Hero', 'home_hero_title', 'publish', 'closed', 'closed', '', 'field_69501184daa36', '', '', '2025-12-27 17:07:48', '2025-12-27 17:07:48', '', 205, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=206', 0, 'acf-field', '', 0),
(207, 1, '2025-12-27 17:09:02', '2025-12-27 17:09:02', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:4:\"rows\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}', 'Опис Hero', 'home_hero_desc', 'publish', 'closed', 'closed', '', 'field_695012669c92b', '', '', '2025-12-27 17:09:02', '2025-12-27 17:09:02', '', 205, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=207', 1, 'acf-field', '', 0),
(208, 1, '2025-12-27 17:09:02', '2025-12-27 17:09:02', 'a:16:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:5:\"image\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"return_format\";s:5:\"array\";s:7:\"library\";s:3:\"all\";s:9:\"min_width\";s:0:\"\";s:10:\"min_height\";s:0:\"\";s:8:\"min_size\";s:0:\"\";s:9:\"max_width\";s:0:\"\";s:10:\"max_height\";s:0:\"\";s:8:\"max_size\";s:0:\"\";s:10:\"mime_types\";s:0:\"\";s:12:\"preview_size\";s:6:\"medium\";}', 'Картинка Hero', 'home_hero_image', 'publish', 'closed', 'closed', '', 'field_695012869c92c', '', '', '2025-12-27 17:09:02', '2025-12-27 17:09:02', '', 205, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=208', 2, 'acf-field', '', 0),
(209, 1, '2025-12-27 17:11:42', '2025-12-27 17:11:42', 'a:13:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"repeater\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:6:\"layout\";s:5:\"table\";s:10:\"pagination\";i:0;s:3:\"min\";s:0:\"\";s:3:\"max\";s:0:\"\";s:9:\"collapsed\";s:0:\"\";s:12:\"button_label\";s:0:\"\";s:13:\"rows_per_page\";i:20;}', 'Список переваг', 'home_features', 'publish', 'closed', 'closed', '', 'field_695012ee01c7e', '', '', '2025-12-27 17:11:42', '2025-12-27 17:11:42', '', 205, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=209', 3, 'acf-field', '', 0),
(210, 1, '2025-12-27 17:11:42', '2025-12-27 17:11:42', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Іконка (клас)', 'feature_icon', 'publish', 'closed', 'closed', '', 'field_6950131701c7f', '', '', '2025-12-27 17:11:42', '2025-12-27 17:11:42', '', 209, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=210', 0, 'acf-field', '', 0),
(211, 1, '2025-12-27 17:11:42', '2025-12-27 17:11:42', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок', 'feature_title', 'publish', 'closed', 'closed', '', 'field_6950132901c80', '', '', '2025-12-27 17:11:42', '2025-12-27 17:11:42', '', 209, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=211', 1, 'acf-field', '', 0),
(212, 1, '2025-12-27 17:11:42', '2025-12-27 17:11:42', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Підпис', 'feature_subtitle', 'publish', 'closed', 'closed', '', 'field_6950133d01c81', '', '', '2025-12-27 17:11:42', '2025-12-27 17:11:42', '', 209, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=212', 2, 'acf-field', '', 0),
(213, 1, '2025-12-27 17:14:24', '2025-12-27 17:14:24', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок секції новинок', 'home_latest_title', 'publish', 'closed', 'closed', '', 'field_695013e2514fa', '', '', '2025-12-27 17:14:24', '2025-12-27 17:14:24', '', 205, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=213', 4, 'acf-field', '', 0),
(214, 1, '2025-12-27 17:16:32', '2025-12-27 17:16:32', 'a:13:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"repeater\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:6:\"layout\";s:5:\"table\";s:10:\"pagination\";i:0;s:3:\"min\";s:0:\"\";s:3:\"max\";s:0:\"\";s:9:\"collapsed\";s:0:\"\";s:12:\"button_label\";s:0:\"\";s:13:\"rows_per_page\";i:20;}', 'Чому ми (список)', 'home_why_us', 'publish', 'closed', 'closed', '', 'field_695014156b811', '', '', '2025-12-27 17:16:32', '2025-12-27 17:16:32', '', 205, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=214', 5, 'acf-field', '', 0),
(215, 1, '2025-12-27 17:16:32', '2025-12-27 17:16:32', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Іконка', 'why_icon', 'publish', 'closed', 'closed', '', 'field_695014346b812', '', '', '2025-12-27 17:16:32', '2025-12-27 17:16:32', '', 214, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=215', 0, 'acf-field', '', 0),
(216, 1, '2025-12-27 17:16:32', '2025-12-27 17:16:32', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок', 'why_title', 'publish', 'closed', 'closed', '', 'field_695014436b813', '', '', '2025-12-27 17:16:32', '2025-12-27 17:16:32', '', 214, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=216', 1, 'acf-field', '', 0),
(217, 1, '2025-12-27 17:16:32', '2025-12-27 17:16:32', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:4:\"rows\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}', 'Опис', 'why_desc', 'publish', 'closed', 'closed', '', 'field_6950145c6b814', '', '', '2025-12-27 17:16:32', '2025-12-27 17:16:32', '', 214, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=217', 2, 'acf-field', '', 0),
(218, 1, '2025-12-27 17:17:43', '2025-12-27 17:17:43', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок підписки', 'newsletter_title', 'publish', 'closed', 'closed', '', 'field_6950147380cec', '', '', '2025-12-27 17:17:43', '2025-12-27 17:17:43', '', 205, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=218', 6, 'acf-field', '', 0),
(219, 1, '2025-12-27 17:17:43', '2025-12-27 17:17:43', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:4:\"rows\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}', 'Опис підписки', 'newsletter_desc', 'publish', 'closed', 'closed', '', 'field_695014a180ced', '', '', '2025-12-27 17:17:43', '2025-12-27 17:17:43', '', 205, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=219', 7, 'acf-field', '', 0),
(220, 1, '2025-12-27 17:32:11', '2025-12-27 17:32:11', '', 'Home', '', 'publish', 'closed', 'closed', '', 'home', '', '', '2025-12-27 17:56:02', '2025-12-27 17:56:02', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?page_id=220', 0, 'page', '', 0),
(221, 1, '2025-12-27 17:32:11', '2025-12-27 17:32:11', '', 'Home', '', 'inherit', 'closed', 'closed', '', '220-revision-v1', '', '', '2025-12-27 17:32:11', '2025-12-27 17:32:11', '', 220, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=221', 0, 'revision', '', 0),
(222, 1, '2025-12-27 17:37:54', '2025-12-27 17:37:54', '', 'photo-1511707171634-5f897ff02aa9', '', 'inherit', 'open', 'closed', '', 'photo-1511707171634-5f897ff02aa9', '', '', '2025-12-27 17:37:54', '2025-12-27 17:37:54', '', 220, 'http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/2025/12/photo-1511707171634-5f897ff02aa9.jpg', 0, 'attachment', 'image/jpeg', 0),
(223, 1, '2025-12-27 17:40:55', '2025-12-27 17:40:55', '', 'Home', '', 'inherit', 'closed', 'closed', '', '220-revision-v1', '', '', '2025-12-27 17:40:55', '2025-12-27 17:40:55', '', 220, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=223', 0, 'revision', '', 0),
(224, 1, '2025-12-27 17:53:37', '2025-12-27 17:53:37', '', 'Home', '', 'inherit', 'closed', 'closed', '', '220-revision-v1', '', '', '2025-12-27 17:53:37', '2025-12-27 17:53:37', '', 220, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=224', 0, 'revision', '', 0),
(225, 1, '2025-12-27 17:56:02', '2025-12-27 17:56:02', '', 'Home', '', 'inherit', 'closed', 'closed', '', '220-revision-v1', '', '', '2025-12-27 17:56:02', '2025-12-27 17:56:02', '', 220, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=225', 0, 'revision', '', 0),
(226, 1, '2025-12-27 18:12:29', '2025-12-27 18:12:29', 'a:8:{s:8:\"location\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:13:\"page_template\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:17:\"page-delivery.php\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";s:12:\"show_in_rest\";i:0;}', 'Template: Delivery and payment', 'template-delivery-and-payment', 'publish', 'closed', 'closed', '', 'group_6950213dc8368', '', '', '2025-12-27 18:20:22', '2025-12-27 18:20:22', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field-group&#038;p=226', 0, 'acf-field-group', '', 0),
(227, 1, '2025-12-27 18:12:29', '2025-12-27 18:12:29', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок сторінки', 'delivery_title', 'publish', 'closed', 'closed', '', 'field_6950213e201f9', '', '', '2025-12-27 18:12:29', '2025-12-27 18:12:29', '', 226, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=227', 0, 'acf-field', '', 0),
(228, 1, '2025-12-27 18:14:28', '2025-12-27 18:14:28', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:4:\"rows\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}', 'Підзаголовок', 'delivery_subtitle', 'publish', 'closed', 'closed', '', 'field_695021ed3a6a5', '', '', '2025-12-27 18:14:28', '2025-12-27 18:14:28', '', 226, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=228', 1, 'acf-field', '', 0),
(229, 1, '2025-12-27 18:15:26', '2025-12-27 18:15:26', 'a:13:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"repeater\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:6:\"layout\";s:5:\"table\";s:10:\"pagination\";i:0;s:3:\"min\";s:0:\"\";s:3:\"max\";s:0:\"\";s:9:\"collapsed\";s:0:\"\";s:12:\"button_label\";s:0:\"\";s:13:\"rows_per_page\";i:20;}', 'Способи доставки', 'delivery_methods', 'publish', 'closed', 'closed', '', 'field_6950220a46119', '', '', '2025-12-27 18:15:26', '2025-12-27 18:15:26', '', 226, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=229', 2, 'acf-field', '', 0),
(230, 1, '2025-12-27 18:15:26', '2025-12-27 18:15:26', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Іконка (клас)', 'method_icon', 'publish', 'closed', 'closed', '', 'field_6950222b4611a', '', '', '2025-12-27 18:15:26', '2025-12-27 18:15:26', '', 229, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=230', 0, 'acf-field', '', 0),
(231, 1, '2025-12-27 18:16:47', '2025-12-27 18:16:47', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Назва методу', 'method_name', 'publish', 'closed', 'closed', '', 'field_695022440c543', '', '', '2025-12-27 18:16:47', '2025-12-27 18:16:47', '', 229, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=231', 1, 'acf-field', '', 0),
(232, 1, '2025-12-27 18:16:47', '2025-12-27 18:16:47', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Опис', 'method_desc', 'publish', 'closed', 'closed', '', 'field_695022550c544', '', '', '2025-12-27 18:16:47', '2025-12-27 18:16:47', '', 229, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=232', 2, 'acf-field', '', 0),
(233, 1, '2025-12-27 18:16:47', '2025-12-27 18:16:47', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:4:\"rows\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}', 'Деталі (список)', 'method_details', 'publish', 'closed', 'closed', '', 'field_6950226e0c545', '', '', '2025-12-27 18:16:47', '2025-12-27 18:16:47', '', 229, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=233', 3, 'acf-field', '', 0);
INSERT INTO `wp_posts` (`ID`, `post_author`, `post_date`, `post_date_gmt`, `post_content`, `post_title`, `post_excerpt`, `post_status`, `comment_status`, `ping_status`, `post_password`, `post_name`, `to_ping`, `pinged`, `post_modified`, `post_modified_gmt`, `post_content_filtered`, `post_parent`, `guid`, `menu_order`, `post_type`, `post_mime_type`, `comment_count`) VALUES
(234, 1, '2025-12-27 18:19:11', '2025-12-27 18:19:11', 'a:13:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"repeater\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:6:\"layout\";s:5:\"table\";s:10:\"pagination\";i:0;s:3:\"min\";s:0:\"\";s:3:\"max\";s:0:\"\";s:9:\"collapsed\";s:0:\"\";s:12:\"button_label\";s:0:\"\";s:13:\"rows_per_page\";i:20;}', 'Способи оплати', 'payment_methods', 'publish', 'closed', 'closed', '', 'field_695022b6c3e2b', '', '', '2025-12-27 18:19:11', '2025-12-27 18:19:11', '', 226, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=234', 3, 'acf-field', '', 0),
(235, 1, '2025-12-27 18:19:11', '2025-12-27 18:19:11', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Іконка (клас)', 'pay_icon', 'publish', 'closed', 'closed', '', 'field_695022cdc3e2c', '', '', '2025-12-27 18:19:11', '2025-12-27 18:19:11', '', 234, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=235', 0, 'acf-field', '', 0),
(236, 1, '2025-12-27 18:19:11', '2025-12-27 18:19:11', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Назва методу', 'pay_name', 'publish', 'closed', 'closed', '', 'field_695022dec3e2d', '', '', '2025-12-27 18:19:11', '2025-12-27 18:19:11', '', 234, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=236', 1, 'acf-field', '', 0),
(237, 1, '2025-12-27 18:19:11', '2025-12-27 18:19:11', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Опис', 'pay_desc', 'publish', 'closed', 'closed', '', 'field_695022eec3e2e', '', '', '2025-12-27 18:19:11', '2025-12-27 18:19:11', '', 234, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=237', 2, 'acf-field', '', 0),
(238, 1, '2025-12-27 18:19:11', '2025-12-27 18:19:11', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:4:\"rows\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}', 'Деталі (список)', 'pay_details', 'publish', 'closed', 'closed', '', 'field_6950230ac3e2f', '', '', '2025-12-27 18:19:11', '2025-12-27 18:19:11', '', 234, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=238', 3, 'acf-field', '', 0),
(239, 1, '2025-12-27 18:20:22', '2025-12-27 18:20:22', 'a:13:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"repeater\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:6:\"layout\";s:5:\"table\";s:10:\"pagination\";i:0;s:3:\"min\";s:0:\"\";s:3:\"max\";s:0:\"\";s:9:\"collapsed\";s:0:\"\";s:12:\"button_label\";s:0:\"\";s:13:\"rows_per_page\";i:20;}', 'Часті питання', 'faq_list', 'publish', 'closed', 'closed', '', 'field_6950232982a29', '', '', '2025-12-27 18:20:22', '2025-12-27 18:20:22', '', 226, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=239', 4, 'acf-field', '', 0),
(240, 1, '2025-12-27 18:20:22', '2025-12-27 18:20:22', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Питання', 'faq_question', 'publish', 'closed', 'closed', '', 'field_6950234282a2a', '', '', '2025-12-27 18:20:22', '2025-12-27 18:20:22', '', 239, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=240', 0, 'acf-field', '', 0),
(241, 1, '2025-12-27 18:20:22', '2025-12-27 18:20:22', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:4:\"rows\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}', 'Відповідь', 'faq_answer', 'publish', 'closed', 'closed', '', 'field_6950235582a2b', '', '', '2025-12-27 18:20:22', '2025-12-27 18:20:22', '', 239, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=241', 1, 'acf-field', '', 0),
(242, 1, '2025-12-27 18:29:07', '2025-12-27 18:29:07', '', 'Доставка', '', 'inherit', 'closed', 'closed', '', '38-revision-v1', '', '', '2025-12-27 18:29:07', '2025-12-27 18:29:07', '', 38, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=242', 0, 'revision', '', 0),
(243, 1, '2025-12-27 18:30:00', '2025-12-27 18:30:00', '', 'Доставка', '', 'inherit', 'closed', 'closed', '', '38-revision-v1', '', '', '2025-12-27 18:30:00', '2025-12-27 18:30:00', '', 38, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=243', 0, 'revision', '', 0),
(244, 1, '2025-12-27 18:37:45', '2025-12-27 18:37:45', 'a:8:{s:8:\"location\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:13:\"page_template\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:17:\"page-contacts.php\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";s:12:\"show_in_rest\";i:0;}', 'Template: Contacts', 'template-contacts', 'publish', 'closed', 'closed', '', 'group_695026b78d672', '', '', '2025-12-27 18:47:35', '2025-12-27 18:47:35', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field-group&#038;p=244', 0, 'acf-field-group', '', 0),
(245, 1, '2025-12-27 18:37:44', '2025-12-27 18:37:44', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок', 'contacts_title', 'publish', 'closed', 'closed', '', 'field_695026b73d856', '', '', '2025-12-27 18:37:44', '2025-12-27 18:37:44', '', 244, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=245', 0, 'acf-field', '', 0),
(246, 1, '2025-12-27 18:37:44', '2025-12-27 18:37:44', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:4:\"rows\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}', 'Підзаголовок', 'contacts_subtitle', 'publish', 'closed', 'closed', '', 'field_695026ed3d857', '', '', '2025-12-27 18:37:44', '2025-12-27 18:37:44', '', 244, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=246', 1, 'acf-field', '', 0),
(247, 1, '2025-12-27 18:37:44', '2025-12-27 18:37:44', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Адреса', 'contacts_address', 'publish', 'closed', 'closed', '', 'field_695027053d858', '', '', '2025-12-27 18:37:44', '2025-12-27 18:37:44', '', 244, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=247', 2, 'acf-field', '', 0),
(248, 1, '2025-12-27 18:37:44', '2025-12-27 18:37:44', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Графік роботи', 'contacts_schedule', 'publish', 'closed', 'closed', '', 'field_6950271a3d859', '', '', '2025-12-27 18:37:44', '2025-12-27 18:37:44', '', 244, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=248', 3, 'acf-field', '', 0),
(249, 1, '2025-12-27 18:37:44', '2025-12-27 18:37:44', 'a:13:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"repeater\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:6:\"layout\";s:5:\"table\";s:10:\"pagination\";i:0;s:3:\"min\";s:0:\"\";s:3:\"max\";s:0:\"\";s:9:\"collapsed\";s:0:\"\";s:12:\"button_label\";s:0:\"\";s:13:\"rows_per_page\";i:20;}', 'Соцмережі', 'contacts_socials', 'publish', 'closed', 'closed', '', 'field_695027333d85a', '', '', '2025-12-27 18:37:44', '2025-12-27 18:37:44', '', 244, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=249', 4, 'acf-field', '', 0),
(250, 1, '2025-12-27 18:37:44', '2025-12-27 18:37:44', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Клас іконки', 'soc_icon', 'publish', 'closed', 'closed', '', 'field_6950274e3d85b', '', '', '2025-12-27 18:37:44', '2025-12-27 18:37:44', '', 249, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=250', 0, 'acf-field', '', 0),
(251, 1, '2025-12-27 18:37:44', '2025-12-27 18:37:44', 'a:8:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:3:\"url\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";}', 'Посилання', 'soc_url', 'publish', 'closed', 'closed', '', 'field_6950275d3d85c', '', '', '2025-12-27 18:37:44', '2025-12-27 18:37:44', '', 249, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=251', 1, 'acf-field', '', 0),
(252, 1, '2025-12-27 18:39:07', '2025-12-27 18:39:07', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:4:\"rows\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}', 'Карта', 'contacts_map_code', 'publish', 'closed', 'closed', '', 'field_6950278ea5d96', '', '', '2025-12-27 18:47:35', '2025-12-27 18:47:35', '', 244, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&#038;p=252', 5, 'acf-field', '', 0),
(253, 1, '2025-12-27 18:44:14', '2025-12-27 18:44:14', '', 'Контакти', '', 'inherit', 'closed', 'closed', '', '39-revision-v1', '', '', '2025-12-27 18:44:14', '2025-12-27 18:44:14', '', 39, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=253', 0, 'revision', '', 0),
(254, 1, '2025-12-27 18:48:02', '2025-12-27 18:48:02', '', 'Контакти', '', 'inherit', 'closed', 'closed', '', '39-revision-v1', '', '', '2025-12-27 18:48:02', '2025-12-27 18:48:02', '', 39, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=254', 0, 'revision', '', 0),
(255, 1, '2025-12-28 06:31:56', '0000-00-00 00:00:00', '', 'Auto Draft', '', 'auto-draft', 'open', 'open', '', '', '', '', '2025-12-28 06:31:56', '0000-00-00 00:00:00', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=255', 0, 'post', '', 0),
(256, 1, '2025-12-28 06:45:00', '2025-12-28 06:45:00', 'a:8:{s:8:\"location\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:13:\"page_template\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:19:\"page-my-account.php\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";s:12:\"show_in_rest\";i:0;}', 'Template: User account', 'template-user-account', 'publish', 'closed', 'closed', '', 'group_6950d177f126c', '', '', '2025-12-28 06:48:04', '2025-12-28 06:48:04', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field-group&#038;p=256', 0, 'acf-field-group', '', 0),
(257, 1, '2025-12-28 06:45:00', '2025-12-28 06:45:00', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Меню: Панель керування', 'menu_title_dashboard', 'publish', 'closed', 'closed', '', 'field_6950d178d747d', '', '', '2025-12-28 06:45:00', '2025-12-28 06:45:00', '', 256, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=257', 0, 'acf-field', '', 0),
(258, 1, '2025-12-28 06:46:07', '2025-12-28 06:46:07', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Меню: Мій профіль', 'menu_title_profile', 'publish', 'closed', 'closed', '', 'field_6950d1f323aeb', '', '', '2025-12-28 06:46:07', '2025-12-28 06:46:07', '', 256, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=258', 1, 'acf-field', '', 0),
(259, 1, '2025-12-28 06:46:07', '2025-12-28 06:46:07', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Меню: Мої замовлення', 'menu_title_orders', 'publish', 'closed', 'closed', '', 'field_6950d20323aec', '', '', '2025-12-28 06:46:07', '2025-12-28 06:46:07', '', 256, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=259', 2, 'acf-field', '', 0),
(260, 1, '2025-12-28 06:46:07', '2025-12-28 06:46:07', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Меню: Список бажань', 'menu_title_wishlist', 'publish', 'closed', 'closed', '', 'field_6950d21623aed', '', '', '2025-12-28 06:46:07', '2025-12-28 06:46:07', '', 256, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=260', 3, 'acf-field', '', 0),
(261, 1, '2025-12-28 06:46:07', '2025-12-28 06:46:07', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Меню: Безпека', 'menu_title_security', 'publish', 'closed', 'closed', '', 'field_6950d22223aee', '', '', '2025-12-28 06:46:07', '2025-12-28 06:46:07', '', 256, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=261', 4, 'acf-field', '', 0),
(262, 1, '2025-12-28 06:47:40', '2025-12-28 06:47:40', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:4:\"rows\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}', 'Привітання (Текст)', 'dashboard_welcome_text', 'publish', 'closed', 'closed', '', 'field_6950d24022215', '', '', '2025-12-28 06:47:40', '2025-12-28 06:47:40', '', 256, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=262', 5, 'acf-field', '', 0),
(263, 1, '2025-12-28 06:47:40', '2025-12-28 06:47:40', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заг: Замовлень немає', 'msg_no_orders_title', 'publish', 'closed', 'closed', '', 'field_6950d24f22216', '', '', '2025-12-28 06:47:40', '2025-12-28 06:47:40', '', 256, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=263', 6, 'acf-field', '', 0),
(264, 1, '2025-12-28 06:47:40', '2025-12-28 06:47:40', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Текст: Замовлень немає', 'msg_no_orders_text', 'publish', 'closed', 'closed', '', 'field_6950d25f22217', '', '', '2025-12-28 06:47:40', '2025-12-28 06:47:40', '', 256, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=264', 7, 'acf-field', '', 0),
(265, 1, '2025-12-28 06:47:40', '2025-12-28 06:47:40', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заг: Список бажань пустий', 'msg_wishlist_empty_title', 'publish', 'closed', 'closed', '', 'field_6950d26e22218', '', '', '2025-12-28 06:47:40', '2025-12-28 06:47:40', '', 256, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=265', 8, 'acf-field', '', 0),
(266, 1, '2025-12-28 06:47:40', '2025-12-28 06:47:40', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Текст: Список бажань пустий', 'msg_wishlist_empty_text', 'publish', 'closed', 'closed', '', 'field_6950d28022219', '', '', '2025-12-28 06:47:40', '2025-12-28 06:47:40', '', 256, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=266', 9, 'acf-field', '', 0),
(267, 1, '2025-12-28 06:56:52', '2025-12-28 06:56:52', '', 'Особистий кабінет', '', 'inherit', 'closed', 'closed', '', '58-revision-v1', '', '', '2025-12-28 06:56:52', '2025-12-28 06:56:52', '', 58, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=267', 0, 'revision', '', 0),
(268, 1, '2025-12-28 06:57:23', '2025-12-28 06:57:23', '', 'Особистий кабінет', '', 'inherit', 'closed', 'closed', '', '58-revision-v1', '', '', '2025-12-28 06:57:23', '2025-12-28 06:57:23', '', 58, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=268', 0, 'revision', '', 0),
(269, 1, '2025-12-28 06:58:23', '2025-12-28 06:58:23', '', 'Особистий кабінет', '', 'inherit', 'closed', 'closed', '', '58-revision-v1', '', '', '2025-12-28 06:58:23', '2025-12-28 06:58:23', '', 58, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=269', 0, 'revision', '', 0),
(270, 1, '2025-12-28 07:02:08', '2025-12-28 07:02:08', 'a:8:{s:8:\"location\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:13:\"page_template\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:13:\"page-cart.php\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";s:12:\"show_in_rest\";i:0;}', 'Template: Shopping cart', 'template-shopping-cart', 'publish', 'closed', 'closed', '', 'group_6950d5eb8d4e6', '', '', '2025-12-28 07:37:08', '2025-12-28 07:37:08', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field-group&#038;p=270', 0, 'acf-field-group', '', 0),
(272, 1, '2025-12-28 07:31:40', '2025-12-28 07:31:40', 'a:8:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:5:\"group\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:6:\"layout\";s:5:\"block\";s:10:\"sub_fields\";a:0:{}}', 'Екран входу', 'login_section', 'publish', 'closed', 'closed', '', 'field_6950dc69693d7', '', '', '2025-12-28 07:31:40', '2025-12-28 07:31:40', '', 270, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=272', 0, 'acf-field', '', 0),
(273, 1, '2025-12-28 07:31:40', '2025-12-28 07:31:40', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок', 'title', 'publish', 'closed', 'closed', '', 'field_6950dc9f693d8', '', '', '2025-12-28 07:31:40', '2025-12-28 07:31:40', '', 272, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=273', 0, 'acf-field', '', 0),
(274, 1, '2025-12-28 07:31:40', '2025-12-28 07:31:40', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:4:\"rows\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}', 'Опис', 'text', 'publish', 'closed', 'closed', '', 'field_6950dcae693d9', '', '', '2025-12-28 07:31:40', '2025-12-28 07:31:40', '', 272, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=274', 1, 'acf-field', '', 0),
(275, 1, '2025-12-28 07:31:40', '2025-12-28 07:31:40', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Кнопка \"Увійти\"', 'btn_login_label', 'publish', 'closed', 'closed', '', 'field_6950dcbc693da', '', '', '2025-12-28 07:31:40', '2025-12-28 07:31:40', '', 272, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=275', 2, 'acf-field', '', 0),
(276, 1, '2025-12-28 07:31:40', '2025-12-28 07:31:40', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Кнопка \"Реєстрація\"', 'btn_register_label', 'publish', 'closed', 'closed', '', 'field_6950dccb693db', '', '', '2025-12-28 07:31:40', '2025-12-28 07:31:40', '', 272, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=276', 3, 'acf-field', '', 0),
(277, 1, '2025-12-28 07:33:03', '2025-12-28 07:33:03', 'a:8:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:5:\"group\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:6:\"layout\";s:5:\"block\";s:10:\"sub_fields\";a:0:{}}', 'Порожній кошик', 'empty_section', 'publish', 'closed', 'closed', '', 'field_6950dce3d2fe7', '', '', '2025-12-28 07:33:03', '2025-12-28 07:33:03', '', 270, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=277', 1, 'acf-field', '', 0),
(278, 1, '2025-12-28 07:33:03', '2025-12-28 07:33:03', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок', 'title', 'publish', 'closed', 'closed', '', 'field_6950dcf8d2fe8', '', '', '2025-12-28 07:33:03', '2025-12-28 07:33:03', '', 277, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=278', 0, 'acf-field', '', 0),
(279, 1, '2025-12-28 07:33:03', '2025-12-28 07:33:03', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:4:\"rows\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}', 'Опис', 'text', 'publish', 'closed', 'closed', '', 'field_6950dd08d2fe9', '', '', '2025-12-28 07:33:03', '2025-12-28 07:33:03', '', 277, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=279', 1, 'acf-field', '', 0),
(280, 1, '2025-12-28 07:33:03', '2025-12-28 07:33:03', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Кнопка каталогу', 'btn_label', 'publish', 'closed', 'closed', '', 'field_6950dd1ed2fea', '', '', '2025-12-28 07:33:03', '2025-12-28 07:33:03', '', 277, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=280', 2, 'acf-field', '', 0),
(281, 1, '2025-12-28 07:36:15', '2025-12-28 07:36:15', 'a:8:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:5:\"group\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:6:\"layout\";s:5:\"block\";s:10:\"sub_fields\";a:0:{}}', 'Інтерфейс та кнопки', 'ui_labels', 'publish', 'closed', 'closed', '', 'field_6950dd58e2bef', '', '', '2025-12-28 07:36:15', '2025-12-28 07:36:15', '', 270, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=281', 2, 'acf-field', '', 0),
(282, 1, '2025-12-28 07:36:15', '2025-12-28 07:36:15', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок сторінки', 'page_title', 'publish', 'closed', 'closed', '', 'field_6950dd6fe2bf0', '', '', '2025-12-28 07:36:15', '2025-12-28 07:36:15', '', 281, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=282', 0, 'acf-field', '', 0),
(283, 1, '2025-12-28 07:36:15', '2025-12-28 07:36:15', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Btn: Продовжити', 'btn_continue', 'publish', 'closed', 'closed', '', 'field_6950dd7ce2bf1', '', '', '2025-12-28 07:36:15', '2025-12-28 07:36:15', '', 281, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=283', 1, 'acf-field', '', 0),
(284, 1, '2025-12-28 07:36:15', '2025-12-28 07:36:15', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Btn: Очистити', 'btn_clear', 'publish', 'closed', 'closed', '', 'field_6950dd8be2bf2', '', '', '2025-12-28 07:36:15', '2025-12-28 07:36:15', '', 281, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=284', 2, 'acf-field', '', 0),
(285, 1, '2025-12-28 07:36:15', '2025-12-28 07:36:15', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Btn: Оформити', 'btn_checkout', 'publish', 'closed', 'closed', '', 'field_6950dd9ae2bf3', '', '', '2025-12-28 07:36:15', '2025-12-28 07:36:15', '', 281, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=285', 3, 'acf-field', '', 0),
(286, 1, '2025-12-28 07:36:15', '2025-12-28 07:36:15', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заг: Підсумок', 'summary_title', 'publish', 'closed', 'closed', '', 'field_6950ddaae2bf4', '', '', '2025-12-28 07:36:15', '2025-12-28 07:36:15', '', 281, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=286', 4, 'acf-field', '', 0),
(287, 1, '2025-12-28 07:36:15', '2025-12-28 07:36:15', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заг: Промокод', 'promo_title', 'publish', 'closed', 'closed', '', 'field_6950ddbce2bf5', '', '', '2025-12-28 07:36:15', '2025-12-28 07:36:15', '', 281, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=287', 5, 'acf-field', '', 0),
(288, 1, '2025-12-28 07:36:15', '2025-12-28 07:36:15', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Placeholder Промо', 'promo_placeholder', 'publish', 'closed', 'closed', '', 'field_6950ddcbe2bf6', '', '', '2025-12-28 07:36:15', '2025-12-28 07:36:15', '', 281, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=288', 6, 'acf-field', '', 0),
(289, 1, '2025-12-28 07:36:15', '2025-12-28 07:36:15', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Btn: Застосувати', 'promo_btn_apply', 'publish', 'closed', 'closed', '', 'field_6950dddbe2bf7', '', '', '2025-12-28 07:36:15', '2025-12-28 07:36:15', '', 281, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=289', 7, 'acf-field', '', 0),
(290, 1, '2025-12-28 07:42:10', '2025-12-28 07:42:10', '', 'Кошик', '', 'inherit', 'closed', 'closed', '', '40-revision-v1', '', '', '2025-12-28 07:42:10', '2025-12-28 07:42:10', '', 40, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=290', 0, 'revision', '', 0),
(291, 1, '2025-12-28 07:45:50', '2025-12-28 07:45:50', 'a:8:{s:8:\"location\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:13:\"page_template\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:17:\"page-checkout.php\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";s:12:\"show_in_rest\";i:0;}', 'Template: Order placement', 'template-order-placement', 'publish', 'closed', 'closed', '', 'group_6950e0132c215', '', '', '2025-12-28 08:07:12', '2025-12-28 08:07:12', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field-group&#038;p=291', 0, 'acf-field-group', '', 0),
(292, 1, '2025-12-28 07:45:50', '2025-12-28 07:45:50', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:4:\"rows\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}', 'Самовивіз: Адреса', 'pickup_address', 'publish', 'closed', 'closed', '', 'field_6950e01327978', '', '', '2025-12-28 08:07:12', '2025-12-28 08:07:12', '', 291, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&#038;p=292', 0, 'acf-field', '', 0),
(293, 1, '2025-12-28 08:07:12', '2025-12-28 08:07:12', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Накладений платіж: Текст комісії', 'cod_commission_text', 'publish', 'closed', 'closed', '', 'field_6950e4d30589d', '', '', '2025-12-28 08:07:12', '2025-12-28 08:07:12', '', 291, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=293', 1, 'acf-field', '', 0),
(294, 1, '2025-12-28 08:07:12', '2025-12-28 08:07:12', 'a:12:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:9:\"page_link\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:9:\"post_type\";s:0:\"\";s:11:\"post_status\";s:0:\"\";s:8:\"taxonomy\";s:0:\"\";s:14:\"allow_archives\";i:1;s:8:\"multiple\";i:0;s:10:\"allow_null\";i:0;}', 'Посилання на Політику конфіденційності', 'privacy_policy_page', 'publish', 'closed', 'closed', '', 'field_6950e4e10589e', '', '', '2025-12-28 08:07:12', '2025-12-28 08:07:12', '', 291, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=294', 2, 'acf-field', '', 0),
(295, 1, '2025-12-28 08:07:12', '2025-12-28 08:07:12', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок сторінки', 'checkout_page_title', 'publish', 'closed', 'closed', '', 'field_6950e5160589f', '', '', '2025-12-28 08:07:12', '2025-12-28 08:07:12', '', 291, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=295', 3, 'acf-field', '', 0),
(296, 1, '2025-12-28 08:21:33', '2025-12-28 08:21:33', '', 'Оформлення замовлення', '', 'inherit', 'closed', 'closed', '', '41-revision-v1', '', '', '2025-12-28 08:21:33', '2025-12-28 08:21:33', '', 41, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=296', 0, 'revision', '', 0),
(297, 1, '2025-12-28 08:33:46', '2025-12-28 08:33:46', 'a:8:{s:8:\"location\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:13:\"page_template\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:16:\"page-payment.php\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";s:12:\"show_in_rest\";i:0;}', 'Template: Payment', 'template-payment', 'publish', 'closed', 'closed', '', 'group_6950eb64786f9', '', '', '2025-12-28 08:42:10', '2025-12-28 08:42:10', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field-group&#038;p=297', 0, 'acf-field-group', '', 0),
(298, 1, '2025-12-28 08:33:46', '2025-12-28 08:33:46', 'a:8:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:5:\"group\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:6:\"layout\";s:5:\"block\";s:10:\"sub_fields\";a:0:{}}', 'Тексти інтерфейсу', 'payment_ui', 'publish', 'closed', 'closed', '', 'field_6950eb65d0ccc', '', '', '2025-12-28 08:36:35', '2025-12-28 08:36:35', '', 297, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&#038;p=298', 0, 'acf-field', '', 0),
(299, 1, '2025-12-28 08:42:10', '2025-12-28 08:42:10', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок помилки', 'error_title', 'publish', 'closed', 'closed', '', 'field_6950ec1864584', '', '', '2025-12-28 08:42:10', '2025-12-28 08:42:10', '', 298, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=299', 0, 'acf-field', '', 0),
(300, 1, '2025-12-28 08:42:10', '2025-12-28 08:42:10', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:4:\"rows\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}', 'Опис помилки', 'error_desc', 'publish', 'closed', 'closed', '', 'field_6950ec2c64585', '', '', '2025-12-28 08:42:10', '2025-12-28 08:42:10', '', 298, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=300', 1, 'acf-field', '', 0),
(301, 1, '2025-12-28 08:42:10', '2025-12-28 08:42:10', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Текст кнопки в каталог', 'error_btn', 'publish', 'closed', 'closed', '', 'field_6950ec4464586', '', '', '2025-12-28 08:42:10', '2025-12-28 08:42:10', '', 298, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=301', 2, 'acf-field', '', 0),
(302, 1, '2025-12-28 08:42:10', '2025-12-28 08:42:10', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок успіху', 'paid_title', 'publish', 'closed', 'closed', '', 'field_6950ec5564587', '', '', '2025-12-28 08:42:10', '2025-12-28 08:42:10', '', 298, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=302', 3, 'acf-field', '', 0),
(303, 1, '2025-12-28 08:42:10', '2025-12-28 08:42:10', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:4:\"rows\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}', 'Опис успіху', 'paid_desc', 'publish', 'closed', 'closed', '', 'field_6950ec6864588', '', '', '2025-12-28 08:42:10', '2025-12-28 08:42:10', '', 298, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=303', 4, 'acf-field', '', 0),
(304, 1, '2025-12-28 08:42:10', '2025-12-28 08:42:10', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Текст кнопки деталей', 'paid_btn', 'publish', 'closed', 'closed', '', 'field_6950ec8664589', '', '', '2025-12-28 08:42:10', '2025-12-28 08:42:10', '', 298, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=304', 5, 'acf-field', '', 0),
(305, 1, '2025-12-28 08:42:10', '2025-12-28 08:42:10', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок картки', 'card_header', 'publish', 'closed', 'closed', '', 'field_6950ecb76458a', '', '', '2025-12-28 08:42:10', '2025-12-28 08:42:10', '', 298, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=305', 6, 'acf-field', '', 0),
(306, 1, '2025-12-28 08:42:10', '2025-12-28 08:42:10', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Лейбл \"Номер замовлення\"', 'label_order_num', 'publish', 'closed', 'closed', '', 'field_6950ecc66458b', '', '', '2025-12-28 08:42:10', '2025-12-28 08:42:10', '', 298, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=306', 7, 'acf-field', '', 0),
(307, 1, '2025-12-28 08:42:10', '2025-12-28 08:42:10', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Лейбл \"Товари\"', 'label_items', 'publish', 'closed', 'closed', '', 'field_6950ece56458c', '', '', '2025-12-28 08:42:10', '2025-12-28 08:42:10', '', 298, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=307', 8, 'acf-field', '', 0),
(308, 1, '2025-12-28 08:42:10', '2025-12-28 08:42:10', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Лейбл \"Знижка\"', 'label_discount', 'publish', 'closed', 'closed', '', 'field_6950ecf36458d', '', '', '2025-12-28 08:42:10', '2025-12-28 08:42:10', '', 298, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=308', 9, 'acf-field', '', 0),
(309, 1, '2025-12-28 08:42:10', '2025-12-28 08:42:10', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Лейбл \"До сплати\"', 'label_total', 'publish', 'closed', 'closed', '', 'field_6950ed0a6458e', '', '', '2025-12-28 08:42:10', '2025-12-28 08:42:10', '', 298, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=309', 10, 'acf-field', '', 0),
(310, 1, '2025-12-28 08:42:10', '2025-12-28 08:42:10', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок інфо-блоку LiqPay', 'info_title', 'publish', 'closed', 'closed', '', 'field_6950ed1e6458f', '', '', '2025-12-28 08:42:10', '2025-12-28 08:42:10', '', 298, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=310', 11, 'acf-field', '', 0),
(311, 1, '2025-12-28 08:42:10', '2025-12-28 08:42:10', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:4:\"rows\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}', 'Текст інфо-блоку', 'info_text', 'publish', 'closed', 'closed', '', 'field_6950ed2a64590', '', '', '2025-12-28 08:42:10', '2025-12-28 08:42:10', '', 298, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=311', 12, 'acf-field', '', 0),
(312, 1, '2025-12-28 08:42:10', '2025-12-28 08:42:10', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Кнопка \"Повернутися\"', 'back_btn', 'publish', 'closed', 'closed', '', 'field_6950ed4164591', '', '', '2025-12-28 08:42:10', '2025-12-28 08:42:10', '', 298, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=312', 13, 'acf-field', '', 0);
INSERT INTO `wp_posts` (`ID`, `post_author`, `post_date`, `post_date_gmt`, `post_content`, `post_title`, `post_excerpt`, `post_status`, `comment_status`, `ping_status`, `post_password`, `post_name`, `to_ping`, `pinged`, `post_modified`, `post_modified_gmt`, `post_content_filtered`, `post_parent`, `guid`, `menu_order`, `post_type`, `post_mime_type`, `comment_count`) VALUES
(313, 1, '2025-12-28 08:42:10', '2025-12-28 08:42:10', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Текст під іконками безпеки', 'secure_footer', 'publish', 'closed', 'closed', '', 'field_6950ed4f64592', '', '', '2025-12-28 08:42:10', '2025-12-28 08:42:10', '', 298, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=313', 14, 'acf-field', '', 0),
(314, 1, '2025-12-28 08:47:28', '2025-12-28 08:47:28', '', 'Оплата', '', 'inherit', 'closed', 'closed', '', '80-revision-v1', '', '', '2025-12-28 08:47:28', '2025-12-28 08:47:28', '', 80, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=314', 0, 'revision', '', 0),
(315, 1, '2025-12-28 08:52:30', '2025-12-28 08:52:30', 'a:8:{s:8:\"location\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:13:\"page_template\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:23:\"page-payment-result.php\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";s:12:\"show_in_rest\";i:0;}', 'Template: Payment result', 'template-payment-result', 'publish', 'closed', 'closed', '', 'group_6950efc30e342', '', '', '2025-12-28 09:06:59', '2025-12-28 09:06:59', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field-group&#038;p=315', 0, 'acf-field-group', '', 0),
(316, 1, '2025-12-28 08:52:30', '2025-12-28 08:52:30', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок помилки', 'error_title', 'publish', 'closed', 'closed', '', 'field_6950efc3f7e64', '', '', '2025-12-28 09:02:42', '2025-12-28 09:02:42', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&#038;p=316', 0, 'acf-field', '', 0),
(317, 1, '2025-12-28 09:02:42', '2025-12-28 09:02:42', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:4:\"rows\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}', 'Опис помилки', 'error_desc', 'publish', 'closed', 'closed', '', 'field_6950f16b40280', '', '', '2025-12-28 09:02:42', '2025-12-28 09:02:42', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=317', 1, 'acf-field', '', 0),
(318, 1, '2025-12-28 09:02:42', '2025-12-28 09:02:42', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Кнопка \"На головну\"', 'error_btn', 'publish', 'closed', 'closed', '', 'field_6950f17c40281', '', '', '2025-12-28 09:02:42', '2025-12-28 09:02:42', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=318', 2, 'acf-field', '', 0),
(319, 1, '2025-12-28 09:02:42', '2025-12-28 09:02:42', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок відхилення', 'declined_title', 'publish', 'closed', 'closed', '', 'field_6950f18e40282', '', '', '2025-12-28 09:02:42', '2025-12-28 09:02:42', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=319', 3, 'acf-field', '', 0),
(320, 1, '2025-12-28 09:02:42', '2025-12-28 09:02:42', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:4:\"rows\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}', 'Опис відхилення', 'declined_desc', 'publish', 'closed', 'closed', '', 'field_6950f1a040283', '', '', '2025-12-28 09:02:42', '2025-12-28 09:02:42', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=320', 4, 'acf-field', '', 0),
(321, 1, '2025-12-28 09:02:42', '2025-12-28 09:02:42', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Кнопка \"Спробувати знову\"', 'declined_btn_retry', 'publish', 'closed', 'closed', '', 'field_6950f1b340284', '', '', '2025-12-28 09:02:42', '2025-12-28 09:02:42', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=321', 5, 'acf-field', '', 0),
(322, 1, '2025-12-28 09:02:42', '2025-12-28 09:02:42', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Кнопка \"Змінити спосіб\"', 'declined_btn_change', 'publish', 'closed', 'closed', '', 'field_6950f1d040285', '', '', '2025-12-28 09:02:42', '2025-12-28 09:02:42', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=322', 6, 'acf-field', '', 0),
(323, 1, '2025-12-28 09:02:42', '2025-12-28 09:02:42', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок (оплачено)', 'success_paid_title', 'publish', 'closed', 'closed', '', 'field_6950f1de40286', '', '', '2025-12-28 09:02:42', '2025-12-28 09:02:42', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=323', 7, 'acf-field', '', 0),
(324, 1, '2025-12-28 09:02:42', '2025-12-28 09:02:42', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок (прийнято)', 'success_order_title', 'publish', 'closed', 'closed', '', 'field_6950f1f840287', '', '', '2025-12-28 09:02:42', '2025-12-28 09:02:42', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=324', 8, 'acf-field', '', 0),
(325, 1, '2025-12-28 09:02:42', '2025-12-28 09:02:42', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"textarea\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:4:\"rows\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:9:\"new_lines\";s:0:\"\";}', 'Опис для накладеного платіжу', 'success_cod_desc', 'publish', 'closed', 'closed', '', 'field_6950f20840288', '', '', '2025-12-28 09:02:42', '2025-12-28 09:02:42', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=325', 9, 'acf-field', '', 0),
(326, 1, '2025-12-28 09:02:42', '2025-12-28 09:02:42', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Текст подяки', 'success_thank_you', 'publish', 'closed', 'closed', '', 'field_6950f21b40289', '', '', '2025-12-28 09:02:42', '2025-12-28 09:02:42', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=326', 10, 'acf-field', '', 0),
(327, 1, '2025-12-28 09:05:13', '2025-12-28 09:05:13', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок блоку деталей', 'details_header', 'publish', 'closed', 'closed', '', 'field_6950f23593a96', '', '', '2025-12-28 09:05:13', '2025-12-28 09:05:13', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=327', 11, 'acf-field', '', 0),
(328, 1, '2025-12-28 09:05:13', '2025-12-28 09:05:13', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Лейбл \"Товари\"', 'label_products', 'publish', 'closed', 'closed', '', 'field_6950f24893a97', '', '', '2025-12-28 09:05:13', '2025-12-28 09:05:13', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=328', 12, 'acf-field', '', 0),
(329, 1, '2025-12-28 09:05:13', '2025-12-28 09:05:13', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Лейбл \"Знижка\"', 'label_discount', 'publish', 'closed', 'closed', '', 'field_6950f25993a98', '', '', '2025-12-28 09:05:13', '2025-12-28 09:05:13', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=329', 13, 'acf-field', '', 0),
(330, 1, '2025-12-28 09:05:13', '2025-12-28 09:05:13', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Лейбл \"Всього\"', 'label_total', 'publish', 'closed', 'closed', '', 'field_6950f26c93a99', '', '', '2025-12-28 09:05:13', '2025-12-28 09:05:13', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=330', 14, 'acf-field', '', 0),
(331, 1, '2025-12-28 09:05:13', '2025-12-28 09:05:13', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Лейбл \"Спосіб оплати\"', 'label_payment', 'publish', 'closed', 'closed', '', 'field_6950f27b93a9a', '', '', '2025-12-28 09:05:13', '2025-12-28 09:05:13', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=331', 15, 'acf-field', '', 0),
(332, 1, '2025-12-28 09:05:13', '2025-12-28 09:05:13', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Бейдж \"Оплачено\"', 'badge_paid', 'publish', 'closed', 'closed', '', 'field_6950f28793a9b', '', '', '2025-12-28 09:05:13', '2025-12-28 09:05:13', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=332', 16, 'acf-field', '', 0),
(333, 1, '2025-12-28 09:05:13', '2025-12-28 09:05:13', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Лейбл \"Доставка\"', 'label_delivery', 'publish', 'closed', 'closed', '', 'field_6950f29993a9c', '', '', '2025-12-28 09:05:13', '2025-12-28 09:05:13', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=333', 17, 'acf-field', '', 0),
(334, 1, '2025-12-28 09:05:13', '2025-12-28 09:05:13', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Кнопка \"Мої замовлення\"', 'btn_my_orders', 'publish', 'closed', 'closed', '', 'field_6950f2a793a9d', '', '', '2025-12-28 09:05:13', '2025-12-28 09:05:13', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=334', 18, 'acf-field', '', 0),
(335, 1, '2025-12-28 09:05:13', '2025-12-28 09:05:13', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Кнопка \"Продовжити покупки\"', 'btn_continue', 'publish', 'closed', 'closed', '', 'field_6950f2b793a9e', '', '', '2025-12-28 09:05:13', '2025-12-28 09:05:13', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=335', 19, 'acf-field', '', 0),
(336, 1, '2025-12-28 09:06:59', '2025-12-28 09:06:59', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок очікування', 'pending_title', 'publish', 'closed', 'closed', '', 'field_6950f2d24a692', '', '', '2025-12-28 09:06:59', '2025-12-28 09:06:59', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=336', 20, 'acf-field', '', 0),
(337, 1, '2025-12-28 09:06:59', '2025-12-28 09:06:59', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Текст після номера замовлення', 'pending_suffix', 'publish', 'closed', 'closed', '', 'field_6950f2de4a693', '', '', '2025-12-28 09:06:59', '2025-12-28 09:06:59', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=337', 21, 'acf-field', '', 0),
(338, 1, '2025-12-28 09:06:59', '2025-12-28 09:06:59', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Кнопка \"Оплатити зараз\"', 'pending_btn_pay', 'publish', 'closed', 'closed', '', 'field_6950f2f14a694', '', '', '2025-12-28 09:06:59', '2025-12-28 09:06:59', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=338', 22, 'acf-field', '', 0),
(339, 1, '2025-12-28 09:06:59', '2025-12-28 09:06:59', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Кнопка \"На головну\" (Pending)', 'pending_btn_home', 'publish', 'closed', 'closed', '', 'field_6950f2fd4a695', '', '', '2025-12-28 09:06:59', '2025-12-28 09:06:59', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=339', 23, 'acf-field', '', 0),
(340, 1, '2025-12-28 09:06:59', '2025-12-28 09:06:59', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок статусу', 'default_title', 'publish', 'closed', 'closed', '', 'field_6950f30e4a696', '', '', '2025-12-28 09:06:59', '2025-12-28 09:06:59', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=340', 24, 'acf-field', '', 0),
(341, 1, '2025-12-28 09:06:59', '2025-12-28 09:06:59', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Кнопка \"На головну\" (Інше)', 'default_btn', 'publish', 'closed', 'closed', '', 'field_6950f3224a697', '', '', '2025-12-28 09:06:59', '2025-12-28 09:06:59', '', 315, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=341', 25, 'acf-field', '', 0),
(342, 1, '2025-12-28 09:15:50', '2025-12-28 09:15:50', '', 'Результат оплати', '', 'inherit', 'closed', 'closed', '', '81-revision-v1', '', '', '2025-12-28 09:15:50', '2025-12-28 09:15:50', '', 81, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=342', 0, 'revision', '', 0),
(350, 1, '2025-12-28 09:26:11', '2025-12-28 09:26:11', 'a:8:{s:8:\"location\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:13:\"post_template\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:14:\"page-login.php\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";s:12:\"show_in_rest\";i:0;}', 'Template: Login and registration', 'template-login-and-registration', 'publish', 'closed', 'closed', '', 'group_6950f7969cf0b', '', '', '2025-12-28 09:31:32', '2025-12-28 09:31:32', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field-group&#038;p=350', 0, 'acf-field-group', '', 0),
(351, 1, '2025-12-28 09:26:11', '2025-12-28 09:26:11', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Назва вкладки \"Вхід\"', 'auth_tab_login_label', 'publish', 'closed', 'closed', '', 'field_6950f797b7231', '', '', '2025-12-28 09:31:31', '2025-12-28 09:31:31', '', 350, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&#038;p=351', 0, 'acf-field', '', 0),
(352, 1, '2025-12-28 09:31:31', '2025-12-28 09:31:31', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Назва вкладки \"Реєстрація\"', 'auth_tab_register_label', 'publish', 'closed', 'closed', '', 'field_6950f8680b4e9', '', '', '2025-12-28 09:31:31', '2025-12-28 09:31:31', '', 350, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=352', 1, 'acf-field', '', 0),
(353, 1, '2025-12-28 09:31:31', '2025-12-28 09:31:31', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок форми', 'auth_login_title', 'publish', 'closed', 'closed', '', 'field_6950f8740b4ea', '', '', '2025-12-28 09:31:31', '2025-12-28 09:31:31', '', 350, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=353', 2, 'acf-field', '', 0),
(354, 1, '2025-12-28 09:31:31', '2025-12-28 09:31:31', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Текст кнопки входу', 'auth_login_btn_text', 'publish', 'closed', 'closed', '', 'field_6950f88a0b4eb', '', '', '2025-12-28 09:31:31', '2025-12-28 09:31:31', '', 350, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=354', 3, 'acf-field', '', 0),
(355, 1, '2025-12-28 09:31:31', '2025-12-28 09:31:31', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Текст \"Немає акаунту?\"', 'auth_no_account_text', 'publish', 'closed', 'closed', '', 'field_6950f8980b4ec', '', '', '2025-12-28 09:31:31', '2025-12-28 09:31:31', '', 350, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=355', 4, 'acf-field', '', 0),
(356, 1, '2025-12-28 09:31:31', '2025-12-28 09:31:31', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Текст посилання на реєстрацію', 'auth_link_to_register_text', 'publish', 'closed', 'closed', '', 'field_6950f8a70b4ed', '', '', '2025-12-28 09:31:31', '2025-12-28 09:31:31', '', 350, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=356', 5, 'acf-field', '', 0),
(357, 1, '2025-12-28 09:31:31', '2025-12-28 09:31:31', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок форми', 'auth_register_title', 'publish', 'closed', 'closed', '', 'field_6950f8b90b4ee', '', '', '2025-12-28 09:31:31', '2025-12-28 09:31:31', '', 350, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=357', 6, 'acf-field', '', 0),
(358, 1, '2025-12-28 09:31:31', '2025-12-28 09:31:31', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Текст кнопки реєстрації', 'auth_register_btn_text', 'publish', 'closed', 'closed', '', 'field_6950f8cb0b4ef', '', '', '2025-12-28 09:31:31', '2025-12-28 09:31:31', '', 350, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=358', 7, 'acf-field', '', 0),
(359, 1, '2025-12-28 09:31:32', '2025-12-28 09:31:32', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Текст \"Вже є акаунт?\"', 'auth_has_account_text', 'publish', 'closed', 'closed', '', 'field_6950f8d90b4f0', '', '', '2025-12-28 09:31:32', '2025-12-28 09:31:32', '', 350, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=359', 8, 'acf-field', '', 0),
(360, 1, '2025-12-28 09:31:32', '2025-12-28 09:31:32', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Текст посилання на вхід', 'auth_link_to_login_text', 'publish', 'closed', 'closed', '', 'field_6950f8e70b4f1', '', '', '2025-12-28 09:31:32', '2025-12-28 09:31:32', '', 350, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=360', 9, 'acf-field', '', 0),
(361, 1, '2025-12-28 09:32:02', '2025-12-28 09:32:02', '', 'Вхід та реєстрація', '', 'inherit', 'closed', 'closed', '', '42-revision-v1', '', '', '2025-12-28 09:32:02', '2025-12-28 09:32:02', '', 42, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=361', 0, 'revision', '', 0),
(362, 1, '2025-12-28 09:38:11', '2025-12-28 09:38:11', '', 'Вхід та реєстрація', '', 'inherit', 'closed', 'closed', '', '42-revision-v1', '', '', '2025-12-28 09:38:11', '2025-12-28 09:38:11', '', 42, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=362', 0, 'revision', '', 0),
(363, 1, '2025-12-28 09:40:23', '2025-12-28 09:40:23', '', 'Вхід та реєстрація', '', 'inherit', 'closed', 'closed', '', '42-revision-v1', '', '', '2025-12-28 09:40:23', '2025-12-28 09:40:23', '', 42, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=363', 0, 'revision', '', 0),
(364, 1, '2025-12-28 09:41:59', '2025-12-28 09:41:59', 'a:8:{s:8:\"location\";a:1:{i:0;a:1:{i:0;a:3:{s:5:\"param\";s:13:\"page_template\";s:8:\"operator\";s:2:\"==\";s:5:\"value\";s:16:\"page-privacy.php\";}}}s:8:\"position\";s:6:\"normal\";s:5:\"style\";s:7:\"default\";s:15:\"label_placement\";s:3:\"top\";s:21:\"instruction_placement\";s:5:\"label\";s:14:\"hide_on_screen\";s:0:\"\";s:11:\"description\";s:0:\"\";s:12:\"show_in_rest\";i:0;}', 'Template: Privacy policy', 'template-privacy-policy', 'publish', 'closed', 'closed', '', 'group_6950fb58d25c2', '', '', '2025-12-28 13:46:21', '2025-12-28 13:46:21', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field-group&#038;p=364', 0, 'acf-field-group', '', 0),
(365, 1, '2025-12-28 09:41:59', '2025-12-28 09:41:59', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Головний заголовок', 'privacy_main_title', 'publish', 'closed', 'closed', '', 'field_6950fb59d4ae5', '', '', '2025-12-28 09:46:37', '2025-12-28 09:46:37', '', 364, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&#038;p=365', 0, 'acf-field', '', 0),
(366, 1, '2025-12-28 09:46:37', '2025-12-28 09:46:37', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Текст \"Останнє оновлення\"', 'privacy_update_label', 'publish', 'closed', 'closed', '', 'field_6950fc1de637a', '', '', '2025-12-28 09:46:37', '2025-12-28 09:46:37', '', 364, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=366', 1, 'acf-field', '', 0),
(367, 1, '2025-12-28 09:46:37', '2025-12-28 09:46:37', 'a:13:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:8:\"repeater\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:6:\"layout\";s:5:\"block\";s:10:\"pagination\";i:0;s:3:\"min\";s:0:\"\";s:3:\"max\";s:0:\"\";s:9:\"collapsed\";s:0:\"\";s:12:\"button_label\";s:7:\"Add Row\";s:13:\"rows_per_page\";i:20;}', 'Секції політики', 'privacy_sections', 'publish', 'closed', 'closed', '', 'field_6950fc2be637b', '', '', '2025-12-28 13:46:21', '2025-12-28 13:46:21', '', 364, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&#038;p=367', 2, 'acf-field', '', 0),
(368, 1, '2025-12-28 09:46:37', '2025-12-28 09:46:37', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок секції', 'sec_title', 'publish', 'closed', 'closed', '', 'field_6950fc4fe637c', '', '', '2025-12-28 09:46:37', '2025-12-28 09:46:37', '', 367, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=368', 0, 'acf-field', '', 0),
(369, 1, '2025-12-28 09:46:37', '2025-12-28 09:46:37', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:7:\"wysiwyg\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:4:\"tabs\";s:3:\"all\";s:7:\"toolbar\";s:4:\"full\";s:12:\"media_upload\";i:1;s:5:\"delay\";i:0;}', 'Вміст секції', 'sec_content', 'publish', 'closed', 'closed', '', 'field_6950fc5ee637d', '', '', '2025-12-28 09:46:37', '2025-12-28 09:46:37', '', 367, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=369', 1, 'acf-field', '', 0),
(370, 1, '2025-12-28 09:48:04', '2025-12-28 09:48:04', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Заголовок контактів', 'privacy_contact_title', 'publish', 'closed', 'closed', '', 'field_6950fc878b189', '', '', '2025-12-28 09:48:04', '2025-12-28 09:48:04', '', 364, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=370', 3, 'acf-field', '', 0),
(371, 1, '2025-12-28 09:48:04', '2025-12-28 09:48:04', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Текст перед контактами', 'privacy_contact_intro', 'publish', 'closed', 'closed', '', 'field_6950fc978b18a', '', '', '2025-12-28 09:48:04', '2025-12-28 09:48:04', '', 364, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=371', 4, 'acf-field', '', 0),
(372, 1, '2025-12-28 09:48:04', '2025-12-28 09:48:04', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Email', 'privacy_email', 'publish', 'closed', 'closed', '', 'field_6950fca78b18b', '', '', '2025-12-28 09:48:04', '2025-12-28 09:48:04', '', 364, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=372', 5, 'acf-field', '', 0),
(373, 1, '2025-12-28 09:48:04', '2025-12-28 09:48:04', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Телефон', 'privacy_phone', 'publish', 'closed', 'closed', '', 'field_6950fcb48b18c', '', '', '2025-12-28 09:48:04', '2025-12-28 09:48:04', '', 364, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=373', 6, 'acf-field', '', 0),
(374, 1, '2025-12-28 09:48:04', '2025-12-28 09:48:04', 'a:11:{s:10:\"aria-label\";s:0:\"\";s:4:\"type\";s:4:\"text\";s:12:\"instructions\";s:0:\"\";s:8:\"required\";i:0;s:17:\"conditional_logic\";i:0;s:7:\"wrapper\";a:3:{s:5:\"width\";s:0:\"\";s:5:\"class\";s:0:\"\";s:2:\"id\";s:0:\"\";}s:13:\"default_value\";s:0:\"\";s:9:\"maxlength\";s:0:\"\";s:11:\"placeholder\";s:0:\"\";s:7:\"prepend\";s:0:\"\";s:6:\"append\";s:0:\"\";}', 'Адреса', 'privacy_address', 'publish', 'closed', 'closed', '', 'field_6950fcc88b18d', '', '', '2025-12-28 09:48:04', '2025-12-28 09:48:04', '', 364, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field&p=374', 7, 'acf-field', '', 0),
(375, 1, '2025-12-28 09:54:55', '2025-12-28 09:54:55', '', 'Політика конфіденційності', '', 'inherit', 'closed', 'closed', '', '43-revision-v1', '', '', '2025-12-28 09:54:55', '2025-12-28 09:54:55', '', 43, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=375', 0, 'revision', '', 0),
(376, 1, '2025-12-28 09:57:06', '2025-12-28 09:57:06', '', 'Політика конфіденційності', '', 'inherit', 'closed', 'closed', '', '43-revision-v1', '', '', '2025-12-28 09:57:06', '2025-12-28 09:57:06', '', 43, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=376', 0, 'revision', '', 0),
(377, 1, '2025-12-28 09:58:26', '2025-12-28 09:58:26', '', 'Політика конфіденційності', '', 'inherit', 'closed', 'closed', '', '43-revision-v1', '', '', '2025-12-28 09:58:26', '2025-12-28 09:58:26', '', 43, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=377', 0, 'revision', '', 0),
(378, 1, '2025-12-28 10:19:01', '0000-00-00 00:00:00', ' ', '', '', 'draft', 'closed', 'closed', '', '', '', '', '2025-12-28 10:19:01', '0000-00-00 00:00:00', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=378', 1, 'nav_menu_item', '', 0),
(379, 1, '2025-12-28 10:25:40', '2025-12-28 10:20:16', ' ', '', '', 'publish', 'closed', 'closed', '', '379', '', '', '2025-12-28 10:25:40', '2025-12-28 10:25:40', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=379', 1, 'nav_menu_item', '', 0),
(380, 1, '2025-12-28 10:25:40', '2025-12-28 10:20:16', ' ', '', '', 'publish', 'closed', 'closed', '', '380', '', '', '2025-12-28 10:25:40', '2025-12-28 10:25:40', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=380', 6, 'nav_menu_item', '', 0),
(381, 1, '2025-12-28 10:25:40', '2025-12-28 10:20:16', ' ', '', '', 'publish', 'closed', 'closed', '', '381', '', '', '2025-12-28 10:25:40', '2025-12-28 10:25:40', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=381', 4, 'nav_menu_item', '', 0),
(382, 1, '2025-12-28 10:25:40', '2025-12-28 10:20:16', ' ', '', '', 'publish', 'closed', 'closed', '', '382', '', '', '2025-12-28 10:25:40', '2025-12-28 10:25:40', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=382', 5, 'nav_menu_item', '', 0),
(383, 1, '2025-12-28 10:25:40', '2025-12-28 10:20:16', ' ', '', '', 'publish', 'closed', 'closed', '', '383', '', '', '2025-12-28 10:25:40', '2025-12-28 10:25:40', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=383', 8, 'nav_menu_item', '', 0),
(384, 1, '2025-12-28 10:25:40', '2025-12-28 10:20:16', ' ', '', '', 'publish', 'closed', 'closed', '', '384', '', '', '2025-12-28 10:25:40', '2025-12-28 10:25:40', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=384', 7, 'nav_menu_item', '', 0),
(385, 1, '2025-12-28 10:25:40', '2025-12-28 10:20:16', ' ', '', '', 'publish', 'closed', 'closed', '', '385', '', '', '2025-12-28 10:25:40', '2025-12-28 10:25:40', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=385', 3, 'nav_menu_item', '', 0),
(386, 1, '2025-12-28 10:25:40', '2025-12-28 10:25:40', '', 'Каталог', '', 'publish', 'closed', 'closed', '', '%d0%ba%d0%b0%d1%82%d0%b0%d0%bb%d0%be%d0%b3', '', '', '2025-12-28 10:25:40', '2025-12-28 10:25:40', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?p=386', 2, 'nav_menu_item', '', 0),
(387, 1, '2025-12-28 12:58:31', '0000-00-00 00:00:00', '', 'Auto Draft', '', 'auto-draft', 'closed', 'closed', '', '', '', '', '2025-12-28 12:58:31', '0000-00-00 00:00:00', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field-group&p=387', 0, 'acf-field-group', '', 0),
(388, 1, '2025-12-28 13:01:17', '0000-00-00 00:00:00', '', 'Auto Draft', '', 'auto-draft', 'closed', 'closed', '', '', '', '', '2025-12-28 13:01:17', '0000-00-00 00:00:00', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field-group&p=388', 0, 'acf-field-group', '', 0),
(389, 1, '2025-12-28 13:03:10', '0000-00-00 00:00:00', '', 'Auto Draft', '', 'auto-draft', 'closed', 'closed', '', '', '', '', '2025-12-28 13:03:10', '0000-00-00 00:00:00', '', 0, 'http://ready-for-feedback3.com/ppfc/teslenko/?post_type=acf-field-group&p=389', 0, 'acf-field-group', '', 0);

-- --------------------------------------------------------

--
-- Table structure for table `wp_termmeta`
--

CREATE TABLE `wp_termmeta` (
  `meta_id` bigint UNSIGNED NOT NULL,
  `term_id` bigint UNSIGNED NOT NULL DEFAULT '0',
  `meta_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_terms`
--

CREATE TABLE `wp_terms` (
  `term_id` bigint UNSIGNED NOT NULL,
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `slug` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `term_group` bigint NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_terms`
--

INSERT INTO `wp_terms` (`term_id`, `name`, `slug`, `term_group`) VALUES
(1, 'Uncategorized', 'uncategorized', 0),
(3, 'simple', 'simple', 0),
(4, 'grouped', 'grouped', 0),
(5, 'variable', 'variable', 0),
(6, 'external', 'external', 0),
(7, 'exclude-from-search', 'exclude-from-search', 0),
(8, 'exclude-from-catalog', 'exclude-from-catalog', 0),
(9, 'featured', 'featured', 0),
(10, 'outofstock', 'outofstock', 0),
(11, 'rated-1', 'rated-1', 0),
(12, 'rated-2', 'rated-2', 0),
(13, 'rated-3', 'rated-3', 0),
(14, 'rated-4', 'rated-4', 0),
(15, 'rated-5', 'rated-5', 0),
(16, 'Uncategorized', 'uncategorized', 0),
(17, 'Main Menu', 'main-menu', 0);

-- --------------------------------------------------------

--
-- Table structure for table `wp_term_relationships`
--

CREATE TABLE `wp_term_relationships` (
  `object_id` bigint UNSIGNED NOT NULL DEFAULT '0',
  `term_taxonomy_id` bigint UNSIGNED NOT NULL DEFAULT '0',
  `term_order` int NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_term_relationships`
--

INSERT INTO `wp_term_relationships` (`object_id`, `term_taxonomy_id`, `term_order`) VALUES
(1, 1, 0),
(379, 17, 0),
(380, 17, 0),
(381, 17, 0),
(382, 17, 0),
(383, 17, 0),
(384, 17, 0),
(385, 17, 0),
(386, 17, 0);

-- --------------------------------------------------------

--
-- Table structure for table `wp_term_taxonomy`
--

CREATE TABLE `wp_term_taxonomy` (
  `term_taxonomy_id` bigint UNSIGNED NOT NULL,
  `term_id` bigint UNSIGNED NOT NULL DEFAULT '0',
  `taxonomy` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `description` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `parent` bigint UNSIGNED NOT NULL DEFAULT '0',
  `count` bigint NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_term_taxonomy`
--

INSERT INTO `wp_term_taxonomy` (`term_taxonomy_id`, `term_id`, `taxonomy`, `description`, `parent`, `count`) VALUES
(1, 1, 'category', '', 0, 1),
(3, 3, 'product_type', '', 0, 0),
(4, 4, 'product_type', '', 0, 0),
(5, 5, 'product_type', '', 0, 0),
(6, 6, 'product_type', '', 0, 0),
(7, 7, 'product_visibility', '', 0, 0),
(8, 8, 'product_visibility', '', 0, 0),
(9, 9, 'product_visibility', '', 0, 0),
(10, 10, 'product_visibility', '', 0, 0),
(11, 11, 'product_visibility', '', 0, 0),
(12, 12, 'product_visibility', '', 0, 0),
(13, 13, 'product_visibility', '', 0, 0),
(14, 14, 'product_visibility', '', 0, 0),
(15, 15, 'product_visibility', '', 0, 0),
(16, 16, 'product_cat', '', 0, 0),
(17, 17, 'nav_menu', '', 0, 8);

-- --------------------------------------------------------

--
-- Table structure for table `wp_usermeta`
--

CREATE TABLE `wp_usermeta` (
  `umeta_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL DEFAULT '0',
  `meta_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_usermeta`
--

INSERT INTO `wp_usermeta` (`umeta_id`, `user_id`, `meta_key`, `meta_value`) VALUES
(1, 1, 'nickname', 'admin'),
(2, 1, 'first_name', 'Павло'),
(3, 1, 'last_name', 'Тесленко'),
(4, 1, 'description', ''),
(5, 1, 'rich_editing', 'true'),
(6, 1, 'syntax_highlighting', 'true'),
(7, 1, 'comment_shortcuts', 'false'),
(8, 1, 'admin_color', 'fresh'),
(9, 1, 'use_ssl', '0'),
(10, 1, 'show_admin_bar_front', 'true'),
(11, 1, 'locale', ''),
(12, 1, 'wp_capabilities', 'a:1:{s:13:\"administrator\";b:1;}'),
(13, 1, 'wp_user_level', '10'),
(14, 1, 'dismissed_wp_pointers', ''),
(15, 1, 'show_welcome_panel', '1'),
(17, 1, 'wp_dashboard_quick_press_last_post_id', '171'),
(18, 1, 'community-events-location', 'a:1:{s:2:\"ip\";s:9:\"127.0.0.0\";}'),
(19, 1, 'manageedit-acf-post-typecolumnshidden', 'a:1:{i:0;s:7:\"acf-key\";}'),
(20, 1, 'acf_user_settings', 'a:3:{s:19:\"post-type-first-run\";b:1;s:20:\"taxonomies-first-run\";b:1;s:23:\"options-pages-first-run\";b:1;}'),
(21, 1, 'closedpostboxes_acf-post-type', 'a:0:{}'),
(22, 1, 'metaboxhidden_acf-post-type', 'a:1:{i:0;s:7:\"slugdiv\";}'),
(23, 1, 'manageedit-acf-taxonomycolumnshidden', 'a:1:{i:0;s:7:\"acf-key\";}'),
(24, 1, 'wp_persisted_preferences', 'a:4:{s:4:\"core\";a:1:{s:26:\"isComplementaryAreaVisible\";b:0;}s:14:\"core/edit-post\";a:2:{s:12:\"welcomeGuide\";b:0;s:19:\"metaBoxesMainIsOpen\";b:1;}s:9:\"_modified\";s:24:\"2025-12-28T10:22:08.838Z\";s:17:\"core/edit-widgets\";a:2:{s:26:\"isComplementaryAreaVisible\";b:1;s:12:\"welcomeGuide\";b:0;}}'),
(25, 1, 'closedpostboxes_phone', 'a:0:{}'),
(26, 1, 'metaboxhidden_phone', 'a:0:{}'),
(27, 1, 'wp_user-settings', 'libraryContent=browse&editor=html'),
(28, 1, 'wp_user-settings-time', '1766915822'),
(31, 1, 'last_login', '2025-12-28 09:40:57'),
(32, 1, 'last_login_ip', '127.0.0.1'),
(51, 1, 'wishlist', 'a:0:{}'),
(55, 1, '_woocommerce_tracks_anon_id', 'woo:5Fv8qQZQk4ETFyg3FSo8QhTc'),
(56, 1, '_woocommerce_persistent_cart_1', 'a:1:{s:4:\"cart\";a:0:{}}'),
(57, 1, 'wc_last_active', '1765617735'),
(235, 9, 'nickname', 'teslenkopavlo@gmail.com'),
(236, 9, 'first_name', 'Pavlo'),
(237, 9, 'last_name', 'Teslenko'),
(238, 9, 'description', ''),
(239, 9, 'rich_editing', 'true'),
(240, 9, 'syntax_highlighting', 'true'),
(241, 9, 'comment_shortcuts', 'false'),
(242, 9, 'admin_color', 'fresh'),
(243, 9, 'use_ssl', '0'),
(244, 9, 'show_admin_bar_front', 'true'),
(245, 9, 'locale', ''),
(246, 9, 'wp_capabilities', 'a:1:{s:8:\"customer\";b:1;}'),
(247, 9, 'wp_user_level', '0'),
(248, 9, 'registration_ip', '127.0.0.1'),
(249, 9, 'registration_date', '2025-12-21 17:08:58'),
(252, 9, 'last_login', '2025-12-28 10:48:20'),
(253, 9, 'last_login_ip', '127.0.0.1'),
(255, 9, 'wishlist', 'a:0:{}'),
(260, 1, 'managenav-menuscolumnshidden', 'a:5:{i:0;s:11:\"link-target\";i:1;s:11:\"css-classes\";i:2;s:3:\"xfn\";i:3;s:11:\"description\";i:4;s:15:\"title-attribute\";}'),
(261, 1, 'metaboxhidden_nav-menus', 'a:4:{i:0;s:19:\"add-post-type-phone\";i:1;s:12:\"add-post_tag\";i:2;s:15:\"add-phone_brand\";i:3;s:18:\"add-phone_category\";}'),
(262, 1, 'manageedit-acf-ui-options-pagecolumnshidden', 'a:1:{i:0;s:7:\"acf-key\";}'),
(263, 1, 'closedpostboxes_acf-ui-options-page', 'a:0:{}'),
(264, 1, 'metaboxhidden_acf-ui-options-page', 'a:2:{i:0;s:21:\"acf-advanced-settings\";i:1;s:7:\"slugdiv\";}'),
(265, 1, 'meta-box-order_page', 'a:4:{s:15:\"acf_after_title\";s:0:\"\";s:4:\"side\";s:36:\"submitdiv,postimagediv,pageparentdiv\";s:6:\"normal\";s:46:\"commentstatusdiv,commentsdiv,slugdiv,authordiv\";s:8:\"advanced\";s:0:\"\";}'),
(266, 1, 'screen_layout_page', '2'),
(267, 1, 'closedpostboxes_page', 'a:0:{}'),
(268, 1, 'metaboxhidden_page', 'a:4:{i:0;s:16:\"commentstatusdiv\";i:1;s:11:\"commentsdiv\";i:2;s:7:\"slugdiv\";i:3;s:9:\"authordiv\";}'),
(276, 1, 'nav_menu_recently_edited', '17'),
(282, 10, 'nickname', 'newadmin'),
(283, 10, 'first_name', ''),
(284, 10, 'last_name', ''),
(285, 10, 'description', ''),
(286, 10, 'rich_editing', 'true'),
(287, 10, 'syntax_highlighting', 'true'),
(288, 10, 'comment_shortcuts', 'false'),
(289, 10, 'admin_color', 'fresh'),
(290, 10, 'use_ssl', '0'),
(291, 10, 'show_admin_bar_front', 'true'),
(292, 10, 'locale', ''),
(293, 10, 'wp_capabilities', 'a:1:{s:13:\"administrator\";b:1;}'),
(294, 10, 'wp_user_level', '10'),
(295, 10, 'session_tokens', 'a:1:{s:64:\"6ba6ced09183ba71734cdef21735f1b49bbc827e11830d01b713080fafb0f99b\";a:4:{s:10:\"expiration\";i:1767106873;s:2:\"ip\";s:15:\"176.120.102.239\";s:2:\"ua\";s:111:\"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36\";s:5:\"login\";i:1766934073;}}'),
(296, 10, 'dismissed_wp_pointers', 'theme_editor_notice');

-- --------------------------------------------------------

--
-- Table structure for table `wp_users`
--

CREATE TABLE `wp_users` (
  `ID` bigint UNSIGNED NOT NULL,
  `user_login` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_pass` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_nicename` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_url` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_registered` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `user_activation_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `user_status` int NOT NULL DEFAULT '0',
  `display_name` varchar(250) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_users`
--

INSERT INTO `wp_users` (`ID`, `user_login`, `user_pass`, `user_nicename`, `user_email`, `user_url`, `user_registered`, `user_activation_key`, `user_status`, `display_name`) VALUES
(1, 'teslenkopasha5@gmail.com', '$wp$2y$12$mXQpwP/FQ5cejxb81LjBeOVNCWw1sKl24Ed9qWByjtIV6Zkz541Ce', 'admin', 'teslenkopasha5@gmail.com', 'http://ready-for-feedback3.com/ppfc/teslenko', '2025-12-11 07:39:08', '', 0, 'Павло Тесленко'),
(9, 'teslenkopavlo@gmail.com', '$wp$2y$12$yPzSrqdtQE7iEXKxjVxEyub9vJZNNGMumkuNoDL5Tp0uub.tBpsFW', 'teslenkopavlogmail-com', 'teslenkopavlo@gmail.com', '', '2025-12-21 17:08:57', '', 0, 'Pavlo Teslenko'),
(10, 'newadmin', '$wp$2y$10$i88FK1FzMq5gbftstdDvb.tDP2UP4kvPGzqMvZQCyv4mf3kYFeU3e', 'newadmin', 'admin@example.com', '', '2025-12-28 15:00:30', '', 0, 'newadmin');

-- --------------------------------------------------------

--
-- Table structure for table `wp_wc_admin_notes`
--

CREATE TABLE `wp_wc_admin_notes` (
  `note_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `locale` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `title` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `content_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `status` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `source` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_reminder` datetime DEFAULT NULL,
  `is_snoozable` tinyint(1) NOT NULL DEFAULT '0',
  `layout` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `image` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  `is_read` tinyint(1) NOT NULL DEFAULT '0',
  `icon` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT 'info'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_wc_admin_notes`
--

INSERT INTO `wp_wc_admin_notes` (`note_id`, `name`, `type`, `locale`, `title`, `content`, `content_data`, `status`, `source`, `date_created`, `date_reminder`, `is_snoozable`, `layout`, `image`, `is_deleted`, `is_read`, `icon`) VALUES
(1, 'wc-admin-email-improvements', 'info', 'en_US', 'Store emails have had an upgrade!', 'We’ve made some exciting improvements to our email templates, including modern, shopper-friendly designs and new customization options. And if you’re using a block theme, you can automatically sync your theme styles! Head to your email settings to explore the new features.', '{}', 'unactioned', 'woocommerce-admin', '2025-12-13 09:13:21', NULL, 0, 'plain', '', 0, 1, 'info'),
(2, 'wc-refund-returns-page', 'info', 'en_US', 'Setup a Refund and Returns Policy page to boost your store\'s credibility.', 'We have created a sample draft Refund and Returns Policy page for you. Please have a look and update it to fit your store.', '{}', 'unactioned', 'woocommerce-core', '2025-12-13 09:13:22', NULL, 0, 'plain', '', 0, 1, 'info'),
(3, 'your-first-product', 'info', 'en_US', 'Your first product', 'That’s huge! You’re well on your way to building a successful online store — now it’s time to think about how you’ll fulfill your orders.<br /><br />Read our shipping guide to learn best practices and options for putting together your shipping strategy. And for WooCommerce stores in the United States, you can print discounted shipping labels via USPS with <a href=\"https://href.li/?https://woocommerce.com/shipping\" target=\"_blank\">WooCommerce Shipping</a>.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(4, 'wc-admin-optimizing-the-checkout-flow', 'info', 'en_US', 'Optimizing the checkout flow', 'It’s crucial to get your store’s checkout as smooth as possible to avoid losing sales. Let’s take a look at how you can optimize the checkout experience for your shoppers.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(5, 'wc-payments-qualitative-feedback', 'info', 'en_US', 'WooPayments setup - let us know what you think', 'Congrats on enabling WooPayments for your store. Please share your feedback in this 2 minute survey to help us improve the setup process.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(6, 'share-your-feedback-on-paypal', 'info', 'en_US', 'Share your feedback on PayPal', 'Share your feedback in this 2 minute survey about how we can make the process of accepting payments more useful for your store.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(7, 'google_listings_and_ads_install', 'marketing', 'en_US', 'Drive traffic and sales with Google', 'Reach online shoppers to drive traffic and sales for your store by showcasing products across Google, for free or with ads.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(8, 'wc-subscriptions-security-update-3-0-15', 'info', 'en_US', 'WooCommerce Subscriptions security update!', 'We recently released an important security update to WooCommerce Subscriptions. To ensure your site’s data is protected, please upgrade <strong>WooCommerce Subscriptions to version 3.0.15</strong> or later.<br /><br />Click the button below to view and update to the latest Subscriptions version, or log in to <a href=\"https://woocommerce.com/my-dashboard\">WooCommerce.com Dashboard</a> and navigate to your <strong>Downloads</strong> page.<br /><br />We recommend always using the latest version of WooCommerce Subscriptions, and other software running on your site, to ensure maximum security.<br /><br />If you have any questions we are here to help — just <a href=\"https://woocommerce.com/my-account/create-a-ticket/\">open a ticket</a>.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(9, 'woocommerce-core-update-5-4-0', 'info', 'en_US', 'Update to WooCommerce 5.4.1 now', 'WooCommerce 5.4.1 addresses a checkout issue discovered in WooCommerce 5.4. We recommend upgrading to WooCommerce 5.4.1 as soon as possible.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(10, 'wcpay-promo-2020-11', 'marketing', 'en_US', 'wcpay-promo-2020-11', 'wcpay-promo-2020-11', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(11, 'wcpay-promo-2020-12', 'marketing', 'en_US', 'wcpay-promo-2020-12', 'wcpay-promo-2020-12', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(12, 'ppxo-pps-upgrade-paypal-payments-1', 'info', 'en_US', 'Get the latest PayPal extension for WooCommerce', 'Heads up! There’s a new PayPal on the block!<br /><br />Now is a great time to upgrade to our latest <a href=\"https://woocommerce.com/products/woocommerce-paypal-payments/\" target=\"_blank\">PayPal extension</a> to continue to receive support and updates with PayPal.<br /><br />Get access to a full suite of PayPal payment methods, extensive currency and country coverage, and pay later options with the all-new PayPal extension for WooCommerce.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(13, 'ppxo-pps-upgrade-paypal-payments-2', 'info', 'en_US', 'Upgrade your PayPal experience!', 'Get access to a full suite of PayPal payment methods, extensive currency and country coverage, offer subscription and recurring payments, and the new PayPal pay later options.<br /><br />Start using our <a href=\"https://woocommerce.com/products/woocommerce-paypal-payments/\" target=\"_blank\">latest PayPal today</a> to continue to receive support and updates.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(14, 'woocommerce-core-sqli-july-2021-need-to-update', 'update', 'en_US', 'Action required: Critical vulnerabilities in WooCommerce', 'In response to a critical vulnerability identified on July 13, 2021, we are working with the WordPress Plugins Team to deploy software updates to stores running WooCommerce (versions 3.3 to 5.5) and the WooCommerce Blocks feature plugin (versions 2.5 to 5.5).<br /><br />Our investigation into this vulnerability is ongoing, but <strong>we wanted to let you know now about the importance of updating immediately</strong>.<br /><br />For more information on which actions you should take, as well as answers to FAQs, please urgently review our blog post detailing this issue.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(15, 'woocommerce-blocks-sqli-july-2021-need-to-update', 'update', 'en_US', 'Action required: Critical vulnerabilities in WooCommerce Blocks', 'In response to a critical vulnerability identified on July 13, 2021, we are working with the WordPress Plugins Team to deploy software updates to stores running WooCommerce (versions 3.3 to 5.5) and the WooCommerce Blocks feature plugin (versions 2.5 to 5.5).<br /><br />Our investigation into this vulnerability is ongoing, but <strong>we wanted to let you know now about the importance of updating immediately</strong>.<br /><br />For more information on which actions you should take, as well as answers to FAQs, please urgently review our blog post detailing this issue.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(16, 'woocommerce-core-sqli-july-2021-store-patched', 'update', 'en_US', 'Solved: Critical vulnerabilities patched in WooCommerce', 'In response to a critical vulnerability identified on July 13, 2021, we worked with the WordPress Plugins Team to deploy software updates to stores running WooCommerce (versions 3.3 to 5.5) and the WooCommerce Blocks feature plugin (versions 2.5 to 5.5).<br /><br /><strong>Your store has been updated to the latest secure version(s)</strong>. For more information and answers to FAQs, please review our blog post detailing this issue.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(17, 'woocommerce-blocks-sqli-july-2021-store-patched', 'update', 'en_US', 'Solved: Critical vulnerabilities patched in WooCommerce Blocks', 'In response to a critical vulnerability identified on July 13, 2021, we worked with the WordPress Plugins Team to deploy software updates to stores running WooCommerce (versions 3.3 to 5.5) and the WooCommerce Blocks feature plugin (versions 2.5 to 5.5).<br /><br /><strong>Your store has been updated to the latest secure version(s)</strong>. For more information and answers to FAQs, please review our blog post detailing this issue.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(18, 'habit-moment-survey', 'marketing', 'en_US', 'We’re all ears! Share your experience so far with WooCommerce', 'We’d love your input to shape the future of WooCommerce together. Feel free to share any feedback, ideas or suggestions that you have.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(19, 'woocommerce-core-paypal-march-2022-updated', 'update', 'en_US', 'Security auto-update of WooCommerce', '<strong>Your store has been updated to the latest secure version of WooCommerce</strong>. We worked with WordPress to deploy PayPal Standard security updates for stores running WooCommerce (version 3.5 to 6.3). It’s recommended to disable PayPal Standard, and use <a href=\"https://woocommerce.com/products/woocommerce-paypal-payments/\" target=\"_blank\">PayPal Payments</a> to accept PayPal.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(20, 'woocommerce-core-paypal-march-2022-updated-nopp', 'update', 'en_US', 'Security auto-update of WooCommerce', '<strong>Your store has been updated to the latest secure version of WooCommerce</strong>. We worked with WordPress to deploy security updates related to PayPal Standard payment gateway for stores running WooCommerce (version 3.5 to 6.3).', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(21, 'pinterest_03_2022_update', 'marketing', 'en_US', 'Your Pinterest for WooCommerce plugin is out of date!', 'Update to the latest version of Pinterest for WooCommerce to continue using this plugin and keep your store connected with Pinterest. To update, visit <strong>Plugins &gt; Installed Plugins</strong>, and click on “update now” under Pinterest for WooCommerce.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(22, 'store_setup_survey_survey_q2_2022', 'survey', 'en_US', 'How is your store setup going?', 'Our goal is to make sure you have all the right tools to start setting up your store in the smoothest way possible.\r\nWe’d love to know if we hit our mark and how we can improve. To collect your thoughts, we made a 2-minute survey.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(23, 'needs-update-eway-payment-gateway-rin-2022-12-20', 'update', 'en_US', 'Security vulnerability patched in WooCommerce Eway Gateway', 'In response to a potential vulnerability identified in WooCommerce Eway Gateway versions 3.1.0 to 3.5.0, we’ve worked to deploy security fixes and have released an updated version.\r\nNo external exploits have been detected, but we recommend you update to your latest supported version 3.1.26, 3.2.3, 3.3.1, 3.4.6, or 3.5.1', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(24, 'updated-eway-payment-gateway-rin-2022-12-20', 'update', 'en_US', 'WooCommerce Eway Gateway has been automatically updated', 'Your store is now running the latest secure version of WooCommerce Eway Gateway. We worked with the WordPress Plugins team to deploy a software update to stores running WooCommerce Eway Gateway (versions 3.1.0 to 3.5.0) in response to a security vulnerability that was discovered.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(25, 'ecomm-wc-navigation-survey-2023', 'info', 'en_US', 'Navigating WooCommerce on WordPress.com', 'We are improving the WooCommerce navigation on WordPress.com and would love your help to make it better! Please share your experience with us in this 2-minute survey.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(26, 'woopay-beta-merchantrecruitment-04MAY23', 'info', 'en_US', 'Increase conversions with WooPay — our fastest checkout yet', 'WooPay, a new express checkout feature built into WooCommerce Payments, is now available —and we’re inviting you to be one of the first to try it. \r\n<br><br>\r\nBoost conversions by offering your customers a simple, secure way to pay with a single click.\r\n<br><br>\r\nGet started in seconds.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(27, 'woocommerce-wcpay-march-2023-update-needed', 'update', 'en_US', 'Action required: Security update for WooCommerce Payments', '<strong>Your store requires a security update for WooCommerce Payments</strong>. Please update to the latest version of WooCommerce Payments immediately to address a potential vulnerability discovered on March 22. For more information on how to update, visit this WooCommerce Developer Blog Post.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(28, 'tap_to_pay_iphone_q2_2023_no_wcpay', 'marketing', 'en_US', 'Accept in-person contactless payments on your iPhone', 'Tap to Pay on iPhone and WooCommerce Payments is quick, secure, and simple to set up — no extra terminals or card readers are needed. Accept contactless debit and credit cards, Apple Pay, and other NFC digital wallets in person.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(29, 'woocommerce-WCPreOrders-april-2023-update-needed', 'update', 'en_US', 'Action required: Security update of WooCommerce Pre-Orders extension', '<strong>Your store requires a security update for the WooCommerce Pre-Orders extension</strong>. Please update the WooCommerce Pre-Orders extension immediately to address a potential vulnerability discovered on April 11.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(30, 'woopay-beta-merchantrecruitment-update-04MAY23', 'info', 'en_US', 'Increase conversions with WooPay — our fastest checkout yet', 'WooPay, a new express checkout feature built into WooCommerce Payments, is now available — and you’re invited to try it. \r\n<br /><br />\r\nBoost conversions by offering your customers a simple, secure way to pay with a single click.\r\n<br /><br />\r\nUpdate WooCommerce Payments to get started.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(31, 'woopay-beta-existingmerchants-noaction-27APR23', 'info', 'en_US', 'WooPay is back!', 'Thanks for previously trying WooPay, the express checkout feature built into WooCommerce Payments. We’re excited to announce that WooPay availability has resumed. No action is required on your part.\r\n<br /><br />\r\nYou can now continue boosting conversions by offering your customers a simple, secure way to pay with a single click.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(32, 'woopay-beta-existingmerchants-update-27APR23', 'info', 'en_US', 'WooPay is back!', 'Thanks for previously trying WooPay, the express checkout feature built into WooCommerce Payments. We’re excited to announce that WooPay availability has resumed.\r\n<br /><br />\r\n\r\nUpdate to the latest WooCommerce Payments version to continue boosting conversions by offering your customers a simple, secure way to pay with a single click.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(33, 'woopay-beta-merchantrecruitment-short-04MAY23', 'info', 'en_US', 'Increase conversions with WooPay — our fastest checkout yet', 'Be one of the first to try WooPay, a new express checkout feature for WooCommerce Payments. \r\n<br><br>\r\nBoost conversions by letting customers pay with a single click.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(34, 'woopay-beta-merchantrecruitment-short-update-04MAY23', 'info', 'en_US', 'Increase conversions with WooPay — our fastest checkout yet', 'Be one of the first to try WooPay, our new express checkout feature. <br>Boost conversions by letting customers pay with a single click. <br><br>Update to the latest version of WooCommerce Payments to get started.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(35, 'woopay-beta-merchantrecruitment-short-09MAY23', 'info', 'en_US', 'Increase conversions with WooPay — our fastest checkout yet', 'Be one of the first to try WooPay, a new express checkout feature for WooCommerce Payments. \r\n<br><br>\r\nBoost conversions by letting customers pay with a single click.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(36, 'woopay-beta-merchantrecruitment-short-update-09MAY23', 'info', 'en_US', 'Increase conversions with WooPay — our fastest checkout yet', 'Be one of the first to try WooPay, our new express checkout feature. <br>Boost conversions by letting customers pay with a single click. <br><br>Update to the latest version of WooCommerce Payments to get started.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:23', NULL, 0, 'plain', '', 0, 0, 'info'),
(37, 'woocommerce-WCSubscriptions-June-2023-updated-needed', 'marketing', 'en_US', 'Action required: Security update of WooCommerce Subscriptions', '<strong>Your store requires a security update for the WooCommerce Subscriptions plugin</strong>. Please update the WooCommerce Subscriptions plugin immediately to address a potential vulnerability.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:24', NULL, 0, 'plain', '', 0, 0, 'info'),
(38, 'woocommerce-WCReturnsWarranty-June-2023-updated-needed', 'update', 'en_US', 'Action required: Security update of WooCommerce Returns and Warranty Requests extension', '<strong>Your store requires a security update for the Returns and Warranty Requests extension</strong>.  Please update to the latest version of the WooCommerce Returns and Warranty Requests extension immediately to address a potential vulnerability discovered on May 31.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:24', NULL, 0, 'plain', '', 0, 0, 'info'),
(39, 'woocommerce-WCOPC-June-2023-updated-needed', 'update', 'en_US', 'Action required: Security update of WooCommerce One Page Checkout', '<strong>Your shop requires a security update to address a vulnerability in the WooCommerce One Page Checkout extension</strong>. The fix for this vulnerability was released for this extension on June 13th. Please update immediately.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:24', NULL, 0, 'plain', '', 0, 0, 'info'),
(40, 'woocommerce-WCGC-July-2023-update-needed', 'update', 'en_US', 'Action required: Security update of WooCommerce GoCardless Extension', '<strong>Your shop requires a security update to address a vulnerability in the WooCommerce GoCardless extension</strong>. The fix for this vulnerability was released on July 4th. Please update immediately.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:24', NULL, 0, 'plain', '', 0, 0, 'info'),
(41, 'woocommerce-shipping-fedex-api-outage-2023-07-16', 'warning', 'en_US', 'Scheduled FedEx API outage — July 2023', 'On July 16 there will be a full outage of the FedEx API from 04:00 to 08:00 AM UTC. Due to planned maintenance by FedEx, you\'ll be unable to provide FedEx shipping rates during this time. Follow the link below for more information and recommendations on how to minimize impact.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:24', NULL, 0, 'plain', '', 0, 0, 'info'),
(42, 'wcship-2023-07-hazmat-update-needed', 'update', 'en_US', 'Action required: USPS HAZMAT compliance update for WooCommerce Shipping & Tax extension', '<strong>Your store requires an update for the WooCommerce Shipping extension</strong>. Please update to the latest version of the WooCommerce Shipping &amp; Tax extension immediately to ensure compliance with new USPS HAZMAT rules currently in effect.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:24', NULL, 0, 'plain', '', 0, 0, 'info'),
(43, 'woocommerce-WCStripe-Aug-2023-update-needed', 'update', 'en_US', 'Action required: Security update for WooCommerce Stripe plugin', '<strong>Your shop requires an important security update for the  WooCommerce Stripe plugin</strong>. The fix for this vulnerability was released on July 31. Please update immediately.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:24', NULL, 0, 'plain', '', 0, 0, 'info'),
(44, 'woocommerce-WCStripe-Aug-2023-security-updated', 'update', 'en_US', 'Security update of WooCommerce Stripe plugin', '<strong>Your store has been updated to the latest secure version of the WooCommerce Stripe plugin</strong>. This update was released on July 31.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:24', NULL, 0, 'plain', '', 0, 0, 'info'),
(45, 'woocommerce-WooPayments-Aug-2023-security-updated', 'update', 'en_US', 'Security update of WooPayments (WooCommerce Payments) plugin', '<strong>Your store has been updated to the more secure version of WooPayments (WooCommerce Payments)</strong>. This update was released on July 31.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:24', NULL, 0, 'plain', '', 0, 0, 'info'),
(46, 'avalara_q3-2023_noAvaTax', 'marketing', 'en_US', 'Automatically calculate VAT in real time', 'Take the effort out of determining tax rates and sell confidently across borders with automated tax management from Avalara AvaTax— including built-in VAT calculation when you sell into or across the EU and UK. Save time and stay compliant when you let Avalara do the heavy lifting.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:24', NULL, 0, 'plain', '', 0, 0, 'info'),
(47, 'woocommerce-usermeta-Sept2023-productvendors', 'update', 'en_US', 'Your store requires a security update', '<strong>Your shop needs an update to address a vulnerability in WooCommerce.</strong> The fix was released on Sept 15. Please update WooCommerce to the latest version immediately. <a href=\"https://developer.woocommerce.com/2023/09/16/woocommerce-vulnerability-reintroduced-from-7-0-1/\" />Read our developer update</a> for more information.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:24', NULL, 0, 'plain', '', 0, 0, 'info'),
(48, 'woocommerce-STRIPE-Oct-2023-update-needed', 'update', 'en_US', 'Action required: Security update for WooCommerce Stripe Gateway', '<strong>Your shop requires a security update to address a vulnerability in the WooCommerce Stripe Gateway</strong>. The fix for this vulnerability was released on October 17. Please update immediately.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:25', NULL, 0, 'plain', '', 0, 0, 'info'),
(49, 'amazon-mcf-reviews-2023-12-07', 'marketing', 'en_US', 'Enjoying Amazon MCF for WooCommerce?', 'We\'re Never Settle, the developers behind Amazon MCF for WooCommerce, and would be deeply honored to have your review. Reviews help immensely as other users can learn how MCF can solve their needs too! Not happy or need help? Please reach out for support and we’d love to make things right!', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:25', NULL, 0, 'plain', '', 0, 0, 'info'),
(50, 'remove_estimated_deposits_2024', 'marketing', 'en_US', 'Estimated deposits are going away', 'To provide more accurate deposit information and support the expansion of instant deposits, estimated deposit details will no longer be available in WooPayments. We recommend upgrading to the latest version of WooPayments for more detailed balance status information.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:25', NULL, 0, 'plain', '', 0, 0, 'info'),
(51, 'sirt-woo-2024-11-xss-admin', 'update', 'en_US', 'An important update is required for WooCommerce', 'This update addresses a security vulnerability that could allow unauthorized access to administrative privileges on your site. <a href=\"https://developer.woocommerce.com/2024/12/03/woocommerce-9-4-3-and-woocommerce-9-3-4-available-now/\">Learn more</a>.\r\n<br><br>\r\n<strong>Please ensure your site is updated to the latest version to stay secure.</strong>', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:25', NULL, 0, 'plain', '', 0, 0, 'info'),
(52, 'paypal-braintree-sdk-depreciation-2025-02-20', 'update', 'en_US', 'Update required for your PayPal Braintree extension', 'To continue securely accepting payments, you must update your PayPal Braintree extension to version 3.2.4 or newer before June 30, 2025. Your current extension version will not support payment processing after this date due to an SSL certificate update.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:25', NULL, 0, 'plain', '', 0, 0, 'info'),
(53, 'uk-vat-notice-2025-04-30', 'warning', 'en_US', 'UK VAT numbers are no longer supported', 'Due to recent HM Revenue &amp; Customs (HMRC) VAT API changes, your EU VAT Number for WooCommerce extension can no longer validate UK VAT numbers. HMRC now requires merchants to register an API key, which this extension does not currently support. We recommend EU/UK VAT Validation Manager for WooCommerce as a replacement', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:25', NULL, 0, 'plain', '', 0, 0, 'info'),
(54, 'payson-retirement-2025', 'update', 'en_US', 'Payson Form Retirement', 'Svea Bank is discontinuing the Payson service; the last date for transactions is August 31, 2025. As a result, the Payson Form extension has been removed from WooCommerce.com. Documentation remains available.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:25', NULL, 0, 'plain', '', 0, 0, 'info'),
(55, 'paypal-braintree-sdk-depreciation-2025-05-30', 'update', 'en_US', 'Action required: Update the PayPal Braintree extension', 'Your PayPal Braintree extension is using an outdated SDK and will stop processing payments after June 30, 2025, due to a root SSL certificate expiration. To avoid service disruption, update to version 3.2.4 or newer immediately.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:25', NULL, 0, 'plain', '', 0, 0, 'info'),
(56, 'paypal-carding-recaptcha-dec-25', 'update', 'en_US', 'Activate PayPal fraud management', 'PayPal detected increased suspicious card activity in market. Please enable fraud protection in your PayPal Payment settings by enabling CAPTCHA for PayPal Payments.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:25', NULL, 0, 'plain', '', 0, 0, 'info'),
(57, 'holiday_shipping_deadlines_WCST_2025', 'marketing', 'en_US', 'Holiday shipping deadlines', 'Ensure your packages arrive before December 25. Verify your exact ship-by date for your destination, carrier, and mail class.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:25', NULL, 0, 'plain', '', 0, 0, 'info'),
(58, 'holiday_shipping_deadlines_WCS_2025', 'marketing', 'en_US', 'Holiday shipping deadlines', 'Ensure your packages arrive before December 25. Verify your exact ship-by date for your destination, carrier, and mail class.', '{}', 'pending', 'woocommerce.com', '2025-12-13 09:13:25', NULL, 0, 'plain', '', 0, 0, 'info');

-- --------------------------------------------------------

--
-- Table structure for table `wp_wc_admin_note_actions`
--

CREATE TABLE `wp_wc_admin_note_actions` (
  `action_id` bigint UNSIGNED NOT NULL,
  `note_id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `label` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `query` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `actioned_text` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `nonce_action` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `nonce_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_wc_admin_note_actions`
--

INSERT INTO `wp_wc_admin_note_actions` (`action_id`, `note_id`, `name`, `label`, `query`, `status`, `actioned_text`, `nonce_action`, `nonce_name`) VALUES
(1, 1, 'try-the-new-templates', 'Try the new templates', '?page=wc-settings&tab=email&try-new-templates', 'actioned', '', NULL, NULL),
(2, 2, 'notify-refund-returns-page', 'Edit page', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/post.php?post=91&action=edit', 'actioned', '', NULL, NULL),
(246, 3, 'learn-more', 'Learn more', 'https://woocommerce.com/posts/ecommerce-shipping-solutions-guide/?utm_source=inbox_note&utm_medium=product&utm_campaign=learn-more', 'actioned', '', NULL, NULL),
(247, 4, 'optimizing-the-checkout-flow', 'Learn more', 'https://woocommerce.com/posts/optimizing-woocommerce-checkout?utm_source=inbox_note&utm_medium=product&utm_campaign=optimizing-the-checkout-flow', 'actioned', '', NULL, NULL),
(248, 5, 'qualitative-feedback-from-new-users', 'Share feedback', 'https://automattic.survey.fm/woopayments-new-user-feedback', 'actioned', '', NULL, NULL),
(249, 6, 'share-feedback', 'Share feedback', 'http://automattic.survey.fm/paypal-feedback', 'unactioned', '', NULL, NULL),
(250, 7, 'get-started', 'Get started', 'https://woocommerce.com/products/google-listings-and-ads?utm_source=inbox_note&utm_medium=product&utm_campaign=get-started', 'actioned', '', NULL, NULL),
(251, 8, 'update-wc-subscriptions-3-0-15', 'View latest version', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/&page=wc-addons&section=helper', 'actioned', '', NULL, NULL),
(252, 9, 'update-wc-core-5-4-0', 'How to update WooCommerce', 'https://docs.woocommerce.com/document/how-to-update-woocommerce/', 'actioned', '', NULL, NULL),
(253, 12, 'ppxo-pps-install-paypal-payments-1', 'View upgrade guide', 'https://docs.woocommerce.com/document/woocommerce-paypal-payments/paypal-payments-upgrade-guide/', 'actioned', '', NULL, NULL),
(254, 13, 'ppxo-pps-install-paypal-payments-2', 'View upgrade guide', 'https://docs.woocommerce.com/document/woocommerce-paypal-payments/paypal-payments-upgrade-guide/', 'actioned', '', NULL, NULL),
(255, 14, 'learn-more', 'Learn more', 'https://woocommerce.com/posts/critical-vulnerability-detected-july-2021/?utm_source=inbox_note&utm_medium=product&utm_campaign=learn-more', 'unactioned', '', NULL, NULL),
(256, 14, 'dismiss', 'Dismiss', '', 'actioned', '', NULL, NULL),
(257, 15, 'learn-more', 'Learn more', 'https://woocommerce.com/posts/critical-vulnerability-detected-july-2021/?utm_source=inbox_note&utm_medium=product&utm_campaign=learn-more', 'unactioned', '', NULL, NULL),
(258, 15, 'dismiss', 'Dismiss', '', 'actioned', '', NULL, NULL),
(259, 16, 'learn-more', 'Learn more', 'https://woocommerce.com/posts/critical-vulnerability-detected-july-2021/?utm_source=inbox_note&utm_medium=product&utm_campaign=learn-more', 'unactioned', '', NULL, NULL),
(260, 16, 'dismiss', 'Dismiss', '', 'actioned', '', NULL, NULL),
(261, 17, 'learn-more', 'Learn more', 'https://woocommerce.com/posts/critical-vulnerability-detected-july-2021/?utm_source=inbox_note&utm_medium=product&utm_campaign=learn-more', 'unactioned', '', NULL, NULL),
(262, 17, 'dismiss', 'Dismiss', '', 'actioned', '', NULL, NULL),
(263, 18, 'share-feedback', 'Share feedback', 'https://automattic.survey.fm/store-management', 'unactioned', '', NULL, NULL),
(264, 19, 'learn-more', 'Learn more', 'https://developer.woocommerce.com/2022/03/10/woocommerce-3-5-10-6-3-1-security-releases/', 'unactioned', '', NULL, NULL),
(265, 19, 'woocommerce-core-paypal-march-2022-dismiss', 'Dismiss', '', 'actioned', '', NULL, NULL),
(266, 20, 'learn-more', 'Learn more', 'https://developer.woocommerce.com/2022/03/10/woocommerce-3-5-10-6-3-1-security-releases/', 'unactioned', '', NULL, NULL),
(267, 20, 'dismiss', 'Dismiss', '', 'actioned', '', NULL, NULL),
(268, 21, 'pinterest_03_2022_update', 'Update Instructions', 'https://woocommerce.com/document/pinterest-for-woocommerce/?utm_source=inbox_note&utm_medium=product&utm_campaign=pinterest_03_2022_update#section-3', 'actioned', '', NULL, NULL),
(269, 22, 'store_setup_survey_survey_q2_2022_share_your_thoughts', 'Tell us how it’s going', 'https://automattic.survey.fm/store-setup-survey-2022', 'actioned', '', NULL, NULL),
(270, 23, 'needs-update-eway-payment-gateway-rin-action-button-2022-12-20', 'See available updates', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/update-core.php', 'unactioned', '', NULL, NULL),
(271, 23, 'needs-update-eway-payment-gateway-rin-dismiss-button-2022-12-20', 'Dismiss', '#', 'actioned', '', NULL, NULL),
(272, 24, 'updated-eway-payment-gateway-rin-action-button-2022-12-20', 'See all updates', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/update-core.php', 'unactioned', '', NULL, NULL),
(273, 24, 'updated-eway-payment-gateway-rin-dismiss-button-2022-12-20', 'Dismiss', '#', 'actioned', '', NULL, NULL),
(274, 25, 'share-navigation-survey-feedback', 'Share feedback', 'https://automattic.survey.fm/new-ecommerce-plan-navigation', 'actioned', '', NULL, NULL),
(275, 26, 'woopay-beta-merchantrecruitment-activate-04MAY23', 'Activate WooPay', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout', 'actioned', '', NULL, NULL),
(276, 26, 'woopay-beta-merchantrecruitment-activate-learnmore-04MAY23', 'Learn More', 'https://woocommerce.com/woopay-businesses/?utm_source=inbox_note&utm_medium=product&utm_campaign=woopay-beta-merchantrecruitment-activate-learnmore-04MAY23', 'unactioned', '', NULL, NULL),
(277, 27, 'woocommerce-wcpay-march-2023-update-needed-button', 'See Blog Post', 'https://developer.woocommerce.com/2023/03/23/critical-vulnerability-detected-in-woocommerce-payments-what-you-need-to-know', 'unactioned', '', NULL, NULL),
(278, 27, 'woocommerce-wcpay-march-2023-update-needed-dismiss-button', 'Dismiss', '#', 'actioned', '', NULL, NULL),
(279, 28, 'tap_to_pay_iphone_q2_2023_no_wcpay', 'Simplify my payments', 'https://woocommerce.com/products/woocommerce-payments/?utm_source=inbox_note&utm_medium=product&utm_campaign=tap_to_pay_iphone_q2_2023_no_wcpay', 'actioned', '', NULL, NULL),
(280, 29, 'extension-settings', 'See available updates', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/update-core.php', 'unactioned', '', NULL, NULL),
(281, 29, 'dismiss', 'Dismiss', '#', 'actioned', '', NULL, NULL),
(282, 30, 'woopay-beta-merchantrecruitment-update-WCPay-04MAY23', 'Update WooCommerce Payments', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/plugins.php?plugin_status=all', 'unactioned', '', NULL, NULL),
(283, 30, 'woopay-beta-merchantrecruitment-update-activate-04MAY23', 'Activate WooPay', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout', 'actioned', '', NULL, NULL),
(284, 31, 'woopay-beta-existingmerchants-noaction-documentation-27APR23', 'Documentation', 'https://woocommerce.com/document/woopay-merchant-documentation/?utm_source=inbox_note&utm_medium=product&utm_campaign=woopay-beta-existingmerchants-noaction-documentation-27APR23', 'actioned', '', NULL, NULL),
(285, 32, 'woopay-beta-existingmerchants-update-WCPay-27APR23', 'Update WooCommerce Payments', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/plugins.php?plugin_status=all', 'actioned', '', NULL, NULL),
(286, 33, 'woopay-beta-merchantrecruitment-short-activate-04MAY23', 'Activate WooPay', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout', 'actioned', '', NULL, NULL),
(287, 33, 'woopay-beta-merchantrecruitment-short-activate-learnmore-04MAY23', 'Learn More', 'https://woocommerce.com/woopay-businesses/?utm_source=inbox_note&utm_medium=product&utm_campaign=woopay-beta-merchantrecruitment-short-activate-learnmore-04MAY23', 'actioned', '', NULL, NULL),
(288, 34, 'woopay-beta-merchantrecruitment-short-update-WCPay-04MAY23', 'Update WooCommerce Payments', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/plugins.php?plugin_status=all', 'unactioned', '', NULL, NULL),
(289, 34, 'woopay-beta-merchantrecruitment-short-update-activate-04MAY23', 'Activate WooPay', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout', 'actioned', '', NULL, NULL),
(290, 35, 'woopay-beta-merchantrecruitment-short-activate-button-09MAY23', 'Activate WooPay', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout', 'unactioned', '', NULL, NULL),
(291, 35, 'woopay-beta-merchantrecruitment-short-activate-learnmore-button2-09MAY23', 'Learn More', 'https://woocommerce.com/woopay-businesses/?utm_source=inbox_note&utm_medium=product&utm_campaign=woopay-beta-merchantrecruitment-short-activate-learnmore-button2-09MAY23', 'unactioned', '', NULL, NULL),
(292, 36, 'woopay-beta-merchantrecruitment-short-update-WCPay-09MAY23', 'Update WooCommerce Payments', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/plugins.php?plugin_status=all', 'unactioned', '', NULL, NULL),
(293, 36, 'woopay-beta-merchantrecruitment-short-update-activate-09MAY23', 'Activate WooPay', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/admin.php?page=wc-settings&tab=checkout&section=woocommerce_payments&method=platform_checkout', 'unactioned', '', NULL, NULL),
(294, 37, 'woocommerce-WCSubscriptions-June-2023-updated-needed-Plugin-Settings', 'See available updates', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/plugins.php?plugin_status=all', 'unactioned', '', NULL, NULL),
(295, 37, 'woocommerce-WCSubscriptions-June-2023-updated-needed-dismiss', 'Dismiss', '#', 'actioned', '', NULL, NULL),
(296, 38, 'woocommerce-WCReturnsWarranty-June-2023-updated-needed', 'See available updates', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/plugins.php?plugin_status=all', 'unactioned', '', NULL, NULL),
(297, 38, 'woocommerce-WCReturnsWarranty-June-2023-updated-needed', 'Dismiss', '#', 'actioned', '', NULL, NULL),
(298, 39, 'woocommerce-WCOPC-June-2023-updated-needed', 'See available updates', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/plugins.php?plugin_status=all', 'actioned', '', NULL, NULL),
(299, 39, 'woocommerce-WCOPC-June-2023-updated-needed', 'Dismiss', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/#', 'actioned', '', NULL, NULL),
(300, 40, 'woocommerce-WCGC-July-2023-update-needed', 'See available updates', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/plugins.php?plugin_status=all', 'unactioned', '', NULL, NULL),
(301, 40, 'woocommerce-WCGC-July-2023-update-needed', 'Dismiss', '#', 'actioned', '', NULL, NULL),
(302, 41, 'learn-more', 'Learn more', 'https://woocommerce.com/document/fedex/?utm_medium=product&utm_source=inbox_note&utm_campaign=learn-more#july-2023-api-outage', 'unactioned', '', NULL, NULL),
(303, 42, 'plugin-list', 'See available updates', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/plugins.php?plugin_status=all', 'unactioned', '', NULL, NULL),
(304, 42, 'dismiss', 'Dismiss', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/admin.php?page=wc-admin', 'actioned', '', NULL, NULL),
(305, 43, 'woocommerce-WCStripe-Aug-2023-update-needed', 'See available updates', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/update-core.php?', 'unactioned', '', NULL, NULL),
(306, 43, 'dismiss', 'Dismiss', '#', 'actioned', '', NULL, NULL),
(307, 44, 'dismiss', 'Dismiss', '#', 'actioned', '', NULL, NULL),
(308, 45, 'dismiss', 'Dismiss', '#', 'actioned', '', NULL, NULL),
(309, 46, 'avalara_q3-2023_noAvaTax', 'Automate my sales tax', 'https://woocommerce.com/products/woocommerce-avatax/?utm_source=inbox_note&utm_medium=product&utm_campaign=avalara_q3-2023_noAvaTax', 'unactioned', '', NULL, NULL),
(310, 47, 'woocommerce-usermeta-Sept2023-productvendors', 'See available updates', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/plugins.php', 'unactioned', '', NULL, NULL),
(311, 47, 'dismiss', 'Dismiss', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/#', 'actioned', '', NULL, NULL),
(312, 48, 'woocommerce-STRIPE-Oct-2023-update-needed', 'See available updates', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/update-core.php', 'unactioned', '', NULL, NULL),
(313, 48, 'dismiss', 'Dismiss', '#', 'actioned', '', NULL, NULL),
(314, 49, 'amazon-mcf-review-button-2023-12-07', 'Leave a review', 'https://woocommerce.com/products/woocommerce-amazon-fulfillment/?review&utm_source=inbox_note&utm_medium=product&utm_campaign=amazon-mcf-review-button-2023-12-07', 'actioned', '', NULL, NULL),
(315, 49, 'amazon-mcf-support-button-2023-12-07', 'Request support', 'https://woocommerce.com/my-account/contact-support/?utm_source=inbox_note&utm_medium=product&utm_campaign=amazon-mcf-support-button-2023-12-07', 'actioned', '', NULL, NULL),
(316, 50, 'view_docs', 'Learn about Deposit schedules', 'https://woocommerce.com/document/woopayments/deposits/deposit-schedule/?utm_source=inbox_note&utm_medium=product&utm_campaign=view_docs#available-funds', 'unactioned', '', NULL, NULL),
(317, 51, 'sirt-woo-2024-11-xss-admin', 'See available updates', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/update-core.php?', 'unactioned', '', NULL, NULL),
(318, 51, 'sirt-woo-2024-11-xss-admin', 'Dismiss', '#', 'actioned', '', NULL, NULL),
(319, 52, 'paypal-braintree-sdk-depreciation-2025-02-20-button', 'Upgrade now', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/wp-admin/plugins.php', 'actioned', '', NULL, NULL),
(320, 53, 'uk-vat-notice-button-2025-04-30', 'Learn more about this extension', 'https://wordpress.org/plugins/eu-vat-for-woocommerce/', 'actioned', '', NULL, NULL),
(321, 54, 'payson-retirement-2025', 'Explore alternative payment methods', 'https://woocommerce.com/product-category/woocommerce-extensions/payment-gateways/?categoryIds=28680&collections=product&page=1&country=Sweden&utm_source=inbox_note&utm_medium=product&utm_campaign=payson-retirement-2025', 'actioned', '', NULL, NULL),
(322, 55, 'paypal-braintree-sdk-depreciation-2025-05-30-button', 'Update now', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/wp-admin/plugins.php', 'unactioned', '', NULL, NULL),
(323, 56, 'setup-instructions', 'Setup Instructions', 'https://woocommerce.com/document/woocommerce-paypal-payments/fraud-and-disputes/?utm_source=inbox_note&utm_medium=product&utm_campaign=setup-instructions#section-4', 'unactioned', '', NULL, NULL),
(324, 56, 'activate-now', 'Activate Now', 'http://ready-for-feedback3.com/ppfc/teslenko/wp-admin/admin.php?page=wc-settings&tab=integration&section=ppcp-recaptcha', 'unactioned', '', NULL, NULL),
(325, 57, 'holiday_shipping_deadlines_WCST_2025_button', 'Learn More', 'https://woocommerce.com/document/woocommerce-shipping/?utm_source=inbox_note&utm_medium=product&utm_campaign=holiday_shipping_deadlines_WCST_2025_button#2025-holiday-shipping-deadlines', 'unactioned', '', NULL, NULL),
(326, 58, 'holiday_shipping_deadlines_WCS_2025_button', 'Learn More', 'https://woocommerce.com/document/woocommerce-shipping/?utm_source=inbox_note&utm_medium=product&utm_campaign=holiday_shipping_deadlines_WCS_2025_button#2025-holiday-shipping-deadlines', 'unactioned', '', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `wp_wc_category_lookup`
--

CREATE TABLE `wp_wc_category_lookup` (
  `category_tree_id` bigint UNSIGNED NOT NULL,
  `category_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_wc_category_lookup`
--

INSERT INTO `wp_wc_category_lookup` (`category_tree_id`, `category_id`) VALUES
(16, 16);

-- --------------------------------------------------------

--
-- Table structure for table `wp_wc_customer_lookup`
--

CREATE TABLE `wp_wc_customer_lookup` (
  `customer_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `username` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `first_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `last_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `date_last_active` timestamp NULL DEFAULT NULL,
  `date_registered` timestamp NULL DEFAULT NULL,
  `country` char(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `postcode` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `state` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_wc_download_log`
--

CREATE TABLE `wp_wc_download_log` (
  `download_log_id` bigint UNSIGNED NOT NULL,
  `timestamp` datetime NOT NULL,
  `permission_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `user_ip_address` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_wc_orders`
--

CREATE TABLE `wp_wc_orders` (
  `id` bigint UNSIGNED NOT NULL,
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `currency` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `tax_amount` decimal(26,8) DEFAULT NULL,
  `total_amount` decimal(26,8) DEFAULT NULL,
  `customer_id` bigint UNSIGNED DEFAULT NULL,
  `billing_email` varchar(320) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `date_created_gmt` datetime DEFAULT NULL,
  `date_updated_gmt` datetime DEFAULT NULL,
  `parent_order_id` bigint UNSIGNED DEFAULT NULL,
  `payment_method` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `payment_method_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `transaction_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `ip_address` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `user_agent` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `customer_note` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_wc_orders_meta`
--

CREATE TABLE `wp_wc_orders_meta` (
  `id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED DEFAULT NULL,
  `meta_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_wc_order_addresses`
--

CREATE TABLE `wp_wc_order_addresses` (
  `id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `address_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `first_name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `last_name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `company` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `address_1` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `address_2` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `city` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `state` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `postcode` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `country` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `email` varchar(320) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `phone` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_wc_order_coupon_lookup`
--

CREATE TABLE `wp_wc_order_coupon_lookup` (
  `order_id` bigint UNSIGNED NOT NULL,
  `coupon_id` bigint NOT NULL,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `discount_amount` double NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_wc_order_operational_data`
--

CREATE TABLE `wp_wc_order_operational_data` (
  `id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED DEFAULT NULL,
  `created_via` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `woocommerce_version` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `prices_include_tax` tinyint(1) DEFAULT NULL,
  `coupon_usages_are_counted` tinyint(1) DEFAULT NULL,
  `download_permission_granted` tinyint(1) DEFAULT NULL,
  `cart_hash` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `new_order_email_sent` tinyint(1) DEFAULT NULL,
  `order_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `order_stock_reduced` tinyint(1) DEFAULT NULL,
  `date_paid_gmt` datetime DEFAULT NULL,
  `date_completed_gmt` datetime DEFAULT NULL,
  `shipping_tax_amount` decimal(26,8) DEFAULT NULL,
  `shipping_total_amount` decimal(26,8) DEFAULT NULL,
  `discount_tax_amount` decimal(26,8) DEFAULT NULL,
  `discount_total_amount` decimal(26,8) DEFAULT NULL,
  `recorded_sales` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_wc_order_product_lookup`
--

CREATE TABLE `wp_wc_order_product_lookup` (
  `order_item_id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `variation_id` bigint UNSIGNED NOT NULL,
  `customer_id` bigint UNSIGNED DEFAULT NULL,
  `date_created` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `product_qty` int NOT NULL,
  `product_net_revenue` double NOT NULL DEFAULT '0',
  `product_gross_revenue` double NOT NULL DEFAULT '0',
  `coupon_amount` double NOT NULL DEFAULT '0',
  `tax_amount` double NOT NULL DEFAULT '0',
  `shipping_amount` double NOT NULL DEFAULT '0',
  `shipping_tax_amount` double NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_wc_order_stats`
--

CREATE TABLE `wp_wc_order_stats` (
  `order_id` bigint UNSIGNED NOT NULL,
  `parent_id` bigint UNSIGNED NOT NULL DEFAULT '0',
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_created_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_paid` datetime DEFAULT '0000-00-00 00:00:00',
  `date_completed` datetime DEFAULT '0000-00-00 00:00:00',
  `num_items_sold` int NOT NULL DEFAULT '0',
  `total_sales` double NOT NULL DEFAULT '0',
  `tax_total` double NOT NULL DEFAULT '0',
  `shipping_total` double NOT NULL DEFAULT '0',
  `net_total` double NOT NULL DEFAULT '0',
  `returning_customer` tinyint(1) DEFAULT NULL,
  `status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_wc_order_tax_lookup`
--

CREATE TABLE `wp_wc_order_tax_lookup` (
  `order_id` bigint UNSIGNED NOT NULL,
  `tax_rate_id` bigint UNSIGNED NOT NULL,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `shipping_tax` double NOT NULL DEFAULT '0',
  `order_tax` double NOT NULL DEFAULT '0',
  `total_tax` double NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_wc_product_attributes_lookup`
--

CREATE TABLE `wp_wc_product_attributes_lookup` (
  `product_id` bigint NOT NULL,
  `product_or_parent_id` bigint NOT NULL,
  `taxonomy` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `term_id` bigint NOT NULL,
  `is_variation_attribute` tinyint(1) NOT NULL,
  `in_stock` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_wc_product_download_directories`
--

CREATE TABLE `wp_wc_product_download_directories` (
  `url_id` bigint UNSIGNED NOT NULL,
  `url` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_wc_product_download_directories`
--

INSERT INTO `wp_wc_product_download_directories` (`url_id`, `url`, `enabled`) VALUES
(1, 'file:///var/www/html/ppfc/teslenko/wp-content/uploads/woocommerce_uploads/', 1),
(2, 'http://ready-for-feedback3.com/ppfc/teslenko/wp-content/uploads/woocommerce_uploads/', 1);

-- --------------------------------------------------------

--
-- Table structure for table `wp_wc_product_meta_lookup`
--

CREATE TABLE `wp_wc_product_meta_lookup` (
  `product_id` bigint NOT NULL,
  `sku` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT '',
  `global_unique_id` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT '',
  `virtual` tinyint(1) DEFAULT '0',
  `downloadable` tinyint(1) DEFAULT '0',
  `min_price` decimal(19,4) DEFAULT NULL,
  `max_price` decimal(19,4) DEFAULT NULL,
  `onsale` tinyint(1) DEFAULT '0',
  `stock_quantity` double DEFAULT NULL,
  `stock_status` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT 'instock',
  `rating_count` bigint DEFAULT '0',
  `average_rating` decimal(3,2) DEFAULT '0.00',
  `total_sales` bigint DEFAULT '0',
  `tax_status` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT 'taxable',
  `tax_class` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_wc_rate_limits`
--

CREATE TABLE `wp_wc_rate_limits` (
  `rate_limit_id` bigint UNSIGNED NOT NULL,
  `rate_limit_key` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `rate_limit_expiry` bigint UNSIGNED NOT NULL,
  `rate_limit_remaining` smallint NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_wc_reserved_stock`
--

CREATE TABLE `wp_wc_reserved_stock` (
  `order_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  `stock_quantity` double NOT NULL DEFAULT '0',
  `timestamp` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `expires` datetime NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_wc_tax_rate_classes`
--

CREATE TABLE `wp_wc_tax_rate_classes` (
  `tax_rate_class_id` bigint UNSIGNED NOT NULL,
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `slug` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_wc_tax_rate_classes`
--

INSERT INTO `wp_wc_tax_rate_classes` (`tax_rate_class_id`, `name`, `slug`) VALUES
(1, 'Reduced rate', 'reduced-rate'),
(2, 'Zero rate', 'zero-rate');

-- --------------------------------------------------------

--
-- Table structure for table `wp_wc_webhooks`
--

CREATE TABLE `wp_wc_webhooks` (
  `webhook_id` bigint UNSIGNED NOT NULL,
  `status` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `delivery_url` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `secret` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `topic` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `date_created` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_created_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_modified` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `date_modified_gmt` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `api_version` smallint NOT NULL,
  `failure_count` smallint NOT NULL DEFAULT '0',
  `pending_delivery` tinyint(1) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_woocommerce_api_keys`
--

CREATE TABLE `wp_woocommerce_api_keys` (
  `key_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `description` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `permissions` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `consumer_key` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `consumer_secret` char(43) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `nonces` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci,
  `truncated_key` char(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `last_access` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_woocommerce_attribute_taxonomies`
--

CREATE TABLE `wp_woocommerce_attribute_taxonomies` (
  `attribute_id` bigint UNSIGNED NOT NULL,
  `attribute_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `attribute_label` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `attribute_type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `attribute_orderby` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `attribute_public` int NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_woocommerce_downloadable_product_permissions`
--

CREATE TABLE `wp_woocommerce_downloadable_product_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `download_id` varchar(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL DEFAULT '0',
  `order_key` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `user_email` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `downloads_remaining` varchar(9) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `access_granted` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `access_expires` datetime DEFAULT NULL,
  `download_count` bigint UNSIGNED NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_woocommerce_log`
--

CREATE TABLE `wp_woocommerce_log` (
  `log_id` bigint UNSIGNED NOT NULL,
  `timestamp` datetime NOT NULL,
  `level` smallint NOT NULL,
  `source` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `message` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `context` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_woocommerce_order_itemmeta`
--

CREATE TABLE `wp_woocommerce_order_itemmeta` (
  `meta_id` bigint UNSIGNED NOT NULL,
  `order_item_id` bigint UNSIGNED NOT NULL,
  `meta_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_woocommerce_order_items`
--

CREATE TABLE `wp_woocommerce_order_items` (
  `order_item_id` bigint UNSIGNED NOT NULL,
  `order_item_name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `order_item_type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `order_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_woocommerce_payment_tokenmeta`
--

CREATE TABLE `wp_woocommerce_payment_tokenmeta` (
  `meta_id` bigint UNSIGNED NOT NULL,
  `payment_token_id` bigint UNSIGNED NOT NULL,
  `meta_key` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci DEFAULT NULL,
  `meta_value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_woocommerce_payment_tokens`
--

CREATE TABLE `wp_woocommerce_payment_tokens` (
  `token_id` bigint UNSIGNED NOT NULL,
  `gateway_id` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `token` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL DEFAULT '0',
  `type` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_woocommerce_sessions`
--

CREATE TABLE `wp_woocommerce_sessions` (
  `session_id` bigint UNSIGNED NOT NULL,
  `session_key` char(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `session_value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `session_expiry` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Dumping data for table `wp_woocommerce_sessions`
--

INSERT INTO `wp_woocommerce_sessions` (`session_id`, `session_key`, `session_value`, `session_expiry`) VALUES
(1, '1', 'a:1:{s:8:\"customer\";s:767:\"a:28:{s:2:\"id\";s:1:\"1\";s:13:\"date_modified\";s:0:\"\";s:10:\"first_name\";s:0:\"\";s:9:\"last_name\";s:0:\"\";s:7:\"company\";s:0:\"\";s:5:\"phone\";s:0:\"\";s:5:\"email\";s:24:\"teslenkopasha5@gmail.com\";s:7:\"address\";s:0:\"\";s:9:\"address_1\";s:0:\"\";s:9:\"address_2\";s:0:\"\";s:4:\"city\";s:0:\"\";s:5:\"state\";s:2:\"CA\";s:8:\"postcode\";s:0:\"\";s:7:\"country\";s:2:\"US\";s:19:\"shipping_first_name\";s:0:\"\";s:18:\"shipping_last_name\";s:0:\"\";s:16:\"shipping_company\";s:0:\"\";s:14:\"shipping_phone\";s:0:\"\";s:16:\"shipping_address\";s:0:\"\";s:18:\"shipping_address_1\";s:0:\"\";s:18:\"shipping_address_2\";s:0:\"\";s:13:\"shipping_city\";s:0:\"\";s:14:\"shipping_state\";s:2:\"CA\";s:17:\"shipping_postcode\";s:0:\"\";s:16:\"shipping_country\";s:2:\"US\";s:13:\"is_vat_exempt\";s:0:\"\";s:19:\"calculated_shipping\";s:0:\"\";s:9:\"meta_data\";a:0:{}}\";}', 1766222000);

-- --------------------------------------------------------

--
-- Table structure for table `wp_woocommerce_shipping_zones`
--

CREATE TABLE `wp_woocommerce_shipping_zones` (
  `zone_id` bigint UNSIGNED NOT NULL,
  `zone_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `zone_order` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_woocommerce_shipping_zone_locations`
--

CREATE TABLE `wp_woocommerce_shipping_zone_locations` (
  `location_id` bigint UNSIGNED NOT NULL,
  `zone_id` bigint UNSIGNED NOT NULL,
  `location_code` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `location_type` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_woocommerce_shipping_zone_methods`
--

CREATE TABLE `wp_woocommerce_shipping_zone_methods` (
  `zone_id` bigint UNSIGNED NOT NULL,
  `instance_id` bigint UNSIGNED NOT NULL,
  `method_id` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `method_order` bigint UNSIGNED NOT NULL,
  `is_enabled` tinyint(1) NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_woocommerce_tax_rates`
--

CREATE TABLE `wp_woocommerce_tax_rates` (
  `tax_rate_id` bigint UNSIGNED NOT NULL,
  `tax_rate_country` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `tax_rate_state` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `tax_rate` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `tax_rate_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT '',
  `tax_rate_priority` bigint UNSIGNED NOT NULL,
  `tax_rate_compound` int NOT NULL DEFAULT '0',
  `tax_rate_shipping` int NOT NULL DEFAULT '1',
  `tax_rate_order` bigint UNSIGNED NOT NULL,
  `tax_rate_class` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_woocommerce_tax_rate_locations`
--

CREATE TABLE `wp_woocommerce_tax_rate_locations` (
  `location_id` bigint UNSIGNED NOT NULL,
  `location_code` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL,
  `tax_rate_id` bigint UNSIGNED NOT NULL,
  `location_type` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wp_wpfm_backup`
--

CREATE TABLE `wp_wpfm_backup` (
  `id` int NOT NULL,
  `backup_name` text COLLATE utf8mb4_unicode_520_ci,
  `backup_date` text COLLATE utf8mb4_unicode_520_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_520_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `wp_actionscheduler_actions`
--
ALTER TABLE `wp_actionscheduler_actions`
  ADD PRIMARY KEY (`action_id`),
  ADD KEY `hook_status_scheduled_date_gmt` (`hook`(163),`status`,`scheduled_date_gmt`),
  ADD KEY `status_scheduled_date_gmt` (`status`,`scheduled_date_gmt`),
  ADD KEY `scheduled_date_gmt` (`scheduled_date_gmt`),
  ADD KEY `args` (`args`),
  ADD KEY `group_id` (`group_id`),
  ADD KEY `last_attempt_gmt` (`last_attempt_gmt`),
  ADD KEY `claim_id_status_priority_scheduled_date_gmt` (`claim_id`,`status`,`priority`,`scheduled_date_gmt`),
  ADD KEY `status_last_attempt_gmt` (`status`,`last_attempt_gmt`),
  ADD KEY `status_claim_id` (`status`,`claim_id`);

--
-- Indexes for table `wp_actionscheduler_claims`
--
ALTER TABLE `wp_actionscheduler_claims`
  ADD PRIMARY KEY (`claim_id`),
  ADD KEY `date_created_gmt` (`date_created_gmt`);

--
-- Indexes for table `wp_actionscheduler_groups`
--
ALTER TABLE `wp_actionscheduler_groups`
  ADD PRIMARY KEY (`group_id`),
  ADD KEY `slug` (`slug`(191));

--
-- Indexes for table `wp_actionscheduler_logs`
--
ALTER TABLE `wp_actionscheduler_logs`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `action_id` (`action_id`),
  ADD KEY `log_date_gmt` (`log_date_gmt`);

--
-- Indexes for table `wp_commentmeta`
--
ALTER TABLE `wp_commentmeta`
  ADD PRIMARY KEY (`meta_id`),
  ADD KEY `comment_id` (`comment_id`),
  ADD KEY `meta_key` (`meta_key`(191));

--
-- Indexes for table `wp_comments`
--
ALTER TABLE `wp_comments`
  ADD PRIMARY KEY (`comment_ID`),
  ADD KEY `comment_post_ID` (`comment_post_ID`),
  ADD KEY `comment_approved_date_gmt` (`comment_approved`,`comment_date_gmt`),
  ADD KEY `comment_date_gmt` (`comment_date_gmt`),
  ADD KEY `comment_parent` (`comment_parent`),
  ADD KEY `comment_author_email` (`comment_author_email`(10)),
  ADD KEY `woo_idx_comment_type` (`comment_type`),
  ADD KEY `woo_idx_comment_date_type` (`comment_date_gmt`,`comment_type`,`comment_approved`,`comment_post_ID`);

--
-- Indexes for table `wp_duplicator_packages`
--
ALTER TABLE `wp_duplicator_packages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hash` (`hash`);

--
-- Indexes for table `wp_links`
--
ALTER TABLE `wp_links`
  ADD PRIMARY KEY (`link_id`),
  ADD KEY `link_visible` (`link_visible`);

--
-- Indexes for table `wp_options`
--
ALTER TABLE `wp_options`
  ADD PRIMARY KEY (`option_id`),
  ADD UNIQUE KEY `option_name` (`option_name`),
  ADD KEY `autoload` (`autoload`);

--
-- Indexes for table `wp_postmeta`
--
ALTER TABLE `wp_postmeta`
  ADD PRIMARY KEY (`meta_id`),
  ADD KEY `post_id` (`post_id`),
  ADD KEY `meta_key` (`meta_key`(191));

--
-- Indexes for table `wp_posts`
--
ALTER TABLE `wp_posts`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `post_name` (`post_name`(191)),
  ADD KEY `type_status_date` (`post_type`,`post_status`,`post_date`,`ID`),
  ADD KEY `post_parent` (`post_parent`),
  ADD KEY `post_author` (`post_author`),
  ADD KEY `type_status_author` (`post_type`,`post_status`,`post_author`);

--
-- Indexes for table `wp_termmeta`
--
ALTER TABLE `wp_termmeta`
  ADD PRIMARY KEY (`meta_id`),
  ADD KEY `term_id` (`term_id`),
  ADD KEY `meta_key` (`meta_key`(191));

--
-- Indexes for table `wp_terms`
--
ALTER TABLE `wp_terms`
  ADD PRIMARY KEY (`term_id`),
  ADD KEY `slug` (`slug`(191)),
  ADD KEY `name` (`name`(191));

--
-- Indexes for table `wp_term_relationships`
--
ALTER TABLE `wp_term_relationships`
  ADD PRIMARY KEY (`object_id`,`term_taxonomy_id`),
  ADD KEY `term_taxonomy_id` (`term_taxonomy_id`);

--
-- Indexes for table `wp_term_taxonomy`
--
ALTER TABLE `wp_term_taxonomy`
  ADD PRIMARY KEY (`term_taxonomy_id`),
  ADD UNIQUE KEY `term_id_taxonomy` (`term_id`,`taxonomy`),
  ADD KEY `taxonomy` (`taxonomy`);

--
-- Indexes for table `wp_usermeta`
--
ALTER TABLE `wp_usermeta`
  ADD PRIMARY KEY (`umeta_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `meta_key` (`meta_key`(191));

--
-- Indexes for table `wp_users`
--
ALTER TABLE `wp_users`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `user_login_key` (`user_login`),
  ADD KEY `user_nicename` (`user_nicename`),
  ADD KEY `user_email` (`user_email`);

--
-- Indexes for table `wp_wc_admin_notes`
--
ALTER TABLE `wp_wc_admin_notes`
  ADD PRIMARY KEY (`note_id`);

--
-- Indexes for table `wp_wc_admin_note_actions`
--
ALTER TABLE `wp_wc_admin_note_actions`
  ADD PRIMARY KEY (`action_id`),
  ADD KEY `note_id` (`note_id`);

--
-- Indexes for table `wp_wc_category_lookup`
--
ALTER TABLE `wp_wc_category_lookup`
  ADD PRIMARY KEY (`category_tree_id`,`category_id`);

--
-- Indexes for table `wp_wc_customer_lookup`
--
ALTER TABLE `wp_wc_customer_lookup`
  ADD PRIMARY KEY (`customer_id`),
  ADD UNIQUE KEY `user_id` (`user_id`),
  ADD KEY `email` (`email`);

--
-- Indexes for table `wp_wc_download_log`
--
ALTER TABLE `wp_wc_download_log`
  ADD PRIMARY KEY (`download_log_id`),
  ADD KEY `permission_id` (`permission_id`),
  ADD KEY `timestamp` (`timestamp`);

--
-- Indexes for table `wp_wc_orders`
--
ALTER TABLE `wp_wc_orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `status` (`status`),
  ADD KEY `date_created` (`date_created_gmt`),
  ADD KEY `customer_id_billing_email` (`customer_id`,`billing_email`(171)),
  ADD KEY `billing_email` (`billing_email`(191)),
  ADD KEY `type_status_date` (`type`,`status`,`date_created_gmt`),
  ADD KEY `parent_order_id` (`parent_order_id`),
  ADD KEY `date_updated` (`date_updated_gmt`);

--
-- Indexes for table `wp_wc_orders_meta`
--
ALTER TABLE `wp_wc_orders_meta`
  ADD PRIMARY KEY (`id`),
  ADD KEY `meta_key_value` (`meta_key`(100),`meta_value`(82)),
  ADD KEY `order_id_meta_key_meta_value` (`order_id`,`meta_key`(100),`meta_value`(82));

--
-- Indexes for table `wp_wc_order_addresses`
--
ALTER TABLE `wp_wc_order_addresses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `address_type_order_id` (`address_type`,`order_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `email` (`email`(191)),
  ADD KEY `phone` (`phone`);

--
-- Indexes for table `wp_wc_order_coupon_lookup`
--
ALTER TABLE `wp_wc_order_coupon_lookup`
  ADD PRIMARY KEY (`order_id`,`coupon_id`),
  ADD KEY `coupon_id` (`coupon_id`),
  ADD KEY `date_created` (`date_created`);

--
-- Indexes for table `wp_wc_order_operational_data`
--
ALTER TABLE `wp_wc_order_operational_data`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_id` (`order_id`),
  ADD KEY `order_key` (`order_key`);

--
-- Indexes for table `wp_wc_order_product_lookup`
--
ALTER TABLE `wp_wc_order_product_lookup`
  ADD PRIMARY KEY (`order_item_id`,`order_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `date_created` (`date_created`),
  ADD KEY `customer_product_date` (`customer_id`,`product_id`,`date_created`);

--
-- Indexes for table `wp_wc_order_stats`
--
ALTER TABLE `wp_wc_order_stats`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `date_created` (`date_created`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `status` (`status`),
  ADD KEY `idx_date_paid_status_parent` (`date_paid`,`status`,`parent_id`);

--
-- Indexes for table `wp_wc_order_tax_lookup`
--
ALTER TABLE `wp_wc_order_tax_lookup`
  ADD PRIMARY KEY (`order_id`,`tax_rate_id`),
  ADD KEY `tax_rate_id` (`tax_rate_id`),
  ADD KEY `date_created` (`date_created`);

--
-- Indexes for table `wp_wc_product_attributes_lookup`
--
ALTER TABLE `wp_wc_product_attributes_lookup`
  ADD PRIMARY KEY (`product_or_parent_id`,`term_id`,`product_id`,`taxonomy`),
  ADD KEY `is_variation_attribute_term_id` (`is_variation_attribute`,`term_id`);

--
-- Indexes for table `wp_wc_product_download_directories`
--
ALTER TABLE `wp_wc_product_download_directories`
  ADD PRIMARY KEY (`url_id`),
  ADD KEY `url` (`url`(191));

--
-- Indexes for table `wp_wc_product_meta_lookup`
--
ALTER TABLE `wp_wc_product_meta_lookup`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `virtual` (`virtual`),
  ADD KEY `downloadable` (`downloadable`),
  ADD KEY `stock_status` (`stock_status`),
  ADD KEY `stock_quantity` (`stock_quantity`),
  ADD KEY `onsale` (`onsale`),
  ADD KEY `min_max_price` (`min_price`,`max_price`),
  ADD KEY `sku` (`sku`(50));

--
-- Indexes for table `wp_wc_rate_limits`
--
ALTER TABLE `wp_wc_rate_limits`
  ADD PRIMARY KEY (`rate_limit_id`),
  ADD UNIQUE KEY `rate_limit_key` (`rate_limit_key`(191));

--
-- Indexes for table `wp_wc_reserved_stock`
--
ALTER TABLE `wp_wc_reserved_stock`
  ADD PRIMARY KEY (`order_id`,`product_id`);

--
-- Indexes for table `wp_wc_tax_rate_classes`
--
ALTER TABLE `wp_wc_tax_rate_classes`
  ADD PRIMARY KEY (`tax_rate_class_id`),
  ADD UNIQUE KEY `slug` (`slug`(191));

--
-- Indexes for table `wp_wc_webhooks`
--
ALTER TABLE `wp_wc_webhooks`
  ADD PRIMARY KEY (`webhook_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `wp_woocommerce_api_keys`
--
ALTER TABLE `wp_woocommerce_api_keys`
  ADD PRIMARY KEY (`key_id`),
  ADD KEY `consumer_key` (`consumer_key`),
  ADD KEY `consumer_secret` (`consumer_secret`);

--
-- Indexes for table `wp_woocommerce_attribute_taxonomies`
--
ALTER TABLE `wp_woocommerce_attribute_taxonomies`
  ADD PRIMARY KEY (`attribute_id`),
  ADD KEY `attribute_name` (`attribute_name`(20));

--
-- Indexes for table `wp_woocommerce_downloadable_product_permissions`
--
ALTER TABLE `wp_woocommerce_downloadable_product_permissions`
  ADD PRIMARY KEY (`permission_id`),
  ADD KEY `download_order_key_product` (`product_id`,`order_id`,`order_key`(16),`download_id`),
  ADD KEY `download_order_product` (`download_id`,`order_id`,`product_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `user_order_remaining_expires` (`user_id`,`order_id`,`downloads_remaining`,`access_expires`);

--
-- Indexes for table `wp_woocommerce_log`
--
ALTER TABLE `wp_woocommerce_log`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `level` (`level`);

--
-- Indexes for table `wp_woocommerce_order_itemmeta`
--
ALTER TABLE `wp_woocommerce_order_itemmeta`
  ADD PRIMARY KEY (`meta_id`),
  ADD KEY `order_item_id` (`order_item_id`),
  ADD KEY `meta_key` (`meta_key`(32));

--
-- Indexes for table `wp_woocommerce_order_items`
--
ALTER TABLE `wp_woocommerce_order_items`
  ADD PRIMARY KEY (`order_item_id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `wp_woocommerce_payment_tokenmeta`
--
ALTER TABLE `wp_woocommerce_payment_tokenmeta`
  ADD PRIMARY KEY (`meta_id`),
  ADD KEY `payment_token_id` (`payment_token_id`),
  ADD KEY `meta_key` (`meta_key`(32));

--
-- Indexes for table `wp_woocommerce_payment_tokens`
--
ALTER TABLE `wp_woocommerce_payment_tokens`
  ADD PRIMARY KEY (`token_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `wp_woocommerce_sessions`
--
ALTER TABLE `wp_woocommerce_sessions`
  ADD PRIMARY KEY (`session_id`),
  ADD UNIQUE KEY `session_key` (`session_key`),
  ADD KEY `session_expiry` (`session_expiry`);

--
-- Indexes for table `wp_woocommerce_shipping_zones`
--
ALTER TABLE `wp_woocommerce_shipping_zones`
  ADD PRIMARY KEY (`zone_id`);

--
-- Indexes for table `wp_woocommerce_shipping_zone_locations`
--
ALTER TABLE `wp_woocommerce_shipping_zone_locations`
  ADD PRIMARY KEY (`location_id`),
  ADD KEY `zone_id` (`zone_id`),
  ADD KEY `location_type_code` (`location_type`(10),`location_code`(20));

--
-- Indexes for table `wp_woocommerce_shipping_zone_methods`
--
ALTER TABLE `wp_woocommerce_shipping_zone_methods`
  ADD PRIMARY KEY (`instance_id`);

--
-- Indexes for table `wp_woocommerce_tax_rates`
--
ALTER TABLE `wp_woocommerce_tax_rates`
  ADD PRIMARY KEY (`tax_rate_id`),
  ADD KEY `tax_rate_country` (`tax_rate_country`),
  ADD KEY `tax_rate_state` (`tax_rate_state`(2)),
  ADD KEY `tax_rate_class` (`tax_rate_class`(10)),
  ADD KEY `tax_rate_priority` (`tax_rate_priority`);

--
-- Indexes for table `wp_woocommerce_tax_rate_locations`
--
ALTER TABLE `wp_woocommerce_tax_rate_locations`
  ADD PRIMARY KEY (`location_id`),
  ADD KEY `tax_rate_id` (`tax_rate_id`),
  ADD KEY `location_type_code` (`location_type`(10),`location_code`(20));

--
-- Indexes for table `wp_wpfm_backup`
--
ALTER TABLE `wp_wpfm_backup`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `wp_actionscheduler_actions`
--
ALTER TABLE `wp_actionscheduler_actions`
  MODIFY `action_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=114;

--
-- AUTO_INCREMENT for table `wp_actionscheduler_claims`
--
ALTER TABLE `wp_actionscheduler_claims`
  MODIFY `claim_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `wp_actionscheduler_groups`
--
ALTER TABLE `wp_actionscheduler_groups`
  MODIFY `group_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `wp_actionscheduler_logs`
--
ALTER TABLE `wp_actionscheduler_logs`
  MODIFY `log_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT for table `wp_commentmeta`
--
ALTER TABLE `wp_commentmeta`
  MODIFY `meta_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_comments`
--
ALTER TABLE `wp_comments`
  MODIFY `comment_ID` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `wp_duplicator_packages`
--
ALTER TABLE `wp_duplicator_packages`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `wp_links`
--
ALTER TABLE `wp_links`
  MODIFY `link_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_options`
--
ALTER TABLE `wp_options`
  MODIFY `option_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1258;

--
-- AUTO_INCREMENT for table `wp_postmeta`
--
ALTER TABLE `wp_postmeta`
  MODIFY `meta_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1832;

--
-- AUTO_INCREMENT for table `wp_posts`
--
ALTER TABLE `wp_posts`
  MODIFY `ID` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=390;

--
-- AUTO_INCREMENT for table `wp_termmeta`
--
ALTER TABLE `wp_termmeta`
  MODIFY `meta_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_terms`
--
ALTER TABLE `wp_terms`
  MODIFY `term_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `wp_term_taxonomy`
--
ALTER TABLE `wp_term_taxonomy`
  MODIFY `term_taxonomy_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `wp_usermeta`
--
ALTER TABLE `wp_usermeta`
  MODIFY `umeta_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=297;

--
-- AUTO_INCREMENT for table `wp_users`
--
ALTER TABLE `wp_users`
  MODIFY `ID` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `wp_wc_admin_notes`
--
ALTER TABLE `wp_wc_admin_notes`
  MODIFY `note_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=59;

--
-- AUTO_INCREMENT for table `wp_wc_admin_note_actions`
--
ALTER TABLE `wp_wc_admin_note_actions`
  MODIFY `action_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=327;

--
-- AUTO_INCREMENT for table `wp_wc_customer_lookup`
--
ALTER TABLE `wp_wc_customer_lookup`
  MODIFY `customer_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_wc_download_log`
--
ALTER TABLE `wp_wc_download_log`
  MODIFY `download_log_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_wc_orders_meta`
--
ALTER TABLE `wp_wc_orders_meta`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_wc_order_addresses`
--
ALTER TABLE `wp_wc_order_addresses`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_wc_order_operational_data`
--
ALTER TABLE `wp_wc_order_operational_data`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_wc_product_download_directories`
--
ALTER TABLE `wp_wc_product_download_directories`
  MODIFY `url_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `wp_wc_rate_limits`
--
ALTER TABLE `wp_wc_rate_limits`
  MODIFY `rate_limit_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_wc_tax_rate_classes`
--
ALTER TABLE `wp_wc_tax_rate_classes`
  MODIFY `tax_rate_class_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `wp_wc_webhooks`
--
ALTER TABLE `wp_wc_webhooks`
  MODIFY `webhook_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_woocommerce_api_keys`
--
ALTER TABLE `wp_woocommerce_api_keys`
  MODIFY `key_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_woocommerce_attribute_taxonomies`
--
ALTER TABLE `wp_woocommerce_attribute_taxonomies`
  MODIFY `attribute_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_woocommerce_downloadable_product_permissions`
--
ALTER TABLE `wp_woocommerce_downloadable_product_permissions`
  MODIFY `permission_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_woocommerce_log`
--
ALTER TABLE `wp_woocommerce_log`
  MODIFY `log_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_woocommerce_order_itemmeta`
--
ALTER TABLE `wp_woocommerce_order_itemmeta`
  MODIFY `meta_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_woocommerce_order_items`
--
ALTER TABLE `wp_woocommerce_order_items`
  MODIFY `order_item_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_woocommerce_payment_tokenmeta`
--
ALTER TABLE `wp_woocommerce_payment_tokenmeta`
  MODIFY `meta_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_woocommerce_payment_tokens`
--
ALTER TABLE `wp_woocommerce_payment_tokens`
  MODIFY `token_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_woocommerce_sessions`
--
ALTER TABLE `wp_woocommerce_sessions`
  MODIFY `session_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `wp_woocommerce_shipping_zones`
--
ALTER TABLE `wp_woocommerce_shipping_zones`
  MODIFY `zone_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_woocommerce_shipping_zone_locations`
--
ALTER TABLE `wp_woocommerce_shipping_zone_locations`
  MODIFY `location_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_woocommerce_shipping_zone_methods`
--
ALTER TABLE `wp_woocommerce_shipping_zone_methods`
  MODIFY `instance_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_woocommerce_tax_rates`
--
ALTER TABLE `wp_woocommerce_tax_rates`
  MODIFY `tax_rate_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_woocommerce_tax_rate_locations`
--
ALTER TABLE `wp_woocommerce_tax_rate_locations`
  MODIFY `location_id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wp_wpfm_backup`
--
ALTER TABLE `wp_wpfm_backup`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
