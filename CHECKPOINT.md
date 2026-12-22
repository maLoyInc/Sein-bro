# Checkpoint redesign UI Nexora (Claude mana pun: baca ini dulu)

Pola desain dan cara meniru: lihat HANDOFF.md.

## Selesai: tahap 1, navigasi sidebar (v4.57, sudah di main)
- ui.lua: layar lebar pakai sidebar 176px berkelompok (Farming, Otomatis, Alat); layar tegak tetap tab atas + "Menu lainnya".
- Search tab dihapus. Ikon gear disembunyikan saat sidebar tampil.
- `layout.side` = lebar sidebar; `layout.width` = lebar konten saja.
- nexora.lua: hanya naik versi (cache loader).
- Tes: `python3 tests/ui_contract.py --luau <path luau>` lolos. Belum dicoba di Roblox.

## Selesai: v4.58
- Nama menu sama di ID dan EN (Plant/Harvest, Clear World, Fishing, Surgery, grup Automation dan Tools).
- Dirt Farm dan Clear World pindah ke grup Automation.

## Selesai: v4.59 (belum dicek di game)
- Header Mulai/Stop baru (ikon fitur, status kecil, tombol hijau).
- Plant/Harvest jadi 2 kartu: Plant/Harvest dan Storage. Kata Plant/Harvest tidak diterjemahkan di ID (teks di halaman ini).

## v4.60 (belum dicek di game)
- Kartu Harvest kosong dihapus.
- Toggle Auto Plant/Harvest hanya memilih; baru jalan lewat Mulai (features.plantRun).
- Menunggu pilihan pemilik: desain ulang bar Mulai.

## v4.61 (belum dicek di game)
- Chip status tidak terpotong, ikon terlihat saat jalan, statistik Plant/Harvest jadi 8 kotak.

## v4.62 (belum dicek di game)
- Alert (SetProblem) pindah ke pojok kanan bawah layar, bisa ditutup.

## v4.63: halaman Rotasi ikut pola Plant/Harvest (belum dicek di game)
- Header sesi sudah otomatis dari `layoutSession`; Rotasi jalan lewat Mulai (switch "Auto Rotasi" tersembunyi). Saat setup belum lengkap tombolnya "Atur" (perilaku lama).
- Kartu "Pengaturan PnB" disembunyikan (posisi PnB diatur per world di daftar farm). Urutan: Pengaturan farm, World farm + progres, Storage, World save, Recycle.
- Statistik jalan jadi kotak 4 kolom. Pola per tab ada di `uiResources.runStats` (ui.lua); tambah halaman baru di situ.
- Teks Rotasi pakai Plant/Harvest dan "Gerakan Storage".
- Resume setelah pindah server / jeda pemain tidak diubah (melanjutkan rotasi yang sudah dimulai). Tombol Mulai di Profile juga masih bisa memulai aktivitas terakhir.

## v4.64: alert Rotasi dan Plant/Harvest (belum dicek di game)
- Kartu alert netral; hanya judul yang berwarna: merah error, kuning perlu diatur/menunggu, hijau selesai. Warna ini berlaku untuk semua fitur.
- Teks singkat (judul + satu baris) khusus Rotasi dan Plant/Harvest: `features.shortRules` di nexora.lua. Terjemahan EN di ui.lua.
- Pesan setup (misalnya "Isi nama World 1") sekarang kuning, bukan error tak terduga.

## v4.65: alert hilang sendiri (belum dicek di game)
- Merah 8 detik, kuning 6 detik, hijau 4 detik; tombol X tetap ada.
- Masalah yang sama dan terjadi lagi muncul lagi (`serial` diisi saat fitur berhenti).

## v4.66: teks alert Rotasi dan Plant/Harvest pakai bahasa sehari-hari (belum dicek di game)
- Aturan dari pemilik: jangan sebut "kartu" atau istilah teknis; cukup "Isi World Farm".
- Teks ada di `features.shortRules` dan field `short` di `features.rules` (nexora.lua).

## v4.67: halaman P&B ikut pola Plant/Harvest (belum dicek di game)
- Key internal halaman ini `Auto PnB` ("P&B" cuma nama tampilan; `y.mountGroups`, blok `local I = "Auto PnB"`).
- Kartu utama "P&B": block, Mode PnB, peran, tempat PnB, Steam Door, dan "Siklus PnB World" (disarangkan; bingkainya dipertahankan karena nexora.lua menyembunyikannya di luar mode World).
- Lalu Storage (teks "Gerakan Storage"). Recycle tetap kartu opsional.
- Statistik jalan jadi kotak 4 kolom (`uiResources.runStats["Auto PnB"]`); baris tambahan (peringatan) tetap tampil sebagai teks.
- Mulai satu-satunya tombol start di halaman ini (perilaku lama, switch Auto PnB tersembunyi). Resume dan Mulai di Profile tidak diubah.

## v4.68: error hanya di alert pojok (belum dicek di game)
- Halaman tidak lagi menampilkan error: tidak ada header merah, chip ERROR, kotak teks, atau titik merah (`window.SetStatus` menganggap `error` sebagai siap; `window.Notify` mengalihkan "Gagal: ..." ke alert).
- Input nama world yang salah di Rotasi tidak lagi menghentikan fitur atau menandai P&B gagal (`features.tryInput`). Input di halaman lain masih lewat `wrapCallback` (perilaku lama: fitur ikut berhenti).
- Alert baru: hitam pekat, teks putih, oranye/merah/hijau terang, garis aksen, lebar mengikuti teks (`window.ShowAlert`).

## v4.69: statistik Rotasi lebih lengkap (belum dicek di game)
- Kotak tambahan: Gems putaran ini, Gems di tas, Harvest (hasil/target), Plant, Block dan Seed di tas, Siklus PnB, Pack dibeli. Kotak tanpa data tidak muncul.
- Sumber: baris terakhir status Rotasi (`features.rotationRunStats` di nexora.lua), dibaca `uiResources.runStats["Auto Rotasi"]`.
- Gems dan Harvest dijumlah dari semua world farm di putaran berjalan (`worldReports`), jadi mulai dari nol tiap putaran baru.

## v4.70 — Stop dan resume Rotasi serta Plant/Harvest (belum dicek di Roblox)
- Stop di halaman atau Profile membatalkan jeda pemain dan percobaan rejoin. Catatan resume ditandai berhenti walaupun karakter sudah keluar world. Progres Rotasi tetap tersimpan untuk Mulai berikutnya.
- Saat menunggu masuk kembali setelah pindah server, tombol Stop tetap tersedia. Tanpa Stop, sesi aktif masih bisa lanjut otomatis.
- Hapus shortcut global F8, Right Ctrl, tombol panik beserta pengaturan dan petunjuknya. Esc untuk menutup dialog tetap ada.
- Tes simulasi dengan `python3 tests/farm_stop.py <path luau>` dan `python3 tests/ui_contract.py --luau <path luau>` lulus memakai Luau WASM. Uji di Roblox masih diperlukan untuk teleport dan persistensi file akun di perangkat.

## v4.71 — Validasi world dan Collect saat Rotasi PnB (belum dicek di Roblox)
- Nama world salah, duplikat, atau bentrok antara World Farm dan World Save memunculkan alert sebelum ada perubahan sesi, progres, atau catatan resume. Warp dan Pilih petak tidak memakai nama lama saat input ditolak. Perubahan daftar farm yang valid tetap mengikuti aturan reset sebelumnya.
- Di fase PnB Rotasi, seed dan block farm saja tidak memicu Collect. Gems atau drop lain yang bisa diambil memicu pengambilan semua drop yang tersedia di posisi dan petak PnB, termasuk seed/block yang muncul bersamaan. Mode Seluruh world memakai seluruh world. Storage dan isi ulang stok tetap terpisah.
- Tes Luau WASM lulus untuk `tests/rotation_input_collect.py`, `tests/farm_stop.py`, `tests/ui_contract.py` dengan simulasi UI, dan kompilasi kedua file Lua. Gerakan dan waktu munculnya drop di server asli belum diuji.

## v4.72 — Koreksi Collect Rotasi PnB (menggantikan aturan v4.71)
- Setiap drop hasil Break yang bisa diambil di area PnB memicu Collect, termasuk satu seed atau satu block. Gems dan item tambahan tidak diperlukan. Perlindungan Storage tetap berlaku.
- Di posisi tetap, jika masih ada petak yang harus di-Break, ambil drop yang muncul lalu lanjutkan Break. Setelah petak terakhir, beri waktu untuk drop yang terlambat.
- Simulasi Luau WASM lulus untuk drop tunggal dan campuran di empat layout, alur Break dan Collect posisi tetap, validasi world, Stop/resume, UI, dan kompilasi. Belum diuji langsung di Roblox.

## v4.73 — Perpindahan world dan server saat Rotasi (belum diuji di Roblox)
- Fase, indeks world, putaran, laporan farm dan tujuan resume disimpan dalam satu penulisan file akun yang diverifikasi sebelum warp. Jika rejoin mendarat di world lain, Rotasi memakai tujuan sesuai fase tersimpan. Percobaan warp dan waktu tunggu dimulai lagi setelah koneksi terputus.
- Plant dan Siklus PnB sekarang dijumlah per putaran dari laporan tiap world, sama seperti Harvest dan gems. Versi sebelumnya tidak menyimpan dua angka ini. Laporan diperbarui saat ganti fase, menjelang teleport, ketika terdeteksi putus koneksi, dan berkala tiap sekitar 15 detik. Jika aplikasi mati mendadak, perubahan sejak penyimpanan terakhir bisa hilang.
- Penutupan UI saat teleport tidak menulis Stop. Stop manual tetap membatalkan resume. Timer untuk petak yang tidak terjangkau dan aturan melewati world kosong tetap seperti sebelumnya.
- Tes Luau WASM lulus untuk kompilasi, UI, Stop, validasi input, Collect dan simulasi enam fase melalui `python3 tests/rotation_warp.py <path luau>`. Simulasi memakai penyimpanan virtual dan pergantian server tiruan.

## v4.74 — Sembilan halaman mengikuti pola Plant/Harvest (belum diuji di Roblox)

- Dirt Farm, Clear World, Kerja, Auto Buy Pack, Auto Drop, Fishing, Surgery dan Spam memakai header sesi dengan ikon, status dan Mulai/Stop. Growscan memakai Scan sekali jalan. Key tab dan pengaturan lama tetap dipakai.
- Dirt Farm menggabungkan desain dan bahan. Clear World mengelompokkan target dengan progres dan riwayat dengan Next World. Cek world tetap tersedia sebelum Mulai. Auto Buy Pack menampilkan total gems di kartu pembelian. Petak simpan tetap di Storage.
- Kerja memakai pilihan Break atau Put Block. Memilih aksi tidak menjalankan fitur. Pengaturan stok muncul untuk Put Block. Auto Drop menggabungkan rute dan loop, dengan pilihan door saat Door to door aktif.
- Fishing menggabungkan posisi, bait dan pancing. Surgery mempertahankan informasi pasien, tool, log dan tindakan. Spam tetap punya Kirim sekali dan pratinjau. Stop Spam saat jeda pemain lain membatalkan resume Spam tanpa membatalkan aktivitas lain yang ikut dijeda.
- Growscan menampilkan kartu hasil setelah scan pertama. Filter memengaruhi daftar dan total hasil. Angka pohon, drop, Display Box, FG dan BG tetap mewakili seluruh world.
- Sembilan halaman membaca nilai sesi lewat hubUI.ReadSession di nexora.lua. Di ui.lua, uiResources.mountStats menggunakan empat kolom dan beralih ke dua kolom saat lebar konten di bawah 570. Peringatan gagal simpan tetap terbaca. Pola statistik halaman sebelumnya tetap di uiResources.runStats.
- Kompilasi kedua file Lua lewat Luau WASM dan simulasi ui_contract.py, farm_stop.py, rotation_input_collect.py serta rotation_warp.py lulus. Tes UI mencakup ID/EN, akses terkunci dan terbuka, perubahan ukuran layar, pilihan aksi, Stop Spam saat jeda dan Scan saat Auto Drop aktif.

## v4.75 — Alert ringkas di semua menu (belum diuji di Roblox)

- Menggantikan tampilan alert v4.64–4.68. Notify, ShowAlert dan SetProblem berbagi kartu gelap di kanan bawah. Hanya nama menu dan pesan singkat yang tampil. Judul masalah, paragraf solusi, notifikasi bawah dan salinan di halaman dihapus.
- Bar vertikal di kiri menunjukkan jenis pesan. Merah untuk error (8 detik), oranye untuk peringatan (6 detik), hijau untuk sukses dan putih untuk info (4 detik). Ketuk kartu untuk menutup. Maksimal dua pesan, yang terbaru di bawah. Timer lama tidak menutup pesan baru.
- Pesan setup dan kendala sesi memakai features.shortRules dan features.rules[].short. Aturan khusus dibatasi per menu. Detail penting seperti nama world duplikat, koordinat, batas input dan jumlah stok tetap tampil. Data laporan Discord tetap terpisah dari tampilan kartu.
- Kompilasi Luau WASM dan tes ui_contract.py, farm_stop.py, rotation_input_collect.py serta rotation_warp.py lulus. Simulasi UI mencakup 14 menu, ID/EN, layar sempit, warna, timer, penutupan manual dan pesan bertumpuk.

## v4.76 — Ukuran alert lintas perangkat (belum diuji langsung di Roblox)

- Kartu alert memakai lebar maksimal 264 px atau 75% area layar jika lebih sempit. Teks menu 14 px dan isi 13 px tetap konsisten saat ukuran window berubah. Tinggi kartu mengikuti isi dari 50 hingga 82 px.
- Jarak antarkartu 6 px. Jika area terlalu pendek, hanya alert terbaru yang terlihat. Warna, timer dan ketuk untuk menutup tetap sama.
- Kompilasi Luau WASM serta tes UI, Stop, Collect dan perpindahan world lulus. Tes alert mencakup delapan ukuran layar dari 320×568 hingga 3840×2160, rotasi layar dan area tampilan terbatas.

## v4.77 — Mini HUD Nexora (belum diuji langsung di Roblox)

- Saat Siap, panel menampilkan World, Gems, Waktu dan tombol Buka menu selebar kartu. Saat Berjalan atau Menunggu, panel menampilkan aktivitas, konteks world, tiga statistik, Buka menu dan Stop. Tombol lipat dan perbesar tetap ada.
- Untuk Rotasi, HUD membaca fase, urutan world, putaran dan stok Seed. Bar mengikuti target fase aktif. PnB tanpa target menampilkan jumlah siklus termasuk progres yang tersimpan saat rejoin. Pembacaan HUD tidak mengubah data rotasi.
- Kompilasi Luau WASM dan tes UI, Stop, validasi input, Collect serta perpindahan world lulus. Simulasi HUD mencakup ganti fase, progres blok dan baris, tampilan setelah rejoin, Spam, tombol, dua bahasa dan beberapa ukuran layar.

## Berikutnya (satu per satu, commit + update file ini tiap selesai)
1. Cek tampilan di Roblox (screenshot dari pemilik), rapikan header.
2. Sidebar bisa diciutkan jadi ikon.
3. Halaman Rotasi: cek v4.63 di Roblox (Mulai/Stop dan kotak statistik).
4. Halaman Profile: banner dikecilkan, XP kosong disembunyikan.
5. Cek v4.74 di Roblox pada HP dan desktop, terutama perpindahan mode Kerja, aksi Growscan dan detail pasien Surgery.
