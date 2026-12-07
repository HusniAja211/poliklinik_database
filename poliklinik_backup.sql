/*M!999999\- enable the sandbox mode */ 
-- ============================================================================
-- DOKUMENTASI BACKUP DATABASE: POLIKLINIK
-- DBMS           : MariaDB 10.11.18 (Linux x86_64)
-- Tanggal Backup : 29 November 2026
-- Deskripsi      : File dump lengkap berisi struktur DDL (8 tabel), data uji
--                  (10 baris per tabel), 3 Trigger stok obat, dan 6 View.
-- ============================================================================

-- MariaDB dump 10.19  Distrib 10.11.18-MariaDB, for Linux (x86_64)
--
-- Host: localhost    Database: poliklinik
-- ------------------------------------------------------
-- Server version	10.11.18-MariaDB

-- Konfigurasi awal sesi: menonaktifkan sementara pengecekan Foreign Key dan Unique
-- agar proses restore tabel yang tersusun secara alfabetis berjalan tanpa error.
/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Pembuatan dan aktivasi database utama: `poliklinik`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `poliklinik` /*!40100 DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci */;

USE `poliklinik`;

-- ============================================================================
-- 1. TABEL TRANSAKSI: `detail_obat`
-- Menyimpan rincian resep obat yang diberikan pada setiap pemeriksaan.
-- Memiliki Foreign Key ke tabel `pemeriksaan` dan `obat`.
-- ============================================================================

DROP TABLE IF EXISTS `detail_obat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `detail_obat` (
  `id_detail_obat` int(11) NOT NULL AUTO_INCREMENT,
  `id_pemeriksaan` int(11) NOT NULL,
  `id_obat` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `dosis` varchar(100) NOT NULL,
  `aturan_pakai` varchar(100) NOT NULL,
  PRIMARY KEY (`id_detail_obat`),
  KEY `fk_detail_pemeriksaan` (`id_pemeriksaan`),
  KEY `fk_detail_obat` (`id_obat`),
  CONSTRAINT `fk_detail_obat` FOREIGN KEY (`id_obat`) REFERENCES `obat` (`id_obat`),
  CONSTRAINT `fk_detail_pemeriksaan` FOREIGN KEY (`id_pemeriksaan`) REFERENCES `pemeriksaan` (`id_pemeriksaan`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- Pengisian 10 data uji pada tabel `detail_obat`
LOCK TABLES `detail_obat` WRITE;
/*!40000 ALTER TABLE `detail_obat` DISABLE KEYS */;
INSERT INTO `detail_obat` VALUES
(1,1,1,2,'500 mg','3 x 1 tablet sesudah makan'),
(2,1,7,1,'500 mg','1 x 1 tablet pagi hari'),
(3,2,2,2,'500 mg','3 x 1 kapsul harus dihabiskan'),
(4,2,6,1,'60 ml','3 x 1 sendok takar sesudah makan'),
(5,3,5,2,'20 mg','2 x 1 kapsul sebelum makan'),
(6,4,4,1,'10 mg','1 x 1 tablet malam hari'),
(7,5,3,2,'400 mg','3 x 1 tablet sesudah makan'),
(8,6,7,1,'500 mg','1 x 1 tablet sesudah makan'),
(9,7,8,3,'5 mg','1 x 1 tablet pagi hari'),
(10,8,2,2,'500 mg','3 x 1 kapsul sesudah makan');
/*!40000 ALTER TABLE `detail_obat` ENABLE KEYS */;
UNLOCK TABLES;

-- Trigger 1 (INSERT): Otomatis mengurangi stok pada tabel `obat` saat resep ditambahkan
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50003 TRIGGER trg_after_insert_detail_obat
AFTER INSERT ON detail_obat
FOR EACH ROW
BEGIN
    UPDATE obat
    SET stok = stok - NEW.jumlah
    WHERE id_obat = NEW.id_obat;
END 
*/;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

-- Trigger 2 (UPDATE): Otomatis menyesuaikan selisih stok pada tabel `obat` saat jumlah resep diubah
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50003 TRIGGER trg_after_update_detail_obat
AFTER UPDATE ON detail_obat
FOR EACH ROW
BEGIN
    UPDATE obat
    SET stok = stok + OLD.jumlah - NEW.jumlah
    WHERE id_obat = NEW.id_obat;
END 
*/;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

-- Trigger 3 (DELETE): Otomatis mengembalikan stok pada tabel `obat` saat item resep dihapus
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50003 TRIGGER trg_after_delete_detail_obat
AFTER DELETE ON detail_obat
FOR EACH ROW
BEGIN
    UPDATE obat
    SET stok = stok + OLD.jumlah
    WHERE id_obat = OLD.id_obat;
END 
*/;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

-- ============================================================================
-- 2. TABEL MASTER: `dokter`
-- Menyimpan data identitas tenaga medis dokter yang bertugas di poliklinik.
-- ============================================================================

DROP TABLE IF EXISTS `dokter`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `dokter` (
  `id_dokter` int(11) NOT NULL AUTO_INCREMENT,
  `kode_dokter` varchar(20) NOT NULL,
  `nama_dokter` varchar(100) NOT NULL,
  `telepon` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_dokter`),
  UNIQUE KEY `kode_dokter` (`kode_dokter`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- Pengisian 10 data uji pada tabel `dokter` (DOK-009 & DOK-010 belum menangani pemeriksaan)
LOCK TABLES `dokter` WRITE;
/*!40000 ALTER TABLE `dokter` DISABLE KEYS */;
INSERT INTO `dokter` VALUES
(1,'DOK-001','dr. Hendra Kusuma','081522223301'),
(2,'DOK-002','dr. Ratna Dewi','081522223302'),
(3,'DOK-003','dr. Irfan Hakim','081522223303'),
(4,'DOK-004','dr. Melisa Putri','081522223304'),
(5,'DOK-005','dr. Surya Saputra','081522223305'),
(6,'DOK-006','dr. Nadia Utami','081522223306'),
(7,'DOK-007','dr. Reza Rahadian','081522223307'),
(8,'DOK-008','dr. Kartika Sari','081522223308'),
(9,'DOK-009','dr. Dimas Anggara','081522223309'),
(10,'DOK-010','dr. Anisa Rahma','081522223310');
/*!40000 ALTER TABLE `dokter` ENABLE KEYS */;
UNLOCK TABLES;

-- ============================================================================
-- 3. TABEL MASTER: `obat`
-- Menyimpan katalog obat, kategori, dosis, stok terkini, harga, dan kadaluwarsa.
-- ============================================================================

DROP TABLE IF EXISTS `obat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `obat` (
  `id_obat` int(11) NOT NULL AUTO_INCREMENT,
  `kode_obat` varchar(20) NOT NULL,
  `nama_obat` varchar(100) NOT NULL,
  `satuan_obat` varchar(30) NOT NULL,
  `kategori_obat` varchar(50) DEFAULT NULL,
  `dosis` varchar(100) DEFAULT NULL,
  `stok` int(11) NOT NULL,
  `harga_beli` decimal(12,2) NOT NULL,
  `harga_jual` decimal(12,2) NOT NULL,
  `tanggal_kadaluwarsa` date DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `efek_samping` text DEFAULT NULL,
  PRIMARY KEY (`id_obat`),
  UNIQUE KEY `kode_obat` (`kode_obat`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- Pengisian 10 data uji pada tabel `obat` (nilai stok sudah terpotong otomatis oleh Trigger)
LOCK TABLES `obat` WRITE;
/*!40000 ALTER TABLE `obat` DISABLE KEYS */;
INSERT INTO `obat` VALUES
(1,'OBT-001','Paracetamol 500mg','Strip','Analgesik','500 mg',148,3500.00,5000.00,'2028-05-10','Obat penurun demam dan pereda nyeri ringan','Mual ringan jika dikonsumsi berlebihan'),
(2,'OBT-002','Amoxicillin 500mg','Strip','Antibiotik','500 mg',76,6000.00,9000.00,'2027-11-20','Antibiotik untuk infeksi bakteri','Diare, ruam kulit'),
(3,'OBT-003','Ibuprofen 400mg','Strip','Antiinflamasi','400 mg',93,5000.00,7500.00,'2028-02-15','Pereda nyeri dan peradangan','Nyeri ulu hati'),
(4,'OBT-004','Cetirizine 10mg','Strip','Antihistamin','10 mg',119,4000.00,6500.00,'2028-08-01','Obat pereda gejala alergi','Mengantuk ringan'),
(5,'OBT-005','Omeprazole 20mg','Strip','Antasida','20 mg',58,8000.00,12000.00,'2027-09-30','Penurun asam lambung','Sakit kepala, mual'),
(6,'OBT-006','OBH Combi Batuk','Botol','Ekspektoran','60 ml',44,14000.00,19000.00,'2027-12-12','Sirup pereda batuk berdahak','Mengantuk'),
(7,'OBT-007','Vitamin C 500mg','Botol','Suplemen','500 mg',198,15000.00,22000.00,'2029-01-15','Suplemen daya tahan tubuh','Gangguan pencernaan jika dosis tinggi'),
(8,'OBT-008','Amlodipine 5mg','Strip','Antihipertensi','5 mg',67,7500.00,11000.00,'2028-04-18','Obat penurun tekanan darah tinggi','Pusing, bengkak pada pergelangan kaki'),
(9,'OBT-009','Salbutamol 2mg','Strip','Bronkodilator','2 mg',40,4500.00,7000.00,'2027-10-05','Obat pelega saluran pernapasan/asma','Tremor ringan, jantung berdebar'),
(10,'OBT-010','Metformin 500mg','Strip','Antidiabetes','500 mg',85,5500.00,8500.00,'2028-06-22','Obat pengontrol gula darah diabetes tipe 2','Mual, kembung');
/*!40000 ALTER TABLE `obat` ENABLE KEYS */;
UNLOCK TABLES;

-- ============================================================================
-- 4. TABEL MASTER: `pasien`
-- Menyimpan data identitas pasien yang terdaftar di poliklinik.
-- ============================================================================

DROP TABLE IF EXISTS `pasien`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pasien` (
  `id_pasien` int(11) NOT NULL AUTO_INCREMENT,
  `nama_pasien` varchar(100) NOT NULL,
  `telepon` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_pasien`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- Pengisian 10 data uji pada tabel `pasien` (id_pasien 9 & 10 belum memiliki transaksi pemeriksaan)
LOCK TABLES `pasien` WRITE;
/*!40000 ALTER TABLE `pasien` DISABLE KEYS */;
INSERT INTO `pasien` VALUES
(1,'Ahmad Fauzi','081234567801'),
(2,'Siti Aminah','081234567802'),
(3,'Budi Santoso','081234567803'),
(4,'Dewi Lestari','081234567804'),
(5,'Rizky Pratama','081234567805'),
(6,'Nurul Hidayah','081234567806'),
(7,'Andi Wijaya','081234567807'),
(8,'Fitriani Putri','081234567808'),
(9,'Hendra Gunawan','081234567809'),
(10,'Maya Sari',NULL);
/*!40000 ALTER TABLE `pasien` ENABLE KEYS */;
UNLOCK TABLES;

-- ============================================================================
-- 5. TABEL TRANSAKSI: `pembayaran`
-- Menyimpan transaksi administrasi pembayaran layanan pemeriksaan.
-- Memiliki Foreign Key ke tabel `pemeriksaan` dan `petugas`.
-- ============================================================================

DROP TABLE IF EXISTS `pembayaran`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pembayaran` (
  `id_pembayaran` int(11) NOT NULL AUTO_INCREMENT,
  `kode_pembayaran` varchar(20) NOT NULL,
  `id_pemeriksaan` int(11) NOT NULL,
  `id_petugas` int(11) NOT NULL,
  `tanggal_pembayaran` datetime NOT NULL,
  `total_biaya` decimal(12,2) NOT NULL,
  `metode_pembayaran` varchar(30) NOT NULL,
  `status_pembayaran` varchar(20) NOT NULL,
  PRIMARY KEY (`id_pembayaran`),
  UNIQUE KEY `kode_pembayaran` (`kode_pembayaran`),
  KEY `fk_pembayaran_pemeriksaan` (`id_pemeriksaan`),
  KEY `fk_pembayaran_petugas` (`id_petugas`),
  CONSTRAINT `fk_pembayaran_pemeriksaan` FOREIGN KEY (`id_pemeriksaan`) REFERENCES `pemeriksaan` (`id_pemeriksaan`),
  CONSTRAINT `fk_pembayaran_petugas` FOREIGN KEY (`id_petugas`) REFERENCES `petugas` (`id_petugas`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- Pengisian 10 data uji pada tabel `pembayaran`
LOCK TABLES `pembayaran` WRITE;
/*!40000 ALTER TABLE `pembayaran` DISABLE KEYS */;
INSERT INTO `pembayaran` VALUES
(1,'BYR-20261101',1,1,'2026-11-01 09:00:00',82000.00,'Tunai','Lunas'),
(2,'BYR-20261102',2,1,'2026-11-01 09:45:00',87000.00,'QRIS','Lunas'),
(3,'BYR-20261103',3,2,'2026-11-02 10:30:00',74000.00,'Transfer','Lunas'),
(4,'BYR-20261104',4,2,'2026-11-02 11:45:00',56500.00,'Tunai','Lunas'),
(5,'BYR-20261105',5,3,'2026-11-03 09:15:00',65000.00,'Debit','Lunas'),
(6,'BYR-20261106',6,3,'2026-11-04 13:35:00',72000.00,'QRIS','Lunas'),
(7,'BYR-20261107',7,4,'2026-11-05 14:30:00',83000.00,'Transfer','Lunas'),
(8,'BYR-20261108',8,4,'2026-11-06 10:00:00',68000.00,'Tunai','Lunas'),
(9,'BYR-20261109',9,5,'2026-11-07 11:10:00',50000.00,'Tunai','Belum Lunas'),
(10,'BYR-20261110',10,5,'2026-11-08 15:45:00',78500.00,'QRIS','Lunas');
/*!40000 ALTER TABLE `pembayaran` ENABLE KEYS */;
UNLOCK TABLES;

-- ============================================================================
-- 6. TABEL TRANSAKSI: `pemeriksaan`
-- Menyimpan rekam medis kunjungan pemeriksaan pasien bersama dokter & perawat.
-- Memiliki Foreign Key ke tabel `pasien`, `dokter`, dan `perawat`.
-- ============================================================================

DROP TABLE IF EXISTS `pemeriksaan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pemeriksaan` (
  `id_pemeriksaan` int(11) NOT NULL AUTO_INCREMENT,
  `id_pasien` int(11) NOT NULL,
  `id_dokter` int(11) NOT NULL,
  `id_perawat` int(11) NOT NULL,
  `tanggal_pemeriksaan` datetime NOT NULL,
  `keluhan` text DEFAULT NULL,
  `diagnosis` text DEFAULT NULL,
  `tindakan` text DEFAULT NULL,
  PRIMARY KEY (`id_pemeriksaan`),
  KEY `fk_pemeriksaan_pasien` (`id_pasien`),
  KEY `fk_pemeriksaan_dokter` (`id_dokter`),
  KEY `fk_pemeriksaan_perawat` (`id_perawat`),
  CONSTRAINT `fk_pemeriksaan_dokter` FOREIGN KEY (`id_dokter`) REFERENCES `dokter` (`id_dokter`),
  CONSTRAINT `fk_pemeriksaan_pasien` FOREIGN KEY (`id_pasien`) REFERENCES `pasien` (`id_pasien`),
  CONSTRAINT `fk_pemeriksaan_perawat` FOREIGN KEY (`id_perawat`) REFERENCES `perawat` (`id_perawat`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- Pengisian 10 data uji pada tabel `pemeriksaan`
LOCK TABLES `pemeriksaan` WRITE;
/*!40000 ALTER TABLE `pemeriksaan` DISABLE KEYS */;
INSERT INTO `pemeriksaan` VALUES
(1,1,1,1,'2026-11-01 08:30:00','Demam tinggi dan sakit kepala sejak 2 hari lalu','Febris / Demam Akut','Pemeriksaan fisik dan pemberian obat penurun panas'),
(2,2,2,2,'2026-11-01 09:15:00','Batuk berdahak dan tenggorokan nyeri','ISPA','Pemeriksaan tenggorokan dan terapi antibiotik'),
(3,3,1,3,'2026-11-02 10:00:00','Nyeri ulu hati dan mual setelah makan pedas','Gastritis Akut','Pemberian obat penetral asam lambung'),
(4,4,3,1,'2026-11-02 11:20:00','Gatal-gatal dan bentol merah pada kulit','Urtikaria / Alergi','Pemberian antihistamin oral'),
(5,5,4,4,'2026-11-03 08:45:00','Nyeri sendi lutut kanan setelah olahraga','Myalgia / Nyeri Otot','Kompres dingin dan pemberian antiinflamasi'),
(6,1,2,2,'2026-11-04 13:10:00','Kontrol demam dan lemas','Pemulihan Infeksi Virus','Edukasi istirahat dan pemberian suplemen'),
(7,6,5,5,'2026-11-05 14:00:00','Pusing berputar dan tengkuk terasa berat','Hipertensi Grade 1','Pengukuran tekanan darah dan terapi antihipertensi'),
(8,7,6,6,'2026-11-06 09:30:00','Demam disertai nyeri menelan','Faringitis Akut','Pemeriksaan faring dan pemberian antibiotik'),
(9,8,7,7,'2026-11-07 10:45:00','Sakit gigi berlubang bagian geraham bawah','Pulpitis Akut','Pemberian pereda nyeri sementara'),
(10,2,8,8,'2026-11-08 15:20:00','Alergi debu dan bersin-bersin pagi hari','Rhinitis Alergi','Pemberian antihistamin dan vitamin');
/*!40000 ALTER TABLE `pemeriksaan` ENABLE KEYS */;
UNLOCK TABLES;

-- ============================================================================
-- 7. TABEL MASTER: `perawat`
-- Menyimpan data identitas tenaga keperawatan yang mendampingi pemeriksaan.
-- ============================================================================

DROP TABLE IF EXISTS `perawat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `perawat` (
  `id_perawat` int(11) NOT NULL AUTO_INCREMENT,
  `kode_perawat` varchar(20) NOT NULL,
  `nama_perawat` varchar(100) NOT NULL,
  `telepon` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_perawat`),
  UNIQUE KEY `kode_perawat` (`kode_perawat`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- Pengisian 10 data uji pada tabel `perawat`
LOCK TABLES `perawat` WRITE;
/*!40000 ALTER TABLE `perawat` DISABLE KEYS */;
INSERT INTO `perawat` VALUES
(1,'PRW-001','Ns. Rina Marlina','081311112201'),
(2,'PRW-002','Ns. Dedi Kurniawan','081311112202'),
(3,'PRW-003','Ns. Lina Susanti','081311112203'),
(4,'PRW-004','Ns. Agus Setiawan','081311112204'),
(5,'PRW-005','Ns. Yuni Astuti','081311112205'),
(6,'PRW-006','Ns. Bambang Pamungkas','081311112206'),
(7,'PRW-007','Ns. Sari Indah','081311112207'),
(8,'PRW-008','Ns. Eko Prasetyo','081311112208'),
(9,'PRW-009','Ns. Wulandari','081311112209'),
(10,'PRW-010','Ns. Fajar Nugroho','081311112210');
/*!40000 ALTER TABLE `perawat` ENABLE KEYS */;
UNLOCK TABLES;

-- ============================================================================
-- 8. TABEL MASTER: `petugas`
-- Menyimpan data identitas petugas administrasi dan kasir poliklinik.
-- ============================================================================

DROP TABLE IF EXISTS `petugas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `petugas` (
  `id_petugas` int(11) NOT NULL AUTO_INCREMENT,
  `kode_petugas` varchar(20) NOT NULL,
  `nama_petugas` varchar(100) NOT NULL,
  PRIMARY KEY (`id_petugas`),
  UNIQUE KEY `kode_petugas` (`kode_petugas`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- Pengisian 10 data uji pada tabel `petugas`
LOCK TABLES `petugas` WRITE;
/*!40000 ALTER TABLE `petugas` DISABLE KEYS */;
INSERT INTO `petugas` VALUES
(1,'PTG-001','Taufik Hidayat'),
(2,'PTG-002','Nadia Maharani'),
(3,'PTG-003','Galih Pratama'),
(4,'PTG-004','Putri Ayu'),
(5,'PTG-005','Rendi Saputra'),
(6,'PTG-006','Intan Permata'),
(7,'PTG-007','Bayu Aji'),
(8,'PTG-008','Citra Kirana'),
(9,'PTG-009','Ilham Ramadhan'),
(10,'PTG-010','Vina Panduwinata');
/*!40000 ALTER TABLE `petugas` ENABLE KEYS */;
UNLOCK TABLES;

-- ============================================================================
-- 9. STRUKTUR SEMENTARA UNTUK VIEW (PLACEHOLDER)
-- Dibuat sementara oleh mysqldump untuk mencegah konflik dependensi
-- sebelum definisi akhir setiap View dibangun pada bagian bawah.
-- ============================================================================

DROP TABLE IF EXISTS `v_filter_obat`;
/*!50001 DROP VIEW IF EXISTS `v_filter_obat`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `v_filter_obat` AS SELECT
 NULL AS `kode_obat`,
 NULL AS `nama_obat`,
 NULL AS `kategori_obat`,
 NULL AS `stok`,
 NULL AS `harga_jual` */;
SET character_set_client = @saved_cs_client;

DROP TABLE IF EXISTS `v_full_pasien_pemeriksaan`;
/*!50001 DROP VIEW IF EXISTS `v_full_pasien_pemeriksaan`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `v_full_pasien_pemeriksaan` AS SELECT
 NULL AS `id_pasien`,
 NULL AS `nama_pasien`,
 NULL AS `id_pemeriksaan`,
 NULL AS `tanggal_pemeriksaan`,
 NULL AS `diagnosis` */;
SET character_set_client = @saved_cs_client;

DROP TABLE IF EXISTS `v_inner_pemeriksaan`;
/*!50001 DROP VIEW IF EXISTS `v_inner_pemeriksaan`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `v_inner_pemeriksaan` AS SELECT
 NULL AS `id_pemeriksaan`,
 NULL AS `nama_pasien`,
 NULL AS `nama_dokter`,
 NULL AS `tanggal_pemeriksaan`,
 NULL AS `diagnosis`,
 NULL AS `kode_pembayaran`,
 NULL AS `total_biaya`,
 NULL AS `nama_petugas` */;
SET character_set_client = @saved_cs_client;

DROP TABLE IF EXISTS `v_left_dokter_pemeriksaan`;
/*!50001 DROP VIEW IF EXISTS `v_left_dokter_pemeriksaan`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `v_left_dokter_pemeriksaan` AS SELECT
 NULL AS `kode_dokter`,
 NULL AS `nama_dokter`,
 NULL AS `id_pemeriksaan`,
 NULL AS `tanggal_pemeriksaan`,
 NULL AS `diagnosis` */;
SET character_set_client = @saved_cs_client;

DROP TABLE IF EXISTS `v_rekap_pembayaran`;
/*!50001 DROP VIEW IF EXISTS `v_rekap_pembayaran`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `v_rekap_pembayaran` AS SELECT
 NULL AS `metode_pembayaran`,
 NULL AS `jumlah_transaksi`,
 NULL AS `total_pendapatan` */;
SET character_set_client = @saved_cs_client;

DROP TABLE IF EXISTS `v_right_detail_obat`;
/*!50001 DROP VIEW IF EXISTS `v_right_detail_obat`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8mb4;
/*!50001 CREATE VIEW `v_right_detail_obat` AS SELECT
 NULL AS `id_detail_obat`,
 NULL AS `id_pemeriksaan`,
 NULL AS `kode_obat`,
 NULL AS `nama_obat`,
 NULL AS `stok` */;
SET character_set_client = @saved_cs_client;

-- ============================================================================
-- 10. DEFINISI AKHIR OBJEK VIEW VIRTUAL
-- ============================================================================

USE `poliklinik`;

-- View 1 (`v_filter_obat`): Menyimpan filter logika AND & OR untuk stok/harga obat atau kategori Suplemen
/*!50001 DROP VIEW IF EXISTS `v_filter_obat`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb3 */;
/*!50001 SET character_set_results     = utf8mb3 */;
/*!50001 SET collation_connection      = utf8mb3_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50001 VIEW `v_filter_obat` AS select `obat`.`kode_obat` AS `kode_obat`,`obat`.`nama_obat` AS `nama_obat`,`obat`.`kategori_obat` AS `kategori_obat`,`obat`.`stok` AS `stok`,`obat`.`harga_jual` AS `harga_jual` from `obat` where `obat`.`stok` > 70 and `obat`.`harga_jual` < 10000.00 or `obat`.`kategori_obat` = 'Suplemen' */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

-- View 2 (`v_full_pasien_pemeriksaan`): Simulasi FULL OUTER JOIN (UNION LEFT & RIGHT JOIN) pasien dan pemeriksaan
/*!50001 DROP VIEW IF EXISTS `v_full_pasien_pemeriksaan`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb3 */;
/*!50001 SET character_set_results     = utf8mb3 */;
/*!50001 SET collation_connection      = utf8mb3_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50001 VIEW `v_full_pasien_pemeriksaan` AS select `ps`.`id_pasien` AS `id_pasien`,`ps`.`nama_pasien` AS `nama_pasien`,`p`.`id_pemeriksaan` AS `id_pemeriksaan`,`p`.`tanggal_pemeriksaan` AS `tanggal_pemeriksaan`,`p`.`diagnosis` AS `diagnosis` from (`pasien` `ps` left join `pemeriksaan` `p` on(`ps`.`id_pasien` = `p`.`id_pasien`)) union select `ps`.`id_pasien` AS `id_pasien`,`ps`.`nama_pasien` AS `nama_pasien`,`p`.`id_pemeriksaan` AS `id_pemeriksaan`,`p`.`tanggal_pemeriksaan` AS `tanggal_pemeriksaan`,`p`.`diagnosis` AS `diagnosis` from (`pemeriksaan` `p` left join `pasien` `ps` on(`ps`.`id_pasien` = `p`.`id_pasien`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

-- View 3 (`v_inner_pemeriksaan`): INNER JOIN 5 tabel (pemeriksaan, pasien, dokter, pembayaran, dan petugas)
/*!50001 DROP VIEW IF EXISTS `v_inner_pemeriksaan`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb3 */;
/*!50001 SET character_set_results     = utf8mb3 */;
/*!50001 SET collation_connection      = utf8mb3_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50001 VIEW `v_inner_pemeriksaan` AS select `p`.`id_pemeriksaan` AS `id_pemeriksaan`,`ps`.`nama_pasien` AS `nama_pasien`,`d`.`nama_dokter` AS `nama_dokter`,`p`.`tanggal_pemeriksaan` AS `tanggal_pemeriksaan`,`p`.`diagnosis` AS `diagnosis`,`pb`.`kode_pembayaran` AS `kode_pembayaran`,`pb`.`total_biaya` AS `total_biaya`,`pt`.`nama_petugas` AS `nama_petugas` from ((((`pemeriksaan` `p` join `pasien` `ps` on(`p`.`id_pasien` = `ps`.`id_pasien`)) join `dokter` `d` on(`p`.`id_dokter` = `d`.`id_dokter`)) join `pembayaran` `pb` on(`p`.`id_pemeriksaan` = `pb`.`id_pemeriksaan`)) join `petugas` `pt` on(`pb`.`id_petugas` = `pt`.`id_petugas`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

-- View 4 (`v_left_dokter_pemeriksaan`): LEFT JOIN seluruh dokter beserta pemeriksaan yang ditangani
/*!50001 DROP VIEW IF EXISTS `v_left_dokter_pemeriksaan`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb3 */;
/*!50001 SET character_set_results     = utf8mb3 */;
/*!50001 SET collation_connection      = utf8mb3_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50001 VIEW `v_left_dokter_pemeriksaan` AS select `d`.`kode_dokter` AS `kode_dokter`,`d`.`nama_dokter` AS `nama_dokter`,`p`.`id_pemeriksaan` AS `id_pemeriksaan`,`p`.`tanggal_pemeriksaan` AS `tanggal_pemeriksaan`,`p`.`diagnosis` AS `diagnosis` from (`dokter` `d` left join `pemeriksaan` `p` on(`d`.`id_dokter` = `p`.`id_dokter`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

-- View 5 (`v_rekap_pembayaran`): GROUP BY & ORDER BY rekapitulasi transaksi Lunas per metode pembayaran
/*!50001 DROP VIEW IF EXISTS `v_rekap_pembayaran`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb3 */;
/*!50001 SET character_set_results     = utf8mb3 */;
/*!50001 SET collation_connection      = utf8mb3_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50001 VIEW `v_rekap_pembayaran` AS select `pembayaran`.`metode_pembayaran` AS `metode_pembayaran`,count(`pembayaran`.`id_pembayaran`) AS `jumlah_transaksi`,sum(`pembayaran`.`total_biaya`) AS `total_pendapatan` from `pembayaran` where `pembayaran`.`status_pembayaran` = 'Lunas' group by `pembayaran`.`metode_pembayaran` order by sum(`pembayaran`.`total_biaya`) desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

-- View 6 (`v_right_detail_obat`): RIGHT JOIN seluruh katalog obat beserta riwayat peresepannya
/*!50001 DROP VIEW IF EXISTS `v_right_detail_obat`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb3 */;
/*!50001 SET character_set_results     = utf8mb3 */;
/*!50001 SET collation_connection      = utf8mb3_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50001 VIEW `v_right_detail_obat` AS select `dt`.`id_detail_obat` AS `id_detail_obat`,`dt`.`id_pemeriksaan` AS `id_pemeriksaan`,`o`.`kode_obat` AS `kode_obat`,`o`.`nama_obat` AS `nama_obat`,`o`.`stok` AS `stok` from (`obat` `o` left join `detail_obat` `dt` on(`dt`.`id_obat` = `o`.`id_obat`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

-- ============================================================================
-- PENUTUP: Mengembalikan seluruh pengaturan sesi database ke kondisi semula
-- ============================================================================
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-29 16:32:07
