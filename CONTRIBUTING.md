# Berkontribusi di ADMINLR

Terima kasih telah tertarik ikut mengembangkan **ADMINLR** di bawah [**LAYRAGA OFFICIAL**](https://www.google.com/search?q=https%3A%2F%2Fgithub.com%2FLAYRAGA-OFFICIAL)!

## Cara Berkontribusi

1. **Fork** repositori `https://github.com/LAYRAGA-OFFICIAL/adminlr`.

2. Buat branch baru untuk fitur atau perbaikan Anda:

   ```
   git checkout -b fix/nama-perbaikan
   
   ```

3. Lakukan perubahan pada kode atau dokumentasi.

4. Uji sintaks PHP secara lokal sebelum mengirim Pull Request:

   ```
   php -l adminlr.php
   
   ```

5. Pastikan fitur tidak merusak proteksi database sistem (`alr_is_system_db`), proteksi CSRF, atau tampilan Dark/Light Mode.

6. Commit dan push branch Anda:

   ```
   git commit -m "fix: deskripsi singkat perubahan"
   git push origin fix/nama-perbaikan
   
   ```

7. Buka **Pull Request** ke branch `main`.

## Pelaporan Bug & Usul Fitur

* Gunakan halaman [**GitHub Issues**](https://www.google.com/search?q=https%3A%2F%2Fgithub.com%2FLAYRAGA-OFFICIAL%2Fadminlr%2Fissues%2Fnew).

* Sertakan versi PHP, jenis database (PostgreSQL / MySQL / SQLite / SQL Server), serta langkah untuk mereproduksi bug.

## Lisensi

Dengan berkontribusi pada proyek ini, Anda menyetujui bahwa kontribusi Anda dilisensikan di bawah **MIT License** (lihat [LICENSE](https://www.google.com/search?q=LICENSE)).