<?php

include '../../config/auth.php';
include '../../config/database.php';

mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    header('Location: index.php');
    exit;
}

$id_siswa = filter_input(INPUT_POST, 'id_siswa', FILTER_VALIDATE_INT);

if (!$id_siswa || $id_siswa <= 0) {
    header('Location: index.php?msg=gagal');
    exit;
}

/* =========================
   VALIDASI CSRF
========================= */

$token = $_POST['csrf_token'] ?? '';

if (
    empty($_SESSION['csrf_siswa']) ||
    !hash_equals($_SESSION['csrf_siswa'], $token)
) {
    header('Location: edit.php?id=' . $id_siswa . '&error=csrf');
    exit;
}

function gagalEdit($id, $kode)
{
    header('Location: edit.php?id=' . (int)$id . '&error=' . urlencode($kode));
    exit;
}

/* =========================
   AMBIL INPUT
========================= */

$nama_siswa    = trim($_POST['nama_siswa'] ?? '');
$nis           = trim($_POST['nis'] ?? '');
$tempat_lahir  = trim($_POST['tempat_lahir'] ?? '');
$tanggal_lahir = trim($_POST['tanggal_lahir'] ?? '');
$jenis_kelamin = trim($_POST['jenis_kelamin'] ?? '');
$tahun_masuk   = trim($_POST['tahun_masuk'] ?? '');
$status_siswa  = trim($_POST['status_siswa'] ?? '');
$tahun_lulus   = trim($_POST['tahun_lulus'] ?? '');

/* =========================
   VALIDASI INPUT
========================= */

if (
    $nama_siswa === '' ||
    $nis === '' ||
    $tahun_masuk === '' ||
    !in_array($jenis_kelamin, ['Laki-laki', 'Perempuan'], true) ||
    !in_array($status_siswa, ['Aktif', 'Lulus'], true)
) {
    gagalEdit($id_siswa, 'kosong');
}

if (strlen($nama_siswa) > 100 || strlen($nis) > 20) {
    gagalEdit($id_siswa, 'gagal');
}

/* =========================
   VALIDASI TANGGAL LAHIR
========================= */

if ($tanggal_lahir === '') {

    $tanggal_lahir = null;

} else {

    $tanggal = DateTime::createFromFormat('!Y-m-d', $tanggal_lahir);

    if (
        !$tanggal ||
        $tanggal->format('Y-m-d') !== $tanggal_lahir
    ) {
        gagalEdit($id_siswa, 'gagal');
    }
}

/* =========================
   VALIDASI TAHUN MASUK & LULUS
========================= */

$tahun_masuk = filter_var($tahun_masuk, FILTER_VALIDATE_INT);

if ($tahun_masuk === false || $tahun_masuk < 2014 || $tahun_masuk > 2100) {
    gagalEdit($id_siswa, 'rentang');
}

if ($status_siswa === 'Lulus') {

    $tahun_lulus = filter_var($tahun_lulus, FILTER_VALIDATE_INT);

    if ($tahun_lulus === false || $tahun_lulus < 2014 || $tahun_lulus > 2100) {
        gagalEdit($id_siswa, 'rentang');
    }

    if ($tahun_lulus < $tahun_masuk) {
        gagalEdit($id_siswa, 'tahun');
    }

} else {
    // Siswa aktif belum punya tahun lulus
    $tahun_lulus = null;
}

/* =========================
   SIMPAN PERUBAHAN
========================= */

try {

    // Pastikan siswa masih tersedia
    $cekSiswa = mysqli_prepare(
        $conn,
        "SELECT id_siswa FROM siswa WHERE id_siswa = ? LIMIT 1"
    );

    mysqli_stmt_bind_param($cekSiswa, 'i', $id_siswa);
    mysqli_stmt_execute($cekSiswa);

    $siswaAda = mysqli_stmt_get_result($cekSiswa)->num_rows > 0;

    mysqli_stmt_close($cekSiswa);

    if (!$siswaAda) {
        header('Location: index.php?msg=tidak_ditemukan');
        exit;
    }

    // Periksa NIS duplikat
    $cek = mysqli_prepare(
        $conn,
        "SELECT id_siswa
         FROM siswa
         WHERE nis = ?
         AND id_siswa <> ?
         LIMIT 1"
    );

    mysqli_stmt_bind_param($cek, 'si', $nis, $id_siswa);
    mysqli_stmt_execute($cek);

    $nisDipakai = mysqli_stmt_get_result($cek)->num_rows > 0;

    mysqli_stmt_close($cek);

    if ($nisDipakai) {
        gagalEdit($id_siswa, 'nis');
    }

    // Update semua kolom, termasuk tahun masuk, status, dan tahun lulus
    $upd = mysqli_prepare($conn, "
        UPDATE siswa
        SET
            nama_siswa    = ?,
            nis           = ?,
            tempat_lahir  = ?,
            tanggal_lahir = ?,
            jenis_kelamin = ?,
            tahun_masuk   = ?,
            status_siswa  = ?,
            tahun_lulus   = ?
        WHERE id_siswa = ?
    ");

    mysqli_stmt_bind_param(
        $upd,
        'sssssisii',
        $nama_siswa,
        $nis,
        $tempat_lahir,
        $tanggal_lahir,
        $jenis_kelamin,
        $tahun_masuk,
        $status_siswa,
        $tahun_lulus,
        $id_siswa
    );

    mysqli_stmt_execute($upd);
    mysqli_stmt_close($upd);

    header('Location: index.php?msg=diubah');
    exit;

} catch (mysqli_sql_exception $e) {

    error_log('Gagal mengubah siswa: ' . $e->getMessage());

    gagalEdit($id_siswa, 'gagal');
}