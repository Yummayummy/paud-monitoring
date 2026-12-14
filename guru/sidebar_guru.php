<?php require_once __DIR__ . '/../config/config.php'; ?>

<div class="sidebar">

    <a href="<?= htmlspecialchars(app_url('guru/dashboard.php')); ?>">
        <i class="bi bi-house"></i>
        Dashboard
    </a>

    <a href="<?= htmlspecialchars(app_url('guru/jurnal harian siswa/index.php')); ?>">
        <i class="bi bi-journal-text"></i>
        Jurnal Harian Siswa
    </a>

    <a href="<?= htmlspecialchars(app_url('guru/absensi/index.php')); ?>">
        <i class="bi bi-calendar-check"></i>
        Absensi 
    </a>

    <a href="<?= htmlspecialchars(app_url('guru/kegiatan pembelajaran/index.php')); ?>">
         <i class="bi bi-book"></i>
        Kegiatan Pembelajaran
    </a>

    <a href="<?= htmlspecialchars(app_url('guru/laporan perkembangan bulanan/index.php')); ?>">
        <i class="bi bi-bar-chart-line"></i>
        Laporan Perkembangan Bulanan
    </a>

    <a href="<?= htmlspecialchars(app_url('guru/laporan perkembangan semester/index.php')); ?>">
        <i class="bi bi-journal-text"></i>
        Laporan Perkembangan Semester
    </a>

    <a href="<?= htmlspecialchars(app_url('auth/logout.php')); ?>">
        <i class="bi bi-box-arrow-right"></i>
        Logout
    </a>

</div>
