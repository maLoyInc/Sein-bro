# Nexora — pengujian UI di Roblox Studio

Repo publik tetap menyimpan UI dan tes antarmukanya. `seinnub.lua` adalah referensi, bukan engine yang diaktifkan oleh loader publik. Test ini tidak memuat atau menjalankan kode game dari referensi, tidak menjalankan fitur aktual, serta tidak membutuhkan executor.

## Menjalankan smoke test

1. Buka private test place milik lu di Roblox Studio (jangan publish test runner ke pengalaman live).
2. Buat **ModuleScript** di `ReplicatedStorage` dengan nama `NexoraUI`. Salin isi `ui.lua` ke dalamnya.
3. Buat **LocalScript** di `StarterPlayer > StarterPlayerScripts`. Salin isi `studio/Preview.client.lua` ke dalamnya.
4. Jalankan **Play** (F5), lalu buka **Output**. Jika semua pemeriksaan lolos, Output menampilkan pesan `[Nexora Studio test] PASS`. UI dummy dibiarkan terbuka untuk pemeriksaan visual.

Pemeriksaan meliputi 45 metode UI, 14 tab dengan nama aslinya, kapsul dengan ikon dan judul, navigasi horizontal, pergantian halaman, callback dummy, bahasa ID/EN, serta pergantian R3 → Lama → R3. Gunakan Device Emulator di Studio untuk memeriksa ukuran layar yang berbeda. Tes statis tambahan bisa dijalankan dengan `python3 tests/ui_contract.py`.

## Integrasi engine sesungguhnya

Untuk memasang fitur asli, gunakan source engine produksi yang mempertahankan pemeriksaan otorisasi, atau modul game yang resmi dan terotorisasi di private test place. Engine harus menerima factory antarmuka dari `ui.lua` dan mendaftarkan kontrolnya pada objek window; seluruh metode antarmuka aslinya tetap tersedia. Source referensi versi development yang menonaktifkan validasi tidak ikut dimuat oleh preview atau loader publik.

Jangan memasukkan token, kunci, atau rahasia server ke ModuleScript yang direplikasi ke client maupun repo publik. Otorisasi aksi game harus ditegakkan di server. Mock control dari preview hanya digunakan untuk tes UI, bukan pengganti perilaku fitur asli.
