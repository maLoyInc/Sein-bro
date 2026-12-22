# Handoff redesign UI Nexora

Baca ini dan CHECKPOINT.md dulu. Plant/Harvest adalah halaman acuan untuk menu lain.

## Aturan dari pemilik
- UI premium dan rapi. Kerjakan satu halaman per giliran, commit, update CHECKPOINT.md.
- Nama menu sama di ID dan EN. Kata Plant dan Harvest tidak diterjemahkan.
- Pakai nama Storage, bukan Penyimpanan.
- Toggle hanya memilih; fitur baru jalan lewat tombol Mulai.
- Kartu kosong/tidak terpakai dihapus. Alert di pojok kanan bawah, bukan di halaman.
- loadstring dari `main/nexora.lua` harus tetap jalan (loader mengambil `main/ui.lua`).

## Pola halaman (acuan: Plant/Harvest)
1. Header sesi: ikon fitur + chip status, judul, tombol Mulai (hijau) / Stop.
2. Satu kartu utama: pilihan item, toggle aksi, mode. Jangan pecah jadi kartu satu baris.
3. Kartu Storage: baris per item + tombol "Pilih petak".
4. Saat jalan: statistik dalam kotak 4 kolom, bukan paragraf.

## Cara meniru (ui.lua)
| Bagian | Di mana | Status untuk halaman lain |
|---|---|---|
| Header sesi | `layoutSession` | Sudah otomatis |
| Gabung kartu | `y.mountGroups`: `lE` (judul), `DE` (pindah kontrol); hapus `L(...)` yang membuat kartu kosong | Per halaman |
| Storage | `L(tab, ...)` di `mountGroups` + peta `keep` di `translate` | Label sudah global (ID) |
| Kata tetap Inggris | peta `keep` di `translate` | Tambah teks per halaman |
| Statistik | `uiResources.runStats` (dipakai `layoutSession`) | Tambah satu entri per tab; format teks tiap fitur beda, cek juga versi EN |
| Toggle tidak auto start | nexora.lua: `plantWant`/`harvestWant`, `features.plantRun`, `hubUI.OnPlantStart` | Tiru per fitur; cek juga jalur resume/rejoin dan `startActivity` |
| Alert | `window.SetProblem` | Sudah global |

Nama kartu/kontrol (key internal) jangan diganti; ganti teks tampilannya saja.

## Urutan berikutnya
1. P&B (Rotasi selesai di v4.63)
2. Dirt Farm, Clear World
3. Kerja, Auto Buy Pack, Auto Drop, Fishing, Surgery, Spam
4. Growscan, Config, Profile

## Masih terbuka (tanyakan pemilik)
- Posisi bar Mulai: tetap di atas, atau opsi A (menempel di bawah). Belum dipilih.
- Grup Tools di sidebar kepotong di bawah.
- Rotasi/Kerja masih beda nama di EN.
- v4.61 dan v4.62 belum dikonfirmasi tampilannya di game.

## Tes dan kirim
- `python3 tests/ui_contract.py --luau <path>/luau` dan `luau-compile --null nexora.lua ui.lua`.
- Tes tidak menguji logika game; Mulai/Stop harus dicoba di Roblox.
- Naikkan versi di nexora.lua, ui.lua, tests/ui_smoke.luau tiap rilis.
- Tanpa akses push: `git format-patch -1`, pemilik menjalankan `git am` lalu `git push origin main`.
