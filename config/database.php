<?php

require_once __DIR__ . '/config.php';

if (isset($conn) && $conn instanceof mysqli) {
    return;
}

$host = app_env('DB_HOST') ?? app_env('MYSQL_HOST', 'localhost');
$port = (int) (app_env('DB_PORT') ?? app_env('MYSQL_PORT', '3306'));
$user = app_env('DB_USER') ?? app_env('MYSQL_USER', 'root');
$pass = app_env('DB_PASS') ?? app_env('MYSQL_PASSWORD', '');
$db   = app_env('DB_NAME') ?? app_env('MYSQL_DATABASE', 'paud_monitoring');

$useSsl = in_array(
    strtolower((string) app_env('DB_SSL', 'false')),
    ['1', 'true', 'yes', 'required', 'on'],
    true
);
$sslCa = app_env('DB_SSL_CA');

if ($useSsl) {
    $conn = mysqli_init();
    if (!$conn) {
        die('Inisialisasi koneksi database gagal.');
    }

    if ($sslCa !== null) {
        mysqli_ssl_set($conn, null, null, $sslCa, null, null);
    }

    $connected = @mysqli_real_connect($conn, $host, $user, $pass, $db, $port, null, MYSQLI_CLIENT_SSL);
    if (!$connected) {
        die('Koneksi gagal : ' . mysqli_connect_error());
    }
} else {
    $conn = @mysqli_connect($host, $user, $pass, $db, $port);
    if (!$conn) {
        die('Koneksi gagal : ' . mysqli_connect_error());
    }
}

mysqli_set_charset($conn, 'utf8mb4');
