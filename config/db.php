<?php

require_once __DIR__ . '/../includes/csrf.php';
require_once __DIR__ . '/../includes/notifications.php';

// คำนวณหา BASE_URL อัตโนมัติ
if (!defined('BASE_URL')) {
    $script_dir = str_replace('\\', '/', dirname(__DIR__));
    $doc_root   = str_replace('\\', '/', $_SERVER['DOCUMENT_ROOT'] ?? '');
    $base_path  = str_replace($doc_root, '', $script_dir);
    define('BASE_URL', rtrim($base_path, '/'));
}

// ตรวจสอบสภาพแวดล้อม
$server_name = $_SERVER['SERVER_NAME'] ?? '';

$is_local = (
    $server_name === '' ||
    $server_name === 'localhost' ||
    $server_name === '127.0.0.1' ||
    $server_name === '::1' ||
    preg_match('/^192\.168\.\d{1,3}\.\d{1,3}$/', $server_name) ||
    preg_match('/^10\.\d{1,3}\.\d{1,3}\.\d{1,3}$/', $server_name) ||
    preg_match('/^172\.(1[6-9]|2\d|3[0-1])\.\d{1,3}\.\d{1,3}$/', $server_name) ||
    preg_match('/\.ngrok-free\.(app|dev)$/', $server_name) ||
    preg_match('/\.ngrok\.io$/', $server_name)
);

if ($is_local) {
    // ตั้งค่าสำหรับเครื่อง (Docker Compose / XAMPP)
    $host     = getenv('DB_HOST') ?: "127.0.0.1";
    $port     = getenv('DB_PORT') ?: "3306";
    $dbname   = getenv('DB_NAME') ?: "it_support";
    $username = getenv('DB_USER') ?: "root";
    $password = getenv('DB_PASS') ?: "";
} else {
    // ตั้งค่าสำหรับ Production (Vercel / Cloud Server ผ่าน Environment Variables)
    $host     = getenv('DB_HOST') ?: "sql211.infinityfree.com";
    $port     = getenv('DB_PORT') ?: "3306";
    $dbname   = getenv('DB_NAME') ?: "if0_42458402_it_supportdb";
    $username = getenv('DB_USER') ?: "if0_42458402";
    $password = getenv('DB_PASS') ?: "";
}

// รองรับ DATABASE_URL / MYSQL_URL หากตั้งค่าไว้ใน Environment
$db_url = getenv('DATABASE_URL') ?: getenv('MYSQL_URL');
if ($db_url) {
    $parsed = parse_url($db_url);
    if ($parsed !== false && !empty($parsed['host'])) {
        $host     = $parsed['host'];
        $port     = (string)($parsed['port'] ?? $port);
        $dbname   = isset($parsed['path']) ? ltrim($parsed['path'], '/') : $dbname;
        $username = isset($parsed['user']) ? urldecode($parsed['user']) : $username;
        $password = isset($parsed['pass']) ? urldecode($parsed['pass']) : $password;
    }
}

$pdo_options = [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_TIMEOUT => 5,
];

$ssl_ca = getenv('DB_SSL_CA');
if ($ssl_ca && file_exists($ssl_ca)) {
    $pdo_options[PDO::MYSQL_ATTR_SSL_CA] = $ssl_ca;
} elseif (filter_var(getenv('DB_SSL'), FILTER_VALIDATE_BOOLEAN)) {
    $pdo_options[PDO::MYSQL_ATTR_SSL_VERIFY_SERVER_CERT] = false;
}

$dsn = "mysql:host=$host;port=$port;dbname=$dbname;charset=utf8mb4";

function initSchemaIfEmpty(PDO $pdo) {
    $table_check = $pdo->query("SHOW TABLES LIKE 'users'")->fetch();
    if (!$table_check) {
        $sql_file = __DIR__ . '/../database/schema.sql';
        if (file_exists($sql_file)) {
            $pdo->exec(file_get_contents($sql_file));
        }
    }
}

try {
    $pdo = new PDO($dsn, $username, $password, $pdo_options);

    // หากฐานข้อมูลยังว่าง (ยังไม่มีตาราง users) ให้นำเข้า schema.sql อัตโนมัติ
    initSchemaIfEmpty($pdo);

    // ตรวจสอบและสร้างตาราง notifications หากยังไม่มี
    $pdo->exec("
        CREATE TABLE IF NOT EXISTS `notifications` (
          `id` int(11) NOT NULL AUTO_INCREMENT,
          `user_id` int(11) NOT NULL,
          `ticket_id` int(11) DEFAULT NULL,
          `title` varchar(200) NOT NULL,
          `message` text NOT NULL,
          `link` varchar(255) DEFAULT NULL,
          `is_read` tinyint(1) NOT NULL DEFAULT 0,
          `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
          PRIMARY KEY (`id`),
          KEY `user_id` (`user_id`),
          KEY `is_read` (`is_read`),
          CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
    ");
} catch (PDOException $e) {
    if ($is_local) {
        // หากเป็น Localhost แล้วยังไม่มีฐานข้อมูล ให้ระบบสร้าง DB และนำเข้า schema ให้อัตโนมัติทันที
        try {
            $pdo_init = new PDO("mysql:host=$host;port=$port;charset=utf8mb4", $username, $password, $pdo_options);
            $pdo_init->exec("CREATE DATABASE IF NOT EXISTS `$dbname` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci");

            $pdo = new PDO($dsn, $username, $password, $pdo_options);
            initSchemaIfEmpty($pdo);
        } catch (PDOException $ex) {
            die("เชื่อมต่อและสร้างฐานข้อมูลไม่สำเร็จ: " . $ex->getMessage() . "<br><small>กรุณาเปิดบริการ MySQL ใน XAMPP Control Panel หรือ Docker</small>");
        }
    } else {
        die("เชื่อมต่อฐานข้อมูลไม่สำเร็จ: " . $e->getMessage() . "<br><small>กรุณาตรวจสอบ Environment Variables (DB_HOST, DB_PORT, DB_NAME, DB_USER, DB_PASS) บน Vercel</small>");
    }
}
