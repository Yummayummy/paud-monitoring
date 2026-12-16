<?php
include '../../config/auth.php';
include '../../config/database.php';

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}
if (empty($_SESSION['csrf_token'])) {
    $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
}

$id = $_GET['id'] ?? '';
if (!ctype_digit((string) $id)) {
    exit('ID tidak valid!');
}

$stmt = mysqli_prepare($conn, "
    SELECT siswa.*, absensi.*
    FROM absensi
    LEFT JOIN siswa ON absensi.id_siswa = siswa.id_siswa
    WHERE absensi.id_absensi = ?
");
mysqli_stmt_bind_param($stmt, "i", $id);
mysqli_stmt_execute($stmt);
$data = mysqli_fetch_assoc(mysqli_stmt_get_result($stmt));
if (!$data) {
    http_response_code(404);
    exit('Data absensi tidak ditemukan. <a href="index.php">Kembali</a>');
}

/* Kolom status dan jam mengikuti tabel absensi */
$kolom = [];
$q = mysqli_query($conn, "SHOW COLUMNS FROM absensi");
while ($k = mysqli_fetch_assoc($q)) {
    $kolom[strtolower($k['Field'])] = strtolower((string) $k['Type']);
}
$enum = $kolom['status_kehadiran'] ?? '';

$pilihan = ['hadir' => ['Hadir', '#059669']];
if (strpos($enum, "'sakit'") !== false) { $pilihan['sakit'] = ['Sakit', '#2563eb']; }
$pilihan['izin'] = ['Izin', '#d97706'];
$pilihan[strpos($enum, "'alpa'") !== false ? 'alpa' : 'alpha'] = ['Alpa', '#dc2626'];

$kolomJam = '';
foreach (['jam_masuk', 'jam_datang', 'jam'] as $j) {
    if (isset($kolom[$j])) { $kolomJam = $j; break; }
}

$tanggal = substr((string) $data['tanggal'], 0, 10);
$kembali = 'index.php?tanggal=' . urlencode($tanggal);
$nama    = (string) ($data['nama_siswa'] ?? '-');
$status  = strtolower((string) $data['status_kehadiran']);

include '../../templates/header.php';
?>

<style>
.content{background:#f5f6fa;min-height:100vh;padding:16px 22px 30px;}
.pa-judul{display:flex;justify-content:space-between;align-items:center;flex-wrap:wrap;gap:10px;}
.pa-judul h2{font-size:22px;font-weight:700;color:#1e2129;margin:0;}
.pa-judul p{margin:2px 0 0;font-size:13px;color:#6b7280;}
.pa-item{background:#fff;border:2px solid #000;border-radius:14px;padding:12px 16px;margin:14px 0 0;display:grid;grid-template-columns:minmax(200px,1.2fr) auto minmax(0,1.6fr);gap:14px;align-items:center;}
.pa-siswa{display:flex;align-items:center;gap:12px;min-width:0;}
.pa-avatar{width:42px;height:42px;border-radius:50%;background:#dbeafe;color:#2563eb;display:flex;align-items:center;justify-content:center;font-weight:700;flex-shrink:0;}
.pa-nama{font-weight:700;font-size:15px;color:#12151c;}
.pa-meta{font-size:12px;color:#9ca3af;}
.seg{display:inline-flex;background:#f4f6f9;border:1px solid #e5e8ee;border-radius:12px;padding:4px;gap:2px;}
.seg label{margin:0;cursor:pointer;}
.seg input{position:absolute;opacity:0;pointer-events:none;}
.seg span{display:block;padding:7px 14px;border-radius:9px;font-size:13px;font-weight:600;color:#4b5563;}
.seg input:checked + span{background:var(--w);color:#fff;}
.seg input:focus-visible + span{outline:3px solid rgba(37,99,235,.35);}
.pa-isian{display:flex;gap:8px;min-width:0;}
.pa-isian input{border:1.5px solid #d5d9e2;border-radius:10px;padding:8px 12px;font-size:13px;}
.pa-isian input[type=text]{flex:1;min-width:0;}
.pa-bawah{display:flex;gap:10px;margin-top:16px;}
.btn-simpan,.btn-batal{border-radius:10px;padding:9px 18px;font-size:14px;font-weight:700;text-decoration:none;}
.btn-simpan{border:none;background:#059669;color:#fff;cursor:pointer;}
.btn-batal{border:1.5px solid #d5d9e2;background:#fff;color:#374151;}
@media(max-width:1100px){.pa-item{grid-template-columns:1fr;}}
</style>

<?php include '../../templates/navbar.php'; ?>

<div class="d-flex">

<?php include '../sidebar_guru.php'; ?>

<div class="content flex-grow-1">

    <div class="pa-judul">
        <div>
            <div class="small text-uppercase" style="color:#8a92a6;letter-spacing:.3px;">Kelola Absensi</div>
            <h2>Edit Absensi Siswa</h2>
            <p>Tanggal presensi: <?= $tanggal ? date('d M Y', strtotime($tanggal)) : '-'; ?></p>
        </div>
        <a href="<?= $kembali; ?>" class="btn-batal">Lihat Rekap Absensi</a>
    </div>

    <form method="POST" action="proses_edit.php">
        <input type="hidden" name="csrf_token" value="<?= htmlspecialchars($_SESSION['csrf_token']); ?>">
        <input type="hidden" name="id_absensi" value="<?= (int) $id; ?>">

        <div class="pa-item">
            <div class="pa-siswa">
                <div class="pa-avatar"><?= htmlspecialchars(strtoupper(mb_substr($nama, 0, 1))); ?></div>
                <div>
                    <div class="pa-nama"><?= htmlspecialchars($nama); ?></div>
                    <div class="pa-meta">NIS: <?= htmlspecialchars((string) ($data['nis'] ?? '-')); ?></div>
                </div>
            </div>

            <div class="seg" role="radiogroup" aria-label="Status kehadiran">
                <?php foreach ($pilihan as $nilai => [$label, $warna]): ?>
                    <label style="--w:<?= $warna; ?>">
                        <input type="radio" name="status_kehadiran" value="<?= $nilai; ?>" required <?= $status === $nilai ? 'checked' : ''; ?>>
                        <span><?= $label; ?></span>
                    </label>
                <?php endforeach; ?>
            </div>

            <div class="pa-isian">
                <?php if ($kolomJam !== ''): ?>
                    <input type="time" name="jam" title="Jam kedatangan" value="<?= htmlspecialchars(substr((string) ($data[$kolomJam] ?? ''), 0, 5)); ?>">
                <?php endif; ?>
                <input type="text" name="keterangan" maxlength="255" placeholder="Keterangan (opsional)" value="<?= htmlspecialchars($data['keterangan'] ?? ''); ?>">
            </div>
        </div>

        <div class="pa-bawah">
            <button type="submit" class="btn-simpan">Simpan Perubahan</button>
            <a href="<?= $kembali; ?>" class="btn-batal">Batal</a>
        </div>
    </form>

</div>
</div>

<?php include '../../templates/footer.php'; ?>