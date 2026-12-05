-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.30 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.1.0.6537
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for db_praktikum
CREATE DATABASE IF NOT EXISTS `db_praktikum` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `db_praktikum`;

-- Dumping structure for table db_praktikum.jadwal_praktikum
DROP TABLE IF EXISTS `jadwal_praktikum`;
CREATE TABLE IF NOT EXISTS `jadwal_praktikum` (
  `kode_jadwal` varchar(10) NOT NULL,
  `mata_praktikum` varchar(60) DEFAULT NULL,
  `kelas` varchar(10) DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `jam_mulai` time DEFAULT NULL,
  `jam_selesai` time DEFAULT NULL,
  `ruang_lab` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`kode_jadwal`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table db_praktikum.jadwal_praktikum: ~4 rows (approximately)
INSERT INTO `jadwal_praktikum` (`kode_jadwal`, `mata_praktikum`, `kelas`, `tanggal`, `jam_mulai`, `jam_selesai`, `ruang_lab`) VALUES
	('01P001', 'Biologi', 'MIPA 2', '2026-12-10', '08:00:00', '09:00:00', 'Lab 2'),
	('02P001', 'Kimia', 'MIPA 1', '2026-12-11', '08:00:00', '10:00:00', 'Lab 5'),
	('05P001', 'Geografi', 'IPS 2', '2026-12-13', '08:15:00', '09:15:00', 'Lab 5'),
	('06P001', 'Sosial', 'IPS 1', '2026-12-14', '10:00:00', '11:00:00', 'Lab 4');

-- Dumping structure for table db_praktikum.users
DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(30) NOT NULL,
  `password` char(64) NOT NULL,
  `nama_lengkap` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Dumping data for table db_praktikum.users: ~0 rows (approximately)
INSERT INTO `users` (`id`, `username`, `password`, `nama_lengkap`) VALUES
	(1, 'amel', '5994471abb01112afcc18159f6cc74b4f511b99806da59b3caf5a9c173cacfc5', 'Administrator Lab');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
