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

function dbDriver(PDO $pdo): string {
    return (string) $pdo->getAttribute(PDO::ATTR_DRIVER_NAME);
}

function dbPriorityOrderExpr(string $alias = 't'): string {
    return "CASE {$alias}.priority WHEN 'urgent' THEN 1 WHEN 'high' THEN 2 WHEN 'medium' THEN 3 WHEN 'low' THEN 4 ELSE 5 END";
}

function dbMonthExpr(PDO $pdo, string $column): string {
    switch (dbDriver($pdo)) {
        case 'pgsql':
            return "TO_CHAR({$column}, 'YYYY-MM')";
        case 'sqlite':
            return "strftime('%Y-%m', {$column})";
        default:
            return "DATE_FORMAT({$column}, '%Y-%m')";
    }
}

function dbDateExpr(PDO $pdo, string $column): string {
    switch (dbDriver($pdo)) {
        case 'pgsql':
            return "CAST({$column} AS DATE)";
        default:
            return "DATE({$column})";
    }
}

function dbInsertId(PDO $pdo, string $table): string {
    if (dbDriver($pdo) === 'pgsql') {
        return (string) $pdo->lastInsertId("{$table}_id_seq");
    }
    return (string) $pdo->lastInsertId();
}

function dbTableHasColumn(PDO $pdo, string $table, string $column): bool {
    switch (dbDriver($pdo)) {
        case 'pgsql':
            $stmt = $pdo->prepare("SELECT 1 FROM information_schema.columns WHERE table_schema = 'public' AND table_name = ? AND column_name = ?");
            $stmt->execute([$table, $column]);
            return (bool) $stmt->fetchColumn();
        case 'sqlite':
            $cols = $pdo->query("PRAGMA table_info({$table})")->fetchAll(PDO::FETCH_ASSOC);
            foreach ($cols as $col) {
                if (($col['name'] ?? '') === $column) {
                    return true;
                }
            }
            return false;
        default:
            $cols = $pdo->query("SHOW COLUMNS FROM `{$table}`")->fetchAll(PDO::FETCH_COLUMN);
            return in_array($column, $cols, true);
    }
}

function dbHasUsersTable(PDO $pdo): bool {
    switch (dbDriver($pdo)) {
        case 'pgsql':
            return (bool) $pdo->query("SELECT to_regclass('public.users')")->fetchColumn();
        case 'sqlite':
            return (bool) $pdo->query("SELECT name FROM sqlite_master WHERE type='table' AND name='users'")->fetchColumn();
        default:
            return (bool) $pdo->query("SHOW TABLES LIKE 'users'")->fetch();
    }
}

function initSchemaIfEmpty(PDO $pdo): void {
    if (dbHasUsersTable($pdo)) {
        return;
    }
    $driver = dbDriver($pdo);
    $schema_map = [
        'pgsql'  => __DIR__ . '/../database/schema_pgsql.sql',
        'sqlite' => __DIR__ . '/../database/schema_sqlite.sql',
        'mysql'  => __DIR__ . '/../database/schema.sql',
    ];
    $sql_file = $schema_map[$driver] ?? $schema_map['mysql'];
    if (file_exists($sql_file)) {
        $pdo->exec(file_get_contents($sql_file));
    }
}

// ตรวจสอบการเชื่อมต่อ: 1) PostgreSQL (Vercel Marketplace/Neon) 2) MySQL 3) SQLite (Fallback อัตโนมัติบน Vercel)
$pg_url = getenv('POSTGRES_URL') ?: getenv('POSTGRES_URL_NON_POOLING') ?: getenv('POSTGRES_PRISMA_URL') ?: '';
$generic_db_url = getenv('DATABASE_URL') ?: '';
if (!$pg_url && preg_match('/^postgres(ql)?:\/\//i', $generic_db_url)) {
    $pg_url = $generic_db_url;
}

$mysql_url = getenv('MYSQL_URL') ?: '';
if (!$mysql_url && preg_match('/^mysql:\/\//i', $generic_db_url)) {
    $mysql_url = $generic_db_url;
}

$has_mysql_env = (bool) (getenv('DB_HOST') ?: $mysql_url);

try {
    if ($pg_url) {
        // 1) PostgreSQL (Neon / Vercel Postgres)
        $parsed = parse_url($pg_url);
        if ($parsed === false || empty($parsed['host'])) {
            throw new PDOException('รูปแบบ POSTGRES_URL ไม่ถูกต้อง');
        }
        $pg_host = $parsed['host'];
        $pg_port = $parsed['port'] ?? 5432;
        $pg_db   = ltrim($parsed['path'] ?? '', '/');
        $pg_user = isset($parsed['user']) ? urldecode($parsed['user']) : '';
        $pg_pass = isset($parsed['pass']) ? urldecode($parsed['pass']) : '';
        parse_str($parsed['query'] ?? '', $pg_query);
        $sslmode = $pg_query['sslmode'] ?? 'require';

        $dsn = "pgsql:host={$pg_host};port={$pg_port};dbname={$pg_db};sslmode={$sslmode}";
        $pdo = new PDO($dsn, $pg_user, $pg_pass, [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_TIMEOUT => 5,
        ]);
        initSchemaIfEmpty($pdo);
    } elseif ($is_local || $has_mysql_env) {
        // 2) MySQL (Docker Compose / XAMPP / Cloud MySQL)
        $host     = getenv('DB_HOST') ?: '127.0.0.1';
        $port     = getenv('DB_PORT') ?: '3306';
        $dbname   = getenv('DB_NAME') ?: 'it_support';
        $username = getenv('DB_USER') ?: 'root';
        $password = getenv('DB_PASS') ?: '';

        if ($mysql_url) {
            $parsed = parse_url($mysql_url);
            if ($parsed !== false && !empty($parsed['host'])) {
                $host     = $parsed['host'];
                $port     = (string) ($parsed['port'] ?? $port);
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

        $dsn = "mysql:host={$host};port={$port};dbname={$dbname};charset=utf8mb4";
        try {
            $pdo = new PDO($dsn, $username, $password, $pdo_options);
            initSchemaIfEmpty($pdo);
        } catch (PDOException $mysql_err) {
            if (!$is_local) {
                throw $mysql_err;
            }
            $pdo_init = new PDO("mysql:host={$host};port={$port};charset=utf8mb4", $username, $password, $pdo_options);
            $pdo_init->exec("CREATE DATABASE IF NOT EXISTS `{$dbname}` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci");
            $pdo = new PDO($dsn, $username, $password, $pdo_options);
            initSchemaIfEmpty($pdo);
        }
    } else {
        // 3) SQLite Fallback อัตโนมัติ (ทำงานได้ทันทีบน Vercel โดยไม่ต้องตั้ง DB ภายนอก)
        $sqlite_path = getenv('SQLITE_PATH') ?: (sys_get_temp_dir() . '/it_support.sqlite');
        $pdo = new PDO("sqlite:{$sqlite_path}", null, null, [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        ]);
        $pdo->exec('PRAGMA busy_timeout = 5000;');
        initSchemaIfEmpty($pdo);
        $pdo->exec('PRAGMA foreign_keys = ON;');
    }
} catch (PDOException $e) {
    die("เชื่อมต่อฐานข้อมูลไม่สำเร็จ: " . $e->getMessage());
}
