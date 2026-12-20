# Panduan Instalasi & Menjalankan ADMINLR

Panduan ini mencakup cara menjalankan **ADMINLR `v1.0.0`** secara lokal, di web server, mengaktifkan halaman donasi gratis via GitHub Pages, serta membungkusnya menjadi aplikasi desktop (`.exe`).

## 1. Prasyarat

- **PHP 7.4 – 8.4** (direkomendasikan PHP 8.1+)
- Ekstensi **PDO** sesuai database yang digunakan:
  - `pdo_pgsql` (PostgreSQL)
  - `pdo_mysql` (MySQL / MariaDB)
  - `pdo_sqlite` (SQLite)
  - `pdo_sqlsrv` (Microsoft SQL Server)
- Web browser modern (Chrome, Edge, Firefox, Safari)

Cek versi PHP di terminal:

```bash
php -v
php -m | grep -i pdo
```

## 2. Verifikasi Sintaks Lokal

Sebelum menjalankan atau merilis, pastikan tidak ada error sintaks PHP:

```bash
cd path/ke/folder/adminlr
php -l adminlr.php
```

Hasil yang diharapkan: `No syntax errors detected in adminlr.php`.

## 3. Cara Menjalankan Lokal

### A. Server Bawaan PHP (Tercepat)

```bash
php -S localhost:8080 adminlr.php
```

Buka `http://localhost:8080`.

### B. Script Launcher Otomatis

- **Windows:** klik ganda `run_adminlr_windows.bat` (membuka `http://localhost:8080`).
- **macOS / Linux:**
  ```bash
  chmod +x run_adminlr_mac_linux.sh
  ./run_adminlr_mac_linux.sh
  ```

### C. XAMPP / Laragon

1. Salin `adminlr.php` ke:
   - **XAMPP:** `C:\xampp\htdocs\adminlr.php`
   - **Laragon:** `C:\laragon\www\adminlr.php`
2. Jalankan service **Apache** dan database (**MySQL / PostgreSQL / dll.**).
3. Buka `http://localhost/adminlr.php`.

### D. Apache / Nginx (Linux)

Salin `adminlr.php` ke `/var/www/html/adminlr.php` (atau direktori vhost privat Anda), pastikan izin baca untuk user web server (`www-data`), lalu akses melalui URL Anda.

## 4. Membungkus Menjadi Aplikasi Desktop (`.exe` / Standalone)

Karena **ADMINLR** dikemas dalam **1 file PHP mandiri**, Anda dapat membungkusnya menjadi aplikasi desktop tanpa perlu memasang XAMPP/Laragon di komputer pengguna lain:

### Opsi 1: PHP Desktop (Windows `.exe` paling praktis)

1. Unduh **PHP Desktop Chrome** (paket Windows) dari repositori resminya.
2. Salin `adminlr.php` ke dalam folder `www/` milik PHP Desktop dan ubah nama/arahkan `index` di `settings.json` ke `adminlr.php`.
3. Ganti ikon aplikasi menggunakan logo ADMINLR (`.ico`).
4. Sesuaikan judul jendela di `settings.json` menjadi `ADMINLR`.
5. Jalankan `phpdesktop-chrome.exe` — atau kemas folder tersebut dengan **Inno Setup** agar menjadi installer `ADMINLR-Setup.exe`.

### Opsi 2: Electron / Tauri + Embedded PHP

1. Sertakan binary PHP portabel (`php.exe` + ekstensi `pdo_*`) di dalam folder `resources/php/`.
2. Saat aplikasi dibuka, jalankan child process: `php -S 127.0.0.1:<port_acak> adminlr.php`.
3. Muat `http://127.0.0.1:<port_acak>` di jendela `BrowserWindow` (Electron) atau WebView (Tauri).
4. Hentikan proses PHP saat jendela ditutup.

### Opsi 3: NativePHP

Jika Anda menggunakan ekosistem Laravel/PHP desktop, **NativePHP** menyediakan build native lintas platform (Windows `.exe`, macOS `.app`, Linux `AppImage`).

## 5. Hosting Gratis Halaman Donasi (`donate.html`) via GitHub Pages

1. Buka repositori `https://github.com/LAYRAGA-OFFICIAL/adminlr`.
2. Masuk ke **Settings → Pages**.
3. Pada **Source**, pilih **Deploy from a branch** → branch **`main`**, folder **`/ (root)`**, lalu klik **Save**.
4. Setelah aktif, halaman donasi dapat diakses di:
   `https://layraga-official.github.io/adminlr/donate.html`
5. Ubah tautan Saweria, Trakteer, Ko-fi, atau nomor E-Wallet di objek `DONATE_CONFIG` di dalam `donate.html`.

## 6. Catatan Keamanan Produksi

- Jangan membiarkan `adminlr.php` terbuka tanpa proteksi di server publik.
- Gunakan **HTTP Basic Auth**, VPN, atau pembatasan IP pada konfigurasi Apache/Nginx.
- Hapus file `adminlr.php` dari server produksi setelah pekerjaan pemeliharaan selesai.
- Pastikan ekstensi HTTPS aktif agar cookie sesi (`secure`) dikirim secara terenkripsi.
