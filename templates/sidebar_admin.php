<?php require_once __DIR__ . '/../config/config.php'; ?>

<div class="sidebar">

    <a href="<?= htmlspecialchars(app_url('admin/dashboard.php')); ?>">
        <i class="bi bi-house"></i>
        Dashboard
    </a>

    <a href="<?= htmlspecialchars(app_url('admin/siswa/index.php')); ?>">
        <i class="bi bi-people"></i>
        Data Siswa
    </a>

    <a href="<?= htmlspecialchars(app_url('admin/guru/index.php')); ?>">
        <i class="bi bi-person-badge"></i>
        Data Guru
    </a>

    <a href="<?= htmlspecialchars(app_url('admin/orangtua/index.php')); ?>">
        <i class="bi bi-person-heart"></i>
        Orang Tua
    </a>

    <a href="<?= htmlspecialchars(app_url('admin/puasa ramadhan/index.php')); ?>">
        <i class="bi bi-journal-text"></i>
        <span>Aktivitas Ramadhan</span>
    </a>

    <a href="<?= htmlspecialchars(app_url('admin/parenting/index.php')); ?>">
        <i class="bi bi-journal"></i>
        Parenting
    </a>

    <a href="<?= htmlspecialchars(app_url('admin/user/index.php')); ?>">
        <i class="bi bi-person-circle"></i>
        User
    </a>

    <!-- RIWAYAT WHATSAPP -->
    <a href="<?= htmlspecialchars(app_url('admin/riwayat_whatsapp.php')); ?>"
       class="<?= basename($_SERVER['PHP_SELF']) === 'riwayat_whatsapp.php' ? 'active' : ''; ?>">

        <i class="bi bi-whatsapp"></i>
        Riwayat WhatsApp

    </a>

    <a href="<?= htmlspecialchars(app_url('auth/logout.php')); ?>">
        <i class="bi bi-box-arrow-right"></i>
        Logout
    </a>

</div>
