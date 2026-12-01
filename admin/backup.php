<?php
require_once __DIR__ . '/../includes/auth_check.php';
require_once __DIR__ . '/../config/db.php';
requireRole('admin');

// กัน timeout ถ้าฐานข้อมูลโตขึ้นเรื่อยๆ
set_time_limit(120);

/**
 * แปลงค่า PHP ให้เป็นค่า SQL ที่ปลอดภัย (NULL / string / number)
 */
function backupQuoteValue(PDO $pdo, $value) {
    if ($value === null) {
        return 'NULL';
    }
    if (is_int($value) || is_float($value)) {
        return (string) $value;
    }
    return $pdo->quote($value);
}

$driver = dbDriver($pdo);

// ดึงรายชื่อตารางทั้งหมดในฐานข้อมูลนี้
if ($driver === 'pgsql') {
    $tables = $pdo->query(
        "SELECT table_name FROM information_schema.tables WHERE table_schema = 'public' AND table_type = 'BASE TABLE' ORDER BY table_name"
    )->fetchAll(PDO::FETCH_COLUMN);
    $db_name = $pdo->query("SELECT current_database()")->fetchColumn();
} elseif ($driver === 'sqlite') {
    $tables = $pdo->query(
        "SELECT name FROM sqlite_master WHERE type = 'table' AND name NOT LIKE 'sqlite_%' ORDER BY name"
    )->fetchAll(PDO::FETCH_COLUMN);
    $db_name = 'it_support (SQLite)';
} else {
    $tables = $pdo->query(
        "SELECT table_name FROM information_schema.tables WHERE table_schema = DATABASE() ORDER BY table_name"
    )->fetchAll(PDO::FETCH_COLUMN);
    $db_name = $pdo->query("SELECT DATABASE()")->fetchColumn();
}

if (empty($tables)) {
    die('ไม่พบตารางในฐานข้อมูล');
}

// สร้างหัวไฟล์
$dump  = "-- ============================================================\n";
$dump .= "-- IT Support Helpdesk — Database Backup\n";
$dump .= "-- Database : {$db_name}\n";
$dump .= "-- Driver   : {$driver}\n";
$dump .= "-- Generated: " . date('Y-m-d H:i:s') . "\n";
$dump .= "-- Tables   : " . count($tables) . "\n";
$dump .= "-- ============================================================\n\n";
if ($driver === 'mysql') {
    $dump .= "SET NAMES utf8mb4;\n";
    $dump .= "SET FOREIGN_KEY_CHECKS = 0;\n";
}

$total_rows = 0;

foreach ($tables as $table) {
    $q_table = ($driver === 'mysql') ? "`{$table}`" : "\"{$table}\"";

    // โครงสร้างตาราง
    if ($driver === 'mysql') {
        $create_sql = $pdo->query("SHOW CREATE TABLE `{$table}`")->fetch(PDO::FETCH_NUM)[1];
    } elseif ($driver === 'sqlite') {
        $create_sql = $pdo->query("SELECT sql FROM sqlite_master WHERE type='table' AND name=" . $pdo->quote($table))->fetchColumn();
    } else {
        $create_sql = '';
    }

    $dump .= "\n-- ------------------------------------------------------------\n";
    $dump .= "-- Table structure for table {$q_table}\n";
    $dump .= "-- ------------------------------------------------------------\n";
    if ($create_sql) {
        $dump .= "DROP TABLE IF EXISTS {$q_table};\n";
        $dump .= $create_sql . ";\n";
    }

    // รายชื่อคอลัมน์ (สำหรับคำสั่ง INSERT)
    if ($driver === 'mysql') {
        $columns = $pdo->query(
            "SELECT column_name FROM information_schema.columns
             WHERE table_schema = DATABASE() AND table_name = " . $pdo->quote($table) . "
             ORDER BY ordinal_position"
        )->fetchAll(PDO::FETCH_COLUMN);
    } elseif ($driver === 'pgsql') {
        $columns = $pdo->query(
            "SELECT column_name FROM information_schema.columns
             WHERE table_schema = 'public' AND table_name = " . $pdo->quote($table) . "
             ORDER BY ordinal_position"
        )->fetchAll(PDO::FETCH_COLUMN);
    } else {
        $columns = array_column($pdo->query("PRAGMA table_info(\"{$table}\")")->fetchAll(PDO::FETCH_ASSOC), 'name');
    }

    $q_cols = array_map(function ($c) use ($driver) {
        return ($driver === 'mysql') ? "`{$c}`" : "\"{$c}\"";
    }, $columns);
    $col_list = implode(', ', $q_cols);

    // ข้อมูลทั้งหมด
    $rows = $pdo->query("SELECT * FROM {$q_table}")->fetchAll(PDO::FETCH_NUM);

    $dump .= "\n-- ------------------------------------------------------------\n";
    $dump .= "-- Dumping data for table {$q_table} ({$table}: " . count($rows) . " rows)\n";
    $dump .= "-- ------------------------------------------------------------\n";

    foreach ($rows as $row) {
        $values = array_map(function ($v) use ($pdo) {
            return backupQuoteValue($pdo, $v);
        }, $row);
        $dump .= "INSERT INTO {$q_table} ({$col_list}) VALUES (" . implode(', ', $values) . ");\n";
    }
    $dump .= "\n";

    $total_rows += count($rows);
}

if ($driver === 'mysql') {
    $dump .= "SET FOREIGN_KEY_CHECKS = 1;\n";
}
$dump .= "\n-- Backup complete: " . $total_rows . " rows in " . count($tables) . " tables\n";

// ส่งออกเป็นไฟล์ดาวน์โหลด
$filename = 'it_support_backup_' . date('Ymd_His') . '.sql';

header('Content-Type: application/sql; charset=utf-8');
header('Content-Disposition: attachment; filename="' . $filename . '"');
header('Content-Length: ' . strlen($dump));
header('Cache-Control: no-store, no-cache, must-revalidate');
header('Pragma: no-cache');

echo $dump;
exit;
