-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: db
-- Generation Time: Dec 01, 2026 at 11:05 AM
-- Server version: 8.0.46
-- PHP Version: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `it_support`
--

-- --------------------------------------------------------

--
-- Table structure for table `buildings`
--

CREATE TABLE `buildings` (
  `id` int NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `buildings`
--

INSERT INTO `buildings` (`id`, `name`, `created_at`) VALUES
(1, 'อาคาร 1', '2026-06-13 19:12:02'),
(2, 'อาคาร 2', '2026-06-13 19:12:02'),
(3, 'อาคาร 4', '2026-06-13 19:12:02'),
(4, 'อาคาร 5', '2026-06-13 19:12:02'),
(5, 'อาคาร 6', '2026-06-13 19:16:43'),
(6, 'อาคาร 7', '2026-08-10 09:06:02');

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `id` int NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`id`, `name`, `created_at`) VALUES
(1, 'ภาษาไทย', '2026-06-13 14:09:15'),
(2, 'คณิตศาสตร์', '2026-06-13 14:09:15'),
(3, 'วิทยาศาสตร์และเทคโนโลยี', '2026-06-13 14:09:15'),
(4, 'ภาษาต่างประเทศ', '2026-06-13 14:09:15'),
(5, 'สุขศึกษาและพลศึกษา', '2026-06-13 18:39:18'),
(8, 'ศิลปะ', '2026-06-29 12:12:08');

-- --------------------------------------------------------

--
-- Table structure for table `device_types`
--

CREATE TABLE `device_types` (
  `id` int NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `sort_order` int DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `device_types`
--

INSERT INTO `device_types` (`id`, `name`, `created_at`, `sort_order`) VALUES
(1, 'เครื่องคอมพิวเตอร์ Computer', '2026-06-13 19:12:02', 2),
(2, 'เครื่องปริ้น Printer', '2026-06-13 19:12:02', 1),
(3, 'เน็ต/เครือข่าย Network', '2026-06-13 19:12:02', 3),
(5, 'เมาส์ Mouse', '2026-06-13 19:16:36', 5),
(6, 'อื่นๆ Other', '2026-07-23 10:16:22', 7),
(7, 'พื้นที่จัดเก็บ SSD', '2026-07-23 11:26:46', 6);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `ticket_id` int DEFAULT NULL,
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `link` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `ticket_id`, `title`, `message`, `link`, `is_read`, `created_at`) VALUES
(14, 2, 1, 'มี Ticket ใหม่เข้ามา (TK-000001)', 'หัวข้อ: Computer: Acer', '/admin/assign_tickets.php', 0, '2026-10-21 11:49:57'),
(15, 3, 1, 'มี Ticket ใหม่เข้ามา (TK-000001)', 'หัวข้อ: Computer: Acer', '/admin/assign_tickets.php', 0, '2026-10-21 11:49:57'),
(16, 11, 1, 'คุณได้รับการมอบหมายงานใหม่ (TK-000001)', 'หัวข้อ: Computer: Acer', '/technician/update_ticket.php?id=1', 0, '2026-10-21 11:50:30'),
(17, 10, 1, 'อัปเดต Ticket (TK-000001)', 'ผู้ดูแลระบบได้มอบหมายช่างผู้รับผิดชอบดูแลงานซ่อมของคุณแล้ว', '/teacher/view_ticket.php?id=1', 0, '2026-10-21 11:50:30'),
(18, 10, 1, 'อัปเดต Ticket (TK-000001)', 'สถานะ: กำลังแก้ไข | รายละเอียด: กำลังทำรอแปป', '/employee/view_ticket.php?id=1', 0, '2026-10-21 11:51:14'),
(19, 2, 1, 'ช่างอัปเดต Ticket (TK-000001)', 'สถานะเปลี่ยนเป็น: กำลังแก้ไข', '/admin/manage_tickets.php', 0, '2026-10-21 11:51:14'),
(20, 3, 1, 'ช่างอัปเดต Ticket (TK-000001)', 'สถานะเปลี่ยนเป็น: กำลังแก้ไข', '/admin/manage_tickets.php', 0, '2026-10-21 11:51:14'),
(21, 10, 1, 'อัปเดต Ticket (TK-000001)', 'สถานะ: แก้ไขแล้ว | รายละเอียด: d', '/teacher/view_ticket.php?id=1', 0, '2026-10-21 12:00:44'),
(22, 2, 1, 'ช่างอัปเดต Ticket (TK-000001)', 'สถานะเปลี่ยนเป็น: แก้ไขแล้ว', '/admin/assign_tickets.php', 0, '2026-10-21 12:00:44'),
(23, 3, 1, 'ช่างอัปเดต Ticket (TK-000001)', 'สถานะเปลี่ยนเป็น: แก้ไขแล้ว', '/admin/assign_tickets.php', 0, '2026-10-21 12:00:44'),
(24, 10, 1, 'อัปเดต Ticket (TK-000001)', 'สถานะ: กำลังแก้ไข | รายละเอียด: รอแปป', '/teacher/view_ticket.php?id=1', 0, '2026-10-21 12:02:42'),
(25, 2, 1, 'ช่างอัปเดต Ticket (TK-000001)', 'สถานะเปลี่ยนเป็น: กำลังแก้ไข', '/admin/assign_tickets.php', 0, '2026-10-21 12:02:42'),
(26, 3, 1, 'ช่างอัปเดต Ticket (TK-000001)', 'สถานะเปลี่ยนเป็น: กำลังแก้ไข', '/admin/assign_tickets.php', 0, '2026-10-21 12:02:42'),
(27, 10, 1, 'อัปเดต Ticket (TK-000001)', 'สถานะ: แก้ไขแล้ว | รายละเอียด: จบงาน', '/teacher/view_ticket.php?id=1', 0, '2026-10-21 12:03:14'),
(28, 2, 1, 'ช่างอัปเดต Ticket (TK-000001)', 'สถานะเปลี่ยนเป็น: แก้ไขแล้ว', '/admin/assign_tickets.php', 0, '2026-10-21 12:03:14'),
(29, 3, 1, 'ช่างอัปเดต Ticket (TK-000001)', 'สถานะเปลี่ยนเป็น: แก้ไขแล้ว', '/admin/assign_tickets.php', 0, '2026-10-21 12:03:14'),
(30, 10, 1, 'อัปเดต Ticket (TK-000001)', 'สถานะ: แก้ไขแล้ว | รายละเอียด: ไม่มีรูป', '/teacher/view_ticket.php?id=1', 0, '2026-11-25 08:02:46'),
(31, 2, 1, 'ช่างอัปเดต Ticket (TK-000001)', 'สถานะเปลี่ยนเป็น: แก้ไขแล้ว', '/admin/assign_tickets.php', 0, '2026-11-25 08:02:46'),
(32, 3, 1, 'ช่างอัปเดต Ticket (TK-000001)', 'สถานะเปลี่ยนเป็น: แก้ไขแล้ว', '/admin/assign_tickets.php', 0, '2026-11-25 08:02:46'),
(33, 2, 2, 'มี Ticket ใหม่เข้าม (TK-000002)', 'หัวข้อ: Computer', '/admin/assign_tickets.php', 0, '2026-11-25 08:08:29'),
(34, 3, 2, 'มี Ticket ใหม่เข้าม (TK-000002)', 'หัวข้อ: Computer', '/admin/assign_tickets.php', 0, '2026-11-25 08:08:29'),
(35, 2, 3, 'มี Ticket ใหม่เข้าม (TK-000003)', 'หัวข้อ: Other: 1', '/admin/assign_tickets.php', 0, '2026-11-25 08:09:04'),
(36, 3, 3, 'มี Ticket ใหม่เข้าม (TK-000003)', 'หัวข้อ: Other: 1', '/admin/assign_tickets.php', 0, '2026-11-25 08:09:04'),
(37, 2, 4, 'มี Ticket ใหม่เข้ามา (TK-000004)', 'หัวข้อ: แจ้งปัญหาซ่อม: 4', '/admin/assign_tickets.php', 0, '2026-11-25 08:11:32'),
(38, 3, 4, 'มี Ticket ใหม่เข้ามา (TK-000004)', 'หัวข้อ: แจ้งปัญหาซ่อม: 4', '/admin/assign_tickets.php', 0, '2026-11-25 08:11:32'),
(39, 10, 2, 'ช่างรับงานแล้ว (TK-000002)', 'ช่างได้กดรับ Ticket ของคุณและกำลังเริ่มดำเนินการ', '/teacher/view_ticket.php?id=2', 0, '2026-11-25 08:11:50'),
(40, 2, 2, 'ช่างรับงานแล้ว (TK-000002)', 'ช่าง ธนโชติ จ ได้กดรับ Ticket แล้ว', '/admin/assign_tickets.php', 0, '2026-11-25 08:11:50'),
(41, 3, 2, 'ช่างรับงานแล้ว (TK-000002)', 'ช่าง ธนโชติ จ ได้กดรับ Ticket แล้ว', '/admin/assign_tickets.php', 0, '2026-11-25 08:11:50'),
(42, 10, 1, 'อัปเดต Ticket (TK-000001)', 'สถานะ: ปิดแล้ว | รายละเอียด: ปิดงาน', '/teacher/view_ticket.php?id=1', 0, '2026-12-01 10:05:25'),
(43, 2, 1, 'ช่างอัปเดต Ticket (TK-000001)', 'สถานะเปลี่ยนเป็น: ปิดแล้ว', '/admin/assign_tickets.php', 0, '2026-12-01 10:05:25'),
(44, 3, 1, 'ช่างอัปเดต Ticket (TK-000001)', 'สถานะเปลี่ยนเป็น: ปิดแล้ว', '/admin/assign_tickets.php', 0, '2026-12-01 10:05:25'),
(45, 10, 2, 'อัปเดต Ticket (TK-000002)', 'สถานะ: ปิดแล้ว | รายละเอียด: x', '/teacher/view_ticket.php?id=2', 0, '2026-12-01 10:05:47'),
(46, 2, 2, 'ช่างอัปเดต Ticket (TK-000002)', 'สถานะเปลี่ยนเป็น: ปิดแล้ว', '/admin/assign_tickets.php', 0, '2026-12-01 10:05:47'),
(47, 3, 2, 'ช่างอัปเดต Ticket (TK-000002)', 'สถานะเปลี่ยนเป็น: ปิดแล้ว', '/admin/assign_tickets.php', 0, '2026-12-01 10:05:47'),
(48, 10, 4, 'ช่างรับงานแล้ว (TK-000004)', 'ช่างได้กดรับ Ticket ของคุณและกำลังเริ่มดำเนินการ', '/teacher/view_ticket.php?id=4', 0, '2026-12-01 10:05:50'),
(49, 2, 4, 'ช่างรับงานแล้ว (TK-000004)', 'ช่าง ธนโชติ ได้กดรับ Ticket แล้ว', '/admin/assign_tickets.php', 0, '2026-12-01 10:05:50'),
(50, 3, 4, 'ช่างรับงานแล้ว (TK-000004)', 'ช่าง ธนโชติ ได้กดรับ Ticket แล้ว', '/admin/assign_tickets.php', 0, '2026-12-01 10:05:50'),
(51, 10, 4, 'อัปเดต Ticket (TK-000004)', 'สถานะ: กำลังแก้ไข | รายละเอียด: กำลังทำ', '/teacher/view_ticket.php?id=4', 0, '2026-12-01 10:05:58'),
(52, 2, 4, 'ช่างอัปเดต Ticket (TK-000004)', 'สถานะเปลี่ยนเป็น: กำลังแก้ไข', '/admin/assign_tickets.php', 0, '2026-12-01 10:05:58'),
(53, 3, 4, 'ช่างอัปเดต Ticket (TK-000004)', 'สถานะเปลี่ยนเป็น: กำลังแก้ไข', '/admin/assign_tickets.php', 0, '2026-12-01 10:05:58'),
(54, 10, 4, 'อัปเดต Ticket (TK-000004)', 'สถานะ: แก้ไขแล้ว | รายละเอียด: เสร็จ', '/teacher/view_ticket.php?id=4', 0, '2026-12-01 10:06:06'),
(55, 2, 4, 'ช่างอัปเดต Ticket (TK-000004)', 'สถานะเปลี่ยนเป็น: แก้ไขแล้ว', '/admin/assign_tickets.php', 0, '2026-12-01 10:06:06'),
(56, 3, 4, 'ช่างอัปเดต Ticket (TK-000004)', 'สถานะเปลี่ยนเป็น: แก้ไขแล้ว', '/admin/assign_tickets.php', 0, '2026-12-01 10:06:06');

-- --------------------------------------------------------

--
-- Table structure for table `positions`
--

CREATE TABLE `positions` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `sort_order` int NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `positions`
--

INSERT INTO `positions` (`id`, `name`, `sort_order`) VALUES
(1, 'นักการภารโรง', 7),
(2, 'พี่เลี้ยงเด็กพิการ', 5),
(3, 'เจ้าหน้าที่ธุรการ', 6),
(4, 'ครู', 4),
(5, 'ครูชำนาญการ', 3),
(6, 'ครูชำนาญการพิเศษ', 1),
(7, 'ผู้อำนวยการโรงเรียน', 2),
(8, 'ช่างเทคนิค', 8);

-- --------------------------------------------------------

--
-- Table structure for table `ratings`
--

CREATE TABLE `ratings` (
  `id` int NOT NULL,
  `ticket_id` int NOT NULL,
  `user_id` int NOT NULL,
  `score` tinyint NOT NULL,
  `comment` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tickets`
--

CREATE TABLE `tickets` (
  `id` int NOT NULL,
  `ticket_no` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `user_id` int NOT NULL,
  `assigned_to` int DEFAULT NULL,
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `image_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `category` enum('hardware','software','network','other') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'other',
  `device_type_id` int DEFAULT NULL,
  `device_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `device_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `serial_no` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `priority` enum('low','medium','high','urgent') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'medium',
  `building` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `floor` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `room` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` enum('open','in_progress','resolved','closed') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'open',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `building_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tickets`
--

INSERT INTO `tickets` (`id`, `ticket_no`, `user_id`, `assigned_to`, `title`, `description`, `image_path`, `category`, `device_type_id`, `device_type`, `device_name`, `serial_no`, `priority`, `building`, `floor`, `room`, `status`, `created_at`, `updated_at`, `building_id`) VALUES
(1, 'TK-000001', 10, 11, 'Computer: Acer', 'คอมพัง', 'uploads/tickets/ticket_1792583397_6ad8a6e598e55.jpeg', 'hardware', 1, 'Computer', 'Acer', '001', 'high', 'อาคาร 5', '2', '3', 'closed', '2026-10-21 11:49:57', '2026-12-01 10:05:25', NULL),
(2, 'TK-000002', 10, 11, 'Computer', 'คอมพัง', NULL, 'other', 1, NULL, 'ไม่ระบุชื่ออุปกรณ์', '-', 'urgent', NULL, '1', '1', 'closed', '2026-11-25 08:08:29', '2026-12-01 10:05:47', 5),
(3, 'TK-000003', 10, NULL, 'Other: 1', 'ไม่รู้3', NULL, 'hardware', 6, NULL, '1', '1', 'high', NULL, '2', '1', 'open', '2026-11-25 08:09:04', '2026-11-25 08:09:04', 5),
(4, 'TK-000004', 10, 11, 'แจ้งปัญหาซ่อม: 4', '4', NULL, 'hardware', NULL, NULL, '4', '4', 'high', NULL, '4', '4', 'resolved', '2026-11-25 08:11:32', '2026-12-01 10:06:06', 3);

-- --------------------------------------------------------

--
-- Table structure for table `ticket_updates`
--

CREATE TABLE `ticket_updates` (
  `id` int NOT NULL,
  `ticket_id` int NOT NULL,
  `updated_by` int NOT NULL,
  `old_status` enum('open','in_progress','resolved','closed') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `new_status` enum('open','in_progress','resolved','closed') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `note` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `image_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ticket_updates`
--

INSERT INTO `ticket_updates` (`id`, `ticket_id`, `updated_by`, `old_status`, `new_status`, `note`, `image_path`, `created_at`, `image`) VALUES
(2, 1, 2, 'open', 'in_progress', 'มอบหมายงานโดยผู้ดูแลระบบ', NULL, '2026-10-21 11:50:29', NULL),
(3, 1, 11, 'in_progress', 'in_progress', 'กำลังทำรอแปป', NULL, '2026-10-21 11:51:14', NULL),
(4, 1, 11, 'in_progress', 'resolved', 'd', NULL, '2026-10-21 12:00:43', NULL),
(5, 1, 11, 'resolved', 'in_progress', 'รอแปป', NULL, '2026-10-21 12:02:42', 'update_6ad8a9e243d104.18579983.png'),
(6, 1, 11, 'in_progress', 'resolved', 'จบงาน', NULL, '2026-10-21 12:03:14', 'update_6ad8aa02891d51.11471782.png'),
(7, 1, 11, 'resolved', 'resolved', 'ไม่มีรูป', 'update_6b0696269f51d6.77438631.png', '2026-11-25 08:02:46', NULL),
(8, 2, 11, 'open', 'in_progress', 'รับงานเข้าดำเนินการ', NULL, '2026-11-25 08:11:50', NULL),
(9, 1, 11, 'resolved', 'closed', 'ปิดงาน', NULL, '2026-12-01 10:05:25', NULL),
(10, 2, 11, 'in_progress', 'closed', 'x', NULL, '2026-12-01 10:05:47', NULL),
(11, 4, 11, 'open', 'in_progress', 'รับงานเข้าดำเนินการ', NULL, '2026-12-01 10:05:50', NULL),
(12, 4, 11, 'in_progress', 'in_progress', 'กำลังทำ', NULL, '2026-12-01 10:05:58', NULL),
(13, 4, 11, 'in_progress', 'resolved', 'เสร็จ', NULL, '2026-12-01 10:06:06', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `fullname` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `department` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `role` enum('teacher','technician','admin') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'teacher',
  `status` enum('active','inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `department_id` int DEFAULT NULL,
  `position_id` int DEFAULT NULL,
  `job_title` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `fullname`, `email`, `phone`, `department`, `role`, `status`, `created_at`, `department_id`, `position_id`, `job_title`) VALUES
(2, 'admin', '$2y$10$KQCG29mCHsAJcS8gRagz3uyqwfGeXtRpShl28hAyUdMi/uWLElxZ.', 'Thanachot', 'admin@company.com', '0924378057', 'ช่าง', 'admin', 'active', '2026-07-02 09:39:07', NULL, 1, 'เทส'),
(3, 'kritsada', '$2y$10$k17MNMTi.JjS3wutuXgKIOxhhPHdYKk/UAvTeQoeHxczHC.ilOyTa', 'kritsada', 'pp@gmail.com', '', '', 'admin', 'active', '2026-07-02 09:45:18', NULL, NULL, NULL),
(10, 't01', '$2y$10$AxF/t7Lv8oODlIuPifFT3eMesw/YY0vPMKFYa8lgEFI6zk7oNh48a', 'สมชาย ใจดี', 'Boy676767@gmail.com', '', 'ศิลปะ', 'teacher', 'active', '2026-10-21 11:48:18', 2, 4, 'ครูชำนาญการพิเศษ'),
(11, 'tech01', '$2y$10$4tSsUB9097OCjJa3g4Hpy.JnfE3MBknmTfKbosnCGg8smYazQoIzi', 'ธนโชติ', 'basthanachot07@gmail.com', '0924378057', 'ช่าง', 'technician', 'active', '2026-10-21 11:49:21', NULL, 8, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `buildings`
--
ALTER TABLE `buildings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `device_types`
--
ALTER TABLE `device_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `is_read` (`is_read`);

--
-- Indexes for table `positions`
--
ALTER TABLE `positions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `ratings`
--
ALTER TABLE `ratings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ticket_id` (`ticket_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `tickets`
--
ALTER TABLE `tickets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ticket_no` (`ticket_no`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `assigned_to` (`assigned_to`),
  ADD KEY `building_id` (`building_id`),
  ADD KEY `fk_tickets_device_type` (`device_type_id`);

--
-- Indexes for table `ticket_updates`
--
ALTER TABLE `ticket_updates`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ticket_id` (`ticket_id`),
  ADD KEY `updated_by` (`updated_by`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `department_id` (`department_id`),
  ADD KEY `fk_users_position` (`position_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `buildings`
--
ALTER TABLE `buildings`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `device_types`
--
ALTER TABLE `device_types`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT for table `positions`
--
ALTER TABLE `positions`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `ratings`
--
ALTER TABLE `ratings`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tickets`
--
ALTER TABLE `tickets`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `ticket_updates`
--
ALTER TABLE `ticket_updates`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `ratings`
--
ALTER TABLE `ratings`
  ADD CONSTRAINT `ratings_ibfk_1` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id`),
  ADD CONSTRAINT `ratings_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `tickets`
--
ALTER TABLE `tickets`
  ADD CONSTRAINT `fk_tickets_device_type` FOREIGN KEY (`device_type_id`) REFERENCES `device_types` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `tickets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `tickets_ibfk_2` FOREIGN KEY (`assigned_to`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `tickets_ibfk_3` FOREIGN KEY (`building_id`) REFERENCES `buildings` (`id`);

--
-- Constraints for table `ticket_updates`
--
ALTER TABLE `ticket_updates`
  ADD CONSTRAINT `ticket_updates_ibfk_1` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id`),
  ADD CONSTRAINT `ticket_updates_ibfk_2` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_position` FOREIGN KEY (`position_id`) REFERENCES `positions` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
