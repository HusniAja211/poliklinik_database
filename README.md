# Sistem Basis Data Relasional — Pelayanan Poliklinik

Repositori ini berisi artefak perancangan dan implementasi **Sistem Basis Data Relasional Pelayanan Poliklinik** sebagai bagian dari **Project UAS Semester Ganjil 2026/2027 — Mata Kuliah Konsep Basisdata**.

Proyek ini mencakup perancangan basis data menggunakan Entity Relationship Diagram (ERD), penyusunan kamus data (*Data Dictionary*), implementasi struktur dan relasi tabel menggunakan MariaDB, serta penerapan berbagai fitur SQL untuk pengelolaan dan analisis data.

Adapun implementasi basis data mencakup:
- **8 tabel utama** untuk merepresentasikan entitas dan relasi dalam sistem pelayanan poliklinik.
- **80 data uji** dengan masing-masing 10 data pada setiap tabel.
- **3 Trigger** untuk mengotomatisasi pengelolaan stok obat.
- **6 View** untuk mendukung penyaringan, rekapitulasi, dan analisis data menggunakan berbagai operasi SQL.

---

## Spesifikasi Tools dan Lingkungan Sistem

| Komponen | Spesifikasi / Versi | Keterangan |
| :--- | :--- | :--- |
| **DBMS** | MariaDB `10.11.18` (kompatibel dengan MySQL 8.0+) | Menggunakan storage engine **InnoDB** untuk mendukung integritas referensial (*Foreign Key*) dan transaksi ACID. |
| **Sistem Operasi** | Linux (`x86_64`), Windows, macOS | Mendukung MariaDB/MySQL Server secara native, XAMPP, Laragon, maupun Docker. |
| **Database Client** | VS Code (Database Client), DBeaver, phpMyAdmin, atau CLI `mariadb` / `mysql` | Digunakan untuk menjalankan skrip SQL, menguji objek View, dan melakukan simulasi Trigger. |
| **Perancangan & Dokumentasi** | Draw.io / Diagrams.net, LibreOffice Calc, Microsoft Word | Digunakan untuk pemodelan ERD notasi Chen, penyusunan kamus data (`.ods`), dan laporan akhir (`.docx`). |

---

## Struktur Repositori

```text
├── poliklinik_backup.sql
│   └── Dump database lengkap (DDL 8 tabel, 80 data uji, 3 Trigger, dan 6 View)
│
├── perancangan.ods
│   └── Kamus data (Data Dictionary), spesifikasi kolom, tipe data, dan constraint
│
├── uas_basdat_poliklinik.png
│   └── Diagram Hubungan Entitas (ERD) menggunakan notasi Chen
│
├── Laporan_Project_UAS_BasisData_Poliklinik.docx
│   └── Dokumen laporan akhir proyek UAS
│
└── README.md
    └── Dokumentasi dan panduan penggunaan repositori
```

---

## Panduan Instalasi dan Penggunaan

### 1. Clone atau Ekstrak Repositori

**Menggunakan Git**

Jalankan perintah berikut melalui terminal:

```bash
git clone https://github.com/HusniAja211/<nama-repositori>.git
cd <nama-repositori>
```

Ganti `<nama-repositori>` dengan nama repositori yang sebenarnya.

**Menggunakan File ZIP**

Jika repositori diunduh dalam format `.zip`, ekstrak terlebih dahulu menggunakan salah satu metode berikut:

- **Linux/macOS:** Jalankan `unzip <nama-file>.zip` melalui terminal.
- **Windows:** Klik kanan file ZIP, kemudian pilih **Extract All**.

Setelah proses ekstraksi selesai, masuk ke direktori repositori.

### 2. Menjalankan Database

Sebelum melakukan impor, pastikan layanan MariaDB atau MySQL Server sudah aktif.

Database akan dibuat secara otomatis menggunakan perintah `CREATE DATABASE IF NOT EXISTS poliklinik` yang telah tersedia di dalam skrip SQL.

#### Metode A — Menggunakan Command Line Interface (CLI)

Buka terminal pada direktori repositori, kemudian jalankan:

```bash
mariadb -u root -p < poliklinik_backup.sql
```

Masukkan password database apabila diminta.

Alternatifnya, kamu dapat masuk terlebih dahulu ke sesi interaktif MariaDB:

```bash
mariadb -u root -p
```

Kemudian jalankan perintah SQL berikut:

```sql
SOURCE /path/lengkap/ke/poliklinik_backup.sql;
```

**Catatan:** Jika menggunakan MySQL Server, XAMPP, atau Laragon, perintah `mariadb` dapat diganti dengan `mysql` apabila tersedia pada sistem.

#### Metode B — Menggunakan Database Client GUI

Impor database juga dapat dilakukan melalui aplikasi GUI seperti DBeaver, phpMyAdmin, atau Database Client pada VS Code.

Langkah-langkahnya:

1. Pastikan MariaDB/MySQL Server sudah aktif.
2. Hubungkan aplikasi database client ke server lokal menggunakan konfigurasi berikut:
   - Host: `127.0.0.1`
   - Port: `3306`
   - Username: `root` (atau pengguna database yang tersedia)
3. Buka fitur SQL Editor atau menu Import.
4. Muat file `poliklinik_backup.sql`.
5. Jalankan seluruh isi skrip menggunakan fitur **Execute** atau **Run All**.
6. Tunggu hingga seluruh perintah SQL berhasil dieksekusi.

Setelah proses impor selesai, database `poliklinik` beserta tabel, data, Trigger, dan View akan tersedia pada server database.

---

## Verifikasi Database

Setelah proses impor berhasil, pilih database `poliklinik` menggunakan perintah berikut:

```sql
USE poliklinik;
```

### 1. Memeriksa Struktur Tabel dan View

Jalankan kueri berikut untuk menampilkan seluruh tabel dan View yang tersedia:

```sql
SHOW FULL TABLES;
```

Hasil yang diharapkan:
- 8 tabel utama.
- 6 objek View.

### 2. Memeriksa Trigger

Untuk memastikan ketiga Trigger berhasil dibuat, jalankan:

```sql
SHOW TRIGGERS;
```

Trigger tersebut digunakan untuk mengotomatisasi pengelolaan stok obat berdasarkan operasi `INSERT`, `UPDATE`, dan `DELETE`.

### 3. Menguji View

Jalankan masing-masing kueri berikut untuk menguji enam View yang telah diimplementasikan:

```sql
-- Penyaringan data menggunakan logika AND dan OR
SELECT * FROM v_filter_obat;

-- Rekapitulasi pembayaran menggunakan GROUP BY dan ORDER BY
SELECT * FROM v_rekap_pembayaran;

-- INNER JOIN antara 5 tabel
SELECT * FROM v_inner_pemeriksaan;

-- LEFT JOIN antara dokter dan pemeriksaan
SELECT * FROM v_left_dokter_pemeriksaan;

-- RIGHT JOIN antara katalog obat dan resep
SELECT * FROM v_right_detail_obat;

-- Simulasi FULL OUTER JOIN menggunakan UNION
SELECT * FROM v_full_pasien_pemeriksaan;
```

Setiap kueri akan menampilkan hasil pengolahan data berdasarkan definisi View masing-masing.

---

## Dokumentasi Proyek

Selain skrip implementasi database, repositori ini menyediakan beberapa dokumen pendukung:

| Dokumen | Deskripsi |
| :--- | :--- |
| `uas_basdat_poliklinik.png` | Diagram ERD yang menggambarkan entitas, atribut, dan hubungan antarentitas dalam sistem pelayanan poliklinik. |
| `perancangan.ods` | Kamus data yang menjelaskan struktur tabel, nama kolom, tipe data, serta constraint yang digunakan. |
| `LaporanDokumentasi_UAS_BASDAT.docx` | Laporan akhir yang mendokumentasikan proses perancangan, implementasi, dan pengujian basis data. |
| `poliklinik_backup.sql` | Skrip SQL yang berisi implementasi struktur database beserta data uji, Trigger, dan View. |

---

## Tim Penyusun

| Nama | NIM |
| :--- | :--- |
| Husni Mubarak | 2610501042 |
| Yoel Hamonangan Lingga | 2610501052 |
| Archibald Protosov | 2610501067 |

---

**Project UAS Semester Ganjil 2026/2027**  
**Mata Kuliah Konsep Basisdata**
