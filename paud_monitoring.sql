-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 15, 2026 at 03:56 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `paud_monitoring`
--

-- --------------------------------------------------------

--
-- Table structure for table `absensi`
--

CREATE TABLE `absensi` (
  `id_absensi` int(11) NOT NULL,
  `id_siswa` int(11) DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `status_kehadiran` enum('hadir','izin','sakit','alpa') NOT NULL,
  `keterangan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `absensi`
--

INSERT INTO `absensi` (`id_absensi`, `id_siswa`, `tanggal`, `status_kehadiran`, `keterangan`) VALUES
(1, 1, '2026-11-23', 'hadir', ''),
(2, 3, '2026-12-08', 'alpa', ''),
(3, 2, '2026-12-08', 'hadir', ''),
(4, 1, '2026-12-08', 'sakit', ''),
(5, 4, '2026-12-08', 'hadir', '');

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id_admin` int(11) NOT NULL,
  `id_user` int(11) DEFAULT NULL,
  `nama_admin` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id_admin`, `id_user`, `nama_admin`) VALUES
(1, 1, 'Administrator PAUD');

-- --------------------------------------------------------

--
-- Table structure for table `guru`
--

CREATE TABLE `guru` (
  `id_guru` int(11) NOT NULL,
  `id_user` int(11) DEFAULT NULL,
  `nama_guru` varchar(100) DEFAULT NULL,
  `nip` char(20) DEFAULT NULL,
  `jabatan` varchar(50) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `pendidikan_terakhir` varchar(50) DEFAULT NULL,
  `status` enum('aktif','non-aktif') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `guru`
--

INSERT INTO `guru` (`id_guru`, `id_user`, `nama_guru`, `nip`, `jabatan`, `alamat`, `no_hp`, `pendidikan_terakhir`, `status`) VALUES
(3, 2, 'Marfuah', '112334124241', 'Kepala Sekolah', 'Bumireso', '089976531123', '', 'aktif'),
(4, NULL, 'Halimah', '7883673992', 'Guru Wali Kelas', 'Bumireso', '08997766554', 'S1 PGPaud', 'aktif');

-- --------------------------------------------------------

--
-- Table structure for table `jurnal_harian`
--

CREATE TABLE `jurnal_harian` (
  `id_jurnal` int(11) NOT NULL,
  `id_siswa` int(11) DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `kegiatan_belajar` text DEFAULT NULL,
  `jam_tidur` time DEFAULT NULL,
  `jam_bangun` time DEFAULT NULL,
  `ibadah` varchar(100) DEFAULT NULL,
  `catatan_ortu` text DEFAULT NULL,
  `status` enum('draft','terkirim') NOT NULL DEFAULT 'draft',
  `status_puasa` enum('berpuasa','belajar_berpuasa','tidak_berpuasa') DEFAULT NULL,
  `baca_quran` varchar(255) DEFAULT NULL,
  `catatan_ramadan` text DEFAULT NULL,
  `sahur` varchar(50) DEFAULT NULL,
  `tarawih` varchar(50) DEFAULT NULL,
  `waktu_kirim` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jurnal_harian`
--

INSERT INTO `jurnal_harian` (`id_jurnal`, `id_siswa`, `tanggal`, `kegiatan_belajar`, `jam_tidur`, `jam_bangun`, `ibadah`, `catatan_ortu`, `status`, `status_puasa`, `baca_quran`, `catatan_ramadan`, `sahur`, `tarawih`, `waktu_kirim`) VALUES
(4, 1, '2026-11-23', 'asd asd asda sd as', '09:57:00', '15:58:00', 'Subuh, Dzuhur, Ashar, Maghrib, Isya', 'asdasdqwdq wq q', 'terkirim', 'berpuasa', 'asdas das dasd', 'asd asd asd asdasd asd asd asd', NULL, NULL, NULL),
(5, 1, '2026-12-08', 'membaca buku', '19:40:00', '20:40:00', 'Subuh, Dzuhur, Ashar, Maghrib, Isya', '', 'terkirim', 'berpuasa', 'iqra 1', 'membantu orang tua', 'ya', 'rumah', '2026-12-10 22:12:22');

-- --------------------------------------------------------

--
-- Table structure for table `kegiatan_foto`
--

CREATE TABLE `kegiatan_foto` (
  `id_foto` int(11) NOT NULL,
  `id_kegiatan` int(11) NOT NULL,
  `nama_file` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kegiatan_foto`
--

INSERT INTO `kegiatan_foto` (`id_foto`, `id_kegiatan`, `nama_file`) VALUES
(1, 3, 'kgt_3_d88cac4da5be.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `kegiatan_pembelajaran`
--

CREATE TABLE `kegiatan_pembelajaran` (
  `id_kegiatan` int(11) NOT NULL,
  `id_guru` int(11) DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `tema` varchar(100) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kegiatan_pembelajaran`
--

INSERT INTO `kegiatan_pembelajaran` (`id_kegiatan`, `id_guru`, `tanggal`, `tema`, `deskripsi`, `foto`) VALUES
(3, 3, '2026-11-24', 'BEGADANG', 'hahahahyuuhk', 'kgt_3_d88cac4da5be.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `laporan_perkembangan`
--

CREATE TABLE `laporan_perkembangan` (
  `id_laporan` int(11) NOT NULL,
  `id_siswa` int(11) DEFAULT NULL,
  `semester` enum('Semester 1','Semester 2') DEFAULT NULL,
  `bulan` varchar(20) DEFAULT NULL,
  `berat_badan` decimal(5,2) DEFAULT NULL,
  `tinggi_badan` decimal(5,2) DEFAULT NULL,
  `aspek_perkembangan` varchar(50) NOT NULL,
  `capaian` enum('BSB','BSH','MB','BB') DEFAULT NULL,
  `catatan_guru` text DEFAULT NULL,
  `evaluasi_semester` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `laporan_perkembangan`
--

INSERT INTO `laporan_perkembangan` (`id_laporan`, `id_siswa`, `semester`, `bulan`, `berat_badan`, `tinggi_badan`, `aspek_perkembangan`, `capaian`, `catatan_guru`, `evaluasi_semester`) VALUES
(4, 1, 'Semester 2', '2026-11-01', 34.00, 100.00, 'kognitif', 'BSB', '', 'perlu tingkatkan lagi dan jangan patah semangat'),
(5, 1, 'Semester 2', '2026-11-01', 34.00, 100.00, 'motorik', 'BSH', '', 'perlu tingkatkan lagi dan jangan patah semangat'),
(6, 1, 'Semester 2', '2026-11-01', 34.00, 100.00, 'sosial emosional', 'BSB', '', 'perlu tingkatkan lagi dan jangan patah semangat'),
(7, 1, 'Semester 2', '2026-11-01', 34.00, 100.00, 'agama', 'BSB', '', 'perlu tingkatkan lagi dan jangan patah semangat'),
(8, 1, 'Semester 2', '2026-12-01', 33.00, 138.00, 'kognitif', 'BSH', 'sudah baik dan perlu ditingkatkan', 'perlu tingkatkan lagi dan jangan patah semangat'),
(9, 1, 'Semester 2', '2026-12-01', 33.00, 138.00, 'motorik', 'BSH', 'sudah baik dan perlu ditingkatkan', 'perlu tingkatkan lagi dan jangan patah semangat'),
(10, 1, 'Semester 2', '2026-12-01', 33.00, 138.00, 'sosial emosional', 'BSH', 'sudah baik dan perlu ditingkatkan', 'perlu tingkatkan lagi dan jangan patah semangat'),
(11, 1, 'Semester 2', '2026-12-01', 33.00, 138.00, 'agama', 'BSH', 'sudah baik dan perlu ditingkatkan', 'perlu tingkatkan lagi dan jangan patah semangat'),
(12, 1, 'Semester 2', '2026-10-01', 33.00, 138.00, 'kognitif', 'BSH', 'terus tingkatkan', 'perlu tingkatkan lagi dan jangan patah semangat'),
(13, 1, 'Semester 2', '2026-10-01', 33.00, 138.00, 'motorik', 'BSH', 'terus tingkatkan', 'perlu tingkatkan lagi dan jangan patah semangat'),
(14, 1, 'Semester 2', '2026-10-01', 33.00, 138.00, 'sosial emosional', 'BSH', 'terus tingkatkan', 'perlu tingkatkan lagi dan jangan patah semangat'),
(15, 1, 'Semester 2', '2026-10-01', 33.00, 138.00, 'agama', 'BSH', 'terus tingkatkan', 'perlu tingkatkan lagi dan jangan patah semangat'),
(16, 1, 'Semester 2', '2026-12-01', 33.00, 138.00, 'bahasa', 'BSH', 'sudah baik', 'baik'),
(17, 1, 'Semester 2', '2026-12-01', 33.00, 138.00, 'seni', 'BSH', 'baikk', 'baik');

-- --------------------------------------------------------

--
-- Table structure for table `laporan_semester_foto`
--

CREATE TABLE `laporan_semester_foto` (
  `id_foto` int(11) NOT NULL,
  `id_siswa` int(11) NOT NULL,
  `semester` enum('Semester 1','Semester 2') NOT NULL,
  `tahun` int(11) NOT NULL,
  `aspek_perkembangan` varchar(50) NOT NULL,
  `nama_file` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `laporan_semester_foto`
--

INSERT INTO `laporan_semester_foto` (`id_foto`, `id_siswa`, `semester`, `tahun`, `aspek_perkembangan`, `nama_file`, `created_at`) VALUES
(1, 1, 'Semester 2', 2026, 'kognitif', 'sem_1_kognitif_8a031f28daec.jpg', '2026-12-14 13:39:53'),
(2, 1, 'Semester 2', 2026, 'motorik', 'sem_1_motorik_cbadcc57ef91.jpg', '2026-12-14 13:42:51'),
(3, 1, 'Semester 2', 2026, 'sosial emosional', 'sem_1_sosial_emosional_f21f530396a3.jpg', '2026-12-14 13:42:51'),
(4, 1, 'Semester 2', 2026, 'agama', 'sem_1_agama_c5b0d3affb1f.jpg', '2026-12-14 13:42:51'),
(7, 1, 'Semester 2', 2026, 'seni', 'sem_1_seni_cd5d695c539b.jpg', '2026-12-15 00:38:14'),
(8, 1, 'Semester 2', 2026, 'bahasa', 'sem_1_bahasa_bdafdda7d297.jpg', '2026-12-15 00:38:14');

-- --------------------------------------------------------

--
-- Table structure for table `log_reminder_whatsapp`
--

CREATE TABLE `log_reminder_whatsapp` (
  `id_log` int(11) NOT NULL,
  `id_ortu` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `status` enum('pending','terkirim','gagal') NOT NULL DEFAULT 'pending',
  `pesan_error` text DEFAULT NULL,
  `waktu_kirim` datetime DEFAULT NULL,
  `dibuat_pada` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `log_reminder_whatsapp`
--

INSERT INTO `log_reminder_whatsapp` (`id_log`, `id_ortu`, `tanggal`, `status`, `pesan_error`, `waktu_kirim`, `dibuat_pada`) VALUES
(1, 1, '2026-11-24', 'terkirim', NULL, '2026-11-24 23:41:34', '2026-11-24 16:41:31'),
(2, 2, '2026-11-24', 'terkirim', NULL, '2026-11-24 23:41:36', '2026-11-24 16:41:34'),
(7, 1, '2026-11-27', 'gagal', 'Koneksi Fonnte gagal: Connection timed out after 15013 milliseconds', NULL, '2026-11-26 23:30:02'),
(8, 2, '2026-11-27', 'gagal', 'Koneksi Fonnte gagal: Connection timed out after 15018 milliseconds', NULL, '2026-11-26 23:30:17'),
(9, 1, '2026-12-06', 'terkirim', NULL, '2026-12-06 06:30:04', '2026-12-05 23:30:02'),
(10, 2, '2026-12-06', 'terkirim', NULL, '2026-12-06 06:30:06', '2026-12-05 23:30:05'),
(11, 3, '2026-12-06', 'terkirim', NULL, '2026-12-06 06:30:08', '2026-12-05 23:30:07'),
(12, 1, '2026-12-09', 'terkirim', NULL, '2026-12-09 21:29:56', '2026-12-09 14:29:55'),
(13, 2, '2026-12-09', 'terkirim', NULL, '2026-12-09 21:29:56', '2026-12-09 14:29:56'),
(14, 3, '2026-12-09', 'terkirim', NULL, '2026-12-09 21:29:56', '2026-12-09 14:29:56'),
(15, 4, '2026-12-09', 'terkirim', NULL, '2026-12-09 21:29:56', '2026-12-09 14:29:56'),
(16, 1, '2026-12-10', 'terkirim', NULL, '2026-12-10 07:07:51', '2026-12-10 00:07:50'),
(17, 2, '2026-12-10', 'terkirim', NULL, '2026-12-10 07:07:51', '2026-12-10 00:07:51'),
(18, 3, '2026-12-10', 'terkirim', NULL, '2026-12-10 07:07:51', '2026-12-10 00:07:51'),
(19, 4, '2026-12-10', 'terkirim', NULL, '2026-12-10 07:07:51', '2026-12-10 00:07:51'),
(20, 1, '2026-12-13', 'terkirim', NULL, '2026-12-13 12:00:50', '2026-12-13 05:00:46'),
(21, 2, '2026-12-13', 'terkirim', NULL, '2026-12-13 12:00:50', '2026-12-13 05:00:50'),
(22, 3, '2026-12-13', 'terkirim', NULL, '2026-12-13 12:00:50', '2026-12-13 05:00:50'),
(23, 4, '2026-12-13', 'terkirim', NULL, '2026-12-13 12:00:51', '2026-12-13 05:00:50'),
(24, 1, '2026-12-15', 'gagal', 'Fonnte menolak pengiriman: {\"reason\":\"request invalid on disconnected device\",\"requestid\":1177187732,\"status\":false}', NULL, '2026-12-15 01:10:13'),
(25, 2, '2026-12-15', 'gagal', 'Fonnte menolak pengiriman: {\"reason\":\"request invalid on disconnected device\",\"requestid\":1177187786,\"status\":false}', NULL, '2026-12-15 01:10:14'),
(26, 3, '2026-12-15', 'gagal', 'Fonnte menolak pengiriman: {\"reason\":\"request invalid on disconnected device\",\"requestid\":1177187802,\"status\":false}', NULL, '2026-12-15 01:10:15'),
(27, 4, '2026-12-15', 'gagal', 'Fonnte menolak pengiriman: {\"reason\":\"request invalid on disconnected device\",\"requestid\":1177187819,\"status\":false}', NULL, '2026-12-15 01:10:15');

-- --------------------------------------------------------

--
-- Table structure for table `log_uji_whatsapp`
--

CREATE TABLE `log_uji_whatsapp` (
  `id` int(11) NOT NULL,
  `id_ortu` int(11) NOT NULL,
  `nomor_tujuan` varchar(20) NOT NULL,
  `status` enum('pending','terkirim','gagal') NOT NULL DEFAULT 'pending',
  `pesan_error` text DEFAULT NULL,
  `waktu_kirim` datetime DEFAULT NULL,
  `dibuat_pada` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `log_uji_whatsapp`
--

INSERT INTO `log_uji_whatsapp` (`id`, `id_ortu`, `nomor_tujuan`, `status`, `pesan_error`, `waktu_kirim`, `dibuat_pada`) VALUES
(1, 2, '6281215860570', 'terkirim', NULL, '2026-12-03 23:30:40', '2026-12-03 16:30:37');

-- --------------------------------------------------------

--
-- Table structure for table `orang_tua`
--

CREATE TABLE `orang_tua` (
  `id_ortu` int(11) NOT NULL,
  `id_user` int(11) DEFAULT NULL,
  `nama_ortu` varchar(100) DEFAULT NULL,
  `jenis_kelamin` enum('L','P') NOT NULL,
  `nik` char(20) DEFAULT NULL,
  `pekerjaan` varchar(50) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `no_hp` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orang_tua`
--

INSERT INTO `orang_tua` (`id_ortu`, `id_user`, `nama_ortu`, `jenis_kelamin`, `nik`, `pekerjaan`, `alamat`, `no_hp`) VALUES
(1, 3, 'Budi Santoso', 'L', '6388877789999999', 'Karyawan', 'Jl. Mawar No 102', '081298765432'),
(2, 7, 'paimon', 'L', '3307092811980003', 'Karyawan', 'Jl. Mawar No 102', '081215860570'),
(3, 6, 'Lina Nurhaliza', 'P', '1122334412321433', 'Karyawan MBG', 'Mendolo RT02/RW03, Bumireso, Wonosobo, Jawa Tengah, Indonesia', '0876543112098'),
(4, NULL, 'tono', 'L', '6556656666477777', 'Karyawan', 'Mirombo', '081559909229');

-- --------------------------------------------------------

--
-- Table structure for table `parenting`
--

CREATE TABLE `parenting` (
  `id_parenting` int(11) NOT NULL,
  `judul` varchar(50) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `nama_penulis` varchar(50) DEFAULT NULL,
  `kategori` enum('Pendidikan','Psikologi','Kesehatan','Aktivitas','Teknologi') DEFAULT NULL,
  `sumber_link` varchar(100) DEFAULT NULL,
  `tanggal_post` date DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `status` enum('draft','published','archived') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `parenting`
--

INSERT INTO `parenting` (`id_parenting`, `judul`, `deskripsi`, `nama_penulis`, `kategori`, `sumber_link`, `tanggal_post`, `foto`, `status`) VALUES
(1, 'Kreativitas bareng anak', 'kreativitas bareng anak dirumah', 'Dr. Mia', 'Aktivitas', 'https://www.instagram.com/reel/DbmiyY1vLCL/?cplk=MTEyNGI1MnZybTltNA==', '2026-11-08', '1d430bea0706dc2e8ce11b20cdf5541b.jpg', 'published');

-- --------------------------------------------------------

--
-- Table structure for table `pengaturan_fitur`
--

CREATE TABLE `pengaturan_fitur` (
  `id_pengaturan` int(11) NOT NULL,
  `nama_fitur` varchar(100) NOT NULL,
  `status_aktif` tinyint(1) NOT NULL DEFAULT 0,
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pengaturan_fitur`
--

INSERT INTO `pengaturan_fitur` (`id_pengaturan`, `nama_fitur`, `status_aktif`, `updated_at`) VALUES
(1, 'ramadan', 1, '2026-11-22 17:39:30');

-- --------------------------------------------------------

--
-- Table structure for table `pengaturan_whatsapp`
--

CREATE TABLE `pengaturan_whatsapp` (
  `id` int(11) NOT NULL,
  `jam_kirim` time NOT NULL DEFAULT '06:30:00',
  `status_aktif` tinyint(1) NOT NULL DEFAULT 0,
  `tanggal_terakhir_dijalankan` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pengaturan_whatsapp`
--

INSERT INTO `pengaturan_whatsapp` (`id`, `jam_kirim`, `status_aktif`, `tanggal_terakhir_dijalankan`, `created_at`, `updated_at`) VALUES
(1, '06:30:00', 1, '2026-12-15', '2026-12-03 15:48:51', '2026-12-15 01:10:15');

-- --------------------------------------------------------

--
-- Table structure for table `siswa`
--

CREATE TABLE `siswa` (
  `id_siswa` int(11) NOT NULL,
  `id_ortu` int(11) DEFAULT NULL,
  `nama_siswa` varchar(100) DEFAULT NULL,
  `nis` char(20) DEFAULT NULL,
  `tempat_lahir` varchar(100) DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `jenis_kelamin` enum('Laki-laki','Perempuan') DEFAULT NULL,
  `tahun_masuk` smallint(6) DEFAULT NULL,
  `status_siswa` enum('Aktif','Lulus') NOT NULL DEFAULT 'Aktif',
  `tahun_lulus` smallint(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `siswa`
--

INSERT INTO `siswa` (`id_siswa`, `id_ortu`, `nama_siswa`, `nis`, `tempat_lahir`, `tanggal_lahir`, `jenis_kelamin`, `tahun_masuk`, `status_siswa`, `tahun_lulus`) VALUES
(1, 1, 'Raditya', '22143', 'wonosobo', '2023-08-06', 'Laki-laki', NULL, 'Aktif', NULL),
(2, 2, 'listiyanti', '123344', 'wonosobo', '2026-11-23', 'Perempuan', NULL, 'Aktif', NULL),
(3, 3, 'karman sudjati', '22156', 'Wonosobo', '2023-08-29', 'Laki-laki', NULL, 'Aktif', NULL),
(4, 4, 'rere', '8877', 'wonosobo', '2023-06-08', 'Perempuan', 2026, 'Aktif', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','guru','orang_tua') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `username`, `email`, `password`, `role`) VALUES
(1, 'admin', 'admin@paud.com', '$2y$10$MfLMBliGj8TKPVCZ6Be5fuf//hp4g2aFOaSCDOUVHCwWrcPy9Gfde', 'admin'),
(2, 'guru1', 'guru@paud.com', '$2y$10$Cso9m9OcSyXIbLX09QZAjOqbwpRafb4Z1UisWqu8jt/iaZi5lBXVa', 'guru'),
(3, 'ortu1', 'ortu@paud.com', '$2y$10$6opv8axrUAf.xY12wB2g/eTTPfwiVYh8eqzz/49m8sSfl7I/4mrL6', 'orang_tua'),
(6, 'ortu2', 'ortu2@app.com', '$2y$10$aSw.L.uf9ILNNeGGK.6WQ.84GsvAJUfuD/muzSXvhwvqeqLeQTKP6', 'orang_tua'),
(7, 'paimon', 'paimon@paud.com', '$2y$10$ahp99TFY1mF1JCAl1bxUV.dr0BgTua.CfeUqCV.pJZczX/5jsiIf.', 'orang_tua');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `absensi`
--
ALTER TABLE `absensi`
  ADD PRIMARY KEY (`id_absensi`),
  ADD KEY `id_siswa` (`id_siswa`);

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id_admin`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `guru`
--
ALTER TABLE `guru`
  ADD PRIMARY KEY (`id_guru`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `jurnal_harian`
--
ALTER TABLE `jurnal_harian`
  ADD PRIMARY KEY (`id_jurnal`),
  ADD KEY `id_siswa` (`id_siswa`);

--
-- Indexes for table `kegiatan_foto`
--
ALTER TABLE `kegiatan_foto`
  ADD PRIMARY KEY (`id_foto`),
  ADD KEY `idx_kegiatan_foto` (`id_kegiatan`);

--
-- Indexes for table `kegiatan_pembelajaran`
--
ALTER TABLE `kegiatan_pembelajaran`
  ADD PRIMARY KEY (`id_kegiatan`),
  ADD KEY `id_guru` (`id_guru`);

--
-- Indexes for table `laporan_perkembangan`
--
ALTER TABLE `laporan_perkembangan`
  ADD PRIMARY KEY (`id_laporan`),
  ADD KEY `id_siswa` (`id_siswa`);

--
-- Indexes for table `laporan_semester_foto`
--
ALTER TABLE `laporan_semester_foto`
  ADD PRIMARY KEY (`id_foto`),
  ADD KEY `idx_lsf_siswa_periode` (`id_siswa`,`semester`,`tahun`,`aspek_perkembangan`);

--
-- Indexes for table `log_reminder_whatsapp`
--
ALTER TABLE `log_reminder_whatsapp`
  ADD PRIMARY KEY (`id_log`),
  ADD UNIQUE KEY `unique_reminder_ortu_tanggal` (`id_ortu`,`tanggal`);

--
-- Indexes for table `log_uji_whatsapp`
--
ALTER TABLE `log_uji_whatsapp`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_log_uji_ortu` (`id_ortu`);

--
-- Indexes for table `orang_tua`
--
ALTER TABLE `orang_tua`
  ADD PRIMARY KEY (`id_ortu`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `parenting`
--
ALTER TABLE `parenting`
  ADD PRIMARY KEY (`id_parenting`);

--
-- Indexes for table `pengaturan_fitur`
--
ALTER TABLE `pengaturan_fitur`
  ADD PRIMARY KEY (`id_pengaturan`),
  ADD UNIQUE KEY `nama_fitur` (`nama_fitur`);

--
-- Indexes for table `pengaturan_whatsapp`
--
ALTER TABLE `pengaturan_whatsapp`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `siswa`
--
ALTER TABLE `siswa`
  ADD PRIMARY KEY (`id_siswa`),
  ADD UNIQUE KEY `uk_siswa_nis` (`nis`),
  ADD KEY `id_ortu` (`id_ortu`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `absensi`
--
ALTER TABLE `absensi`
  MODIFY `id_absensi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id_admin` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `guru`
--
ALTER TABLE `guru`
  MODIFY `id_guru` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `jurnal_harian`
--
ALTER TABLE `jurnal_harian`
  MODIFY `id_jurnal` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `kegiatan_foto`
--
ALTER TABLE `kegiatan_foto`
  MODIFY `id_foto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `kegiatan_pembelajaran`
--
ALTER TABLE `kegiatan_pembelajaran`
  MODIFY `id_kegiatan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `laporan_perkembangan`
--
ALTER TABLE `laporan_perkembangan`
  MODIFY `id_laporan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `laporan_semester_foto`
--
ALTER TABLE `laporan_semester_foto`
  MODIFY `id_foto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `log_reminder_whatsapp`
--
ALTER TABLE `log_reminder_whatsapp`
  MODIFY `id_log` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `log_uji_whatsapp`
--
ALTER TABLE `log_uji_whatsapp`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `orang_tua`
--
ALTER TABLE `orang_tua`
  MODIFY `id_ortu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `parenting`
--
ALTER TABLE `parenting`
  MODIFY `id_parenting` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pengaturan_fitur`
--
ALTER TABLE `pengaturan_fitur`
  MODIFY `id_pengaturan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `pengaturan_whatsapp`
--
ALTER TABLE `pengaturan_whatsapp`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `siswa`
--
ALTER TABLE `siswa`
  MODIFY `id_siswa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `absensi`
--
ALTER TABLE `absensi`
  ADD CONSTRAINT `absensi_ibfk_1` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id_siswa`);

--
-- Constraints for table `admin`
--
ALTER TABLE `admin`
  ADD CONSTRAINT `admin_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`);

--
-- Constraints for table `guru`
--
ALTER TABLE `guru`
  ADD CONSTRAINT `guru_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`);

--
-- Constraints for table `jurnal_harian`
--
ALTER TABLE `jurnal_harian`
  ADD CONSTRAINT `jurnal_harian_ibfk_1` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id_siswa`);

--
-- Constraints for table `kegiatan_foto`
--
ALTER TABLE `kegiatan_foto`
  ADD CONSTRAINT `fk_kegiatan_foto_kegiatan` FOREIGN KEY (`id_kegiatan`) REFERENCES `kegiatan_pembelajaran` (`id_kegiatan`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `kegiatan_pembelajaran`
--
ALTER TABLE `kegiatan_pembelajaran`
  ADD CONSTRAINT `kegiatan_pembelajaran_ibfk_1` FOREIGN KEY (`id_guru`) REFERENCES `guru` (`id_guru`);

--
-- Constraints for table `laporan_perkembangan`
--
ALTER TABLE `laporan_perkembangan`
  ADD CONSTRAINT `laporan_perkembangan_ibfk_1` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id_siswa`);

--
-- Constraints for table `laporan_semester_foto`
--
ALTER TABLE `laporan_semester_foto`
  ADD CONSTRAINT `fk_lsf_siswa` FOREIGN KEY (`id_siswa`) REFERENCES `siswa` (`id_siswa`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `log_reminder_whatsapp`
--
ALTER TABLE `log_reminder_whatsapp`
  ADD CONSTRAINT `fk_reminder_ortu` FOREIGN KEY (`id_ortu`) REFERENCES `orang_tua` (`id_ortu`) ON DELETE CASCADE;

--
-- Constraints for table `log_uji_whatsapp`
--
ALTER TABLE `log_uji_whatsapp`
  ADD CONSTRAINT `fk_log_uji_ortu` FOREIGN KEY (`id_ortu`) REFERENCES `orang_tua` (`id_ortu`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `orang_tua`
--
ALTER TABLE `orang_tua`
  ADD CONSTRAINT `orang_tua_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`);

--
-- Constraints for table `siswa`
--
ALTER TABLE `siswa`
  ADD CONSTRAINT `siswa_ibfk_1` FOREIGN KEY (`id_ortu`) REFERENCES `orang_tua` (`id_ortu`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
