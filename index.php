<?php

require_once __DIR__ . '/config/config.php';

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

$petaDashboard = [
    'admin'     => 'admin/dashboard.php',
    'guru'      => 'guru/dashboard.php',
    'orang_tua' => 'orangtua/dashboard.php',
];

$role = $_SESSION['role'] ?? '';

if (!empty($_SESSION['login']) && isset($petaDashboard[$role])) {
    header('Location: ' . app_url($petaDashboard[$role]));
    exit;
}

header('Location: ' . app_url('auth/login.php'));
exit;
