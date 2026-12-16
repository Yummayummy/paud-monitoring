<?php
include '../../config/auth.php';
include '../../config/database.php';

mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header("Location: index.php");
    exit;
}

// Validasi CSRF
if (
    empty($_SESSION['csrf_token']) ||
    !hash_equals($_SESSION['csrf_token'], (string) ($_POST['csrf_token'] ?? ''))
) {
    die('Permintaan tidak valid. Silakan kembali dan coba lagi.');
}

// Baca kolom tabel: pilihan status dan kolom jam
$kolom = [];
$q = mysqli_query($conn, "SHOW COLUMNS FROM absensi");
while ($k = mysqli_fetch_assoc($q)) {
    $kolom[strtolower($k['Field'])] = strtolower((string) $k['Type']);
}
$enum = $kolom['status_kehadiran'] ?? '';

$statusDiizinkan = ['hadir', 'izin', strpos($enum, "'alpa'") !== false ? 'alpa' : 'alpha'];
if (strpos($enum, "'sakit'") !== false) { $statusDiizinkan[] = 'sakit'; }

$kolomJam = '';
foreach (['jam_masuk', 'jam_datang', 'jam'] as $j) {
    if (isset($kolom[$j])) { $kolomJam = $j; break; }
}

// Validasi input
$id         = filter_input(INPUT_POST, 'id_absensi', FILTER_VALIDATE_INT);
$status     = (string) ($_POST['status_kehadiran'] ?? '');
$keterangan = trim((string) ($_POST['keterangan'] ?? ''));
$jam        = trim((string) ($_POST['jam'] ?? ''));

if (!$id || !in_array($status, $statusDiizinkan, true)) {
    die('Data absensi tidak valid.');
}
if (mb_strlen($keterangan) > 255) {
    die('Keterangan maksimal 255 karakter.');
}
if ($jam !== '' && !preg_match('/^([01]\d|2[0-3]):[0-5]\d$/', $jam)) {
    die('Format jam tidak valid.');
}

// Ambil tanggal untuk kembali ke rekap yang sama
$stmt = mysqli_prepare($conn, "SELECT tanggal FROM absensi WHERE id_absensi = ?");
mysqli_stmt_bind_param($stmt, "i", $id);
mysqli_stmt_execute($stmt);
$data = mysqli_fetch_assoc(mysqli_stmt_get_result($stmt));
if (!$data) {
    die('Data absensi tidak ditemukan.');
}

// Update data
if ($kolomJam !== '') {
    $jamDb = $jam !== '' ? $jam . ':00' : null;
    $stmt = mysqli_prepare($conn, "UPDATE absensi SET status_kehadiran = ?, keterangan = ?, `$kolomJam` = ? WHERE id_absensi = ?");
    mysqli_stmt_bind_param($stmt, "sssi", $status, $keterangan, $jamDb, $id);
} else {
    $stmt = mysqli_prepare($conn, "UPDATE absensi SET status_kehadiran = ?, keterangan = ? WHERE id_absensi = ?");
    mysqli_stmt_bind_param($stmt, "ssi", $status, $keterangan, $id);
}
mysqli_stmt_execute($stmt);

// Rotasi token
$_SESSION['csrf_token'] = bin2hex(random_bytes(32));

header('Location: index.php?tanggal=' . urlencode(substr((string) $data['tanggal'], 0, 10)));
exit;