-- ========================================================
-- SMART-RT MySQL Database Dump
-- Compatible with phpMyAdmin, MySQL 5.7+, MariaDB 10.4+
-- Generated on: 2026-11-12 12:22:29
-- ========================================================

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

CREATE DATABASE IF NOT EXISTS `smart_rt` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `smart_rt`;

-- --------------------------------------------------------
-- Table structure for table `cache`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `cache`;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` longtext NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Table structure for table `cache_locks`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Table structure for table `committee_members`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `committee_members`;
CREATE TABLE `committee_members` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `committee_period_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `position` varchar(255) NOT NULL,
  `category` varchar(255) NOT NULL DEFAULT 'member',
  `phone` varchar(255) NULL DEFAULT NULL,
  `email` varchar(255) NULL DEFAULT NULL,
  `photo_path` varchar(255) NULL DEFAULT NULL,
  `description` text NULL DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `committee_members_is_active_index` (`is_active`),
  KEY `committee_members_category_index` (`category`),
  KEY `committee_members_committee_period_id_sort_order_index` (`committee_period_id`, `sort_order`),
  CONSTRAINT `fk_committee_members_committee_period_id` FOREIGN KEY (`committee_period_id`) REFERENCES `committee_periods` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `committee_members`
INSERT INTO `committee_members` (`id`, `committee_period_id`, `name`, `position`, `category`, `phone`, `email`, `photo_path`, `description`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES (8, 2, 'Budi Santoso', 'Ketua RT 004', 'core', '08128149448', 'ketua.rt004@smart-rt.test', NULL, 'Bertanggung jawab memimpin dan mengoordinasikan seluruh kegiatan RT 004.', 1, 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `committee_members` (`id`, `committee_period_id`, `name`, `position`, `category`, `phone`, `email`, `photo_path`, `description`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES (9, 2, 'Siti Rahmawati', 'Sekretaris RT', 'core', '081298765432', 'sekretaris.rt004@smart-rt.test', NULL, 'Mengelola persuratan, administrasi kependudukan, dan data warga.', 2, 1, '2026-11-12 12:18:33', '2026-11-12 12:18:33');
INSERT INTO `committee_members` (`id`, `committee_period_id`, `name`, `position`, `category`, `phone`, `email`, `photo_path`, `description`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES (10, 2, 'Dewi Lestari', 'Bendahara RT', 'core', '081298765433', 'bendahara.rt004@smart-rt.test', NULL, 'Mengelola keuangan kas RT, penagihan iuran warga, dan pembukuan kas.', 3, 1, '2026-11-12 12:18:33', '2026-11-12 12:18:33');
INSERT INTO `committee_members` (`id`, `committee_period_id`, `name`, `position`, `category`, `phone`, `email`, `photo_path`, `description`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES (11, 2, 'Agus Setiawan', 'Seksi Keamanan & Ketertiban', 'division', '081298765434', 'keamanan.rt004@smart-rt.test', NULL, 'Mengkoordinir petugas satpam, jadwal ronda malam, dan keamanan lingkungan.', 4, 1, '2026-11-12 12:18:33', '2026-11-12 12:18:33');
INSERT INTO `committee_members` (`id`, `committee_period_id`, `name`, `position`, `category`, `phone`, `email`, `photo_path`, `description`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES (12, 2, 'Fajar Nugroho', 'Seksi Kebersihan & Lingkungan Hidup', 'division', '081298765435', 'kebersihan.rt004@smart-rt.test', NULL, 'Mengawasi jadwal pembuangan sampah warga dan menginisiasi kerja bakti.', 5, 1, '2026-11-12 12:18:33', '2026-11-12 12:18:33');
INSERT INTO `committee_members` (`id`, `committee_period_id`, `name`, `position`, `category`, `phone`, `email`, `photo_path`, `description`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES (13, 2, 'Hendra Wijaya', 'Seksi Pembangunan & Fasilitas', 'division', '081298765436', 'sarana.rt004@smart-rt.test', NULL, 'Pemeliharaan lampu penerangan jalan (PJU), saluran got, dan balai warga.', 6, 1, '2026-11-12 12:18:33', '2026-11-12 12:18:33');
INSERT INTO `committee_members` (`id`, `committee_period_id`, `name`, `position`, `category`, `phone`, `email`, `photo_path`, `description`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES (14, 2, 'Rian Pratama', 'Seksi Kepemudaan & Olahraga', 'member', '081298765437', 'pemuda.rt004@smart-rt.test', NULL, 'Mengoordinir kegiatan karang taruna, turnamen voli, dan perayaan 17 Agustus.', 7, 1, '2026-11-12 12:18:33', '2026-11-12 12:18:33');

-- --------------------------------------------------------
-- Table structure for table `committee_periods`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `committee_periods`;
CREATE TABLE `committee_periods` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `start_year` int(11) NULL DEFAULT NULL,
  `end_year` int(11) NULL DEFAULT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'draft',
  `is_active` tinyint(1) NOT NULL DEFAULT '0',
  `description` text NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `committee_periods_is_active_index` (`is_active`),
  KEY `committee_periods_status_index` (`status`),
  KEY `committee_periods_start_year_end_year_index` (`start_year`, `end_year`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `committee_periods`
INSERT INTO `committee_periods` (`id`, `name`, `start_year`, `end_year`, `status`, `is_active`, `description`, `created_at`, `updated_at`) VALUES (2, 'Periode 2024 - 2027', 2024, 2027, 'active', 1, 'Susunan Pengurus Rukun Tetangga (RT) 004 / RW 005 Kelurahan Bahagia Masa Bakti 2024-2027.', '2026-11-12 12:18:32', '2026-11-12 12:18:32');

-- --------------------------------------------------------
-- Table structure for table `dokumen_files`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `dokumen_files`;
CREATE TABLE `dokumen_files` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `dokumen_id` bigint(20) UNSIGNED NOT NULL,
  `original_name` varchar(255) NOT NULL,
  `path` varchar(255) NOT NULL,
  `mime_type` varchar(255) NULL DEFAULT NULL,
  `size` int(11) NOT NULL DEFAULT '0',
  `file_type` varchar(255) NOT NULL DEFAULT 'main_file',
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `category` varchar(255) NOT NULL DEFAULT 'main',
  `stored_name` varchar(255) NULL DEFAULT NULL,
  `stored_path` varchar(255) NULL DEFAULT NULL,
  `extension` varchar(255) NULL DEFAULT NULL,
  `is_downloadable` tinyint(1) NOT NULL DEFAULT '1',
  `sort_order` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `dokumen_files_category_index` (`category`),
  KEY `dokumen_files_file_type_index` (`file_type`),
  KEY `dokumen_files_dokumen_id_index` (`dokumen_id`),
  CONSTRAINT `fk_dokumen_files_dokumen_id` FOREIGN KEY (`dokumen_id`) REFERENCES `dokumens` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `dokumen_files`
INSERT INTO `dokumen_files` (`id`, `dokumen_id`, `original_name`, `path`, `mime_type`, `size`, `file_type`, `created_at`, `updated_at`, `category`, `stored_name`, `stored_path`, `extension`, `is_downloadable`, `sort_order`) VALUES (4, 4, 'sk_pengurus_rt_004.pdf', 'dokumen-rt/sk_pengurus_rt_004.pdf', 'application/pdf', 102400, 'main_file', '2026-11-12 12:18:32', '2026-11-12 12:18:32', 'main', NULL, NULL, NULL, 1, 0);
INSERT INTO `dokumen_files` (`id`, `dokumen_id`, `original_name`, `path`, `mime_type`, `size`, `file_type`, `created_at`, `updated_at`, `category`, `stored_name`, `stored_path`, `extension`, `is_downloadable`, `sort_order`) VALUES (5, 5, 'laporan_keuangan_mei_2026.pdf', 'dokumen-rt/laporan_keuangan_mei_2026.pdf', 'application/pdf', 102400, 'main_file', '2026-11-12 12:18:32', '2026-11-12 12:18:32', 'main', NULL, NULL, NULL, 1, 0);
INSERT INTO `dokumen_files` (`id`, `dokumen_id`, `original_name`, `path`, `mime_type`, `size`, `file_type`, `created_at`, `updated_at`, `category`, `stored_name`, `stored_path`, `extension`, `is_downloadable`, `sort_order`) VALUES (6, 6, 'formulir_warga_baru.pdf', 'dokumen-rt/formulir_warga_baru.pdf', 'application/pdf', 102400, 'main_file', '2026-11-12 12:18:32', '2026-11-12 12:18:32', 'main', NULL, NULL, NULL, 1, 0);

-- --------------------------------------------------------
-- Table structure for table `dokumens`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `dokumens`;
CREATE TABLE `dokumens` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `judul` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `deskripsi` text NULL DEFAULT NULL,
  `kategori` varchar(255) NOT NULL,
  `tipe` varchar(255) NOT NULL DEFAULT 'manual_upload',
  `visibility` varchar(255) NOT NULL DEFAULT 'admin',
  `status` varchar(50) NOT NULL DEFAULT 'draft',
  `periode_bulan` int(11) NULL DEFAULT NULL,
  `periode_tahun` int(11) NULL DEFAULT NULL,
  `published_at` datetime NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `dokumens_published_at_index` (`published_at`),
  KEY `dokumens_status_index` (`status`),
  KEY `dokumens_visibility_index` (`visibility`),
  KEY `dokumens_tipe_index` (`tipe`),
  KEY `dokumens_kategori_index` (`kategori`),
  UNIQUE KEY `dokumens_slug_unique` (`slug`),
  KEY `dokumens_periode_tahun_periode_bulan_index` (`periode_tahun`, `periode_bulan`),
  KEY `dokumens_kategori_tipe_index` (`kategori`, `tipe`),
  KEY `dokumens_status_visibility_index` (`status`, `visibility`),
  CONSTRAINT `fk_dokumens_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION,
  CONSTRAINT `fk_dokumens_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `dokumens`
INSERT INTO `dokumens` (`id`, `judul`, `slug`, `deskripsi`, `kategori`, `tipe`, `visibility`, `status`, `periode_bulan`, `periode_tahun`, `published_at`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES (4, 'Surat Keputusan Susunan Pengurus RT 004 Periode 2024-2027', 'sk-susunan-pengurus-rt-004-periode-2024-2027', 'Dokumen resmi penetapan susunan pengurus Rukun Tetangga (RT) 004 RW 005 Kelurahan Bahagia.', 'Struktur Pengurus', 'manual_upload', 'publik', 'published', 6, 2026, '2026-10-23 12:18:32', 1, NULL, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `dokumens` (`id`, `judul`, `slug`, `deskripsi`, `kategori`, `tipe`, `visibility`, `status`, `periode_bulan`, `periode_tahun`, `published_at`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES (5, 'Laporan Pertanggungjawaban Keuangan RT 004 Bulan Mei 2026', 'laporan-pertanggungjawaban-keuangan-rt-004-bulan-mei-2026', 'Laporan kas RT terperinci mencakup pemasukan dari iuran warga dan pengeluaran operasional RT sepanjang Mei 2026.', 'Laporan Keuangan', 'manual_upload', 'publik', 'published', 5, 2026, '2026-11-02 12:18:32', 1, NULL, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `dokumens` (`id`, `judul`, `slug`, `deskripsi`, `kategori`, `tipe`, `visibility`, `status`, `periode_bulan`, `periode_tahun`, `published_at`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES (6, 'Formulir Pelaporan Warga Baru RT 004', 'formulir-pelaporan-warga-baru-rt-004', 'Formulir kosong yang wajib diisi oleh warga baru yang pindah masuk ke lingkungan RT 004.', 'Formulir', 'form_template', 'publik', 'published', NULL, NULL, '2026-10-28 12:18:32', 1, NULL, '2026-11-12 12:18:32', '2026-11-12 12:18:32');

-- --------------------------------------------------------
-- Table structure for table `emergency_contacts`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `emergency_contacts`;
CREATE TABLE `emergency_contacts` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `role` varchar(50) NULL DEFAULT NULL,
  `description` varchar(255) NULL DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `emergency_contacts`
INSERT INTO `emergency_contacts` (`id`, `name`, `phone`, `role`, `description`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES (6, 'Pos Keamanan / Satpam RT 004', '08128149448', 'Keamanan Lingkungan', 'Standby 24 Jam di Pos Satpam Utama RT 004 RW 005', 1, 1, '2026-11-12 12:18:33', '2026-11-12 12:18:33');
INSERT INTO `emergency_contacts` (`id`, `name`, `phone`, `role`, `description`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES (7, 'Puskesmas Kelurahan Bahagia', '02189123456', 'Layanan Kesehatan', 'Puskesmas Pembantu Kelurahan Bahagia Babelan', 2, 1, '2026-11-12 12:18:33', '2026-11-12 12:18:33');
INSERT INTO `emergency_contacts` (`id`, `name`, `phone`, `role`, `description`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES (8, 'Polsek Babelan', '02189110110', 'Kepolisian Resor', 'Kantor Polsek Babelan, Bekasi Kabupaten', 3, 1, '2026-11-12 12:18:33', '2026-11-12 12:18:33');
INSERT INTO `emergency_contacts` (`id`, `name`, `phone`, `role`, `description`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES (9, 'Pemadam Kebakaran Sektor Babelan', '02189123113', 'Pemadam Kebakaran', 'Pos Damkar Wilayah Babelan & Tarumajaya', 4, 1, '2026-11-12 12:18:33', '2026-11-12 12:18:33');
INSERT INTO `emergency_contacts` (`id`, `name`, `phone`, `role`, `description`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES (10, 'Gangguan Listrik PLN Bekasi', '123', 'Layanan Darurat PLN', 'Call Center PLN 123 (Area Bekasi)', 5, 1, '2026-11-12 12:18:33', '2026-11-12 12:18:33');

-- --------------------------------------------------------
-- Table structure for table `failed_jobs`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Table structure for table `finance_transactions`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `finance_transactions`;
CREATE TABLE `finance_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `tipe` varchar(255) NOT NULL,
  `kategori` varchar(255) NOT NULL,
  `jumlah` decimal(15,2) NOT NULL,
  `deskripsi` text NOT NULL,
  `tanggal` date NOT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'Berhasil',
  `created_by` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_finance_transactions_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `finance_transactions`
INSERT INTO `finance_transactions` (`id`, `tipe`, `kategori`, `jumlah`, `deskripsi`, `tanggal`, `status`, `created_by`, `created_at`, `updated_at`) VALUES (25, 'pemasukan', 'Iuran', 55000, 'Pembayaran Iuran Warga - Rumah No. 01 (Ahmad Subarjo)', '2026-10-05 00:00:00', 'Berhasil', 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `finance_transactions` (`id`, `tipe`, `kategori`, `jumlah`, `deskripsi`, `tanggal`, `status`, `created_by`, `created_at`, `updated_at`) VALUES (26, 'pemasukan', 'Iuran', 55000, 'Pembayaran Iuran Warga - Rumah No. 01 (Ahmad Subarjo)', '2026-11-11 00:00:00', 'Berhasil', 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `finance_transactions` (`id`, `tipe`, `kategori`, `jumlah`, `deskripsi`, `tanggal`, `status`, `created_by`, `created_at`, `updated_at`) VALUES (27, 'pemasukan', 'Iuran', 55000, 'Pembayaran Iuran Warga - Rumah No. 02 (Budi Hartono)', '2026-10-11 00:00:00', 'Berhasil', 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `finance_transactions` (`id`, `tipe`, `kategori`, `jumlah`, `deskripsi`, `tanggal`, `status`, `created_by`, `created_at`, `updated_at`) VALUES (28, 'pemasukan', 'Iuran', 55000, 'Pembayaran Iuran Warga - Rumah No. 02 (Budi Hartono)', '2026-11-04 00:00:00', 'Berhasil', 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `finance_transactions` (`id`, `tipe`, `kategori`, `jumlah`, `deskripsi`, `tanggal`, `status`, `created_by`, `created_at`, `updated_at`) VALUES (29, 'pemasukan', 'Iuran', 55000, 'Pembayaran Iuran Warga - Rumah No. 03 (Hendra Wijaya)', '2026-10-04 00:00:00', 'Berhasil', 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `finance_transactions` (`id`, `tipe`, `kategori`, `jumlah`, `deskripsi`, `tanggal`, `status`, `created_by`, `created_at`, `updated_at`) VALUES (30, 'pemasukan', 'Iuran', 55000, 'Pembayaran Iuran Warga - Rumah No. 03 (Hendra Wijaya)', '2026-11-02 00:00:00', 'Berhasil', 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `finance_transactions` (`id`, `tipe`, `kategori`, `jumlah`, `deskripsi`, `tanggal`, `status`, `created_by`, `created_at`, `updated_at`) VALUES (31, 'pemasukan', 'Iuran', 55000, 'Pembayaran Iuran Warga - Rumah No. 04 (Joko Prasetyo)', '2026-10-08 00:00:00', 'Berhasil', 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `finance_transactions` (`id`, `tipe`, `kategori`, `jumlah`, `deskripsi`, `tanggal`, `status`, `created_by`, `created_at`, `updated_at`) VALUES (32, 'pemasukan', 'Iuran', 55000, 'Pembayaran Iuran Warga - Rumah No. 04 (Joko Prasetyo)', '2026-11-03 00:00:00', 'Berhasil', 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `finance_transactions` (`id`, `tipe`, `kategori`, `jumlah`, `deskripsi`, `tanggal`, `status`, `created_by`, `created_at`, `updated_at`) VALUES (33, 'pemasukan', 'Iuran', 55000, 'Pembayaran Iuran Warga - Rumah No. 05 (Fajar Nugroho)', '2026-10-05 00:00:00', 'Berhasil', 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `finance_transactions` (`id`, `tipe`, `kategori`, `jumlah`, `deskripsi`, `tanggal`, `status`, `created_by`, `created_at`, `updated_at`) VALUES (34, 'pemasukan', 'Iuran', 55000, 'Pembayaran Iuran Warga - Rumah No. 05 (Fajar Nugroho)', '2026-11-03 00:00:00', 'Berhasil', 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `finance_transactions` (`id`, `tipe`, `kategori`, `jumlah`, `deskripsi`, `tanggal`, `status`, `created_by`, `created_at`, `updated_at`) VALUES (35, 'pemasukan', 'Iuran', 55000, 'Pembayaran Iuran Warga - Rumah No. 06 (Rian Hidayat)', '2026-10-03 00:00:00', 'Berhasil', 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `finance_transactions` (`id`, `tipe`, `kategori`, `jumlah`, `deskripsi`, `tanggal`, `status`, `created_by`, `created_at`, `updated_at`) VALUES (36, 'pemasukan', 'Iuran', 55000, 'Pembayaran Iuran Warga - Rumah No. 06 (Rian Hidayat)', '2026-11-05 00:00:00', 'Berhasil', 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `finance_transactions` (`id`, `tipe`, `kategori`, `jumlah`, `deskripsi`, `tanggal`, `status`, `created_by`, `created_at`, `updated_at`) VALUES (37, 'pemasukan', 'Iuran', 55000, 'Pembayaran Iuran Warga - Rumah No. 07 (Agus Saputra)', '2026-10-06 00:00:00', 'Berhasil', 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `finance_transactions` (`id`, `tipe`, `kategori`, `jumlah`, `deskripsi`, `tanggal`, `status`, `created_by`, `created_at`, `updated_at`) VALUES (38, 'pemasukan', 'Iuran', 55000, 'Pembayaran Iuran Warga - Rumah No. 07 (Agus Saputra)', '2026-11-10 00:00:00', 'Berhasil', 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `finance_transactions` (`id`, `tipe`, `kategori`, `jumlah`, `deskripsi`, `tanggal`, `status`, `created_by`, `created_at`, `updated_at`) VALUES (39, 'pemasukan', 'Iuran', 55000, 'Pembayaran Iuran Warga - Rumah No. 08 (Dedi Kurniawan)', '2026-10-02 00:00:00', 'Berhasil', 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `finance_transactions` (`id`, `tipe`, `kategori`, `jumlah`, `deskripsi`, `tanggal`, `status`, `created_by`, `created_at`, `updated_at`) VALUES (40, 'pemasukan', 'Iuran', 55000, 'Pembayaran Iuran Warga - Rumah No. 08 (Dedi Kurniawan)', '2026-11-05 00:00:00', 'Berhasil', 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `finance_transactions` (`id`, `tipe`, `kategori`, `jumlah`, `deskripsi`, `tanggal`, `status`, `created_by`, `created_at`, `updated_at`) VALUES (41, 'pemasukan', 'Iuran', 55000, 'Pembayaran Iuran Warga - Rumah No. 09 (Edi Susanto)', '2026-10-07 00:00:00', 'Berhasil', 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `finance_transactions` (`id`, `tipe`, `kategori`, `jumlah`, `deskripsi`, `tanggal`, `status`, `created_by`, `created_at`, `updated_at`) VALUES (42, 'pemasukan', 'Iuran', 55000, 'Pembayaran Iuran Warga - Rumah No. 09 (Edi Susanto)', '2026-11-04 00:00:00', 'Berhasil', 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `finance_transactions` (`id`, `tipe`, `kategori`, `jumlah`, `deskripsi`, `tanggal`, `status`, `created_by`, `created_at`, `updated_at`) VALUES (43, 'pemasukan', 'Iuran', 55000, 'Pembayaran Iuran Warga - Rumah No. 10 (Yusuf Maulana)', '2026-10-05 00:00:00', 'Berhasil', 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `finance_transactions` (`id`, `tipe`, `kategori`, `jumlah`, `deskripsi`, `tanggal`, `status`, `created_by`, `created_at`, `updated_at`) VALUES (44, 'pemasukan', 'Iuran', 55000, 'Pembayaran Iuran Warga - Rumah No. 10 (Yusuf Maulana)', '2026-11-02 00:00:00', 'Berhasil', 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `finance_transactions` (`id`, `tipe`, `kategori`, `jumlah`, `deskripsi`, `tanggal`, `status`, `created_by`, `created_at`, `updated_at`) VALUES (45, 'pengeluaran', 'Keamanan', 350000, 'Honor Petugas Keamanan Periode Mei 2026', '2026-10-29 00:00:00', 'Berhasil', 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `finance_transactions` (`id`, `tipe`, `kategori`, `jumlah`, `deskripsi`, `tanggal`, `status`, `created_by`, `created_at`, `updated_at`) VALUES (46, 'pengeluaran', 'Kebersihan', 300000, 'Biaya Pembuangan Sampah TPA Periode Mei 2026', '2026-10-29 00:00:00', 'Berhasil', 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `finance_transactions` (`id`, `tipe`, `kategori`, `jumlah`, `deskripsi`, `tanggal`, `status`, `created_by`, `created_at`, `updated_at`) VALUES (47, 'pengeluaran', 'Keamanan', 350000, 'Honor Petugas Keamanan Periode Juni 2026', '2026-11-26 00:00:00', 'Berhasil', 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `finance_transactions` (`id`, `tipe`, `kategori`, `jumlah`, `deskripsi`, `tanggal`, `status`, `created_by`, `created_at`, `updated_at`) VALUES (48, 'pengeluaran', 'Fasilitas', 120000, 'Pembelian Bohlam Lampu PJU Blok B yang Mati', '2026-11-05 00:00:00', 'Berhasil', 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');

-- --------------------------------------------------------
-- Table structure for table `hunians`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `hunians`;
CREATE TABLE `hunians` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `no_rumah` varchar(255) NOT NULL,
  `status_hunian` varchar(255) NOT NULL,
  `status_warga` varchar(255) NOT NULL,
  `kontak_penghuni` varchar(255) NULL DEFAULT NULL,
  `alamat_hunian` text NULL DEFAULT NULL,
  `pemilik_nama` varchar(255) NULL DEFAULT NULL,
  `pemilik_kontak` varchar(255) NULL DEFAULT NULL,
  `pemilik_alamat` text NULL DEFAULT NULL,
  `tanggal_mulai_menempati` date NULL DEFAULT NULL,
  `masa_kontrak_selesai` date NULL DEFAULT NULL,
  `nama_kos` varchar(255) NULL DEFAULT NULL,
  `nomor_kamar` varchar(255) NULL DEFAULT NULL,
  `catatan_hunian` text NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `hunians_no_rumah_unique` (`no_rumah`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `hunians`
INSERT INTO `hunians` (`id`, `no_rumah`, `status_hunian`, `status_warga`, `kontak_penghuni`, `alamat_hunian`, `pemilik_nama`, `pemilik_kontak`, `pemilik_alamat`, `tanggal_mulai_menempati`, `masa_kontrak_selesai`, `nama_kos`, `nomor_kamar`, `catatan_hunian`, `created_at`, `updated_at`) VALUES (1, '01', 'Milik Sendiri', 'Warga Tetap', '081298765431', 'KP UJUNG HARAPAN RT004/RW005, NO –01, KEL.BAHAGIA, KEC. BABELAN, BEKASI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-12 12:17:48', '2026-11-12 12:17:48');
INSERT INTO `hunians` (`id`, `no_rumah`, `status_hunian`, `status_warga`, `kontak_penghuni`, `alamat_hunian`, `pemilik_nama`, `pemilik_kontak`, `pemilik_alamat`, `tanggal_mulai_menempati`, `masa_kontrak_selesai`, `nama_kos`, `nomor_kamar`, `catatan_hunian`, `created_at`, `updated_at`) VALUES (2, '02', 'Milik Sendiri', 'Warga Tetap', '081298765432', 'KP UJUNG HARAPAN RT004/RW005, NO –02, KEL.BAHAGIA, KEC. BABELAN, BEKASI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-12 12:17:48', '2026-11-12 12:17:48');
INSERT INTO `hunians` (`id`, `no_rumah`, `status_hunian`, `status_warga`, `kontak_penghuni`, `alamat_hunian`, `pemilik_nama`, `pemilik_kontak`, `pemilik_alamat`, `tanggal_mulai_menempati`, `masa_kontrak_selesai`, `nama_kos`, `nomor_kamar`, `catatan_hunian`, `created_at`, `updated_at`) VALUES (3, '03', 'Kontrak/Sewa', 'Warga Kontrak', '081298765433', 'KP UJUNG HARAPAN RT004/RW005, NO –03, KEL.BAHAGIA, KEC. BABELAN, BEKASI', 'Budiman', '081288887777', 'KP UJUNG HARAPAN RT004/RW005, NO – 22, KEL.BAHAGIA, KEC. BABELAN, BEKASI', NULL, NULL, NULL, NULL, NULL, '2026-11-12 12:17:49', '2026-11-12 12:17:49');
INSERT INTO `hunians` (`id`, `no_rumah`, `status_hunian`, `status_warga`, `kontak_penghuni`, `alamat_hunian`, `pemilik_nama`, `pemilik_kontak`, `pemilik_alamat`, `tanggal_mulai_menempati`, `masa_kontrak_selesai`, `nama_kos`, `nomor_kamar`, `catatan_hunian`, `created_at`, `updated_at`) VALUES (4, '04', 'Milik Sendiri', 'Warga Tetap', '081298765434', 'KP UJUNG HARAPAN RT004/RW005, NO –04, KEL.BAHAGIA, KEC. BABELAN, BEKASI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-12 12:17:49', '2026-11-12 12:17:49');
INSERT INTO `hunians` (`id`, `no_rumah`, `status_hunian`, `status_warga`, `kontak_penghuni`, `alamat_hunian`, `pemilik_nama`, `pemilik_kontak`, `pemilik_alamat`, `tanggal_mulai_menempati`, `masa_kontrak_selesai`, `nama_kos`, `nomor_kamar`, `catatan_hunian`, `created_at`, `updated_at`) VALUES (5, '05', 'Kontrak/Sewa', 'Warga Kontrak', '081298765435', 'KP UJUNG HARAPAN RT004/RW005, NO –05, KEL.BAHAGIA, KEC. BABELAN, BEKASI', 'Hj. Maryam', '081377776666', 'KP UJUNG HARAPAN RT004/RW005, NO – 35, KEL.BAHAGIA, KEC. BABELAN, BEKASI', NULL, NULL, NULL, NULL, NULL, '2026-11-12 12:17:50', '2026-11-12 12:17:50');
INSERT INTO `hunians` (`id`, `no_rumah`, `status_hunian`, `status_warga`, `kontak_penghuni`, `alamat_hunian`, `pemilik_nama`, `pemilik_kontak`, `pemilik_alamat`, `tanggal_mulai_menempati`, `masa_kontrak_selesai`, `nama_kos`, `nomor_kamar`, `catatan_hunian`, `created_at`, `updated_at`) VALUES (6, '06', 'Kos', 'Warga Kos', '081298765436', 'KP UJUNG HARAPAN RT004/RW005, NO –06, KEL.BAHAGIA, KEC. BABELAN, BEKASI', 'Pak Saino', '081122223333', 'KP UJUNG HARAPAN RT004/RW005, NO – 09, KEL.BAHAGIA, KEC. BABELAN, BEKASI', NULL, NULL, 'Kos Barokah Babelan', 'Kamar 06', NULL, '2026-11-12 12:17:50', '2026-11-12 12:17:50');
INSERT INTO `hunians` (`id`, `no_rumah`, `status_hunian`, `status_warga`, `kontak_penghuni`, `alamat_hunian`, `pemilik_nama`, `pemilik_kontak`, `pemilik_alamat`, `tanggal_mulai_menempati`, `masa_kontrak_selesai`, `nama_kos`, `nomor_kamar`, `catatan_hunian`, `created_at`, `updated_at`) VALUES (7, '07', 'Milik Sendiri', 'Warga Tetap', '081298765437', 'KP UJUNG HARAPAN RT004/RW005, NO –07, KEL.BAHAGIA, KEC. BABELAN, BEKASI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-12 12:17:50', '2026-11-12 12:17:50');
INSERT INTO `hunians` (`id`, `no_rumah`, `status_hunian`, `status_warga`, `kontak_penghuni`, `alamat_hunian`, `pemilik_nama`, `pemilik_kontak`, `pemilik_alamat`, `tanggal_mulai_menempati`, `masa_kontrak_selesai`, `nama_kos`, `nomor_kamar`, `catatan_hunian`, `created_at`, `updated_at`) VALUES (8, '08', 'Milik Sendiri', 'Warga Tetap', '081298765438', 'KP UJUNG HARAPAN RT004/RW005, NO –08, KEL.BAHAGIA, KEC. BABELAN, BEKASI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-12 12:17:51', '2026-11-12 12:17:51');
INSERT INTO `hunians` (`id`, `no_rumah`, `status_hunian`, `status_warga`, `kontak_penghuni`, `alamat_hunian`, `pemilik_nama`, `pemilik_kontak`, `pemilik_alamat`, `tanggal_mulai_menempati`, `masa_kontrak_selesai`, `nama_kos`, `nomor_kamar`, `catatan_hunian`, `created_at`, `updated_at`) VALUES (9, '09', 'Kontrak/Sewa', 'Warga Kontrak', '081298765439', 'KP UJUNG HARAPAN RT004/RW005, NO –09, KEL.BAHAGIA, KEC. BABELAN, BEKASI', 'Saino', '081255554444', 'KP UJUNG HARAPAN RT004/RW005, NO – 18, KEL.BAHAGIA, KEC. BABELAN, BEKASI', NULL, NULL, NULL, NULL, NULL, '2026-11-12 12:17:51', '2026-11-12 12:17:51');
INSERT INTO `hunians` (`id`, `no_rumah`, `status_hunian`, `status_warga`, `kontak_penghuni`, `alamat_hunian`, `pemilik_nama`, `pemilik_kontak`, `pemilik_alamat`, `tanggal_mulai_menempati`, `masa_kontrak_selesai`, `nama_kos`, `nomor_kamar`, `catatan_hunian`, `created_at`, `updated_at`) VALUES (10, '10', 'Milik Sendiri', 'Warga Tetap', '081298765440', 'KP UJUNG HARAPAN RT004/RW005, NO – 10, KEL.BAHAGIA, KEC. BABELAN, BEKASI', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-12 12:17:51', '2026-11-12 12:17:51');

-- --------------------------------------------------------
-- Table structure for table `iuran_komponens`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `iuran_komponens`;
CREATE TABLE `iuran_komponens` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) NOT NULL,
  `nominal` decimal(15,2) NOT NULL DEFAULT '0',
  `keterangan` text NULL DEFAULT NULL,
  `urutan` int(11) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `iuran_komponens_urutan_index` (`urutan`),
  KEY `iuran_komponens_is_active_index` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `iuran_komponens`
INSERT INTO `iuran_komponens` (`id`, `nama`, `nominal`, `keterangan`, `urutan`, `is_active`, `created_at`, `updated_at`) VALUES (4, 'Iuran Kebersihan', 20000, 'Pengangkutan sampah rumah tangga mingguan', 1, 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `iuran_komponens` (`id`, `nama`, `nominal`, `keterangan`, `urutan`, `is_active`, `created_at`, `updated_at`) VALUES (5, 'Iuran Keamanan', 25000, 'Honor petugas keamanan & pemeliharaan pos ronda', 2, 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `iuran_komponens` (`id`, `nama`, `nominal`, `keterangan`, `urutan`, `is_active`, `created_at`, `updated_at`) VALUES (6, 'Iuran Kas RT', 10000, 'Dana sosial kemasyarakatan & kas RT', 3, 1, '2026-11-12 12:18:32', '2026-11-12 12:18:32');

-- --------------------------------------------------------
-- Table structure for table `iuran_pembayarans`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `iuran_pembayarans`;
CREATE TABLE `iuran_pembayarans` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `kartu_keluarga_id` bigint(20) UNSIGNED NOT NULL,
  `periode` date NOT NULL,
  `jumlah_dibayar` decimal(15,2) NOT NULL DEFAULT '0',
  `tanggal_bayar` date NOT NULL,
  `metode_pembayaran` varchar(255) NOT NULL,
  `status_verifikasi` varchar(255) NOT NULL DEFAULT 'verified',
  `bukti_pembayaran` varchar(255) NULL DEFAULT NULL,
  `catatan` text NULL DEFAULT NULL,
  `catatan_verifikasi` text NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `verified_by` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `verified_at` datetime NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `iuran_pembayarans_status_verifikasi_index` (`status_verifikasi`),
  KEY `iuran_pembayarans_periode_index` (`periode`),
  KEY `iuran_pembayarans_kartu_keluarga_id_periode_index` (`kartu_keluarga_id`, `periode`),
  CONSTRAINT `fk_iuran_pembayarans_verified_by` FOREIGN KEY (`verified_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION,
  CONSTRAINT `fk_iuran_pembayarans_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION,
  CONSTRAINT `fk_iuran_pembayarans_kartu_keluarga_id` FOREIGN KEY (`kartu_keluarga_id`) REFERENCES `kartu_keluargas` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `iuran_pembayarans`
INSERT INTO `iuran_pembayarans` (`id`, `kartu_keluarga_id`, `periode`, `jumlah_dibayar`, `tanggal_bayar`, `metode_pembayaran`, `status_verifikasi`, `bukti_pembayaran`, `catatan`, `catatan_verifikasi`, `created_by`, `verified_by`, `verified_at`, `created_at`, `updated_at`) VALUES (21, 1, '2026-10-01 00:00:00', 55000, '2026-10-05 00:00:00', 'Transfer Bank', 'verified', 'iuran/bukti-pembayaran/dummy_receipt.jpg', 'Lunas iuran bulanan', NULL, 1, 1, '2026-10-05 02:00:00', '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `iuran_pembayarans` (`id`, `kartu_keluarga_id`, `periode`, `jumlah_dibayar`, `tanggal_bayar`, `metode_pembayaran`, `status_verifikasi`, `bukti_pembayaran`, `catatan`, `catatan_verifikasi`, `created_by`, `verified_by`, `verified_at`, `created_at`, `updated_at`) VALUES (22, 1, '2026-11-01 00:00:00', 55000, '2026-11-11 00:00:00', 'Transfer Bank', 'verified', 'iuran/bukti-pembayaran/dummy_receipt.jpg', 'Lunas iuran bulanan', NULL, 1, 1, '2026-11-11 02:00:00', '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `iuran_pembayarans` (`id`, `kartu_keluarga_id`, `periode`, `jumlah_dibayar`, `tanggal_bayar`, `metode_pembayaran`, `status_verifikasi`, `bukti_pembayaran`, `catatan`, `catatan_verifikasi`, `created_by`, `verified_by`, `verified_at`, `created_at`, `updated_at`) VALUES (23, 2, '2026-10-01 00:00:00', 55000, '2026-10-11 00:00:00', 'E-Wallet', 'verified', NULL, 'Lunas iuran bulanan', NULL, 1, 1, '2026-10-11 02:00:00', '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `iuran_pembayarans` (`id`, `kartu_keluarga_id`, `periode`, `jumlah_dibayar`, `tanggal_bayar`, `metode_pembayaran`, `status_verifikasi`, `bukti_pembayaran`, `catatan`, `catatan_verifikasi`, `created_by`, `verified_by`, `verified_at`, `created_at`, `updated_at`) VALUES (24, 2, '2026-11-01 00:00:00', 55000, '2026-11-04 00:00:00', 'E-Wallet', 'verified', NULL, 'Lunas iuran bulanan', NULL, 1, 1, '2026-11-04 02:00:00', '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `iuran_pembayarans` (`id`, `kartu_keluarga_id`, `periode`, `jumlah_dibayar`, `tanggal_bayar`, `metode_pembayaran`, `status_verifikasi`, `bukti_pembayaran`, `catatan`, `catatan_verifikasi`, `created_by`, `verified_by`, `verified_at`, `created_at`, `updated_at`) VALUES (25, 3, '2026-10-01 00:00:00', 55000, '2026-10-04 00:00:00', 'Tunai', 'verified', NULL, 'Lunas iuran bulanan', NULL, 1, 1, '2026-10-04 02:00:00', '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `iuran_pembayarans` (`id`, `kartu_keluarga_id`, `periode`, `jumlah_dibayar`, `tanggal_bayar`, `metode_pembayaran`, `status_verifikasi`, `bukti_pembayaran`, `catatan`, `catatan_verifikasi`, `created_by`, `verified_by`, `verified_at`, `created_at`, `updated_at`) VALUES (26, 3, '2026-11-01 00:00:00', 55000, '2026-11-02 00:00:00', 'Tunai', 'verified', NULL, 'Lunas iuran bulanan', NULL, 1, 1, '2026-11-02 02:00:00', '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `iuran_pembayarans` (`id`, `kartu_keluarga_id`, `periode`, `jumlah_dibayar`, `tanggal_bayar`, `metode_pembayaran`, `status_verifikasi`, `bukti_pembayaran`, `catatan`, `catatan_verifikasi`, `created_by`, `verified_by`, `verified_at`, `created_at`, `updated_at`) VALUES (27, 4, '2026-10-01 00:00:00', 55000, '2026-10-08 00:00:00', 'Transfer Bank', 'verified', 'iuran/bukti-pembayaran/dummy_receipt.jpg', 'Lunas iuran bulanan', NULL, 1, 1, '2026-10-08 02:00:00', '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `iuran_pembayarans` (`id`, `kartu_keluarga_id`, `periode`, `jumlah_dibayar`, `tanggal_bayar`, `metode_pembayaran`, `status_verifikasi`, `bukti_pembayaran`, `catatan`, `catatan_verifikasi`, `created_by`, `verified_by`, `verified_at`, `created_at`, `updated_at`) VALUES (28, 4, '2026-11-01 00:00:00', 55000, '2026-11-03 00:00:00', 'Transfer Bank', 'verified', 'iuran/bukti-pembayaran/dummy_receipt.jpg', 'Lunas iuran bulanan', NULL, 1, 1, '2026-11-03 02:00:00', '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `iuran_pembayarans` (`id`, `kartu_keluarga_id`, `periode`, `jumlah_dibayar`, `tanggal_bayar`, `metode_pembayaran`, `status_verifikasi`, `bukti_pembayaran`, `catatan`, `catatan_verifikasi`, `created_by`, `verified_by`, `verified_at`, `created_at`, `updated_at`) VALUES (29, 5, '2026-10-01 00:00:00', 55000, '2026-10-05 00:00:00', 'E-Wallet', 'verified', NULL, 'Lunas iuran bulanan', NULL, 1, 1, '2026-10-05 02:00:00', '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `iuran_pembayarans` (`id`, `kartu_keluarga_id`, `periode`, `jumlah_dibayar`, `tanggal_bayar`, `metode_pembayaran`, `status_verifikasi`, `bukti_pembayaran`, `catatan`, `catatan_verifikasi`, `created_by`, `verified_by`, `verified_at`, `created_at`, `updated_at`) VALUES (30, 5, '2026-11-01 00:00:00', 55000, '2026-11-03 00:00:00', 'E-Wallet', 'verified', NULL, 'Lunas iuran bulanan', NULL, 1, 1, '2026-11-03 02:00:00', '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `iuran_pembayarans` (`id`, `kartu_keluarga_id`, `periode`, `jumlah_dibayar`, `tanggal_bayar`, `metode_pembayaran`, `status_verifikasi`, `bukti_pembayaran`, `catatan`, `catatan_verifikasi`, `created_by`, `verified_by`, `verified_at`, `created_at`, `updated_at`) VALUES (31, 6, '2026-10-01 00:00:00', 55000, '2026-10-03 00:00:00', 'Tunai', 'verified', NULL, 'Lunas iuran bulanan', NULL, 1, 1, '2026-10-03 02:00:00', '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `iuran_pembayarans` (`id`, `kartu_keluarga_id`, `periode`, `jumlah_dibayar`, `tanggal_bayar`, `metode_pembayaran`, `status_verifikasi`, `bukti_pembayaran`, `catatan`, `catatan_verifikasi`, `created_by`, `verified_by`, `verified_at`, `created_at`, `updated_at`) VALUES (32, 6, '2026-11-01 00:00:00', 55000, '2026-11-05 00:00:00', 'Tunai', 'verified', NULL, 'Lunas iuran bulanan', NULL, 1, 1, '2026-11-05 02:00:00', '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `iuran_pembayarans` (`id`, `kartu_keluarga_id`, `periode`, `jumlah_dibayar`, `tanggal_bayar`, `metode_pembayaran`, `status_verifikasi`, `bukti_pembayaran`, `catatan`, `catatan_verifikasi`, `created_by`, `verified_by`, `verified_at`, `created_at`, `updated_at`) VALUES (33, 7, '2026-10-01 00:00:00', 55000, '2026-10-06 00:00:00', 'Transfer Bank', 'verified', 'iuran/bukti-pembayaran/dummy_receipt.jpg', 'Lunas iuran bulanan', NULL, 1, 1, '2026-10-06 02:00:00', '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `iuran_pembayarans` (`id`, `kartu_keluarga_id`, `periode`, `jumlah_dibayar`, `tanggal_bayar`, `metode_pembayaran`, `status_verifikasi`, `bukti_pembayaran`, `catatan`, `catatan_verifikasi`, `created_by`, `verified_by`, `verified_at`, `created_at`, `updated_at`) VALUES (34, 7, '2026-11-01 00:00:00', 55000, '2026-11-10 00:00:00', 'Transfer Bank', 'verified', 'iuran/bukti-pembayaran/dummy_receipt.jpg', 'Lunas iuran bulanan', NULL, 1, 1, '2026-11-10 02:00:00', '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `iuran_pembayarans` (`id`, `kartu_keluarga_id`, `periode`, `jumlah_dibayar`, `tanggal_bayar`, `metode_pembayaran`, `status_verifikasi`, `bukti_pembayaran`, `catatan`, `catatan_verifikasi`, `created_by`, `verified_by`, `verified_at`, `created_at`, `updated_at`) VALUES (35, 8, '2026-10-01 00:00:00', 55000, '2026-10-02 00:00:00', 'E-Wallet', 'verified', NULL, 'Lunas iuran bulanan', NULL, 1, 1, '2026-10-02 02:00:00', '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `iuran_pembayarans` (`id`, `kartu_keluarga_id`, `periode`, `jumlah_dibayar`, `tanggal_bayar`, `metode_pembayaran`, `status_verifikasi`, `bukti_pembayaran`, `catatan`, `catatan_verifikasi`, `created_by`, `verified_by`, `verified_at`, `created_at`, `updated_at`) VALUES (36, 8, '2026-11-01 00:00:00', 55000, '2026-11-05 00:00:00', 'E-Wallet', 'verified', NULL, 'Lunas iuran bulanan', NULL, 1, 1, '2026-11-05 02:00:00', '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `iuran_pembayarans` (`id`, `kartu_keluarga_id`, `periode`, `jumlah_dibayar`, `tanggal_bayar`, `metode_pembayaran`, `status_verifikasi`, `bukti_pembayaran`, `catatan`, `catatan_verifikasi`, `created_by`, `verified_by`, `verified_at`, `created_at`, `updated_at`) VALUES (37, 9, '2026-10-01 00:00:00', 55000, '2026-10-07 00:00:00', 'Tunai', 'verified', NULL, 'Lunas iuran bulanan', NULL, 1, 1, '2026-10-07 02:00:00', '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `iuran_pembayarans` (`id`, `kartu_keluarga_id`, `periode`, `jumlah_dibayar`, `tanggal_bayar`, `metode_pembayaran`, `status_verifikasi`, `bukti_pembayaran`, `catatan`, `catatan_verifikasi`, `created_by`, `verified_by`, `verified_at`, `created_at`, `updated_at`) VALUES (38, 9, '2026-11-01 00:00:00', 55000, '2026-11-04 00:00:00', 'Tunai', 'verified', NULL, 'Lunas iuran bulanan', NULL, 1, 1, '2026-11-04 02:00:00', '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `iuran_pembayarans` (`id`, `kartu_keluarga_id`, `periode`, `jumlah_dibayar`, `tanggal_bayar`, `metode_pembayaran`, `status_verifikasi`, `bukti_pembayaran`, `catatan`, `catatan_verifikasi`, `created_by`, `verified_by`, `verified_at`, `created_at`, `updated_at`) VALUES (39, 10, '2026-10-01 00:00:00', 55000, '2026-10-05 00:00:00', 'Transfer Bank', 'verified', 'iuran/bukti-pembayaran/dummy_receipt.jpg', 'Lunas iuran bulanan', NULL, 1, 1, '2026-10-05 02:00:00', '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `iuran_pembayarans` (`id`, `kartu_keluarga_id`, `periode`, `jumlah_dibayar`, `tanggal_bayar`, `metode_pembayaran`, `status_verifikasi`, `bukti_pembayaran`, `catatan`, `catatan_verifikasi`, `created_by`, `verified_by`, `verified_at`, `created_at`, `updated_at`) VALUES (40, 10, '2026-11-01 00:00:00', 55000, '2026-11-02 00:00:00', 'Transfer Bank', 'verified', 'iuran/bukti-pembayaran/dummy_receipt.jpg', 'Lunas iuran bulanan', NULL, 1, 1, '2026-11-02 02:00:00', '2026-11-12 12:18:32', '2026-11-12 12:18:32');

-- --------------------------------------------------------
-- Table structure for table `jenis_surats`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `jenis_surats`;
CREATE TABLE `jenis_surats` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) NOT NULL,
  `kode` varchar(50) NOT NULL,
  `deskripsi` text NULL DEFAULT NULL,
  `fields` longtext NULL DEFAULT NULL,
  `upload_requirements` longtext NULL DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `urutan` int(11) NOT NULL DEFAULT '0',
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `jenis_surats_kode_unique` (`kode`),
  KEY `jenis_surats_urutan_index` (`urutan`),
  KEY `jenis_surats_is_active_index` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `jenis_surats`
INSERT INTO `jenis_surats` (`id`, `nama`, `kode`, `deskripsi`, `fields`, `upload_requirements`, `is_active`, `urutan`, `created_at`, `updated_at`) VALUES (1, 'Surat Keterangan Domisili', 'DOMISILI', 'Surat keterangan tempat tinggal warga.', '[{\"name\":\"lama_tinggal\",\"label\":\"Lama tinggal\",\"type\":\"text\",\"required\":true},{\"name\":\"status_rumah\",\"label\":\"Status rumah\",\"type\":\"select\",\"required\":true,\"options\":[\"Milik sendiri\",\"Kontrak\",\"Kos\"]},{\"name\":\"tujuan_pembuatan\",\"label\":\"Tujuan pembuatan surat\",\"type\":\"textarea\",\"required\":true}]', '[{\"name\":\"ktp\",\"label\":\"Scan KTP (Kartu Tanda Penduduk)\",\"required\":true},{\"name\":\"kk\",\"label\":\"Scan Kartu Keluarga (KK)\",\"required\":true},{\"name\":\"surat_pengantar\",\"label\":\"Scan Surat Pengantar RT\\/RW\",\"required\":true},{\"name\":\"bukti_domisili\",\"label\":\"Bukti Kepemilikan Rumah \\/ Perjanjian Sewa (Opsional)\",\"required\":false}]', 1, 1, '2026-11-12 12:17:47', '2026-11-12 12:17:47');
INSERT INTO `jenis_surats` (`id`, `nama`, `kode`, `deskripsi`, `fields`, `upload_requirements`, `is_active`, `urutan`, `created_at`, `updated_at`) VALUES (2, 'Surat Pengantar RT/RW', 'PENGANTAR_RT_RW', 'Surat pengantar umum untuk kebutuhan administrasi warga.', '[{\"name\":\"tujuan_pengantar\",\"label\":\"Tujuan pengantar\",\"type\":\"text\",\"required\":true},{\"name\":\"instansi_tujuan\",\"label\":\"Instansi tujuan\",\"type\":\"text\",\"required\":true},{\"name\":\"keperluan_surat\",\"label\":\"Keperluan surat\",\"type\":\"select\",\"required\":true,\"options\":[\"Pembuatan SKCK\",\"Pengajuan kerja\",\"BPJS\",\"Kelurahan\",\"Bank\",\"Lainnya\"]}]', '[{\"name\":\"ktp\",\"label\":\"Scan KTP (Kartu Tanda Penduduk)\",\"required\":true},{\"name\":\"kk\",\"label\":\"Scan Kartu Keluarga (KK)\",\"required\":true}]', 1, 2, '2026-11-12 12:17:47', '2026-11-12 12:17:47');
INSERT INTO `jenis_surats` (`id`, `nama`, `kode`, `deskripsi`, `fields`, `upload_requirements`, `is_active`, `urutan`, `created_at`, `updated_at`) VALUES (3, 'Surat Keterangan Usaha', 'USAHA', 'Surat keterangan usaha milik warga.', '[{\"name\":\"nama_usaha\",\"label\":\"Nama usaha\",\"type\":\"text\",\"required\":true},{\"name\":\"jenis_usaha\",\"label\":\"Jenis usaha\",\"type\":\"text\",\"required\":true},{\"name\":\"alamat_usaha\",\"label\":\"Alamat usaha\",\"type\":\"textarea\",\"required\":true},{\"name\":\"lama_usaha\",\"label\":\"Lama usaha\",\"type\":\"text\",\"required\":true},{\"name\":\"omzet_perkiraan\",\"label\":\"Omzet perkiraan\",\"type\":\"number\",\"required\":false}]', '[{\"name\":\"ktp\",\"label\":\"Scan KTP (Kartu Tanda Penduduk)\",\"required\":true},{\"name\":\"kk\",\"label\":\"Scan Kartu Keluarga (KK)\",\"required\":true},{\"name\":\"foto_usaha\",\"label\":\"Foto Tempat Usaha \\/ Produk Usaha\",\"required\":true},{\"name\":\"surat_pengantar\",\"label\":\"Scan Surat Pengantar RT\\/RW (Opsional)\",\"required\":false}]', 1, 3, '2026-11-12 12:17:47', '2026-11-12 12:17:47');
INSERT INTO `jenis_surats` (`id`, `nama`, `kode`, `deskripsi`, `fields`, `upload_requirements`, `is_active`, `urutan`, `created_at`, `updated_at`) VALUES (4, 'Surat Keterangan Tidak Mampu', 'TIDAK_MAMPU', 'Surat keterangan kondisi ekonomi warga.', '[{\"name\":\"penghasilan_per_bulan\",\"label\":\"Penghasilan per bulan\",\"type\":\"number\",\"required\":true},{\"name\":\"jumlah_tanggungan\",\"label\":\"Jumlah tanggungan\",\"type\":\"number\",\"required\":true},{\"name\":\"alasan_pengajuan\",\"label\":\"Alasan pengajuan\",\"type\":\"textarea\",\"required\":true},{\"name\":\"keperluan_bantuan\",\"label\":\"Keperluan bantuan\",\"type\":\"textarea\",\"required\":true}]', '[{\"name\":\"ktp\",\"label\":\"Scan KTP (Kartu Tanda Penduduk)\",\"required\":true},{\"name\":\"kk\",\"label\":\"Scan Kartu Keluarga (KK)\",\"required\":true},{\"name\":\"foto_rumah\",\"label\":\"Foto Rumah Tampak Depan\",\"required\":true},{\"name\":\"slip_gaji\",\"label\":\"Slip Gaji \\/ Surat Pernyataan Penghasilan\",\"required\":true}]', 1, 4, '2026-11-12 12:17:47', '2026-11-12 12:17:47');
INSERT INTO `jenis_surats` (`id`, `nama`, `kode`, `deskripsi`, `fields`, `upload_requirements`, `is_active`, `urutan`, `created_at`, `updated_at`) VALUES (5, 'Surat Keterangan Pindah', 'PINDAH', 'Surat keterangan pindah domisili.', '[{\"name\":\"alamat_tujuan_pindah\",\"label\":\"Alamat tujuan pindah\",\"type\":\"textarea\",\"required\":true},{\"name\":\"alasan_pindah\",\"label\":\"Alasan pindah\",\"type\":\"textarea\",\"required\":true},{\"name\":\"jumlah_anggota_ikut\",\"label\":\"Jumlah anggota keluarga ikut pindah\",\"type\":\"number\",\"required\":true},{\"name\":\"tanggal_pindah\",\"label\":\"Tanggal pindah\",\"type\":\"date\",\"required\":true}]', '[{\"name\":\"ktp\",\"label\":\"Scan KTP (Kartu Tanda Penduduk)\",\"required\":true},{\"name\":\"kk\",\"label\":\"Scan Kartu Keluarga (KK)\",\"required\":true},{\"name\":\"pas_foto\",\"label\":\"Pas Foto Terbaru (3x4)\",\"required\":true}]', 1, 5, '2026-11-12 12:17:47', '2026-11-12 12:17:47');
INSERT INTO `jenis_surats` (`id`, `nama`, `kode`, `deskripsi`, `fields`, `upload_requirements`, `is_active`, `urutan`, `created_at`, `updated_at`) VALUES (6, 'Surat Keterangan Kematian', 'KEMATIAN', 'Surat keterangan kematian anggota keluarga/warga.', '[{\"name\":\"nama_almarhum\",\"label\":\"Nama almarhum\",\"type\":\"text\",\"required\":true},{\"name\":\"tanggal_meninggal\",\"label\":\"Tanggal meninggal\",\"type\":\"date\",\"required\":true},{\"name\":\"tempat_meninggal\",\"label\":\"Tempat meninggal\",\"type\":\"text\",\"required\":true},{\"name\":\"penyebab_meninggal\",\"label\":\"Penyebab meninggal\",\"type\":\"textarea\",\"required\":true},{\"name\":\"hubungan_pemohon\",\"label\":\"Hubungan dengan pemohon\",\"type\":\"text\",\"required\":true}]', '[{\"name\":\"ktp_almarhum\",\"label\":\"Scan KTP Almarhum\\/Almarhumah\",\"required\":true},{\"name\":\"ktp_pelapor\",\"label\":\"Scan KTP Pelapor\",\"required\":true},{\"name\":\"kk_almarhum\",\"label\":\"Scan KK Almarhum & Pelapor\",\"required\":true},{\"name\":\"surat_kematian_rs\",\"label\":\"Surat Kematian dari RS \\/ Puskesmas\",\"required\":true}]', 1, 6, '2026-11-12 12:17:47', '2026-11-12 12:17:47');
INSERT INTO `jenis_surats` (`id`, `nama`, `kode`, `deskripsi`, `fields`, `upload_requirements`, `is_active`, `urutan`, `created_at`, `updated_at`) VALUES (7, 'Surat Keterangan Belum Menikah', 'BELUM_MENIKAH', 'Surat keterangan status belum menikah.', '[{\"name\":\"keperluan_surat\",\"label\":\"Keperluan surat\",\"type\":\"textarea\",\"required\":true},{\"name\":\"status_pernikahan\",\"label\":\"Status pernikahan\",\"type\":\"select\",\"required\":true,\"options\":[\"Belum menikah\",\"Pernah menikah\"]}]', '[{\"name\":\"ktp\",\"label\":\"Scan KTP (Kartu Tanda Penduduk)\",\"required\":true},{\"name\":\"kk\",\"label\":\"Scan Kartu Keluarga (KK)\",\"required\":true},{\"name\":\"surat_pernyataan_belum_nikah\",\"label\":\"Surat Pernyataan Belum Menikah (Bermaterai)\",\"required\":true}]', 1, 7, '2026-11-12 12:17:47', '2026-11-12 12:17:47');
INSERT INTO `jenis_surats` (`id`, `nama`, `kode`, `deskripsi`, `fields`, `upload_requirements`, `is_active`, `urutan`, `created_at`, `updated_at`) VALUES (8, 'Surat Izin Keramaian', 'IZIN_KERAMAIAN', 'Surat pengantar izin keramaian atau kegiatan warga.', '[{\"name\":\"jenis_acara\",\"label\":\"Jenis acara\",\"type\":\"text\",\"required\":true},{\"name\":\"lokasi_acara\",\"label\":\"Lokasi acara\",\"type\":\"textarea\",\"required\":true},{\"name\":\"tanggal_acara\",\"label\":\"Tanggal acara\",\"type\":\"date\",\"required\":true},{\"name\":\"jam_acara\",\"label\":\"Jam acara\",\"type\":\"time\",\"required\":true},{\"name\":\"jumlah_peserta\",\"label\":\"Jumlah peserta\",\"type\":\"number\",\"required\":true}]', '[{\"name\":\"ktp\",\"label\":\"Scan KTP Pemohon\",\"required\":true},{\"name\":\"persetujuan_tetangga\",\"label\":\"Surat Pernyataan Persetujuan Tetangga Sekitar\",\"required\":true},{\"name\":\"proposal_acara\",\"label\":\"Proposal Acara \\/ Susunan Acara (Opsional)\",\"required\":false}]', 1, 8, '2026-11-12 12:17:47', '2026-11-12 12:17:47');
INSERT INTO `jenis_surats` (`id`, `nama`, `kode`, `deskripsi`, `fields`, `upload_requirements`, `is_active`, `urutan`, `created_at`, `updated_at`) VALUES (9, 'Surat Pengantar Nikah', 'NIKAH', 'Surat pengantar nikah dari RT.', '[{\"name\":\"nama_pasangan\",\"label\":\"Nama pasangan\",\"type\":\"text\",\"required\":true},{\"name\":\"tempat_menikah\",\"label\":\"Tempat menikah\",\"type\":\"text\",\"required\":true},{\"name\":\"tanggal_menikah\",\"label\":\"Tanggal menikah\",\"type\":\"date\",\"required\":true}]', '[{\"name\":\"ktp_suami_istri\",\"label\":\"Scan KTP Calon Suami & Calon Istri\",\"required\":true},{\"name\":\"kk_suami_istri\",\"label\":\"Scan KK Calon Suami & Calon Istri\",\"required\":true},{\"name\":\"ktp_orang_tua\",\"label\":\"Scan KTP Orang Tua \\/ Wali\",\"required\":true},{\"name\":\"pas_foto\",\"label\":\"Pas Foto Calon Pengantin (3x4 & 4x6)\",\"required\":true}]', 1, 9, '2026-11-12 12:17:47', '2026-11-12 12:17:47');
INSERT INTO `jenis_surats` (`id`, `nama`, `kode`, `deskripsi`, `fields`, `upload_requirements`, `is_active`, `urutan`, `created_at`, `updated_at`) VALUES (10, 'Pengajuan Bantuan Sosial', 'BANTUAN_SOSIAL', 'Pengajuan rekomendasi/pendataan bantuan sosial.', '[{\"name\":\"jenis_bantuan\",\"label\":\"Jenis bantuan\",\"type\":\"text\",\"required\":true},{\"name\":\"penghasilan_keluarga\",\"label\":\"Penghasilan keluarga\",\"type\":\"number\",\"required\":true},{\"name\":\"jumlah_tanggungan\",\"label\":\"Jumlah tanggungan\",\"type\":\"number\",\"required\":true}]', '[{\"name\":\"ktp\",\"label\":\"Scan KTP (Kartu Tanda Penduduk)\",\"required\":true},{\"name\":\"kk\",\"label\":\"Scan Kartu Keluarga (KK)\",\"required\":true},{\"name\":\"foto_rumah\",\"label\":\"Foto Kondisi Rumah Tampak Depan\",\"required\":true},{\"name\":\"surat_keterangan_penghasilan\",\"label\":\"Surat Keterangan Penghasilan \\/ Slip Gaji\",\"required\":true}]', 1, 10, '2026-11-12 12:17:47', '2026-11-12 12:17:47');
INSERT INTO `jenis_surats` (`id`, `nama`, `kode`, `deskripsi`, `fields`, `upload_requirements`, `is_active`, `urutan`, `created_at`, `updated_at`) VALUES (11, 'Pengaduan Warga', 'PENGADUAN_WARGA', 'Pengaduan masalah lingkungan atau pelayanan warga.', '[{\"name\":\"judul_pengaduan\",\"label\":\"Judul pengaduan\",\"type\":\"text\",\"required\":true},{\"name\":\"deskripsi_masalah\",\"label\":\"Deskripsi masalah\",\"type\":\"textarea\",\"required\":true},{\"name\":\"lokasi_kejadian\",\"label\":\"Lokasi kejadian\",\"type\":\"text\",\"required\":true},{\"name\":\"tingkat_prioritas\",\"label\":\"Tingkat prioritas\",\"type\":\"select\",\"required\":true,\"options\":[\"Rendah\",\"Sedang\",\"Tinggi\",\"Darurat\"]}]', '[{\"name\":\"bukti_kejadian\",\"label\":\"Foto \\/ Video Bukti Kejadian\",\"required\":true},{\"name\":\"ktp_pelapor\",\"label\":\"Scan KTP Pelapor (Opsional)\",\"required\":false}]', 1, 11, '2026-11-12 12:17:47', '2026-11-12 12:17:47');
INSERT INTO `jenis_surats` (`id`, `nama`, `kode`, `deskripsi`, `fields`, `upload_requirements`, `is_active`, `urutan`, `created_at`, `updated_at`) VALUES (12, 'Permohonan Izin Renovasi Rumah', 'RENOVASI', 'Permohonan izin renovasi yang berdampak ke lingkungan sekitar.', '[{\"name\":\"jenis_renovasi\",\"label\":\"Jenis renovasi\",\"type\":\"text\",\"required\":true},{\"name\":\"estimasi_waktu\",\"label\":\"Estimasi waktu pengerjaan\",\"type\":\"text\",\"required\":true},{\"name\":\"dampak_lingkungan\",\"label\":\"Dampak lingkungan\",\"type\":\"textarea\",\"required\":true}]', '[{\"name\":\"ktp\",\"label\":\"Scan KTP Pemilik Rumah\",\"required\":true},{\"name\":\"bukti_kepemilikan\",\"label\":\"Bukti Kepemilikan Rumah (PBB\\/Sertifikat)\",\"required\":true},{\"name\":\"persetujuan_tetangga\",\"label\":\"Surat Persetujuan Tetangga Kiri\\/Kanan\\/Depan\\/Belakang\",\"required\":true},{\"name\":\"foto_rencana\",\"label\":\"Foto Rencana \\/ Desain Renovasi (Opsional)\",\"required\":false}]', 1, 12, '2026-11-12 12:17:47', '2026-11-12 12:17:47');
INSERT INTO `jenis_surats` (`id`, `nama`, `kode`, `deskripsi`, `fields`, `upload_requirements`, `is_active`, `urutan`, `created_at`, `updated_at`) VALUES (13, 'Pendataan Penduduk Sementara', 'PENDUDUK_SEMENTARA', 'Pendataan pendatang atau penghuni sementara di lingkungan RT.', '[{\"name\":\"nama_pendatang\",\"label\":\"Nama pendatang\",\"type\":\"text\",\"required\":true},{\"name\":\"asal_daerah\",\"label\":\"Asal daerah\",\"type\":\"text\",\"required\":true},{\"name\":\"lama_tinggal\",\"label\":\"Lama tinggal\",\"type\":\"text\",\"required\":true},{\"name\":\"tujuan_tinggal\",\"label\":\"Tujuan tinggal\",\"type\":\"textarea\",\"required\":true}]', '[{\"name\":\"ktp\",\"label\":\"Scan KTP Asal\",\"required\":true},{\"name\":\"kk\",\"label\":\"Scan Kartu Keluarga (KK) Asal\",\"required\":true},{\"name\":\"surat_keterangan_domisili\",\"label\":\"Surat Keterangan Domisili Asal \\/ Tugas Kerja\",\"required\":true},{\"name\":\"jaminan_pemilik\",\"label\":\"Surat Jaminan\\/Keterangan Pemilik Kos\\/Kontrakan\",\"required\":true}]', 1, 13, '2026-11-12 12:17:47', '2026-11-12 12:17:47');

-- --------------------------------------------------------
-- Table structure for table `job_batches`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` text NOT NULL,
  `options` text NULL DEFAULT NULL,
  `cancelled_at` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `created_at` bigint(20) UNSIGNED NOT NULL,
  `finished_at` bigint(20) UNSIGNED NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Table structure for table `jobs`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `jobs`;
CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` bigint(20) UNSIGNED NOT NULL,
  `reserved_at` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `available_at` bigint(20) UNSIGNED NOT NULL,
  `created_at` bigint(20) UNSIGNED NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Table structure for table `kartu_keluargas`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `kartu_keluargas`;
CREATE TABLE `kartu_keluargas` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `hunian_id` bigint(20) UNSIGNED NOT NULL,
  `no_kk` varchar(255) NOT NULL,
  `nama_kepala_keluarga` varchar(255) NOT NULL,
  `alamat` text NULL DEFAULT NULL,
  `rt` varchar(255) NULL DEFAULT NULL,
  `rw` varchar(255) NULL DEFAULT NULL,
  `kelurahan_desa` varchar(255) NULL DEFAULT NULL,
  `kecamatan` varchar(255) NULL DEFAULT NULL,
  `kabupaten_kota` varchar(255) NULL DEFAULT NULL,
  `provinsi` varchar(255) NULL DEFAULT NULL,
  `kode_pos` varchar(255) NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kartu_keluargas_no_kk_unique` (`no_kk`),
  CONSTRAINT `fk_kartu_keluargas_hunian_id` FOREIGN KEY (`hunian_id`) REFERENCES `hunians` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `kartu_keluargas`
INSERT INTO `kartu_keluargas` (`id`, `hunian_id`, `no_kk`, `nama_kepala_keluarga`, `alamat`, `rt`, `rw`, `kelurahan_desa`, `kecamatan`, `kabupaten_kota`, `provinsi`, `kode_pos`, `created_at`, `updated_at`) VALUES (1, 1, '3216061234560001', 'Ahmad Subarjo', 'KP UJUNG HARAPAN RT004/RW005, NO –01, KEL.BAHAGIA, KEC. BABELAN, BEKASI', '004', '005', 'Bahagia', 'Babelan', 'Bekasi', 'Jawa Barat', '17612', '2026-11-12 12:17:48', '2026-11-12 12:17:48');
INSERT INTO `kartu_keluargas` (`id`, `hunian_id`, `no_kk`, `nama_kepala_keluarga`, `alamat`, `rt`, `rw`, `kelurahan_desa`, `kecamatan`, `kabupaten_kota`, `provinsi`, `kode_pos`, `created_at`, `updated_at`) VALUES (2, 2, '3216061234560002', 'Budi Hartono', 'KP UJUNG HARAPAN RT004/RW005, NO –02, KEL.BAHAGIA, KEC. BABELAN, BEKASI', '004', '005', 'Bahagia', 'Babelan', 'Bekasi', 'Jawa Barat', '17612', '2026-11-12 12:17:49', '2026-11-12 12:17:49');
INSERT INTO `kartu_keluargas` (`id`, `hunian_id`, `no_kk`, `nama_kepala_keluarga`, `alamat`, `rt`, `rw`, `kelurahan_desa`, `kecamatan`, `kabupaten_kota`, `provinsi`, `kode_pos`, `created_at`, `updated_at`) VALUES (3, 3, '3216061234560003', 'Hendra Wijaya', 'KP UJUNG HARAPAN RT004/RW005, NO –03, KEL.BAHAGIA, KEC. BABELAN, BEKASI', '004', '005', 'Bahagia', 'Babelan', 'Bekasi', 'Jawa Barat', '17612', '2026-11-12 12:17:49', '2026-11-12 12:17:49');
INSERT INTO `kartu_keluargas` (`id`, `hunian_id`, `no_kk`, `nama_kepala_keluarga`, `alamat`, `rt`, `rw`, `kelurahan_desa`, `kecamatan`, `kabupaten_kota`, `provinsi`, `kode_pos`, `created_at`, `updated_at`) VALUES (4, 4, '3216061234560004', 'Joko Prasetyo', 'KP UJUNG HARAPAN RT004/RW005, NO –04, KEL.BAHAGIA, KEC. BABELAN, BEKASI', '004', '005', 'Bahagia', 'Babelan', 'Bekasi', 'Jawa Barat', '17612', '2026-11-12 12:17:49', '2026-11-12 12:17:49');
INSERT INTO `kartu_keluargas` (`id`, `hunian_id`, `no_kk`, `nama_kepala_keluarga`, `alamat`, `rt`, `rw`, `kelurahan_desa`, `kecamatan`, `kabupaten_kota`, `provinsi`, `kode_pos`, `created_at`, `updated_at`) VALUES (5, 5, '3216061234560005', 'Fajar Nugroho', 'KP UJUNG HARAPAN RT004/RW005, NO –05, KEL.BAHAGIA, KEC. BABELAN, BEKASI', '004', '005', 'Bahagia', 'Babelan', 'Bekasi', 'Jawa Barat', '17612', '2026-11-12 12:17:50', '2026-11-12 12:17:50');
INSERT INTO `kartu_keluargas` (`id`, `hunian_id`, `no_kk`, `nama_kepala_keluarga`, `alamat`, `rt`, `rw`, `kelurahan_desa`, `kecamatan`, `kabupaten_kota`, `provinsi`, `kode_pos`, `created_at`, `updated_at`) VALUES (6, 6, '3216061234560006', 'Rian Hidayat', 'KP UJUNG HARAPAN RT004/RW005, NO –06, KEL.BAHAGIA, KEC. BABELAN, BEKASI', '004', '005', 'Bahagia', 'Babelan', 'Bekasi', 'Jawa Barat', '17612', '2026-11-12 12:17:50', '2026-11-12 12:17:50');
INSERT INTO `kartu_keluargas` (`id`, `hunian_id`, `no_kk`, `nama_kepala_keluarga`, `alamat`, `rt`, `rw`, `kelurahan_desa`, `kecamatan`, `kabupaten_kota`, `provinsi`, `kode_pos`, `created_at`, `updated_at`) VALUES (7, 7, '3216061234560007', 'Agus Saputra', 'KP UJUNG HARAPAN RT004/RW005, NO –07, KEL.BAHAGIA, KEC. BABELAN, BEKASI', '004', '005', 'Bahagia', 'Babelan', 'Bekasi', 'Jawa Barat', '17612', '2026-11-12 12:17:51', '2026-11-12 12:17:51');
INSERT INTO `kartu_keluargas` (`id`, `hunian_id`, `no_kk`, `nama_kepala_keluarga`, `alamat`, `rt`, `rw`, `kelurahan_desa`, `kecamatan`, `kabupaten_kota`, `provinsi`, `kode_pos`, `created_at`, `updated_at`) VALUES (8, 8, '3216061234560008', 'Dedi Kurniawan', 'KP UJUNG HARAPAN RT004/RW005, NO –08, KEL.BAHAGIA, KEC. BABELAN, BEKASI', '004', '005', 'Bahagia', 'Babelan', 'Bekasi', 'Jawa Barat', '17612', '2026-11-12 12:17:51', '2026-11-12 12:17:51');
INSERT INTO `kartu_keluargas` (`id`, `hunian_id`, `no_kk`, `nama_kepala_keluarga`, `alamat`, `rt`, `rw`, `kelurahan_desa`, `kecamatan`, `kabupaten_kota`, `provinsi`, `kode_pos`, `created_at`, `updated_at`) VALUES (9, 9, '3216061234560009', 'Edi Susanto', 'KP UJUNG HARAPAN RT004/RW005, NO –09, KEL.BAHAGIA, KEC. BABELAN, BEKASI', '004', '005', 'Bahagia', 'Babelan', 'Bekasi', 'Jawa Barat', '17612', '2026-11-12 12:17:51', '2026-11-12 12:17:51');
INSERT INTO `kartu_keluargas` (`id`, `hunian_id`, `no_kk`, `nama_kepala_keluarga`, `alamat`, `rt`, `rw`, `kelurahan_desa`, `kecamatan`, `kabupaten_kota`, `provinsi`, `kode_pos`, `created_at`, `updated_at`) VALUES (10, 10, '3216061234560010', 'Yusuf Maulana', 'KP UJUNG HARAPAN RT004/RW005, NO – 10, KEL.BAHAGIA, KEC. BABELAN, BEKASI', '004', '005', 'Bahagia', 'Babelan', 'Bekasi', 'Jawa Barat', '17612', '2026-11-12 12:17:51', '2026-11-12 12:17:51');

-- --------------------------------------------------------
-- Table structure for table `kegiatan_anggaran_items`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `kegiatan_anggaran_items`;
CREATE TABLE `kegiatan_anggaran_items` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `kegiatan_id` bigint(20) UNSIGNED NOT NULL,
  `nama_kebutuhan` varchar(255) NOT NULL,
  `qty` int(11) NOT NULL DEFAULT '1',
  `harga_satuan` decimal(15,2) NOT NULL DEFAULT '0',
  `subtotal` decimal(15,2) NOT NULL DEFAULT '0',
  `keterangan` text NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `kegiatan_anggaran_items_kegiatan_id_index` (`kegiatan_id`),
  CONSTRAINT `fk_kegiatan_anggaran_items_kegiatan_id` FOREIGN KEY (`kegiatan_id`) REFERENCES `kegiatans` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `kegiatan_anggaran_items`
INSERT INTO `kegiatan_anggaran_items` (`id`, `kegiatan_id`, `nama_kebutuhan`, `qty`, `harga_satuan`, `subtotal`, `keterangan`, `created_at`, `updated_at`) VALUES (3, 4, 'Konsumsi & Snack Warga', 1, 100000, 100000, 'Gorengan, kopi, dan air mineral galon', '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `kegiatan_anggaran_items` (`id`, `kegiatan_id`, `nama_kebutuhan`, `qty`, `harga_satuan`, `subtotal`, `keterangan`, `created_at`, `updated_at`) VALUES (4, 4, 'Kantong Plastik Sampah Besar & Sapu Lidi', 5, 10000, 50000, 'Perlengkapan kebersihan got', '2026-11-12 12:18:32', '2026-11-12 12:18:32');

-- --------------------------------------------------------
-- Table structure for table `kegiatan_partisipasis`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `kegiatan_partisipasis`;
CREATE TABLE `kegiatan_partisipasis` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `kegiatan_id` bigint(20) UNSIGNED NOT NULL,
  `warga_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'ikut',
  `catatan` text NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `kegiatan_partisipasis_status_index` (`status`),
  KEY `kegiatan_partisipasis_kegiatan_id_status_index` (`kegiatan_id`, `status`),
  UNIQUE KEY `kegiatan_partisipasi_unique` (`kegiatan_id`, `warga_id`),
  CONSTRAINT `fk_kegiatan_partisipasis_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION,
  CONSTRAINT `fk_kegiatan_partisipasis_warga_id` FOREIGN KEY (`warga_id`) REFERENCES `wargas` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `fk_kegiatan_partisipasis_kegiatan_id` FOREIGN KEY (`kegiatan_id`) REFERENCES `kegiatans` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `kegiatan_partisipasis`
INSERT INTO `kegiatan_partisipasis` (`id`, `kegiatan_id`, `warga_id`, `user_id`, `status`, `catatan`, `created_at`, `updated_at`) VALUES (6, 4, 1, 2, 'ikut', 'Siap hadir membawa cangkul & sapu lidi', '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `kegiatan_partisipasis` (`id`, `kegiatan_id`, `warga_id`, `user_id`, `status`, `catatan`, `created_at`, `updated_at`) VALUES (7, 4, 2, NULL, 'ikut', 'Siap hadir membawa cangkul & sapu lidi', '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `kegiatan_partisipasis` (`id`, `kegiatan_id`, `warga_id`, `user_id`, `status`, `catatan`, `created_at`, `updated_at`) VALUES (8, 4, 3, NULL, 'ikut', 'Siap hadir membawa cangkul & sapu lidi', '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `kegiatan_partisipasis` (`id`, `kegiatan_id`, `warga_id`, `user_id`, `status`, `catatan`, `created_at`, `updated_at`) VALUES (9, 4, 4, 3, 'ikut', 'Siap hadir membawa cangkul & sapu lidi', '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `kegiatan_partisipasis` (`id`, `kegiatan_id`, `warga_id`, `user_id`, `status`, `catatan`, `created_at`, `updated_at`) VALUES (10, 4, 5, NULL, 'ikut', 'Siap hadir membawa cangkul & sapu lidi', '2026-11-12 12:18:32', '2026-11-12 12:18:32');

-- --------------------------------------------------------
-- Table structure for table `kegiatan_pengeluarans`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `kegiatan_pengeluarans`;
CREATE TABLE `kegiatan_pengeluarans` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `kegiatan_id` bigint(20) UNSIGNED NOT NULL,
  `tanggal_pengeluaran` date NOT NULL,
  `nama_pengeluaran` varchar(255) NOT NULL,
  `kategori_pengeluaran` varchar(255) NOT NULL,
  `nominal` decimal(15,2) NOT NULL DEFAULT '0',
  `metode_pembayaran` varchar(255) NULL DEFAULT NULL,
  `bukti_pembayaran` varchar(255) NULL DEFAULT NULL,
  `keterangan` text NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `kegiatan_pengeluarans_kategori_pengeluaran_index` (`kategori_pengeluaran`),
  KEY `kegiatan_pengeluarans_tanggal_pengeluaran_index` (`tanggal_pengeluaran`),
  KEY `kegiatan_pengeluarans_kegiatan_id_index` (`kegiatan_id`),
  CONSTRAINT `fk_kegiatan_pengeluarans_kegiatan_id` FOREIGN KEY (`kegiatan_id`) REFERENCES `kegiatans` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `kegiatan_pengeluarans`
INSERT INTO `kegiatan_pengeluarans` (`id`, `kegiatan_id`, `tanggal_pengeluaran`, `nama_pengeluaran`, `kategori_pengeluaran`, `nominal`, `metode_pembayaran`, `bukti_pembayaran`, `keterangan`, `created_at`, `updated_at`) VALUES (2, 4, '2026-11-12 00:00:00', 'Pembelian Kantong Sampah & Sapu Lidi', 'Peralatan', 50000, 'Tunai', NULL, 'Dibeli di toko kelontong RT 004', '2026-11-12 12:18:32', '2026-11-12 12:18:32');

-- --------------------------------------------------------
-- Table structure for table `kegiatans`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `kegiatans`;
CREATE TABLE `kegiatans` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `judul` varchar(255) NOT NULL,
  `tanggal` date NOT NULL,
  `jam_mulai` time NULL DEFAULT NULL,
  `jam_selesai` time NULL DEFAULT NULL,
  `lokasi` varchar(255) NULL DEFAULT NULL,
  `kategori` varchar(255) NOT NULL,
  `memerlukan_dana` tinyint(1) NOT NULL DEFAULT '0',
  `estimasi_biaya` decimal(15,2) NOT NULL DEFAULT '0',
  `status_kegiatan` varchar(255) NOT NULL DEFAULT 'Draft',
  `deskripsi` text NULL DEFAULT NULL,
  `penanggung_jawab` varchar(255) NULL DEFAULT NULL,
  `target_peserta` int(11) NULL DEFAULT NULL,
  `wajib_hadir` tinyint(1) NOT NULL DEFAULT '0',
  `sumber_dana` varchar(255) NULL DEFAULT NULL,
  `penanggung_jawab_dana` varchar(255) NULL DEFAULT NULL,
  `catatan_anggaran` text NULL DEFAULT NULL,
  `poster` varchar(255) NULL DEFAULT NULL,
  `catatan` text NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `foto_dokumentasi` text NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `kegiatans_memerlukan_dana_index` (`memerlukan_dana`),
  KEY `kegiatans_status_kegiatan_index` (`status_kegiatan`),
  KEY `kegiatans_kategori_index` (`kategori`),
  KEY `kegiatans_tanggal_index` (`tanggal`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `kegiatans`
INSERT INTO `kegiatans` (`id`, `judul`, `tanggal`, `jam_mulai`, `jam_selesai`, `lokasi`, `kategori`, `memerlukan_dana`, `estimasi_biaya`, `status_kegiatan`, `deskripsi`, `penanggung_jawab`, `target_peserta`, `wajib_hadir`, `sumber_dana`, `penanggung_jawab_dana`, `catatan_anggaran`, `poster`, `catatan`, `created_at`, `updated_at`, `foto_dokumentasi`) VALUES (4, 'Kerja Bakti Kebersihan Lingkungan RT 004', '2026-11-14 00:00:00', '07:30:00', '11:30:00', 'Lingkungan RT 004, Kp Ujung Harapan', 'Kerja Bakti', 1, 150000, 'Disetujui', 'Membersihkan saluran got/drainase utama, perapihan dahan pohon liar, dan membersihkan tumpukan sampah di sekitar lapangan voli.', 'Budi Rohman', 50, 1, 'Kas RT', 'Bendahara RT', 'Konsumsi (snack + minum) Rp 100.000, Kantong sampah besar & sapu lidi Rp 50.000.', NULL, NULL, '2026-11-12 12:18:32', '2026-11-12 12:18:32', NULL);
INSERT INTO `kegiatans` (`id`, `judul`, `tanggal`, `jam_mulai`, `jam_selesai`, `lokasi`, `kategori`, `memerlukan_dana`, `estimasi_biaya`, `status_kegiatan`, `deskripsi`, `penanggung_jawab`, `target_peserta`, `wajib_hadir`, `sumber_dana`, `penanggung_jawab_dana`, `catatan_anggaran`, `poster`, `catatan`, `created_at`, `updated_at`, `foto_dokumentasi`) VALUES (5, 'Rapat Bulanan Pengurus RT 004', '2026-11-20 00:00:00', '19:30:00', '22:00:00', 'Balai Warga RT 004', 'Rapat Warga', 0, 0, 'Disetujui', 'Evaluasi kinerja bulanan petugas keamanan dan kebersihan, koordinasi persiapan perlombaan HUT RI ke-81.', 'Fatkhur Rohman', 15, 0, NULL, NULL, NULL, NULL, NULL, '2026-11-12 12:18:32', '2026-11-12 12:18:32', NULL);
INSERT INTO `kegiatans` (`id`, `judul`, `tanggal`, `jam_mulai`, `jam_selesai`, `lokasi`, `kategori`, `memerlukan_dana`, `estimasi_biaya`, `status_kegiatan`, `deskripsi`, `penanggung_jawab`, `target_peserta`, `wajib_hadir`, `sumber_dana`, `penanggung_jawab_dana`, `catatan_anggaran`, `poster`, `catatan`, `created_at`, `updated_at`, `foto_dokumentasi`) VALUES (6, 'Pesta Rakyat Hari Kemerdekaan RI ke-81', '2027-01-03 00:00:00', '08:00:00', '17:00:00', 'Lapangan Voli RT 004', 'Perayaan', 1, 1200000, 'Draft', 'Berbagai perlombaan anak-anak (balap karung, makan kerupuk, kelereng) dan perlombaan dewasa (voli, catur), ditutup dengan pembagian hadiah.', 'Hendra Wijaya', 100, 0, 'Iuran Warga & Sponsor', 'Panitia Agustusan', 'Hadiah lomba Rp 800.000, Sewa tenda & sound system Rp 400.000.', NULL, NULL, '2026-11-12 12:18:32', '2026-11-12 12:18:32', NULL);

-- --------------------------------------------------------
-- Table structure for table `migrations`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `migrations`;
CREATE TABLE `migrations` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` bigint(20) UNSIGNED NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `migrations`
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (1, '0001_01_01_000000_create_users_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (2, '0001_01_01_000001_create_cache_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (3, '0001_01_01_000002_create_jobs_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (4, '2026_05_07_090225_add_role_warga_id_is_active_to_users_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (5, '2026_05_07_090226_create_hunians_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (6, '2026_05_07_090226_create_kartu_keluargas_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (7, '2026_05_07_090226_create_wargas_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (8, '2026_05_07_090227_add_foreign_key_warga_id_to_users_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (9, '2026_05_07_090227_create_kegiatans_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (10, '2026_05_07_090228_create_kegiatan_anggaran_items_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (11, '2026_05_07_090230_create_kegiatan_pengeluarans_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (12, '2026_05_11_090000_create_iuran_komponens_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (13, '2026_05_11_090001_create_iuran_pembayarans_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (14, '2026_05_18_100000_create_jenis_surats_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (15, '2026_05_18_100001_create_pengajuan_surats_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (16, '2026_05_18_100002_create_pengajuan_surat_files_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (17, '2026_05_18_100003_create_pengajuan_surat_approvals_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (18, '2026_05_19_100000_create_pengumumans_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (19, '2026_05_19_100001_create_pengumuman_files_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (20, '2026_05_20_100000_create_pengaduans_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (21, '2026_05_20_100001_create_pengaduan_files_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (22, '2026_05_20_100002_create_pengaduan_tanggapans_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (23, '2026_05_21_100000_create_dokumens_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (24, '2026_05_21_100001_create_dokumen_files_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (25, '2026_05_24_000001_create_committee_periods_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (26, '2026_05_24_000002_create_committee_members_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (27, '2026_06_03_000001_create_kegiatan_partisipasis_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (28, '2026_06_06_132855_add_phone_and_profile_photo_to_users_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (29, '2026_06_06_132921_create_warga_profile_change_logs_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (30, '2026_06_06_141815_create_user_login_histories_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (31, '2026_06_07_023330_add_is_private_to_pengaduans_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (32, '2026_06_07_035829_add_editor_id_to_warga_profile_change_logs_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (33, '2026_06_07_050000_create_finance_transactions_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (34, '2026_06_07_060000_create_rt_settings_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (35, '2026_06_07_060001_create_emergency_contacts_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (36, '2026_06_07_123521_add_is_archived_to_pengaduans_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (37, '2026_06_08_154110_update_jenis_surats_requirements', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (38, '2026_06_08_164427_create_tickets_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (39, '2026_06_08_164443_create_ticket_messages_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (40, '2026_06_26_160000_add_is_confirmed_to_pengaduans_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (41, '2026_07_11_000001_upgrade_dokumen_files_table', 1);
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES (42, '2026_07_21_215635_add_foto_dokumentasi_to_kegiatans_table', 1);

-- --------------------------------------------------------
-- Table structure for table `password_reset_tokens`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Table structure for table `pengaduan_files`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `pengaduan_files`;
CREATE TABLE `pengaduan_files` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `pengaduan_id` bigint(20) UNSIGNED NOT NULL,
  `label` varchar(255) NULL DEFAULT NULL,
  `original_name` varchar(255) NOT NULL,
  `path` varchar(255) NOT NULL,
  `mime_type` varchar(255) NULL DEFAULT NULL,
  `size` int(11) NOT NULL DEFAULT '0',
  `is_admin_file` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pengaduan_files_is_admin_file_index` (`is_admin_file`),
  KEY `pengaduan_files_pengaduan_id_index` (`pengaduan_id`),
  CONSTRAINT `fk_pengaduan_files_pengaduan_id` FOREIGN KEY (`pengaduan_id`) REFERENCES `pengaduans` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `pengaduan_files`
INSERT INTO `pengaduan_files` (`id`, `pengaduan_id`, `label`, `original_name`, `path`, `mime_type`, `size`, `is_admin_file`, `created_at`, `updated_at`) VALUES (1, 1, 'Bukti Foto Kejadian', 'bukti_kejadian_lingkungan.jpg', 'pengaduan/warga/seeder_LKC9YU4Y10v2Sd1UqURE.jpg', 'image/jpeg', 102400, 0, '2026-11-12 12:17:51', '2026-11-12 12:17:51');
INSERT INTO `pengaduan_files` (`id`, `pengaduan_id`, `label`, `original_name`, `path`, `mime_type`, `size`, `is_admin_file`, `created_at`, `updated_at`) VALUES (2, 2, 'Bukti Foto Kejadian', 'bukti_kejadian_lingkungan.jpg', 'pengaduan/warga/seeder_6TfpQbi4DpHbED498Qyh.jpg', 'image/jpeg', 102400, 0, '2026-11-12 12:17:51', '2026-11-12 12:17:51');
INSERT INTO `pengaduan_files` (`id`, `pengaduan_id`, `label`, `original_name`, `path`, `mime_type`, `size`, `is_admin_file`, `created_at`, `updated_at`) VALUES (3, 3, 'Bukti Foto Kejadian', 'bukti_kejadian_fasilitas.jpg', 'pengaduan/warga/PJCwcQ1VvurM0rq0UGbSoPIqSkKABr1lNnNLgFHZ.jpg', 'image/jpeg', 102400, 0, '2026-11-12 12:17:51', '2026-11-12 12:17:51');
INSERT INTO `pengaduan_files` (`id`, `pengaduan_id`, `label`, `original_name`, `path`, `mime_type`, `size`, `is_admin_file`, `created_at`, `updated_at`) VALUES (4, 4, 'Bukti Foto Kejadian', 'bukti_kejadian_lingkungan.jpg', 'pengaduan/warga/seeder_fDpp0SEMyZSDMkWBuToZ.jpg', 'image/jpeg', 102400, 0, '2026-11-12 12:17:51', '2026-11-12 12:17:51');

-- --------------------------------------------------------
-- Table structure for table `pengaduan_tanggapans`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `pengaduan_tanggapans`;
CREATE TABLE `pengaduan_tanggapans` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `pengaduan_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `status_from` varchar(255) NULL DEFAULT NULL,
  `status_to` varchar(255) NULL DEFAULT NULL,
  `pesan` text NULL DEFAULT NULL,
  `is_admin` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pengaduan_tanggapans_status_to_index` (`status_to`),
  KEY `pengaduan_tanggapans_user_id_index` (`user_id`),
  KEY `pengaduan_tanggapans_pengaduan_id_index` (`pengaduan_id`),
  CONSTRAINT `fk_pengaduan_tanggapans_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION,
  CONSTRAINT `fk_pengaduan_tanggapans_pengaduan_id` FOREIGN KEY (`pengaduan_id`) REFERENCES `pengaduans` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `pengaduan_tanggapans`
INSERT INTO `pengaduan_tanggapans` (`id`, `pengaduan_id`, `user_id`, `status_from`, `status_to`, `pesan`, `is_admin`, `created_at`, `updated_at`) VALUES (1, 1, 2, NULL, 'diajukan', 'Laporan pengaduan diajukan oleh warga.', 0, '2026-11-07 12:17:51', '2026-11-12 12:17:51');
INSERT INTO `pengaduan_tanggapans` (`id`, `pengaduan_id`, `user_id`, `status_from`, `status_to`, `pesan`, `is_admin`, `created_at`, `updated_at`) VALUES (2, 1, 1, 'diajukan', 'diproses', 'Laporan diterima dan divalidasi oleh Admin RT. Status diubah menjadi sedang ditindaklanjuti.', 1, '2026-11-07 18:17:51', '2026-11-12 12:17:51');
INSERT INTO `pengaduan_tanggapans` (`id`, `pengaduan_id`, `user_id`, `status_from`, `status_to`, `pesan`, `is_admin`, `created_at`, `updated_at`) VALUES (3, 2, 3, NULL, 'diajukan', 'Laporan pengaduan diajukan oleh warga.', 0, '2026-11-11 12:17:51', '2026-11-12 12:17:51');
INSERT INTO `pengaduan_tanggapans` (`id`, `pengaduan_id`, `user_id`, `status_from`, `status_to`, `pesan`, `is_admin`, `created_at`, `updated_at`) VALUES (4, 3, 4, NULL, 'diajukan', 'Laporan pengaduan diajukan oleh warga.', 0, '2026-11-04 12:17:51', '2026-11-12 12:17:51');
INSERT INTO `pengaduan_tanggapans` (`id`, `pengaduan_id`, `user_id`, `status_from`, `status_to`, `pesan`, `is_admin`, `created_at`, `updated_at`) VALUES (5, 3, 1, 'diajukan', 'diproses', 'Pengurus RT sedang mengecek ketersediaan stok bohlam lampu baru di gudang logistik.', 1, '2026-11-04 18:17:51', '2026-11-12 12:17:51');
INSERT INTO `pengaduan_tanggapans` (`id`, `pengaduan_id`, `user_id`, `status_from`, `status_to`, `pesan`, `is_admin`, `created_at`, `updated_at`) VALUES (6, 3, 1, 'diproses', 'selesai', 'Penggantian lampu selesai dikerjakan oleh petugas keamanan dan kebersihan RT.', 1, '2026-11-05 12:17:51', '2026-11-12 12:17:51');
INSERT INTO `pengaduan_tanggapans` (`id`, `pengaduan_id`, `user_id`, `status_from`, `status_to`, `pesan`, `is_admin`, `created_at`, `updated_at`) VALUES (7, 4, 5, NULL, 'diajukan', 'Laporan pengaduan diajukan oleh warga.', 0, '2026-11-09 12:17:51', '2026-11-12 12:17:51');
INSERT INTO `pengaduan_tanggapans` (`id`, `pengaduan_id`, `user_id`, `status_from`, `status_to`, `pesan`, `is_admin`, `created_at`, `updated_at`) VALUES (8, 4, 1, 'diajukan', 'diproses', 'Aduan dikoordinasikan dengan koordinator seksi lingkungan RT untuk agenda kerja bakti.', 1, '2026-11-09 18:17:51', '2026-11-12 12:17:51');
INSERT INTO `pengaduan_tanggapans` (`id`, `pengaduan_id`, `user_id`, `status_from`, `status_to`, `pesan`, `is_admin`, `created_at`, `updated_at`) VALUES (9, 5, 6, NULL, 'diajukan', 'Laporan pengaduan diajukan oleh warga.', 0, '2026-11-02 12:17:51', '2026-11-12 12:17:51');
INSERT INTO `pengaduan_tanggapans` (`id`, `pengaduan_id`, `user_id`, `status_from`, `status_to`, `pesan`, `is_admin`, `created_at`, `updated_at`) VALUES (10, 5, 1, 'diajukan', 'selesai', 'Tim kebersihan RT langsung meluncur ke lokasi untuk mengevakuasi bangkai kucing liar tersebut.', 1, '2026-11-03 12:17:51', '2026-11-12 12:17:51');

-- --------------------------------------------------------
-- Table structure for table `pengaduans`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `pengaduans`;
CREATE TABLE `pengaduans` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `nomor_pengaduan` varchar(255) NOT NULL,
  `warga_id` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `kartu_keluarga_id` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `hunian_id` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `judul` varchar(255) NOT NULL,
  `kategori` varchar(255) NOT NULL DEFAULT 'lainnya',
  `prioritas` varchar(255) NOT NULL DEFAULT 'sedang',
  `lokasi` varchar(255) NULL DEFAULT NULL,
  `deskripsi` text NOT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'diajukan',
  `catatan_admin` text NULL DEFAULT NULL,
  `tanggal_pengaduan` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `tanggal_diproses` datetime NULL DEFAULT NULL,
  `tanggal_selesai` datetime NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `resolved_by` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `is_private` tinyint(1) NOT NULL DEFAULT '1',
  `is_archived` tinyint(1) NOT NULL DEFAULT '0',
  `is_confirmed` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `pengaduans_is_confirmed_index` (`is_confirmed`),
  KEY `pengaduans_is_archived_index` (`is_archived`),
  UNIQUE KEY `pengaduans_nomor_pengaduan_unique` (`nomor_pengaduan`),
  KEY `pengaduans_kartu_keluarga_id_status_index` (`kartu_keluarga_id`, `status`),
  KEY `pengaduans_warga_id_status_index` (`warga_id`, `status`),
  KEY `pengaduans_tanggal_pengaduan_index` (`tanggal_pengaduan`),
  KEY `pengaduans_prioritas_index` (`prioritas`),
  KEY `pengaduans_kategori_index` (`kategori`),
  KEY `pengaduans_status_index` (`status`),
  CONSTRAINT `fk_pengaduans_resolved_by` FOREIGN KEY (`resolved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION,
  CONSTRAINT `fk_pengaduans_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION,
  CONSTRAINT `fk_pengaduans_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION,
  CONSTRAINT `fk_pengaduans_hunian_id` FOREIGN KEY (`hunian_id`) REFERENCES `hunians` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION,
  CONSTRAINT `fk_pengaduans_kartu_keluarga_id` FOREIGN KEY (`kartu_keluarga_id`) REFERENCES `kartu_keluargas` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION,
  CONSTRAINT `fk_pengaduans_warga_id` FOREIGN KEY (`warga_id`) REFERENCES `wargas` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `pengaduans`
INSERT INTO `pengaduans` (`id`, `nomor_pengaduan`, `warga_id`, `kartu_keluarga_id`, `hunian_id`, `judul`, `kategori`, `prioritas`, `lokasi`, `deskripsi`, `status`, `catatan_admin`, `tanggal_pengaduan`, `tanggal_diproses`, `tanggal_selesai`, `created_by`, `updated_by`, `resolved_by`, `created_at`, `updated_at`, `is_private`, `is_archived`, `is_confirmed`) VALUES (1, 'ADU-20261107-2340', 1, 1, 1, 'Jalanan Berlubang di Dekat Pos Satpam', 'lingkungan', 'tinggi', 'Dekat Pos Satpam Utama Blok A', 'Jalan masuk utama berlubang cukup dalam dan lebar. Hal ini sangat membahayakan pengendara sepeda motor khususnya saat malam hari karena penerangan minim atau saat hujan ketika lubang tertutup genangan air.\n\nMohon pengurus RT segera mengoordinasikan perbaikan jalan sebelum memakan korban jatuh lagi.', 'diproses', 'Laporan diterima. Jadwal pengerjaan tambal sulam jalan berlubang akan dilaksanakan pada hari Sabtu akhir pekan ini secara bergotong royong oleh warga.', '2026-11-07 12:17:51', '2026-11-07 18:17:51', NULL, 2, 1, NULL, '2026-11-12 12:17:51', '2026-11-12 12:17:51', 0, 0, 1);
INSERT INTO `pengaduans` (`id`, `nomor_pengaduan`, `warga_id`, `kartu_keluarga_id`, `hunian_id`, `judul`, `kategori`, `prioritas`, `lokasi`, `deskripsi`, `status`, `catatan_admin`, `tanggal_pengaduan`, `tanggal_diproses`, `tanggal_selesai`, `created_by`, `updated_by`, `resolved_by`, `created_at`, `updated_at`, `is_private`, `is_archived`, `is_confirmed`) VALUES (2, 'ADU-20261111-2012', 4, 2, 2, 'Penumpukan Sampah Liar di Pojokan Lapangan Voli', 'lingkungan', 'sedang', 'Area pojok Lapangan Voli RT 04', 'Ada oknum yang membuang tumpukan sampah plastik berisi sisa makanan rumah tangga di area pojokan lapangan voli. Baunya sudah sangat menyengat dan mengundang banyak lalat, sangat mengganggu warga dan anak-anak yang bermain.\n\nPerlu dibersihkan segera dan dipasang papan larangan membuang sampah.', 'diajukan', NULL, '2026-11-11 12:17:51', NULL, NULL, 3, 1, NULL, '2026-11-12 12:17:51', '2026-11-12 12:17:51', 0, 0, 0);
INSERT INTO `pengaduans` (`id`, `nomor_pengaduan`, `warga_id`, `kartu_keluarga_id`, `hunian_id`, `judul`, `kategori`, `prioritas`, `lokasi`, `deskripsi`, `status`, `catatan_admin`, `tanggal_pengaduan`, `tanggal_diproses`, `tanggal_selesai`, `created_by`, `updated_by`, `resolved_by`, `created_at`, `updated_at`, `is_private`, `is_archived`, `is_confirmed`) VALUES (3, 'ADU-20261104-7945', 7, 3, 3, 'Lampu Penerangan Jalan Umum (PJU) Blok B Mati', 'fasilitas', 'sedang', 'Depan Rumah No. 12 Blok B', 'Lampu jalan penerangan umum di tiang listrik depan Rumah No. 12 Blok B mati total sejak 3 hari yang lalu. Kondisi gang menjadi sangat gelap gulita di malam hari. Mohon diganti bohlamnya agar warga merasa aman dari potensi kerawanan.', 'selesai', 'Petugas keamanan RT sudah mengganti bohlam PJU yang mati dengan lampu LED 20 Watt baru yang lebih terang. Kendala selesai.', '2026-11-04 12:17:51', '2026-11-04 18:17:51', '2026-11-05 12:17:51', 4, 1, 1, '2026-11-12 12:17:51', '2026-11-12 12:17:51', 0, 0, 1);
INSERT INTO `pengaduans` (`id`, `nomor_pengaduan`, `warga_id`, `kartu_keluarga_id`, `hunian_id`, `judul`, `kategori`, `prioritas`, `lokasi`, `deskripsi`, `status`, `catatan_admin`, `tanggal_pengaduan`, `tanggal_diproses`, `tanggal_selesai`, `created_by`, `updated_by`, `resolved_by`, `created_at`, `updated_at`, `is_private`, `is_archived`, `is_confirmed`) VALUES (4, 'ADU-20261109-7922', 9, 4, 4, 'Genangan Air Akibat Got Saluran Air Sumbat', 'lingkungan', 'tinggi', 'Got saluran air Blok C gang 3', 'Got saluran air tersumbat sampah plastik dan sedimen lumpur yang sudah sangat tebal. Air got tidak mengalir lancar dan meluap ke jalan setiap kali terjadi hujan lebat. Air yang tergenang juga menjadi sarang nyamuk jentik-jentik.\n\nMohon diagendakan kerja bakti pengurasan parit/got secepatnya.', 'diproses', 'Aduan diterima. Telah dikoordinasikan untuk pengurasan got gotong royong warga pada hari Minggu besok pukul 07.30 WIB.', '2026-11-09 12:17:51', '2026-11-09 18:17:51', NULL, 5, 1, NULL, '2026-11-12 12:17:51', '2026-11-12 12:17:51', 0, 0, 1);
INSERT INTO `pengaduans` (`id`, `nomor_pengaduan`, `warga_id`, `kartu_keluarga_id`, `hunian_id`, `judul`, `kategori`, `prioritas`, `lokasi`, `deskripsi`, `status`, `catatan_admin`, `tanggal_pengaduan`, `tanggal_diproses`, `tanggal_selesai`, `created_by`, `updated_by`, `resolved_by`, `created_at`, `updated_at`, `is_private`, `is_archived`, `is_confirmed`) VALUES (5, 'ADU-20261102-6844', 11, 5, 5, 'Kucing Liar Masuk ke Plafon dan Mati Terjebak', 'lingkungan', 'rendah', 'Plafon garasi rumah warga', 'Ada bau bangkai menyengat di sekitar area garasi. Setelah diperiksa seksama, ternyata terdapat bangkai kucing di dalam celah plafon yang sulit dijangkau. Mohon bantuan petugas kebersihan RT untuk mengevakuasi bangkai tersebut.', 'selesai', 'Bangkai kucing liar telah berhasil dievakuasi oleh tim kebersihan RT dan dikuburkan dengan layak di lahan kosong belakang perumahan.', '2026-11-02 12:17:51', '2026-11-02 18:17:51', '2026-11-03 12:17:51', 6, 1, 1, '2026-11-12 12:17:51', '2026-11-12 12:17:51', 0, 0, 1);

-- --------------------------------------------------------
-- Table structure for table `pengajuan_surat_approvals`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `pengajuan_surat_approvals`;
CREATE TABLE `pengajuan_surat_approvals` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `pengajuan_surat_id` bigint(20) UNSIGNED NOT NULL,
  `approved_by` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `status` varchar(50) NOT NULL,
  `notes` text NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pengajuan_surat_approvals_pengajuan_surat_id_status_index` (`pengajuan_surat_id`, `status`),
  CONSTRAINT `fk_pengajuan_surat_approvals_approved_by` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION,
  CONSTRAINT `fk_pengajuan_surat_approvals_pengajuan_surat_id` FOREIGN KEY (`pengajuan_surat_id`) REFERENCES `pengajuan_surats` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `pengajuan_surat_approvals`
INSERT INTO `pengajuan_surat_approvals` (`id`, `pengajuan_surat_id`, `approved_by`, `status`, `notes`, `created_at`, `updated_at`) VALUES (3, 4, 1, 'disetujui', 'Berkas identitas lengkap dan iuran bulanan telah lunas.', '2026-11-12 12:18:33', '2026-11-12 12:18:33');
INSERT INTO `pengajuan_surat_approvals` (`id`, `pengajuan_surat_id`, `approved_by`, `status`, `notes`, `created_at`, `updated_at`) VALUES (4, 6, 1, 'disetujui', 'Disetujui oleh Ketua RT.', '2026-11-12 12:18:33', '2026-11-12 12:18:33');

-- --------------------------------------------------------
-- Table structure for table `pengajuan_surat_files`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `pengajuan_surat_files`;
CREATE TABLE `pengajuan_surat_files` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `pengajuan_surat_id` bigint(20) UNSIGNED NOT NULL,
  `uploaded_by` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `kategori` varchar(255) NOT NULL DEFAULT 'dokumen_pendukung',
  `label` varchar(255) NULL DEFAULT NULL,
  `original_name` varchar(255) NOT NULL,
  `path` varchar(255) NOT NULL,
  `mime_type` varchar(255) NULL DEFAULT NULL,
  `size` int(11) NOT NULL DEFAULT '0',
  `is_admin_file` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pengajuan_surat_files_pengajuan_surat_id_kategori_index` (`pengajuan_surat_id`, `kategori`),
  CONSTRAINT `fk_pengajuan_surat_files_uploaded_by` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION,
  CONSTRAINT `fk_pengajuan_surat_files_pengajuan_surat_id` FOREIGN KEY (`pengajuan_surat_id`) REFERENCES `pengajuan_surats` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `pengajuan_surat_files`
INSERT INTO `pengajuan_surat_files` (`id`, `pengajuan_surat_id`, `uploaded_by`, `kategori`, `label`, `original_name`, `path`, `mime_type`, `size`, `is_admin_file`, `created_at`, `updated_at`) VALUES (3, 4, 2, 'dokumen_pendukung', 'KTP Pemohon', 'KTP_Ahmad_Subarjo.jpg', 'pengajuan-surat/ktp_pemohon_001.jpg', 'image/jpeg', 204800, 0, '2026-11-12 12:18:33', '2026-11-12 12:18:33');
INSERT INTO `pengajuan_surat_files` (`id`, `pengajuan_surat_id`, `uploaded_by`, `kategori`, `label`, `original_name`, `path`, `mime_type`, `size`, `is_admin_file`, `created_at`, `updated_at`) VALUES (4, 5, 3, 'dokumen_pendukung', 'Kartu Keluarga', 'KK_Budi_Rohman.pdf', 'pengajuan-surat/kk_pemohon_002.pdf', 'application/pdf', 312000, 0, '2026-11-12 12:18:33', '2026-11-12 12:18:33');

-- --------------------------------------------------------
-- Table structure for table `pengajuan_surats`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `pengajuan_surats`;
CREATE TABLE `pengajuan_surats` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `kartu_keluarga_id` bigint(20) UNSIGNED NOT NULL,
  `pemohon_warga_id` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `jenis_surat_id` bigint(20) UNSIGNED NOT NULL,
  `nomor_pengajuan` varchar(255) NOT NULL,
  `nomor_surat` varchar(255) NULL DEFAULT NULL,
  `ringkasan_keperluan` varchar(255) NULL DEFAULT NULL,
  `data_pengajuan` longtext NULL DEFAULT NULL,
  `catatan_warga` text NULL DEFAULT NULL,
  `catatan_admin` text NULL DEFAULT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'diajukan',
  `tanggal_pengajuan` datetime NULL DEFAULT NULL,
  `tanggal_diverifikasi` datetime NULL DEFAULT NULL,
  `tanggal_disetujui` datetime NULL DEFAULT NULL,
  `tanggal_selesai` datetime NULL DEFAULT NULL,
  `tanggal_diambil` datetime NULL DEFAULT NULL,
  `processed_by` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pengajuan_surats_nomor_pengajuan_unique` (`nomor_pengajuan`),
  KEY `pengajuan_surats_tanggal_pengajuan_index` (`tanggal_pengajuan`),
  KEY `pengajuan_surats_jenis_surat_id_status_index` (`jenis_surat_id`, `status`),
  KEY `pengajuan_surats_kartu_keluarga_id_status_index` (`kartu_keluarga_id`, `status`),
  CONSTRAINT `fk_pengajuan_surats_processed_by` FOREIGN KEY (`processed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION,
  CONSTRAINT `fk_pengajuan_surats_jenis_surat_id` FOREIGN KEY (`jenis_surat_id`) REFERENCES `jenis_surats` (`id`) ON DELETE RESTRICT ON UPDATE NO ACTION,
  CONSTRAINT `fk_pengajuan_surats_pemohon_warga_id` FOREIGN KEY (`pemohon_warga_id`) REFERENCES `wargas` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION,
  CONSTRAINT `fk_pengajuan_surats_kartu_keluarga_id` FOREIGN KEY (`kartu_keluarga_id`) REFERENCES `kartu_keluargas` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `pengajuan_surats`
INSERT INTO `pengajuan_surats` (`id`, `kartu_keluarga_id`, `pemohon_warga_id`, `jenis_surat_id`, `nomor_pengajuan`, `nomor_surat`, `ringkasan_keperluan`, `data_pengajuan`, `catatan_warga`, `catatan_admin`, `status`, `tanggal_pengajuan`, `tanggal_diverifikasi`, `tanggal_disetujui`, `tanggal_selesai`, `tanggal_diambil`, `processed_by`, `created_at`, `updated_at`) VALUES (4, 1, 1, 2, 'SRT/004/2026/06/001', '470/01/RT.004/VI/2026', 'Permohonan Surat Pengantar SKCK untuk melamar pekerjaan BUMN', '{\"tujuan_pengantar\":\"Polsek Babelan\",\"instansi_tujuan\":\"Kepolisian Sektor Babelan\",\"keperluan_surat\":\"Pembuatan SKCK\"}', 'Mohon diproses segera ya Pak RT, berkas pendaftaran ditutup lusa.', 'Sudah diverifikasi dan disetujui. Surat pengantar fisik sudah ditandatangani dan siap diambil.', 'selesai', '2026-11-08 12:18:33', '2026-11-09 12:18:33', '2026-11-10 12:18:33', '2026-11-11 12:18:33', NULL, 1, '2026-11-12 12:18:33', '2026-11-12 12:18:33');
INSERT INTO `pengajuan_surats` (`id`, `kartu_keluarga_id`, `pemohon_warga_id`, `jenis_surat_id`, `nomor_pengajuan`, `nomor_surat`, `ringkasan_keperluan`, `data_pengajuan`, `catatan_warga`, `catatan_admin`, `status`, `tanggal_pengajuan`, `tanggal_diverifikasi`, `tanggal_disetujui`, `tanggal_selesai`, `tanggal_diambil`, `processed_by`, `created_at`, `updated_at`) VALUES (5, 2, 4, 1, 'SRT/004/2026/06/002', NULL, 'Surat Keterangan Domisili Tempat Tinggal Sementara', '{\"lama_tinggal\":\"2 Tahun\",\"status_rumah\":\"Kontrak\",\"tujuan_pembuatan\":\"Pembukaan Rekening Bank Tabungan\"}', 'Untuk syarat kelengkapan administrasi kantor cabang bank.', 'Sedang dalam proses verifikasi kartu keluarga.', 'diajukan', '2026-11-11 12:18:33', NULL, NULL, NULL, NULL, NULL, '2026-11-12 12:18:33', '2026-11-12 12:18:33');
INSERT INTO `pengajuan_surats` (`id`, `kartu_keluarga_id`, `pemohon_warga_id`, `jenis_surat_id`, `nomor_pengajuan`, `nomor_surat`, `ringkasan_keperluan`, `data_pengajuan`, `catatan_warga`, `catatan_admin`, `status`, `tanggal_pengajuan`, `tanggal_diverifikasi`, `tanggal_disetujui`, `tanggal_selesai`, `tanggal_diambil`, `processed_by`, `created_at`, `updated_at`) VALUES (6, 3, 7, 2, 'SRT/004/2026/06/003', '470/02/RT.004/VI/2026', 'Surat Pengantar Pembuatan BPJS Kesehatan', '{\"tujuan_pengantar\":\"Kantor BPJS Kesehatan Kab. Bekasi\",\"instansi_tujuan\":\"BPJS Kesehatan\",\"keperluan_surat\":\"BPJS\"}', 'Pengantar pendaftaran BPJS mandiri.', 'Permohonan disetujui.', 'disetujui', '2026-11-10 12:18:33', '2026-11-11 12:18:33', '2026-11-11 12:18:33', NULL, NULL, 1, '2026-11-12 12:18:33', '2026-11-12 12:18:33');

-- --------------------------------------------------------
-- Table structure for table `pengumuman_files`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `pengumuman_files`;
CREATE TABLE `pengumuman_files` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `pengumuman_id` bigint(20) UNSIGNED NOT NULL,
  `original_name` varchar(255) NOT NULL,
  `path` varchar(255) NOT NULL,
  `mime_type` varchar(255) NULL DEFAULT NULL,
  `size` int(11) NOT NULL DEFAULT '0',
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pengumuman_files_pengumuman_id_index` (`pengumuman_id`),
  CONSTRAINT `fk_pengumuman_files_pengumuman_id` FOREIGN KEY (`pengumuman_id`) REFERENCES `pengumumans` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `pengumuman_files`
INSERT INTO `pengumuman_files` (`id`, `pengumuman_id`, `original_name`, `path`, `mime_type`, `size`, `created_at`, `updated_at`) VALUES (2, 7, 'Lampiran_Laporan_Keuangan_Mei_2026.pdf', 'pengumuman/lampiran_keuangan_mei_2026.pdf', 'application/pdf', 125000, '2026-11-12 12:18:32', '2026-11-12 12:18:32');

-- --------------------------------------------------------
-- Table structure for table `pengumumans`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `pengumumans`;
CREATE TABLE `pengumumans` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `judul` varchar(255) NOT NULL,
  `isi` text NOT NULL,
  `kategori` varchar(255) NOT NULL DEFAULT 'umum',
  `target_audiens` varchar(255) NOT NULL DEFAULT 'semua',
  `status` varchar(50) NOT NULL DEFAULT 'draft',
  `published_at` datetime NULL DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pengumumans_published_at_index` (`published_at`),
  KEY `pengumumans_kategori_index` (`kategori`),
  KEY `pengumumans_status_target_audiens_index` (`status`, `target_audiens`),
  CONSTRAINT `fk_pengumumans_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION,
  CONSTRAINT `fk_pengumumans_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `pengumumans`
INSERT INTO `pengumumans` (`id`, `judul`, `isi`, `kategori`, `target_audiens`, `status`, `published_at`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES (5, 'Kerja Bakti Massal Kebersihan Lingkungan RT 004', 'Diberitahukan kepada seluruh warga RT 004/RW 005 Kelurahan Bahagia bahwa akan diadakan kegiatan Kerja Bakti Massal pada hari Minggu, 28 Juni 2026 pukul 07.30 WIB. Titik kumpul di depan Pos Satpam Utama. Agenda utama meliputi pembersihan got/saluran air, perapihan tanaman liar, dan pembersihan pojok lapangan voli dari tumpukan sampah. Mohon partisipasi dan kehadiran seluruh kepala keluarga demi kenyamanan lingkungan bersama.', 'Jadwal', 'semua', 'published', '2026-11-11 12:18:32', 1, NULL, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `pengumumans` (`id`, `judul`, `isi`, `kategori`, `target_audiens`, `status`, `published_at`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES (6, 'Pengingat Pembayaran Iuran Warga Bulanan - Periode Juni 2026', 'Bapak/Ibu warga RT 004, kami mengingatkan kembali untuk pembayaran iuran bulanan (Kebersihan, Keamanan, dan Kas RT) periode Juni 2026. Pembayaran dapat dilakukan secara tunai ke bendahara RT or transfer ke rekening RT. Bagi warga yang melakukan transfer, mohon untuk mengunggah bukti transfer di halaman Iuran portal SMART-RT agar dapat diverifikasi oleh admin. Terima kasih atas kontribusi aktif Anda dalam membangun lingkungan yang bersih dan aman.', 'Lainnya', 'semua', 'published', '2026-11-07 12:18:32', 1, NULL, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `pengumumans` (`id`, `judul`, `isi`, `kategori`, `target_audiens`, `status`, `published_at`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES (7, 'Laporan Keuangan Kas RT004 Periode Mei 2026', 'Pengurus RT 004 menyampaikan laporan pertanggungjawaban keuangan kas RT periode bulan Mei 2026. Total Penerimaan Kas: Rp 1.850.000, Total Pengeluaran Kas (PJU, Sampah, Alat Tulis): Rp 1.200.000, Saldo Kas Akhir Mei: Rp 650.000. Detail laporan dalam bentuk PDF dapat diunduh pada menu Dokumentasi di portal SMART-RT. Transparansi keuangan adalah komitmen kami untuk kenyamanan dan kepercayaan warga.', 'Laporan Keuangan', 'semua', 'published', '2026-11-02 12:18:32', 1, NULL, '2026-11-12 12:18:32', '2026-11-12 12:18:32');
INSERT INTO `pengumumans` (`id`, `judul`, `isi`, `kategori`, `target_audiens`, `status`, `published_at`, `created_by`, `updated_by`, `created_at`, `updated_at`) VALUES (8, 'Himbauan Keamanan Lingkungan dan Ketertiban Parkir', 'Menyikapi perkembangan situasi keamanan di wilayah sekitar, pengurus RT 004 menghimbau kepada seluruh warga untuk:\n1. Selalu mengunci ganda kendaraan bermotor Anda saat diparkir.\n2. Tidak memarkir mobil di bahu jalan gang utama yang dapat mengganggu akses mobil pemadam kebakaran atau ambulans.\n3. Segera laporkan kepada petugas keamanan RT jika melihat ada orang yang mencurigakan di area RT 004.\n\nMari kita jaga bersama keamanan lingkungan kita.', 'Peraturan RT', 'semua', 'published', '2026-10-31 12:18:32', 1, NULL, '2026-11-12 12:18:32', '2026-11-12 12:18:32');

-- --------------------------------------------------------
-- Table structure for table `rt_settings`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `rt_settings`;
CREATE TABLE `rt_settings` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `key` varchar(255) NOT NULL,
  `value` longtext NULL DEFAULT NULL,
  `type` varchar(255) NOT NULL DEFAULT 'text',
  `label` varchar(255) NULL DEFAULT NULL,
  `group` varchar(255) NOT NULL DEFAULT 'profil_rt',
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `rt_settings_key_unique` (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `rt_settings`
INSERT INTO `rt_settings` (`id`, `key`, `value`, `type`, `label`, `group`, `created_at`, `updated_at`) VALUES (1, 'rt_name', 'RT 004', 'text', 'Nama RT', 'profil_rt', '2026-11-12 12:17:47', '2026-11-12 12:17:51');
INSERT INTO `rt_settings` (`id`, `key`, `value`, `type`, `label`, `group`, `created_at`, `updated_at`) VALUES (2, 'rt_number', '004', 'text', 'Nomor RT', 'profil_rt', '2026-11-12 12:17:47', '2026-11-12 12:17:51');
INSERT INTO `rt_settings` (`id`, `key`, `value`, `type`, `label`, `group`, `created_at`, `updated_at`) VALUES (3, 'rw_number', '005', 'text', 'Nomor RW', 'profil_rt', '2026-11-12 12:17:47', '2026-11-12 12:17:51');
INSERT INTO `rt_settings` (`id`, `key`, `value`, `type`, `label`, `group`, `created_at`, `updated_at`) VALUES (4, 'kelurahan', 'BAHAGIA', 'text', 'Kelurahan / Desa', 'profil_rt', '2026-11-12 12:17:47', '2026-11-12 12:17:51');
INSERT INTO `rt_settings` (`id`, `key`, `value`, `type`, `label`, `group`, `created_at`, `updated_at`) VALUES (5, 'kecamatan', 'BABELAN', 'text', 'Kecamatan', 'profil_rt', '2026-11-12 12:17:47', '2026-11-12 12:17:51');
INSERT INTO `rt_settings` (`id`, `key`, `value`, `type`, `label`, `group`, `created_at`, `updated_at`) VALUES (6, 'kota', 'BEKASI', 'text', 'Kota / Kabupaten', 'profil_rt', '2026-11-12 12:17:47', '2026-11-12 12:17:51');
INSERT INTO `rt_settings` (`id`, `key`, `value`, `type`, `label`, `group`, `created_at`, `updated_at`) VALUES (7, 'provinsi', 'JAWA BARAT', 'text', 'Provinsi', 'profil_rt', '2026-11-12 12:17:47', '2026-11-12 12:17:51');
INSERT INTO `rt_settings` (`id`, `key`, `value`, `type`, `label`, `group`, `created_at`, `updated_at`) VALUES (8, 'alamat_kantor', 'Kantor Sekretariat RT 004, KP UJUNG HARAPAN RW 005, KEL.BAHAGIA, KEC. BABELAN, BEKASI', 'textarea', 'Alamat Kantor', 'profil_rt', '2026-11-12 12:17:47', '2026-11-12 12:17:51');
INSERT INTO `rt_settings` (`id`, `key`, `value`, `type`, `label`, `group`, `created_at`, `updated_at`) VALUES (9, 'gmaps_url', 'https://goo.gl/maps/th65nWubhMEtRcAX8?g_st=ac', 'text', 'Link Google Maps', 'profil_rt', '2026-11-12 12:17:47', '2026-11-12 12:17:47');
INSERT INTO `rt_settings` (`id`, `key`, `value`, `type`, `label`, `group`, `created_at`, `updated_at`) VALUES (10, 'gmaps_embed_url', 'https://maps.google.com/maps?q=-6.191065,107.023565&z=16&output=embed', 'text', 'Maps Embed URL', 'profil_rt', '2026-11-12 12:17:47', '2026-11-12 12:17:47');
INSERT INTO `rt_settings` (`id`, `key`, `value`, `type`, `label`, `group`, `created_at`, `updated_at`) VALUES (11, 'telepon_rt', '08128149448', 'text', 'No. Telepon RT', 'profil_rt', '2026-11-12 12:17:47', '2026-11-12 12:17:51');
INSERT INTO `rt_settings` (`id`, `key`, `value`, `type`, `label`, `group`, `created_at`, `updated_at`) VALUES (12, 'email_rt', 'rt004bahagia@gmail.com', 'text', 'Email RT', 'profil_rt', '2026-11-12 12:17:47', '2026-11-12 12:17:51');
INSERT INTO `rt_settings` (`id`, `key`, `value`, `type`, `label`, `group`, `created_at`, `updated_at`) VALUES (13, 'site_name', 'SMART-RT 004', 'text', 'Nama Situs', 'tampilan', '2026-11-12 12:17:47', '2026-11-12 12:17:51');
INSERT INTO `rt_settings` (`id`, `key`, `value`, `type`, `label`, `group`, `created_at`, `updated_at`) VALUES (14, 'tagline', 'Kerukunan & Kebersamaan Warga', 'text', 'Tagline / Slogan', 'tampilan', '2026-11-12 12:17:47', '2026-11-12 12:17:51');
INSERT INTO `rt_settings` (`id`, `key`, `value`, `type`, `label`, `group`, `created_at`, `updated_at`) VALUES (15, 'deskripsi', 'Portal resmi warga RT 004 / RW 005 Kelurahan Bahagia, Kecamatan Babelan, Bekasi. Mempermudah administrasi, pengaduan, dan iuran warga.', 'textarea', 'Deskripsi Singkat', 'tampilan', '2026-11-12 12:17:47', '2026-11-12 12:17:51');
INSERT INTO `rt_settings` (`id`, `key`, `value`, `type`, `label`, `group`, `created_at`, `updated_at`) VALUES (16, 'logo_path', NULL, 'image', 'Logo RT', 'tampilan', '2026-11-12 12:17:47', '2026-11-12 12:17:47');
INSERT INTO `rt_settings` (`id`, `key`, `value`, `type`, `label`, `group`, `created_at`, `updated_at`) VALUES (17, 'warna_aksen', '#10B981', 'text', 'Warna Aksen', 'tampilan', '2026-11-12 12:17:47', '2026-11-12 12:17:47');
INSERT INTO `rt_settings` (`id`, `key`, `value`, `type`, `label`, `group`, `created_at`, `updated_at`) VALUES (18, 'footer_text', 'RT 004 / RW 005 Kelurahan Bahagia, Babelan, Bekasi', 'text', 'Teks Footer', 'footer', '2026-11-12 12:17:47', '2026-11-12 12:17:51');
INSERT INTO `rt_settings` (`id`, `key`, `value`, `type`, `label`, `group`, `created_at`, `updated_at`) VALUES (19, 'copyright', '© 2026 SMART-RT 004', 'text', 'Teks Copyright', 'footer', '2026-11-12 12:17:47', '2026-11-12 12:17:51');
INSERT INTO `rt_settings` (`id`, `key`, `value`, `type`, `label`, `group`, `created_at`, `updated_at`) VALUES (20, 'wa_link', 'https://chat.whatsapp.com/rt004bahagia', 'text', 'WhatsApp Group', 'footer', '2026-11-12 12:17:47', '2026-11-12 12:17:51');
INSERT INTO `rt_settings` (`id`, `key`, `value`, `type`, `label`, `group`, `created_at`, `updated_at`) VALUES (21, 'instagram', 'https://instagram.com/rt004.bahagia', 'text', 'Instagram', 'footer', '2026-11-12 12:17:47', '2026-11-12 12:17:51');
INSERT INTO `rt_settings` (`id`, `key`, `value`, `type`, `label`, `group`, `created_at`, `updated_at`) VALUES (22, 'facebook', 'https://facebook.com/rt004.bahagia', 'text', 'Facebook', 'footer', '2026-11-12 12:17:47', '2026-11-12 12:17:51');
INSERT INTO `rt_settings` (`id`, `key`, `value`, `type`, `label`, `group`, `created_at`, `updated_at`) VALUES (23, 'youtube', 'https://youtube.com/rt004.bahagia', 'text', 'YouTube', 'footer', '2026-11-12 12:17:47', '2026-11-12 12:17:51');
INSERT INTO `rt_settings` (`id`, `key`, `value`, `type`, `label`, `group`, `created_at`, `updated_at`) VALUES (24, 'email_publik', 'rt004bahagia@gmail.com', 'text', 'Email Publik', 'footer', '2026-11-12 12:17:47', '2026-11-12 12:17:51');

-- --------------------------------------------------------
-- Table structure for table `sessions`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `sessions`;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `ip_address` varchar(45) NULL DEFAULT NULL,
  `user_agent` text NULL DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_last_activity_index` (`last_activity`),
  KEY `sessions_user_id_index` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------
-- Table structure for table `ticket_messages`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `ticket_messages`;
CREATE TABLE `ticket_messages` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `ticket_id` bigint(20) UNSIGNED NOT NULL,
  `sender_id` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `is_admin` tinyint(1) NOT NULL DEFAULT '0',
  `message` text NOT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_ticket_messages_sender_id` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION,
  CONSTRAINT `fk_ticket_messages_ticket_id` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `ticket_messages`
INSERT INTO `ticket_messages` (`id`, `ticket_id`, `sender_id`, `is_admin`, `message`, `created_at`, `updated_at`) VALUES (5, 3, NULL, 0, 'Selamat siang Admin RT, saya sudah transfer iuran bulanan kemarin malam melalui BCA, tapi statusnya masih Menunggu Verifikasi.', '2026-11-12 12:18:33', '2026-11-12 12:18:33');
INSERT INTO `ticket_messages` (`id`, `ticket_id`, `sender_id`, `is_admin`, `message`, `created_at`, `updated_at`) VALUES (6, 3, 1, 1, 'Halo Pak Ahmad, terima kasih infonya. Mutasi rekening sudah kami cek dan pembayaran Anda telah kami verifikasi lunas. Terima kasih atas partisipasinya!', '2026-11-12 12:18:33', '2026-11-12 12:18:33');
INSERT INTO `ticket_messages` (`id`, `ticket_id`, `sender_id`, `is_admin`, `message`, `created_at`, `updated_at`) VALUES (7, 4, NULL, 0, 'Halo Admin, mau bertanya biasanya berapa lama estimasi surat pengantar SKCK selesai ditandatangani?', '2026-11-12 12:18:33', '2026-11-12 12:18:33');
INSERT INTO `ticket_messages` (`id`, `ticket_id`, `sender_id`, `is_admin`, `message`, `created_at`, `updated_at`) VALUES (8, 4, 1, 1, 'Halo Pak Budi, estimasi proses 1x24 jam kerja di hari kerja. Jika berkas KTP dan KK sudah lengkap di aplikasi, surat akan segera kami terbitkan hari ini.', '2026-11-12 12:18:33', '2026-11-12 12:18:33');

-- --------------------------------------------------------
-- Table structure for table `tickets`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `tickets`;
CREATE TABLE `tickets` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `nomor_tiket` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `nama_lengkap` varchar(255) NOT NULL,
  `whatsapp` varchar(255) NOT NULL,
  `no_rumah` varchar(255) NULL DEFAULT NULL,
  `email` varchar(255) NULL DEFAULT NULL,
  `keperluan` varchar(255) NULL DEFAULT NULL,
  `kategori` varchar(255) NOT NULL,
  `judul` varchar(255) NOT NULL,
  `pesan` text NULL DEFAULT NULL,
  `lampiran_path` varchar(255) NULL DEFAULT NULL,
  `lampiran_original_name` varchar(255) NULL DEFAULT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'Menunggu Admin',
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tickets_nomor_tiket_unique` (`nomor_tiket`),
  CONSTRAINT `fk_tickets_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `tickets`
INSERT INTO `tickets` (`id`, `nomor_tiket`, `user_id`, `nama_lengkap`, `whatsapp`, `no_rumah`, `email`, `keperluan`, `kategori`, `judul`, `pesan`, `lampiran_path`, `lampiran_original_name`, `status`, `created_at`, `updated_at`) VALUES (3, 'TIK-202606-001', NULL, 'Ahmad Subarjo', '081298765431', '01', 'ahmad@smart-rt.test', 'Kendala Pembayaran Iuran', 'Iuran Warga', 'Bukti Transfer Iuran Belum Berubah Menjadi Terverifikasi', 'Selamat siang Admin RT, saya sudah transfer iuran bulanan kemarin malam melalui BCA, tapi statusnya masih Menunggu Verifikasi.', NULL, NULL, 'Selesai', '2026-11-12 12:18:33', '2026-11-12 12:18:33');
INSERT INTO `tickets` (`id`, `nomor_tiket`, `user_id`, `nama_lengkap`, `whatsapp`, `no_rumah`, `email`, `keperluan`, `kategori`, `judul`, `pesan`, `lampiran_path`, `lampiran_original_name`, `status`, `created_at`, `updated_at`) VALUES (4, 'TIK-202606-002', NULL, 'Budi Rohman', '081298765432', '02', 'budi@smart-rt.test', 'Pengajuan Surat', 'Administrasi', 'Berapa Lama Proses Pembuatan Surat Pengantar SKCK?', 'Halo Admin, mau bertanya biasanya berapa lama estimasi surat pengantar SKCK selesai ditandatangani?', NULL, NULL, 'Diproses', '2026-11-12 12:18:33', '2026-11-12 12:18:33');

-- --------------------------------------------------------
-- Table structure for table `user_login_histories`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `user_login_histories`;
CREATE TABLE `user_login_histories` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `ip_address` varchar(45) NULL DEFAULT NULL,
  `user_agent` text NULL DEFAULT NULL,
  `login_at` datetime NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_user_login_histories_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `user_login_histories`
INSERT INTO `user_login_histories` (`id`, `user_id`, `ip_address`, `user_agent`, `login_at`, `created_at`, `updated_at`) VALUES (1, 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/120.0.0.0 Safari/537.36', '2026-11-12 11:48:33', '2026-11-12 12:18:33', '2026-11-12 12:18:33');
INSERT INTO `user_login_histories` (`id`, `user_id`, `ip_address`, `user_agent`, `login_at`, `created_at`, `updated_at`) VALUES (2, 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/120.0.0.0 Safari/537.36', '2026-11-12 10:18:33', '2026-11-12 12:18:33', '2026-11-12 12:18:33');

-- --------------------------------------------------------
-- Table structure for table `users`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `users`;
CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` datetime NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(255) NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `role` varchar(50) NOT NULL DEFAULT 'warga',
  `warga_id` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `phone` varchar(255) NULL DEFAULT NULL,
  `profile_photo_path` varchar(255) NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  CONSTRAINT `fk_users_warga_id` FOREIGN KEY (`warga_id`) REFERENCES `wargas` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `users`
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role`, `warga_id`, `is_active`, `phone`, `profile_photo_path`) VALUES (1, 'Admin RT', 'admin@smart-rt.test', NULL, '$2y$12$TK3Svhr0t0YCxqN5Q.xRpevdxu4aFYaxjemNB/uJKK5n9BbGvmOjO', NULL, '2026-11-12 12:17:48', '2026-11-12 12:17:48', 'admin', NULL, 1, NULL, NULL);
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role`, `warga_id`, `is_active`, `phone`, `profile_photo_path`) VALUES (2, 'Ahmad Subarjo', 'ahmad@smart-rt.test', NULL, '$2y$12$z2V2N7hkFtDWqLBwAujAbu9nUJf3KBTtAAnEhrd1DouI/mj9GplcW', NULL, '2026-11-12 12:17:48', '2026-11-12 12:17:48', 'warga', 1, 1, '081298765431', NULL);
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role`, `warga_id`, `is_active`, `phone`, `profile_photo_path`) VALUES (3, 'Budi Hartono', 'budi@smart-rt.test', NULL, '$2y$12$jOTQVpPtdyqpb5Byod1W6ON3903OgAuH2BJxWXB8YXovieBcezG7W', NULL, '2026-11-12 12:17:49', '2026-11-12 12:17:49', 'warga', 4, 1, '081298765432', NULL);
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role`, `warga_id`, `is_active`, `phone`, `profile_photo_path`) VALUES (4, 'Hendra Wijaya', 'hendra@smart-rt.test', NULL, '$2y$12$wnvTsczxIvgvAX4ZMTa1i..W1G0m/9N4Rmd0K/1pSW4CLlcQD37zG', NULL, '2026-11-12 12:17:49', '2026-11-12 12:17:49', 'warga', 7, 1, '081298765433', NULL);
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role`, `warga_id`, `is_active`, `phone`, `profile_photo_path`) VALUES (5, 'Joko Prasetyo', 'joko@smart-rt.test', NULL, '$2y$12$Ko5t8VVzn1DG4e9P7JP6OO9CW7vTDAVDfNxfYSpqB3NtKBG78GkZm', NULL, '2026-11-12 12:17:50', '2026-11-12 12:17:50', 'warga', 9, 1, '081298765434', NULL);
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role`, `warga_id`, `is_active`, `phone`, `profile_photo_path`) VALUES (6, 'Fajar Nugroho', 'fajar@smart-rt.test', NULL, '$2y$12$vbeBvLVR6mf4eAfqjoVD2eMMIHQVw0xKK53kTcvHuYm.C9TNw5wRa', NULL, '2026-11-12 12:17:50', '2026-11-12 12:17:50', 'warga', 11, 1, '081298765435', NULL);
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role`, `warga_id`, `is_active`, `phone`, `profile_photo_path`) VALUES (7, 'Rian Hidayat', 'rian@smart-rt.test', NULL, '$2y$12$28TfBTTX1NutlytkZ4FuH.kmY2Hwjo5nA27Bvcx2ZJ2ZIsO2D7tpq', NULL, '2026-11-12 12:17:50', '2026-11-12 12:17:50', 'warga', 13, 1, '081298765436', NULL);
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role`, `warga_id`, `is_active`, `phone`, `profile_photo_path`) VALUES (8, 'Agus Saputra', 'agus@smart-rt.test', NULL, '$2y$12$q.0oLJIsiu9WoPwbWiC.ueBFTWIVGXJNkDcXQhtwN81WLEVwxJKYO', NULL, '2026-11-12 12:17:51', '2026-11-12 12:17:51', 'warga', 14, 1, '081298765437', NULL);

-- --------------------------------------------------------
-- Table structure for table `warga_profile_change_logs`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `warga_profile_change_logs`;
CREATE TABLE `warga_profile_change_logs` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `warga_id` bigint(20) UNSIGNED NULL DEFAULT NULL,
  `field` varchar(255) NOT NULL,
  `old_value` text NULL DEFAULT NULL,
  `new_value` text NULL DEFAULT NULL,
  `read_at` datetime NULL DEFAULT NULL,
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  `editor_id` bigint(20) UNSIGNED NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `fk_warga_profile_change_logs_editor_id` FOREIGN KEY (`editor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION,
  CONSTRAINT `fk_warga_profile_change_logs_user_id` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `fk_warga_profile_change_logs_warga_id` FOREIGN KEY (`warga_id`) REFERENCES `wargas` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `warga_profile_change_logs`
INSERT INTO `warga_profile_change_logs` (`id`, `user_id`, `warga_id`, `field`, `old_value`, `new_value`, `read_at`, `created_at`, `updated_at`, `editor_id`) VALUES (2, 2, 1, 'no_hp', '081200000000', '081298765431', '2026-11-09 12:18:33', '2026-11-12 12:18:33', '2026-11-12 12:18:33', 1);

-- --------------------------------------------------------
-- Table structure for table `wargas`
-- --------------------------------------------------------
DROP TABLE IF EXISTS `wargas`;
CREATE TABLE `wargas` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `hunian_id` bigint(20) UNSIGNED NOT NULL,
  `kartu_keluarga_id` bigint(20) UNSIGNED NOT NULL,
  `nama_lengkap` varchar(255) NOT NULL,
  `nik` varchar(255) NOT NULL,
  `jenis_kelamin` varchar(255) NULL DEFAULT NULL,
  `tempat_lahir` varchar(255) NULL DEFAULT NULL,
  `tanggal_lahir` date NULL DEFAULT NULL,
  `agama` varchar(255) NULL DEFAULT NULL,
  `pendidikan` varchar(255) NULL DEFAULT NULL,
  `pekerjaan` varchar(255) NULL DEFAULT NULL,
  `status_perkawinan` varchar(255) NULL DEFAULT NULL,
  `hubungan_keluarga` varchar(255) NULL DEFAULT NULL,
  `kewarganegaraan` varchar(255) NOT NULL DEFAULT 'WNI',
  `nama_ayah` varchar(255) NULL DEFAULT NULL,
  `nama_ibu` varchar(255) NULL DEFAULT NULL,
  `is_kepala_keluarga` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime NULL DEFAULT NULL,
  `updated_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `wargas_nik_unique` (`nik`),
  CONSTRAINT `fk_wargas_kartu_keluarga_id` FOREIGN KEY (`kartu_keluarga_id`) REFERENCES `kartu_keluargas` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `fk_wargas_hunian_id` FOREIGN KEY (`hunian_id`) REFERENCES `hunians` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table `wargas`
INSERT INTO `wargas` (`id`, `hunian_id`, `kartu_keluarga_id`, `nama_lengkap`, `nik`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `agama`, `pendidikan`, `pekerjaan`, `status_perkawinan`, `hubungan_keluarga`, `kewarganegaraan`, `nama_ayah`, `nama_ibu`, `is_kepala_keluarga`, `created_at`, `updated_at`) VALUES (1, 1, 1, 'Ahmad Subarjo', '3216061203800001', 'Laki-laki', 'Bekasi', '1980-03-12 00:00:00', 'Islam', 'S1 Teknik', 'Pegawai Negeri Sipil', 'Kawin', 'Kepala Keluarga', 'WNI', 'Suwito Subarjo', 'Sumarni', 1, '2026-11-12 12:17:48', '2026-11-12 12:17:48');
INSERT INTO `wargas` (`id`, `hunian_id`, `kartu_keluarga_id`, `nama_lengkap`, `nik`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `agama`, `pendidikan`, `pekerjaan`, `status_perkawinan`, `hubungan_keluarga`, `kewarganegaraan`, `nama_ayah`, `nama_ibu`, `is_kepala_keluarga`, `created_at`, `updated_at`) VALUES (2, 1, 1, 'Siti Aminah', '3216065504820001', 'Perempuan', 'Bandung', '1982-04-15 00:00:00', 'Islam', 'SMA', 'Mengurus Rumah Tangga', 'Kawin', 'Istri', 'WNI', 'Rahmat', 'Aminah', 0, '2026-11-12 12:17:48', '2026-11-12 12:17:48');
INSERT INTO `wargas` (`id`, `hunian_id`, `kartu_keluarga_id`, `nama_lengkap`, `nik`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `agama`, `pendidikan`, `pekerjaan`, `status_perkawinan`, `hubungan_keluarga`, `kewarganegaraan`, `nama_ayah`, `nama_ibu`, `is_kepala_keluarga`, `created_at`, `updated_at`) VALUES (3, 1, 1, 'Rizky Subarjo', '3216061010100001', 'Laki-laki', 'Bekasi', '2010-10-10 00:00:00', 'Islam', 'SMP', 'Pelajar', 'Belum Kawin', 'Anak', 'WNI', 'Ahmad Subarjo', 'Siti Aminah', 0, '2026-11-12 12:17:48', '2026-11-12 12:17:48');
INSERT INTO `wargas` (`id`, `hunian_id`, `kartu_keluarga_id`, `nama_lengkap`, `nik`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `agama`, `pendidikan`, `pekerjaan`, `status_perkawinan`, `hubungan_keluarga`, `kewarganegaraan`, `nama_ayah`, `nama_ibu`, `is_kepala_keluarga`, `created_at`, `updated_at`) VALUES (4, 2, 2, 'Budi Hartono', '3216061506850002', 'Laki-laki', 'Semarang', '1985-06-15 00:00:00', 'Kristen', 'D3 Bisnis', 'Wiraswasta', 'Kawin', 'Kepala Keluarga', 'WNI', 'Yohanes Hartono', 'Maria', 1, '2026-11-12 12:17:49', '2026-11-12 12:17:49');
INSERT INTO `wargas` (`id`, `hunian_id`, `kartu_keluarga_id`, `nama_lengkap`, `nik`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `agama`, `pendidikan`, `pekerjaan`, `status_perkawinan`, `hubungan_keluarga`, `kewarganegaraan`, `nama_ayah`, `nama_ibu`, `is_kepala_keluarga`, `created_at`, `updated_at`) VALUES (5, 2, 2, 'Lia Indriani', '3216064508880002', 'Perempuan', 'Surabaya', '1988-08-05 00:00:00', 'Kristen', 'S1 Ekonomi', 'Karyawan Swasta', 'Kawin', 'Istri', 'WNI', 'Hartanto', 'Indah', 0, '2026-11-12 12:17:49', '2026-11-12 12:17:49');
INSERT INTO `wargas` (`id`, `hunian_id`, `kartu_keluarga_id`, `nama_lengkap`, `nik`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `agama`, `pendidikan`, `pekerjaan`, `status_perkawinan`, `hubungan_keluarga`, `kewarganegaraan`, `nama_ayah`, `nama_ibu`, `is_kepala_keluarga`, `created_at`, `updated_at`) VALUES (6, 2, 2, 'Devi Hartono', '3216065212140002', 'Perempuan', 'Bekasi', '2014-12-12 00:00:00', 'Kristen', 'SD', 'Pelajar', 'Belum Kawin', 'Anak', 'WNI', 'Budi Hartono', 'Lia Indriani', 0, '2026-11-12 12:17:49', '2026-11-12 12:17:49');
INSERT INTO `wargas` (`id`, `hunian_id`, `kartu_keluarga_id`, `nama_lengkap`, `nik`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `agama`, `pendidikan`, `pekerjaan`, `status_perkawinan`, `hubungan_keluarga`, `kewarganegaraan`, `nama_ayah`, `nama_ibu`, `is_kepala_keluarga`, `created_at`, `updated_at`) VALUES (7, 3, 3, 'Hendra Wijaya', '3216062104880003', 'Laki-laki', 'Bogor', '1988-04-21 00:00:00', 'Islam', 'D3 Komputer', 'Karyawan Swasta', 'Kawin', 'Kepala Keluarga', 'WNI', 'Tirto Wijaya', 'Kartini', 1, '2026-11-12 12:17:49', '2026-11-12 12:17:49');
INSERT INTO `wargas` (`id`, `hunian_id`, `kartu_keluarga_id`, `nama_lengkap`, `nik`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `agama`, `pendidikan`, `pekerjaan`, `status_perkawinan`, `hubungan_keluarga`, `kewarganegaraan`, `nama_ayah`, `nama_ibu`, `is_kepala_keluarga`, `created_at`, `updated_at`) VALUES (8, 3, 3, 'Dewi Lestari', '3216065911900003', 'Perempuan', 'Cirebon', '1990-11-19 00:00:00', 'Islam', 'SMA', 'Karyawan Swasta', 'Kawin', 'Istri', 'WNI', 'Subandi', 'Sulasmi', 0, '2026-11-12 12:17:49', '2026-11-12 12:17:49');
INSERT INTO `wargas` (`id`, `hunian_id`, `kartu_keluarga_id`, `nama_lengkap`, `nik`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `agama`, `pendidikan`, `pekerjaan`, `status_perkawinan`, `hubungan_keluarga`, `kewarganegaraan`, `nama_ayah`, `nama_ibu`, `is_kepala_keluarga`, `created_at`, `updated_at`) VALUES (9, 4, 4, 'Joko Prasetyo', '3216060101780004', 'Laki-laki', 'Solo', '1978-01-01 00:00:00', 'Islam', 'S1 Hukum', 'Pegawai Negeri Sipil', 'Kawin', 'Kepala Keluarga', 'WNI', 'Siswanto', 'Ningsih', 1, '2026-11-12 12:17:49', '2026-11-12 12:17:49');
INSERT INTO `wargas` (`id`, `hunian_id`, `kartu_keluarga_id`, `nama_lengkap`, `nik`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `agama`, `pendidikan`, `pekerjaan`, `status_perkawinan`, `hubungan_keluarga`, `kewarganegaraan`, `nama_ayah`, `nama_ibu`, `is_kepala_keluarga`, `created_at`, `updated_at`) VALUES (10, 4, 4, 'Rina Wulandari', '3216064205810004', 'Perempuan', 'Yogyakarta', '1981-05-02 00:00:00', 'Islam', 'S1 Administrasi', 'Mengurus Rumah Tangga', 'Kawin', 'Istri', 'WNI', 'Sunardi', 'Pujiati', 0, '2026-11-12 12:17:49', '2026-11-12 12:17:49');
INSERT INTO `wargas` (`id`, `hunian_id`, `kartu_keluarga_id`, `nama_lengkap`, `nik`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `agama`, `pendidikan`, `pekerjaan`, `status_perkawinan`, `hubungan_keluarga`, `kewarganegaraan`, `nama_ayah`, `nama_ibu`, `is_kepala_keluarga`, `created_at`, `updated_at`) VALUES (11, 5, 5, 'Fajar Nugroho', '3216061909920005', 'Laki-laki', 'Bekasi', '1992-09-19 00:00:00', 'Islam', 'SMA', 'Karyawan Swasta', 'Kawin', 'Kepala Keluarga', 'WNI', 'Supriyadi', 'Ratna', 1, '2026-11-12 12:17:50', '2026-11-12 12:17:50');
INSERT INTO `wargas` (`id`, `hunian_id`, `kartu_keluarga_id`, `nama_lengkap`, `nik`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `agama`, `pendidikan`, `pekerjaan`, `status_perkawinan`, `hubungan_keluarga`, `kewarganegaraan`, `nama_ayah`, `nama_ibu`, `is_kepala_keluarga`, `created_at`, `updated_at`) VALUES (12, 5, 5, 'Yanti Purwanti', '3216066203940005', 'Perempuan', 'Karawang', '1994-03-22 00:00:00', 'Islam', 'SMA', 'Karyawan Swasta', 'Kawin', 'Istri', 'WNI', 'Kusnadi', 'Aisyah', 0, '2026-11-12 12:17:50', '2026-11-12 12:17:50');
INSERT INTO `wargas` (`id`, `hunian_id`, `kartu_keluarga_id`, `nama_lengkap`, `nik`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `agama`, `pendidikan`, `pekerjaan`, `status_perkawinan`, `hubungan_keluarga`, `kewarganegaraan`, `nama_ayah`, `nama_ibu`, `is_kepala_keluarga`, `created_at`, `updated_at`) VALUES (13, 6, 6, 'Rian Hidayat', '3216062508980006', 'Laki-laki', 'Medan', '1998-08-25 00:00:00', 'Islam', 'S1 Sedang Kuliah', 'Pelajar/Mahasiswa', 'Belum Kawin', 'Kepala Keluarga', 'WNI', 'Syamsul Hidayat', 'Fatimah', 1, '2026-11-12 12:17:50', '2026-11-12 12:17:50');
INSERT INTO `wargas` (`id`, `hunian_id`, `kartu_keluarga_id`, `nama_lengkap`, `nik`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `agama`, `pendidikan`, `pekerjaan`, `status_perkawinan`, `hubungan_keluarga`, `kewarganegaraan`, `nama_ayah`, `nama_ibu`, `is_kepala_keluarga`, `created_at`, `updated_at`) VALUES (14, 7, 7, 'Agus Saputra', '3216061212820007', 'Laki-laki', 'Malang', '1982-12-12 00:00:00', 'Islam', 'D3 Militer', 'Tentara Nasional Indonesia', 'Kawin', 'Kepala Keluarga', 'WNI', 'Sujatmiko', 'Endang', 1, '2026-11-12 12:17:51', '2026-11-12 12:17:51');
INSERT INTO `wargas` (`id`, `hunian_id`, `kartu_keluarga_id`, `nama_lengkap`, `nik`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `agama`, `pendidikan`, `pekerjaan`, `status_perkawinan`, `hubungan_keluarga`, `kewarganegaraan`, `nama_ayah`, `nama_ibu`, `is_kepala_keluarga`, `created_at`, `updated_at`) VALUES (15, 7, 7, 'Sri Wahyuni', '3216064505850007', 'Perempuan', 'Kediri', '1985-05-05 00:00:00', 'Islam', 'SMA', 'Mengurus Rumah Tangga', 'Kawin', 'Istri', 'WNI', 'Purnomo', 'Suprihatin', 0, '2026-11-12 12:17:51', '2026-11-12 12:17:51');
INSERT INTO `wargas` (`id`, `hunian_id`, `kartu_keluarga_id`, `nama_lengkap`, `nik`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `agama`, `pendidikan`, `pekerjaan`, `status_perkawinan`, `hubungan_keluarga`, `kewarganegaraan`, `nama_ayah`, `nama_ibu`, `is_kepala_keluarga`, `created_at`, `updated_at`) VALUES (16, 8, 8, 'Dedi Kurniawan', '3216061405830008', 'Laki-laki', 'Palembang', '1983-05-14 00:00:00', 'Islam', 'S1 Teknik', 'Karyawan Swasta', 'Kawin', 'Kepala Keluarga', 'WNI', 'Burhanuddin', 'Rosidah', 1, '2026-11-12 12:17:51', '2026-11-12 12:17:51');
INSERT INTO `wargas` (`id`, `hunian_id`, `kartu_keluarga_id`, `nama_lengkap`, `nik`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `agama`, `pendidikan`, `pekerjaan`, `status_perkawinan`, `hubungan_keluarga`, `kewarganegaraan`, `nama_ayah`, `nama_ibu`, `is_kepala_keluarga`, `created_at`, `updated_at`) VALUES (17, 8, 8, 'Mega Utami', '3216065409860008', 'Perempuan', 'Lampung', '1986-09-14 00:00:00', 'Islam', 'S1 Komunikasi', 'Mengurus Rumah Tangga', 'Kawin', 'Istri', 'WNI', 'Syarif', 'Ratna', 0, '2026-11-12 12:17:51', '2026-11-12 12:17:51');
INSERT INTO `wargas` (`id`, `hunian_id`, `kartu_keluarga_id`, `nama_lengkap`, `nik`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `agama`, `pendidikan`, `pekerjaan`, `status_perkawinan`, `hubungan_keluarga`, `kewarganegaraan`, `nama_ayah`, `nama_ibu`, `is_kepala_keluarga`, `created_at`, `updated_at`) VALUES (18, 9, 9, 'Edi Susanto', '3216061706890009', 'Laki-laki', 'Cianjur', '1989-06-17 00:00:00', 'Islam', 'SMP', 'Buruh Harian Lepas', 'Kawin', 'Kepala Keluarga', 'WNI', 'Junaedi', 'Aminah', 1, '2026-11-12 12:17:51', '2026-11-12 12:17:51');
INSERT INTO `wargas` (`id`, `hunian_id`, `kartu_keluarga_id`, `nama_lengkap`, `nik`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `agama`, `pendidikan`, `pekerjaan`, `status_perkawinan`, `hubungan_keluarga`, `kewarganegaraan`, `nama_ayah`, `nama_ibu`, `is_kepala_keluarga`, `created_at`, `updated_at`) VALUES (19, 9, 9, 'Nurul Hidayah', '3216064208910009', 'Perempuan', 'Garut', '1991-08-02 00:00:00', 'Islam', 'SMP', 'Buruh Pabrik', 'Kawin', 'Istri', 'WNI', 'Mulyadi', 'Halimah', 0, '2026-11-12 12:17:51', '2026-11-12 12:17:51');
INSERT INTO `wargas` (`id`, `hunian_id`, `kartu_keluarga_id`, `nama_lengkap`, `nik`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `agama`, `pendidikan`, `pekerjaan`, `status_perkawinan`, `hubungan_keluarga`, `kewarganegaraan`, `nama_ayah`, `nama_ibu`, `is_kepala_keluarga`, `created_at`, `updated_at`) VALUES (20, 10, 10, 'Yusuf Maulana', '3216061010770010', 'Laki-laki', 'Tasikmalaya', '1977-10-10 00:00:00', 'Islam', 'SMA', 'Pensiunan', 'Kawin', 'Kepala Keluarga', 'WNI', 'Kurnia', 'Kokom', 1, '2026-11-12 12:17:51', '2026-11-12 12:17:51');
INSERT INTO `wargas` (`id`, `hunian_id`, `kartu_keluarga_id`, `nama_lengkap`, `nik`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `agama`, `pendidikan`, `pekerjaan`, `status_perkawinan`, `hubungan_keluarga`, `kewarganegaraan`, `nama_ayah`, `nama_ibu`, `is_kepala_keluarga`, `created_at`, `updated_at`) VALUES (21, 10, 10, 'Fatimah', '3216064112790010', 'Perempuan', 'Garut', '1979-12-01 00:00:00', 'Islam', 'SMA', 'Mengurus Rumah Tangga', 'Kawin', 'Istri', 'WNI', 'Ujang', 'Euis', 0, '2026-11-12 12:17:51', '2026-11-12 12:17:51');

SET FOREIGN_KEY_CHECKS = 1;
COMMIT;
