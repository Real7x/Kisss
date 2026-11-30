-- ============================================================
-- IT Support Helpdesk — Database Backup
-- Database : it_support
-- Generated: 2026-10-21 12:39:50
-- Tables   : 8
-- ============================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ------------------------------------------------------------
-- Table structure for table `buildings`
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `buildings`;
CREATE TABLE `buildings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ------------------------------------------------------------
-- Dumping data for table `buildings` (buildings: 6 rows)
-- ------------------------------------------------------------
INSERT INTO `buildings` (`id`, `name`, `created_at`) VALUES (1, 'อาคาร 1', '2026-06-14 02:12:02');
INSERT INTO `buildings` (`id`, `name`, `created_at`) VALUES (2, 'อาคาร 2', '2026-06-14 02:12:02');
INSERT INTO `buildings` (`id`, `name`, `created_at`) VALUES (3, 'อาคาร 4', '2026-06-14 02:12:02');
INSERT INTO `buildings` (`id`, `name`, `created_at`) VALUES (4, 'อาคาร 5', '2026-06-14 02:12:02');
INSERT INTO `buildings` (`id`, `name`, `created_at`) VALUES (5, 'อาคาร 6', '2026-06-14 02:16:43');
INSERT INTO `buildings` (`id`, `name`, `created_at`) VALUES (6, 'อาคาร 7', '2026-08-10 16:06:02');


-- ------------------------------------------------------------
-- Table structure for table `departments`
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `departments`;
CREATE TABLE `departments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ------------------------------------------------------------
-- Dumping data for table `departments` (departments: 7 rows)
-- ------------------------------------------------------------
INSERT INTO `departments` (`id`, `name`, `created_at`) VALUES (1, 'ภาษาไทย', '2026-06-13 21:09:15');
INSERT INTO `departments` (`id`, `name`, `created_at`) VALUES (2, 'คณิตศาสตร์', '2026-06-13 21:09:15');
INSERT INTO `departments` (`id`, `name`, `created_at`) VALUES (3, 'วิทยาศาสตร์และเทคโนโลยี', '2026-06-13 21:09:15');
INSERT INTO `departments` (`id`, `name`, `created_at`) VALUES (4, 'ภาษาต่างประเทศ', '2026-06-13 21:09:15');
INSERT INTO `departments` (`id`, `name`, `created_at`) VALUES (5, 'สุขศึกษาและพลศึกษา', '2026-06-14 01:39:18');
INSERT INTO `departments` (`id`, `name`, `created_at`) VALUES (8, 'ศิลปะ', '2026-06-29 19:12:08');
INSERT INTO `departments` (`id`, `name`, `created_at`) VALUES (9, 'ช่าง', '2026-10-21 18:42:08');


-- ------------------------------------------------------------
-- Table structure for table `device_types`
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `device_types`;
CREATE TABLE `device_types` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `sort_order` int DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ------------------------------------------------------------
-- Dumping data for table `device_types` (device_types: 6 rows)
-- ------------------------------------------------------------
INSERT INTO `device_types` (`id`, `name`, `created_at`, `sort_order`) VALUES (1, 'Computer', '2026-06-14 02:12:02', 2);
INSERT INTO `device_types` (`id`, `name`, `created_at`, `sort_order`) VALUES (2, 'Printer', '2026-06-14 02:12:02', 1);
INSERT INTO `device_types` (`id`, `name`, `created_at`, `sort_order`) VALUES (3, 'Network', '2026-06-14 02:12:02', 3);
INSERT INTO `device_types` (`id`, `name`, `created_at`, `sort_order`) VALUES (5, 'Mouse', '2026-06-14 02:16:36', 5);
INSERT INTO `device_types` (`id`, `name`, `created_at`, `sort_order`) VALUES (6, 'Other', '2026-07-23 17:16:22', 7);
INSERT INTO `device_types` (`id`, `name`, `created_at`, `sort_order`) VALUES (7, 'SSD', '2026-07-23 18:26:46', 6);


-- ------------------------------------------------------------
-- Table structure for table `notifications`
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `notifications`;
CREATE TABLE `notifications` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `ticket_id` int DEFAULT NULL,
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `link` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `is_read` (`is_read`),
  CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ------------------------------------------------------------
-- Dumping data for table `notifications` (notifications: 16 rows)
-- ------------------------------------------------------------
INSERT INTO `notifications` (`id`, `user_id`, `ticket_id`, `title`, `message`, `link`, `is_read`, `created_at`) VALUES (14, 2, 1, 'มี Ticket ใหม่เข้ามา (TK-000001)', 'หัวข้อ: Computer: Acer', '/admin/assign_tickets.php', 0, '2026-10-21 18:49:57');
INSERT INTO `notifications` (`id`, `user_id`, `ticket_id`, `title`, `message`, `link`, `is_read`, `created_at`) VALUES (15, 3, 1, 'มี Ticket ใหม่เข้ามา (TK-000001)', 'หัวข้อ: Computer: Acer', '/admin/assign_tickets.php', 0, '2026-10-21 18:49:57');
INSERT INTO `notifications` (`id`, `user_id`, `ticket_id`, `title`, `message`, `link`, `is_read`, `created_at`) VALUES (16, 11, 1, 'คุณได้รับการมอบหมายงานใหม่ (TK-000001)', 'หัวข้อ: Computer: Acer', '/technician/update_ticket.php?id=1', 0, '2026-10-21 18:50:30');
INSERT INTO `notifications` (`id`, `user_id`, `ticket_id`, `title`, `message`, `link`, `is_read`, `created_at`) VALUES (17, 10, 1, 'อัปเดต Ticket (TK-000001)', 'ผู้ดูแลระบบได้มอบหมายช่างผู้รับผิดชอบดูแลงานซ่อมของคุณแล้ว', '/teacher/view_ticket.php?id=1', 0, '2026-10-21 18:50:30');
INSERT INTO `notifications` (`id`, `user_id`, `ticket_id`, `title`, `message`, `link`, `is_read`, `created_at`) VALUES (18, 10, 1, 'อัปเดต Ticket (TK-000001)', 'สถานะ: กำลังแก้ไข | รายละเอียด: กำลังทำรอแปป', '/employee/view_ticket.php?id=1', 0, '2026-10-21 18:51:14');
INSERT INTO `notifications` (`id`, `user_id`, `ticket_id`, `title`, `message`, `link`, `is_read`, `created_at`) VALUES (19, 2, 1, 'ช่างอัปเดต Ticket (TK-000001)', 'สถานะเปลี่ยนเป็น: กำลังแก้ไข', '/admin/manage_tickets.php', 0, '2026-10-21 18:51:14');
INSERT INTO `notifications` (`id`, `user_id`, `ticket_id`, `title`, `message`, `link`, `is_read`, `created_at`) VALUES (20, 3, 1, 'ช่างอัปเดต Ticket (TK-000001)', 'สถานะเปลี่ยนเป็น: กำลังแก้ไข', '/admin/manage_tickets.php', 0, '2026-10-21 18:51:14');
INSERT INTO `notifications` (`id`, `user_id`, `ticket_id`, `title`, `message`, `link`, `is_read`, `created_at`) VALUES (21, 10, 1, 'อัปเดต Ticket (TK-000001)', 'สถานะ: แก้ไขแล้ว | รายละเอียด: d', '/teacher/view_ticket.php?id=1', 0, '2026-10-21 19:00:44');
INSERT INTO `notifications` (`id`, `user_id`, `ticket_id`, `title`, `message`, `link`, `is_read`, `created_at`) VALUES (22, 2, 1, 'ช่างอัปเดต Ticket (TK-000001)', 'สถานะเปลี่ยนเป็น: แก้ไขแล้ว', '/admin/assign_tickets.php', 0, '2026-10-21 19:00:44');
INSERT INTO `notifications` (`id`, `user_id`, `ticket_id`, `title`, `message`, `link`, `is_read`, `created_at`) VALUES (23, 3, 1, 'ช่างอัปเดต Ticket (TK-000001)', 'สถานะเปลี่ยนเป็น: แก้ไขแล้ว', '/admin/assign_tickets.php', 0, '2026-10-21 19:00:44');
INSERT INTO `notifications` (`id`, `user_id`, `ticket_id`, `title`, `message`, `link`, `is_read`, `created_at`) VALUES (24, 10, 1, 'อัปเดต Ticket (TK-000001)', 'สถานะ: กำลังแก้ไข | รายละเอียด: รอแปป', '/teacher/view_ticket.php?id=1', 0, '2026-10-21 19:02:42');
INSERT INTO `notifications` (`id`, `user_id`, `ticket_id`, `title`, `message`, `link`, `is_read`, `created_at`) VALUES (25, 2, 1, 'ช่างอัปเดต Ticket (TK-000001)', 'สถานะเปลี่ยนเป็น: กำลังแก้ไข', '/admin/assign_tickets.php', 0, '2026-10-21 19:02:42');
INSERT INTO `notifications` (`id`, `user_id`, `ticket_id`, `title`, `message`, `link`, `is_read`, `created_at`) VALUES (26, 3, 1, 'ช่างอัปเดต Ticket (TK-000001)', 'สถานะเปลี่ยนเป็น: กำลังแก้ไข', '/admin/assign_tickets.php', 0, '2026-10-21 19:02:42');
INSERT INTO `notifications` (`id`, `user_id`, `ticket_id`, `title`, `message`, `link`, `is_read`, `created_at`) VALUES (27, 10, 1, 'อัปเดต Ticket (TK-000001)', 'สถานะ: แก้ไขแล้ว | รายละเอียด: จบงาน', '/teacher/view_ticket.php?id=1', 0, '2026-10-21 19:03:14');
INSERT INTO `notifications` (`id`, `user_id`, `ticket_id`, `title`, `message`, `link`, `is_read`, `created_at`) VALUES (28, 2, 1, 'ช่างอัปเดต Ticket (TK-000001)', 'สถานะเปลี่ยนเป็น: แก้ไขแล้ว', '/admin/assign_tickets.php', 0, '2026-10-21 19:03:14');
INSERT INTO `notifications` (`id`, `user_id`, `ticket_id`, `title`, `message`, `link`, `is_read`, `created_at`) VALUES (29, 3, 1, 'ช่างอัปเดต Ticket (TK-000001)', 'สถานะเปลี่ยนเป็น: แก้ไขแล้ว', '/admin/assign_tickets.php', 0, '2026-10-21 19:03:14');


-- ------------------------------------------------------------
-- Table structure for table `ratings`
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `ratings`;
CREATE TABLE `ratings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ticket_id` int NOT NULL,
  `user_id` int NOT NULL,
  `score` tinyint NOT NULL,
  `comment` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `ticket_id` (`ticket_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `ratings_ibfk_1` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id`),
  CONSTRAINT `ratings_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- ------------------------------------------------------------
-- Dumping data for table `ratings` (ratings: 0 rows)
-- ------------------------------------------------------------


-- ------------------------------------------------------------
-- Table structure for table `ticket_updates`
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `ticket_updates`;
CREATE TABLE `ticket_updates` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ticket_id` int NOT NULL,
  `updated_by` int NOT NULL,
  `old_status` enum('open','in_progress','resolved','closed') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `new_status` enum('open','in_progress','resolved','closed') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `note` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `image_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `image` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `ticket_id` (`ticket_id`),
  KEY `updated_by` (`updated_by`),
  CONSTRAINT `ticket_updates_ibfk_1` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id`),
  CONSTRAINT `ticket_updates_ibfk_2` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ------------------------------------------------------------
-- Dumping data for table `ticket_updates` (ticket_updates: 5 rows)
-- ------------------------------------------------------------
INSERT INTO `ticket_updates` (`id`, `ticket_id`, `updated_by`, `old_status`, `new_status`, `note`, `image_path`, `created_at`, `image`) VALUES (2, 1, 2, 'open', 'in_progress', 'มอบหมายงานโดยผู้ดูแลระบบ', NULL, '2026-10-21 18:50:29', NULL);
INSERT INTO `ticket_updates` (`id`, `ticket_id`, `updated_by`, `old_status`, `new_status`, `note`, `image_path`, `created_at`, `image`) VALUES (3, 1, 11, 'in_progress', 'in_progress', 'กำลังทำรอแปป', NULL, '2026-10-21 18:51:14', NULL);
INSERT INTO `ticket_updates` (`id`, `ticket_id`, `updated_by`, `old_status`, `new_status`, `note`, `image_path`, `created_at`, `image`) VALUES (4, 1, 11, 'in_progress', 'resolved', 'd', NULL, '2026-10-21 19:00:43', NULL);
INSERT INTO `ticket_updates` (`id`, `ticket_id`, `updated_by`, `old_status`, `new_status`, `note`, `image_path`, `created_at`, `image`) VALUES (5, 1, 11, 'resolved', 'in_progress', 'รอแปป', NULL, '2026-10-21 19:02:42', 'update_6ad8a9e243d104.18579983.png');
INSERT INTO `ticket_updates` (`id`, `ticket_id`, `updated_by`, `old_status`, `new_status`, `note`, `image_path`, `created_at`, `image`) VALUES (6, 1, 11, 'in_progress', 'resolved', 'จบงาน', NULL, '2026-10-21 19:03:14', 'update_6ad8aa02891d51.11471782.png');


-- ------------------------------------------------------------
-- Table structure for table `tickets`
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `tickets`;
CREATE TABLE `tickets` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ticket_no` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `user_id` int NOT NULL,
  `assigned_to` int DEFAULT NULL,
  `title` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `image_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `category` enum('hardware','software','network','other') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'other',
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
  `building_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `ticket_no` (`ticket_no`),
  KEY `user_id` (`user_id`),
  KEY `assigned_to` (`assigned_to`),
  KEY `building_id` (`building_id`),
  CONSTRAINT `tickets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `tickets_ibfk_2` FOREIGN KEY (`assigned_to`) REFERENCES `users` (`id`),
  CONSTRAINT `tickets_ibfk_3` FOREIGN KEY (`building_id`) REFERENCES `buildings` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ------------------------------------------------------------
-- Dumping data for table `tickets` (tickets: 1 rows)
-- ------------------------------------------------------------
INSERT INTO `tickets` (`id`, `ticket_no`, `user_id`, `assigned_to`, `title`, `description`, `image_path`, `category`, `device_type`, `device_name`, `serial_no`, `priority`, `building`, `floor`, `room`, `status`, `created_at`, `updated_at`, `building_id`) VALUES (1, 'TK-000001', 10, 11, 'Computer: Acer', 'คอมพัง', 'uploads/tickets/ticket_1792583397_6ad8a6e598e55.jpeg', 'hardware', 'Computer', 'Acer', '001', 'high', 'อาคาร 5', '2', '3', 'resolved', '2026-10-21 18:49:57', '2026-10-21 19:03:14', NULL);


-- ------------------------------------------------------------
-- Table structure for table `users`
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `fullname` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `department` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `role` enum('teacher','technician','admin') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'teacher',
  `status` enum('active','inactive') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `department_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  KEY `department_id` (`department_id`),
  CONSTRAINT `users_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ------------------------------------------------------------
-- Dumping data for table `users` (users: 4 rows)
-- ------------------------------------------------------------
INSERT INTO `users` (`id`, `username`, `password`, `fullname`, `email`, `phone`, `department`, `role`, `status`, `created_at`, `department_id`) VALUES (2, 'admin', '$2y$10$KQCG29mCHsAJcS8gRagz3uyqwfGeXtRpShl28hAyUdMi/uWLElxZ.', 'Thanachot', 'admin@company.com', '0924378057', 'ช่าง', 'admin', 'active', '2026-07-02 16:39:07', NULL);
INSERT INTO `users` (`id`, `username`, `password`, `fullname`, `email`, `phone`, `department`, `role`, `status`, `created_at`, `department_id`) VALUES (3, 'kritsada', '$2y$10$k17MNMTi.JjS3wutuXgKIOxhhPHdYKk/UAvTeQoeHxczHC.ilOyTa', 'kritsada', 'pp@gmail.com', '', '', 'admin', 'active', '2026-07-02 16:45:18', NULL);
INSERT INTO `users` (`id`, `username`, `password`, `fullname`, `email`, `phone`, `department`, `role`, `status`, `created_at`, `department_id`) VALUES (10, 't01', '$2y$10$AxF/t7Lv8oODlIuPifFT3eMesw/YY0vPMKFYa8lgEFI6zk7oNh48a', 'ครูสมชาย ใจดี', 'Boy67@gmail.com', '', 'ศิลปะ', 'teacher', 'active', '2026-10-21 18:48:18', NULL);
INSERT INTO `users` (`id`, `username`, `password`, `fullname`, `email`, `phone`, `department`, `role`, `status`, `created_at`, `department_id`) VALUES (11, 'tech01', '$2y$10$4tSsUB9097OCjJa3g4Hpy.JnfE3MBknmTfKbosnCGg8smYazQoIzi', 'ธนโชติ', 'basthanachot07@gmail.com', '0924378057', 'ช่าง', 'technician', 'active', '2026-10-21 18:49:21', NULL);

SET FOREIGN_KEY_CHECKS = 1;

-- Backup complete: 45 rows in 8 tables
