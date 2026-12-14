<?php require_once __DIR__ . '/../config/config.php'; ?>
<div class="sidebar">

    <a href="<?= htmlspecialchars(app_url('orangtua/dashboard.php')); ?>">
        <i class="bi bi-house"></i>
        <span>Dashboard</span>
    </a>

    <a href="<?= htmlspecialchars(app_url('orangtua/absensi/index.php')); ?>">
        <i class="bi bi-calendar-check"></i>
        <span>Absensi</span>
    </a>

    <a href="<?= htmlspecialchars(app_url('orangtua/kegiatan pembelajaran/index.php')); ?>">
        <i class="bi bi-book"></i>
        <span>Kegiatan Pembelajaran</span>
    </a>

    <a href="<?= htmlspecialchars(app_url('orangtua/jurnal harian/index.php')); ?>">
        <i class="bi bi-journal-text"></i>
        <span>Jurnal Harian</span>
    </a>

    <a href="<?= htmlspecialchars(app_url('orangtua/laporan perkembangan bulanan/index.php')); ?>">
        <i class="bi bi-bar-chart-line"></i>
        <span>Laporan Perkembangan Anak Bulanan</span>
    </a>

    <a href="<?= htmlspecialchars(app_url('orangtua/laporan perkembangan semester/index.php')); ?>">
        <i class="bi bi-file-earmark-text"></i>
        <span>Laporan Perkembangan Anak Semester</span>
    </a>

    <a href="<?= htmlspecialchars(app_url('orangtua/parenting/index.php')); ?>">
        <i class="bi bi-people"></i>
        <span>Parenting</span>
    </a>

    <a href="<?= htmlspecialchars(app_url('auth/logout.php')); ?>">
        <i class="bi bi-box-arrow-right"></i>
        <span>Logout</span>
    </a>

</div>
