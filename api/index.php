<?php
$root = dirname(__DIR__);
$path = trim(urldecode(parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH)), '/');

if ($path === '') {
    $path = 'index.php';
}
if (is_dir($root . '/' . $path)) {
    $path = rtrim($path, '/') . '/index.php';
}

// อนุญาตเฉพาะโฟลเดอร์ที่เป็นหน้าเว็บ (config, includes, vendor, database ถูกบล็อก)
$allowed = ['admin', 'auth', 'teacher', 'technician'];
$first   = explode('/', $path)[0];
$file    = realpath($root . '/' . $path);

$ok = $file
    && strpos($file, $root) === 0
    && substr($file, -4) === '.php'
    && is_file($file)
    && ($path === 'index.php' || in_array($first, $allowed, true));

if (!$ok) {
    http_response_code(404);
    echo '404 Not Found';
    exit;
}

chdir(dirname($file));
require $file;