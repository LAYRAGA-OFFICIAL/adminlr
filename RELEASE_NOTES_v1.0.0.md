# ADMINLR `v1.0.0` — Rilis Perdana

Manajemen database mandiri **1 file PHP** (plus dukungan paket desktop **Windows `.exe`**, **macOS**, dan **Linux**) oleh [**LAYRAGA OFFICIAL**](https://github.com/LAYRAGA-OFFICIAL).

## Fitur Utama

* **Multi-Driver PDO**: PostgreSQL, MySQL / MariaDB, SQLite, dan Microsoft SQL Server.

* **Multi-Bahasa (10 Negara)**: bendera SVG vektor tajam tanpa teks kode (`ID`, `EN`, `ZH`, `JA`, `KO`, `ES`, `FR`, `DE`, `PT`, `AR`) dengan translasi *lossless* yang aman terhadap data database & dukungan RTL Arab.

* **SQL Studio Multi-Perintah**: eksekusi banyak perintah sekaligus (komentar `--`/`#`/`/* */`, `DELIMITER`, `GO`, `$$...$$`, dan `USE <db>` otomatis), log hasil per perintah, template cepat lintas driver, dan refresh instan sidebar.

* **Proteksi Database Sistem**: menyembunyikan tombol ubah/hapus/kosongkan tabel dan memblokir aksi destruktif di sisi server untuk `mysql`, `information_schema`, `performance_schema`, `sys`, `phpmyadmin`, `postgres`, `template0`/`template1`, `master`, `tempdb`, `model`, dan `msdb`.

* **Deteksi Update Rilis GitHub (Opsional)**: kapsul split **`v1.0.0 | nama_db`** menampilkan titik notifikasi amber berdenyut saat versi baru tersedia di GitHub Releases.

* **Antarmuka Obsidian Crimson & Light Mode**: logo burung hantu transparan adaptif, strip KPI horizontal minimalis, tabel data simetris (`tabular-nums`, ellipsis rapi, chip `NULL`, filter live), profil squircle bersih, dan tombol Power-Ring `Keluar` di bawah sidebar.

* **ERD Studio Interaktif**: 7 notasi diagram (Crow's Foot, UML 2.5, Chen, IDEF1X, Orthogonal, Bezier, Straight).

* **Auto-Detect & Auto-Setup Launcher**: script Windows (`.bat`), macOS/Linux (`.sh`), dan wrapper **Electron** mendeteksi PHP di `PATH`, XAMPP, Laragon, MAMP, dan Homebrew secara otomatis serta menawarkan instalasi via `winget` / `brew` / `apt` / `dnf` / `pacman` bila PHP belum tersedia.

## File Unduhan Rilis

* `adminlr.php` — versi 1 file PHP mandiri (cukup unggah ke `htdocs/` atau jalankan via `php -S localhost:8080 adminlr.php`).

* `run_adminlr_windows.bat` — launcher auto-detect & auto-setup Windows.

* `run_adminlr_mac_linux.sh` — launcher auto-detect & auto-setup macOS / Linux.

* Paket desktop otomatis (`ADMINLR.exe`, `.dmg`/`.zip`, `.AppImage`/`.tar.gz`) dibuat otomatis oleh GitHub Actions saat tag `v1.0.0` di-push.

**Halaman Donasi:** https://layraga-official.github.io/adminlr/donate.html

**Lisensi:** MIT License — Copyright (c) 2026 Dumkis Julmensir Lay Raga (ADMINLR)