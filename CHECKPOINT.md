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

## Berikutnya (satu per satu, commit + update file ini tiap selesai)
1. Cek tampilan di Roblox (screenshot dari pemilik), rapikan header.
2. Sidebar bisa diciutkan jadi ikon.
3. Halaman Rotasi: hapus banner "Tambah world" yang dobel, urutkan World > Block > PnB, Mulai di bawah.
4. Halaman Profile: banner dikecilkan, XP kosong disembunyikan.
5. Halaman lain mengikuti pola yang sama.
