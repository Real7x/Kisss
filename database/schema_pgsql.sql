-- IT Support Helpdesk — PostgreSQL Schema & Seed Data

CREATE TABLE IF NOT EXISTS buildings (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS departments (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS device_types (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  sort_order INTEGER DEFAULT 0
);

CREATE TABLE IF NOT EXISTS positions (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  sort_order INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS users (
  id SERIAL PRIMARY KEY,
  username VARCHAR(50) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  fullname VARCHAR(100) NOT NULL,
  email VARCHAR(100) DEFAULT NULL,
  phone VARCHAR(20) DEFAULT NULL,
  department VARCHAR(100) DEFAULT NULL,
  role VARCHAR(20) NOT NULL DEFAULT 'teacher',
  status VARCHAR(20) NOT NULL DEFAULT 'active',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  department_id INTEGER DEFAULT NULL REFERENCES departments(id),
  position_id INTEGER DEFAULT NULL REFERENCES positions(id) ON DELETE SET NULL,
  job_title VARCHAR(100) DEFAULT NULL
);

CREATE TABLE IF NOT EXISTS tickets (
  id SERIAL PRIMARY KEY,
  ticket_no VARCHAR(20) NOT NULL UNIQUE,
  user_id INTEGER NOT NULL REFERENCES users(id),
  assigned_to INTEGER DEFAULT NULL REFERENCES users(id),
  title VARCHAR(200) NOT NULL,
  description TEXT NOT NULL,
  image_path VARCHAR(255) DEFAULT NULL,
  category VARCHAR(20) NOT NULL DEFAULT 'other',
  device_type_id INTEGER DEFAULT NULL REFERENCES device_types(id) ON DELETE SET NULL,
  device_type VARCHAR(100) DEFAULT NULL,
  device_name VARCHAR(100) DEFAULT NULL,
  serial_no VARCHAR(100) DEFAULT NULL,
  priority VARCHAR(20) NOT NULL DEFAULT 'medium',
  building VARCHAR(100) DEFAULT NULL,
  floor VARCHAR(20) DEFAULT NULL,
  room VARCHAR(50) DEFAULT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'open',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  building_id INTEGER DEFAULT NULL REFERENCES buildings(id)
);

CREATE TABLE IF NOT EXISTS ticket_updates (
  id SERIAL PRIMARY KEY,
  ticket_id INTEGER NOT NULL REFERENCES tickets(id),
  updated_by INTEGER NOT NULL REFERENCES users(id),
  old_status VARCHAR(20) DEFAULT NULL,
  new_status VARCHAR(20) DEFAULT NULL,
  note TEXT,
  image_path VARCHAR(255) DEFAULT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  image VARCHAR(255) DEFAULT NULL
);

CREATE TABLE IF NOT EXISTS ratings (
  id SERIAL PRIMARY KEY,
  ticket_id INTEGER NOT NULL REFERENCES tickets(id),
  user_id INTEGER NOT NULL REFERENCES users(id),
  score SMALLINT NOT NULL,
  comment TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS notifications (
  id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  ticket_id INTEGER DEFAULT NULL,
  title VARCHAR(200) NOT NULL,
  message TEXT NOT NULL,
  link VARCHAR(255) DEFAULT NULL,
  is_read SMALLINT NOT NULL DEFAULT 0,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO buildings (id, name, created_at) VALUES
(1, 'อาคาร 1', '2026-06-13 19:12:02'),
(2, 'อาคาร 2', '2026-06-13 19:12:02'),
(3, 'อาคาร 4', '2026-06-13 19:12:02'),
(4, 'อาคาร 5', '2026-06-13 19:12:02'),
(5, 'อาคาร 6', '2026-06-13 19:16:43'),
(6, 'อาคาร 7', '2026-08-10 09:06:02');

INSERT INTO departments (id, name, created_at) VALUES
(1, 'ภาษาไทย', '2026-06-13 14:09:15'),
(2, 'คณิตศาสตร์', '2026-06-13 14:09:15'),
(3, 'วิทยาศาสตร์และเทคโนโลยี', '2026-06-13 14:09:15'),
(4, 'ภาษาต่างประเทศ', '2026-06-13 14:09:15'),
(5, 'สุขศึกษาและพลศึกษา', '2026-06-13 18:39:18'),
(8, 'ศิลปะ', '2026-06-29 12:12:08');

INSERT INTO device_types (id, name, created_at, sort_order) VALUES
(1, 'เครื่องคอมพิวเตอร์ Computer', '2026-06-13 19:12:02', 2),
(2, 'เครื่องปริ้น Printer', '2026-06-13 19:12:02', 1),
(3, 'เน็ต/เครือข่าย Network', '2026-06-13 19:12:02', 3),
(5, 'เมาส์ Mouse', '2026-06-13 19:16:36', 5),
(6, 'อื่นๆ Other', '2026-07-23 10:16:22', 7),
(7, 'พื้นที่จัดเก็บ SSD', '2026-07-23 11:26:46', 6);

INSERT INTO positions (id, name, sort_order) VALUES
(1, 'นักการภารโรง', 7),
(2, 'พี่เลี้ยงเด็กพิการ', 5),
(3, 'เจ้าหน้าที่ธุรการ', 6),
(4, 'ครู', 4),
(5, 'ครูชำนาญการ', 3),
(6, 'ครูชำนาญการพิเศษ', 1),
(7, 'ผู้อำนวยการโรงเรียน', 2),
(8, 'ช่างเทคนิค', 8);

INSERT INTO users (id, username, password, fullname, email, phone, department, role, status, created_at, department_id, position_id, job_title) VALUES
(2, 'admin', '$2y$10$KQCG29mCHsAJcS8gRagz3uyqwfGeXtRpShl28hAyUdMi/uWLElxZ.', 'Thanachot', 'admin@company.com', '0924378057', 'ช่าง', 'admin', 'active', '2026-07-02 09:39:07', NULL, 1, 'เทส'),
(3, 'kritsada', '$2y$10$k17MNMTi.JjS3wutuXgKIOxhhPHdYKk/UAvTeQoeHxczHC.ilOyTa', 'kritsada', 'pp@gmail.com', '', '', 'admin', 'active', '2026-07-02 09:45:18', NULL, NULL, NULL),
(10, 't01', '$2y$10$AxF/t7Lv8oODlIuPifFT3eMesw/YY0vPMKFYa8lgEFI6zk7oNh48a', 'สมชาย ใจดี', 'Boy676767@gmail.com', '', 'ศิลปะ', 'teacher', 'active', '2026-10-21 11:48:18', 2, 4, 'ครูชำนาญการพิเศษ'),
(11, 'tech01', '$2y$10$4tSsUB9097OCjJa3g4Hpy.JnfE3MBknmTfKbosnCGg8smYazQoIzi', 'ธนโชติ', 'basthanachot07@gmail.com', '0924378057', 'ช่าง', 'technician', 'active', '2026-10-21 11:49:21', NULL, 8, NULL);

INSERT INTO tickets (id, ticket_no, user_id, assigned_to, title, description, image_path, category, device_type_id, device_type, device_name, serial_no, priority, building, floor, room, status, created_at, updated_at, building_id) VALUES
(1, 'TK-000001', 10, 11, 'Computer: Acer', 'คอมพัง', 'uploads/tickets/ticket_1792583397_6ad8a6e598e55.jpeg', 'hardware', 1, 'Computer', 'Acer', '001', 'high', 'อาคาร 5', '2', '3', 'closed', '2026-10-21 11:49:57', '2026-12-01 10:05:25', NULL),
(2, 'TK-000002', 10, 11, 'Computer', 'คอมพัง', NULL, 'other', 1, NULL, 'ไม่ระบุชื่ออุปกรณ์', '-', 'urgent', NULL, '1', '1', 'closed', '2026-11-25 08:08:29', '2026-12-01 10:05:47', 5),
(3, 'TK-000003', 10, NULL, 'Other: 1', 'ไม่รู้3', NULL, 'hardware', 6, NULL, '1', '1', 'high', NULL, '2', '1', 'open', '2026-11-25 08:09:04', '2026-11-25 08:09:04', 5),
(4, 'TK-000004', 10, 11, 'แจ้งปัญหาซ่อม: 4', '4', NULL, 'hardware', NULL, NULL, '4', '4', 'high', NULL, '4', '4', 'resolved', '2026-11-25 08:11:32', '2026-12-01 10:06:06', 3);

INSERT INTO ticket_updates (id, ticket_id, updated_by, old_status, new_status, note, image_path, created_at, image) VALUES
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

INSERT INTO notifications (id, user_id, ticket_id, title, message, link, is_read, created_at) VALUES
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

SELECT setval(pg_get_serial_sequence('buildings', 'id'), COALESCE((SELECT MAX(id) FROM buildings), 1));
SELECT setval(pg_get_serial_sequence('departments', 'id'), COALESCE((SELECT MAX(id) FROM departments), 1));
SELECT setval(pg_get_serial_sequence('device_types', 'id'), COALESCE((SELECT MAX(id) FROM device_types), 1));
SELECT setval(pg_get_serial_sequence('positions', 'id'), COALESCE((SELECT MAX(id) FROM positions), 1));
SELECT setval(pg_get_serial_sequence('users', 'id'), COALESCE((SELECT MAX(id) FROM users), 1));
SELECT setval(pg_get_serial_sequence('tickets', 'id'), COALESCE((SELECT MAX(id) FROM tickets), 1));
SELECT setval(pg_get_serial_sequence('ticket_updates', 'id'), COALESCE((SELECT MAX(id) FROM ticket_updates), 1));
SELECT setval(pg_get_serial_sequence('ratings', 'id'), COALESCE((SELECT MAX(id) FROM ratings), 1));
SELECT setval(pg_get_serial_sequence('notifications', 'id'), COALESCE((SELECT MAX(id) FROM notifications), 1));