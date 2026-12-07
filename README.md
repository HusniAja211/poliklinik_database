# Sistem Basis Data Relasional — Pelayanan Poliklinik

Repositori ini berisi artefak perancangan konseptual (ERD), kamus data (*Data Dictionary*), skrip implementasi basis data (`poliklinik_backup.sql`), dan dokumentasi laporan untuk **Project UAS Semester Ganjil 2026/2027 — Mata Kuliah Konsep Basisdata**[cite: 1, 2, 3, 4, 6].

---

## Spesifikasi Tools dan Lingkungan Sistem

| Komponen | Spesifikasi / Versi | Keterangan |
| :--- | :--- | :--- |
| **DBMS** | MariaDB `10.11.18` (kompatibel MySQL 8.0+) | Menggunakan storage engine **InnoDB** untuk mendukung integritas referensial (*Foreign Key*) dan transaksi ACID |
| **Sistem Operasi** | Linux (`x86_64`) / Windows / macOS | Mendukung MariaDB/MySQL Server native, XAMPP, Laragon, maupun kontainer Docker |
| **Database Client** | VS Code (Database Client), DBeaver, phpMyAdmin, atau CLI `mariadb`/`mysql` | Digunakan untuk eksekusi skrip DDL/DML, pengujian objek *View*, dan simulasi *Trigger* |
| **Perancangan & Dokumentasi** | Draw.io / Diagrams.net, LibreOffice Calc, Microsoft Word | Pemodelan ERD notasi Chen, penyusunan kamus data (`.ods`), dan laporan akhir (`.docx`)[cite: 1, 4, 6] |

---

## Struktur Repositori

```text
├── poliklinik_backup.sql                         # File dump lengkap (DDL 8 tabel, 10 data uji/tabel, 3 Trigger, 6 View)
├── perancangan.ods                               # Kamus data (Data Dictionary) spesifikasi kolom dan constraint
├── uas_basdat_poliklinik.png                     # Diagram Hubungan Entitas (ERD) notasi Chen
├── Laporan_Project_UAS_BasisData_Poliklinik.docx # Dokumen laporan akhir proyek UAS
└── README.md                                     # Panduan instalasi dan penggunaan repositori

Panduan Mengekstrak dan Menjalankan Database1. Clone atau Ekstrak RepositoriJika menggunakan Git, jalankan perintah berikut pada terminal:Bashgit clone [https://github.com/HusniAja211/](https://github.com/HusniAja211/)<nama-repositori>.git
cd <nama-repositori>
Apabila mengunduh repositori dalam format arsip .zip, ekstrak terlebih dahulu menggunakan perintah unzip <nama-file>.zip (Linux/macOS) atau melalui menu klik kanan Extract All (Windows), kemudian masuk ke direktori hasil ekstrak.2. Impor Skrip Database (poliklinik_backup.sql)Pastikan layanan MariaDB atau MySQL dalam keadaan aktif sebelum melakukan impor.   Metode A: Menggunakan Command Line Interface (CLI)Impor langsung dari terminal dalam satu perintah:Bashmariadb -u root -p < poliklinik_backup.sql
Atau jalankan dari dalam sesi interaktif klien SQL:SQLSOURCE /path/lengkap/ke/poliklinik_backup.sql;
(Catatan: Ganti mariadb dengan mysql apabila menggunakan distribusi MySQL Server, XAMPP, atau Laragon).   Metode B: Menggunakan Database Client GUI (DBeaver / phpMyAdmin / VS Code)Hubungkan klien database ke server lokal (127.0.0.1:3306).Buka menu Import atau muat berkas poliklinik_backup.sql secara langsung ke dalam editor SQL.   Jalankan seluruh isi skrip (Execute / Run All). Skrip telah mencakup perintah CREATE DATABASE IF NOT EXISTS poliklinik; sehingga database dan seluruh objeknya akan dibuat secara otomatis[cite: 2].Verifikasi Objek DatabaseSetelah proses impor berhasil, jalankan kueri berikut untuk memverifikasi struktur tabel, Trigger, dan View:SQLUSE poliklinik;

-- Memeriksa daftar 8 tabel utama dan 6 objek View
SHOW FULL TABLES;

-- Memeriksa 3 Trigger otomatisasi stok obat (INSERT, UPDATE, DELETE)
SHOW TRIGGERS;

-- Menguji seluruh View analitik
SELECT * FROM v_filter_obat;              -- Penyaringan logika AND & OR
SELECT * FROM v_rekap_pembayaran;         -- Agregasi GROUP BY & ORDER BY
SELECT * FROM v_inner_pemeriksaan;        -- INNER JOIN 5 tabel
SELECT * FROM v_left_dokter_pemeriksaan;  -- LEFT JOIN dokter dan pemeriksaan
SELECT * FROM v_right_detail_obat;        -- RIGHT JOIN katalog obat dan resep
SELECT * FROM v_full_pasien_pemeriksaan;  -- Simulasi FULL OUTER JOIN (UNION)
[cite: 2, 6]Tim PenyusunHusni Mubarak — NIM: 2610501042[Nama Anggota 2] — NIM: ................[Nama Anggota 3] — NIM: ................
