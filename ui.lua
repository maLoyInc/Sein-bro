-- Nexora UI v4.77
local farmConfig = ...
    -- Antarmuka dan terjemahan
    local function createInterface(uiOptions)
        local uiInputService = game:GetService("UserInputService")
        local tweenService = game:GetService("TweenService")
        local sharedState = {}
        if type(shared) == "table" then
            sharedState = shared._q7Zc2Lx9Vm or sharedState
            shared._q7Zc2Lx9Vm = sharedState
        end
        local window = {
            alive = true,
            connections = {},
            activeTab = "Dashboard",
            version = uiOptions.version,
        }
        local language = uiOptions.language == "en" and "en" or "id"
        -- The launcher routes by the original keys, including saved activities.
        local displayNames = {
            Dashboard = "Profile", ["Auto Move"] = "Auto Drop", Misc = "Config",
            ["Build Dirt Farm"] = "Dirt Farm", ["Auto PnB"] = "P&B", ["Auto Buy Pack"] = "Auto Buy Pack",
        }
        local tabKeys = {}
        for key, name in pairs(displayNames) do tabKeys[name] = key end
        local translations = {
            ["Sesi mancing gagal disimpan"] = "Could not save fishing session",
            ["Sesi dilanjutkan."] = "Session resumed.",
            ["Malpractice · ±%d mnt. Pakai Train-E."] = "Malpractice · ~%d min. Use Train-E.",
            ["Bait habis."] = "Out of bait.",
            ["%d world ditambahkan (%d dilewati)"] = "Worlds added: %d (%d skipped)",
            ["Cek ruang tas dan akses petak asal."] = "Check bag space and source tile access.",
            ["Isi world asal dan tujuan."] = "Enter both worlds.",
            ["Pilih petak Pack di Storage."] = "Select a Pack tile in Storage.",
            ["Pilih 1–50 pack."] = "Select 1–50 packs.",
            ["Pembelian belum terkonfirmasi."] = "Purchase not confirmed.",
            ["Pilih block untuk Put Block."] = "Select a block for Put Block.",
            ["Isi nama world."] = "Enter a world name.",
            ["Pilih pijakan di darat."] = "Choose a spot on land.",
            ["Pilih pijakan di samping air."] = "Choose a spot next to water.",
            ["Pilih bait di tas."] = "Select bait from your bag.",
            ["Pilih block dulu."] = "Select a block first.",
            ["Stop fitur aktif dulu."] = "Stop the active feature first.",
            ["Gagal masuk world. Coba lagi."] = "Could not join the world. Try again.",
            ["Nama world 1–24 huruf atau angka."] = "World name must be 1–24 letters or digits.",
            ["Selesai. Tidak ada target lagi."] = "Done. No targets left.",
            ["Pilih Plant atau Harvest."] = "Select Plant or Harvest.",
            ["Terkunci. Pakai mode key."] = "Locked. Use key mode.",
            ["Masuk world dulu."] = "Enter a world first.",
            ["Tas penuh. Kosongkan sebagian."] = "Bag full. Free up space.",
            ["Tersangkut. Geser karakter sedikit."] = "Stuck. Move slightly.",
            ["World duplikat: %s"] = "Duplicate world: %s",
            ["Isi nama World %d"] = "Enter the name of world %d",
            ["%s: petak Seed belum diatur"] = "%s: select a Seed tile",
            ["%s: petak Block belum diatur"] = "%s: select a Block tile",
            ["%s: posisi PnB belum disimpan"] = "%s: save the PnB position",
            ["Pilih platform. Cek jumlahnya di Lihat rute."] = "Choose a platform. View the route for quantities.",
            ["Lantai lama akan diganti dengan %s."] = "Existing floors will be replaced with %s.",
            ["Posisi PnB disimpan · (%d,%d) · %s"] = "PnB position saved · (%d,%d) · %s",
            ["Posisi dihapus. PnB mulai dari sini."] = "Position cleared. PnB starts here.",
            ["Putaran baru siap. Riwayat tetap ada."] = "New round ready. History kept.",
            ["Daftar world dikosongkan."] = "World list cleared.",
            ["%d world ditambahkan"] = "Worlds added: %d",
            ["%s · %d block berizin · %d HL/SL dilewati"] = "%s · %d accessible blocks · %d HL/SL skipped",
            ["Tool kurang · %s"] = "Missing tools · %s",
            ["Stop Spam sebelum ganti posisi."] = "Stop Spam before moving.",
            ["Isi pesan dulu."] = "Enter a message first.",
            ["File direset. Arsip disimpan."] = "File reset. Archive saved.",
            ["File akun rusak. Reset lewat Config."] = "Account file damaged. Reset in Config.",
            ["Masuk kembali ke %s"] = "Rejoining %s",
            ["Stop gagal disimpan. Cek file akun."] = "Stop not saved. Check the account file.",
            ["Fuel Pack habis. Harvest tetap jalan."] = "Fuel Pack empty. Harvest continues.",
            ["%d tumpukan %s di %s dilewati."] = "Skipped %d stacks of %s in %s.",
            ["Auto Recycle tidak tersedia."] = "Auto Recycle unavailable.",
            ["Toko tidak tersedia."] = "Shop unavailable.",
            ["Tas penuh. Drop %d pack ke %s."] = "Bag full. Dropping %d packs in %s.",
            ["Kosongkan tas untuk %s"] = "Make room for %s",
            ["Pembelian dijeda. %s"] = "Purchase paused. %s",
            ["buka jalur ke Storage %s."] = "Clear the path to Storage %s.",
            ["Gagal masuk %s. Tekan Mulai lagi."] = "Could not join %s. Press Start again.",
            ["Lanjut di %s"] = "Resuming in %s",
            ["Petak asal di %s belum dipilih"] = "Choose a source tile in %s",
            ["Petak tujuan di %s belum dipilih"] = "Choose a destination tile in %s",
            ["Pilih door di %s."] = "Select a door in %s.",
            ["Gagal lanjut otomatis. Tekan Mulai."] = "Auto-resume failed. Press Start.",
            ["Pemain masuk · %s"] = "Player joined · %s",
            ["Dijeda · %s masuk %s"] = "Paused · %s joined %s",
            ["Dihentikan · %s masuk"] = "Stopped · %s joined",
            ["Timer %d menit habis. Semua fitur berhenti."] = "%d min timer ended. All features stopped.",
            ["%d world selesai."] = "%d worlds complete.",
            ["%s · %d FG · %d BG · %d Dirt (disarankan 8)"] = "%s · %d FG · %d BG · %d Dirt (8 recommended)",
            ["Masuk %s dan pilih petak asal."] = "Enter %s and select the source tile.",
            ["%d bawah · %d atas | butuh %d %s | punya %d"] = "%d lower · %d upper | need %d %s | have %d",
            ["%d bawah · %d atas | butuh %d %s | punya %d | butuh %d %s (stok %d)"] = "%d lower · %d upper | need %d %s | have %d | need %d %s (%d available)",
            ["Pilih block yang akan dipasang."] = "Choose a block to place.",
            ["Gali lantai bawah"] = "Dig lower floors",
            ["Siapkan lantai atas"] = "Prepare upper floor",
            ["Bangun lantai atas"] = "Build upper floor",
            ["Cari material Dirt"] = "Find Dirt materials",
            ["Menunggu material"] = "Waiting for materials",
            ["Kembali ke titik kerja"] = "Return to work area",
            ["Menunggu jalur"] = "Waiting for a path",
            ["Respawn penutup"] = "Final respawn",
            ["Pengecualian berubah. Tekan Mulai lagi."] = "Exclusions changed. Press Start again.",
            ["Pola kerja berubah. Tekan Mulai lagi."] = "Pattern changed. Press Start again.",
            ["Block berubah. Tekan Mulai lagi."] = "Block changed. Press Start again.",
            ["Siapkan 13 tool bedah, termasuk minimal satu tiap jenis untuk Train-E. Pilih Surg-E, Train-E, atau Otomatis untuk memprioritaskan Surg-E.\nUntuk memasang robot dari tas, pilih petak operasi dan aktifkan Auto pasang robot. Tanpa petak, Surgery mencari robot yang sudah terpasang.\nAtur jeda, Loop dan tindakan jika tool habis. Tekan Mulai. Kalau sesi dijeda, lengkapi tool lalu tekan Mulai lagi atau pilih Menyerah."] = "Bring all 13 surgical tools, including one of each for Train-E. Choose Surg-E, Train-E or Auto to prioritize Surg-E.\nTo place robots from your bag, select an operation tile and enable automatic placement. Without a tile, Surgery looks for placed robots.\nSet the delay, loop limit and action for missing tools. Press Start. If paused, restock and press Start again or give up.",
            ["Isi world asal dan tujuan. Di tiap world, tekan Pilih petak untuk menandai lokasi item atau Display Box.\nKalau memakai Door to door, pilih door di kedua world. Atur Loop atau isi 0 untuk lanjut sampai stok habis atau tujuan penuh.\nTekan Mulai. Item sejenis di tas ikut dipindah. Aktifkan Auto rejoin di Config untuk pindah server."] = "Enter the source and destination worlds. In each world, select tiles for items or Display Boxes.\nFor Door to door, select a door in each world. Set the loop limit or use 0 to continue until the source is empty or the destination is full.\nPress Start. Matching items in your bag are also moved. Enable Auto rejoin in Config for server changes.",
            ["Aksi kerja"] = "Action",
            ["Pengaturan farm dan bahan"] = "Farm and materials",
            ["Target dan progres"] = "Targets and progress",
            ["Rute dan loop"] = "Route and loops",
            ["Posisi dan bait"] = "Position and bait",
            ["Robot dan operasi"] = "Robot and surgery",
            ["Pesan dan interval"] = "Messages and interval",
            ["Pengaturan scan"] = "Scan settings",
            ["Scan selesai"] = "Scan complete",
            ["Satu pesan per baris."] = "One message per line.",
            ["Pilih mode lalu tekan Scan."] = "Choose a mode and press Scan.",
            ["Estimasi drop"] = "Drop estimate",
            ["Gems putaran ini"] = "Gems this round",
            ["Block di tas"] = "Blocks held",
            ["Seed di tas"] = "Seeds held",
            ["Siklus PnB"] = "PnB cycles",
            ["Tahap"] = "Stage",
            ["Peran"] = "Role",
            ["Stok"] = "Stock",
            ["Batas"] = "Limit",
            ["Posisi"] = "Position",
            ["Terpasang"] = "Placed",
            ["Dipecah"] = "Broken",
            ["Pola farm"] = "Farm layout",
            ["Buang item otomatis"] = "Auto disposal",
            ["Batas jumlah"] = "Item threshold",
            ["Put & Break (tanpa collect)"] = "Put & Break (no collection)",
            ["Auto PnB · ruang atas siap, lanjut memasang"] = "Auto PnB · overhead space ready, resuming placement",
            ["Peran: Put & Break · %s\nMode: %s\nBlock: %s · %s\nSiklus selesai: %d"] = "Role: Put & Break · %s\nMode: %s\nBlock: %s · %s\nCompleted cycles: %d",
            ["Peran: Put & Break · %s\nMode: %s\nBlock: %s · %s\nTerpasang: %d · Dipecah: %d"] = "Role: Put & Break · %s\nMode: %s\nBlock: %s · %s\nPlaced: %d · Broken: %d",
            ["Auto PnB · menuju depan Steam Door"] = "Auto PnB · walking to the Steam Door",
            ["Auto PnB · menunggu Steam Door dibuka"] = "Auto PnB · waiting for the Steam Door to open",
            ["Auto PnB · membuka Steam Door"] = "Auto PnB · opening Steam Door",
            ["Auto PnB · pintu belum terbuka, buka manual"] = "Auto PnB · door still closed, open it manually",
            ["Auto PnB · pijakan tidak aman atau terhalang"] = "Auto PnB · blocked or unsafe footing",
            ["Steam Door di kanan. Pilih 2 block di kiri."] = "Steam Door on the right. Select 2 blocks on the left.",
            ["Steam Door di kiri. Pilih 2 block di kanan."] = "Steam Door on the left. Select 2 blocks on the right.",
            ["Tutup Steam Door BFG"] = "Close BFG Steam Door",
            ["BFG · 1 petak kiri"] = "BFG · 1 tile left",
            ["BFG · 1 petak kanan"] = "BFG · 1 tile right",
            ["Steam Door publik terdeteksi saat mulai: PnB dan collect hanya di petak terdekat."] = "Public Steam Door detected at startup: work and collect on the nearest tile only.",
            ["Auto PnB · membersihkan Rock baru"] = "Auto PnB · clearing a new Rock",
            ["Petak BFG terhalang Rock yang tidak aman untuk dipecah"] = "BFG tile blocked by a Rock that cannot be safely removed",
            ["Petak pertama BFG tidak tersedia. Periksa block dan izin edit."] = "First BFG tile unavailable. Check blocks and edit access.",
            ["Auto PnB · menutup Steam Door"] = "Auto PnB · closing Steam Door",
            ["Auto PnB · melewati penyimpanan menuju sisa block"] = "Auto PnB · crossing storage to reach remaining blocks",
            ["Siklus PnB World"] = "World PnB cycle",
            ["Batas per siklus"] = "Limit per cycle",
            ["Jumlah block"] = "Block count",
            ["Jumlah baris"] = "Row count",
            Jumlah = "Amount",
            ["Isi seluruh world sebelum memecah."] = "Fill the whole world before breaking.",
            ["Pecah setelah jumlah block tercapai."] = "Break after placing the selected number of blocks.",
            ["Selesaikan baris yang dipilih sebelum memecah."] = "Fill the selected number of rows before breaking.",
            ["Batas PnB berubah. Tekan Mulai untuk melanjutkan."] = "PnB limit changed. Press Start to continue.",
            ["Masukkan bilangan bulat positif."] = "Enter a positive whole number.",
            ["Auto PnB (Seluruh world) · batas baris tercapai, mulai memecah"] = "Auto PnB (Whole world) · row limit reached, starting to break",
            ["Pilih bait"] = "Choose bait",
            ["Tempat memancing"] = "Fishing spot",
            ["Petak air"] = "Water tile",
            ["Posisi darat"] = "Land position",
            Pancing = "Fishing rod",
            ["Sisa bait"] = "Bait left",
            ["Sesi memancing"] = "Fishing session",
            ["Tarikan penuh"] = "Full reels",
            Lemparan = "Casts",
            ["Pakai pancing dan pilih bait di tas."] = "Equip a rod and choose bait from your backpack.",
            ["Kembali ke daratan pilihan dan memancing di air sekitar."] = "Return to the selected spot on land and fish in nearby water.",
            ["Pakai Fishing Rod.\nPilih bait dan ketuk pijakan di darat dekat air.\nTekan Mulai. Aktifkan Auto rejoin di Config untuk kembali setelah relog."] = "Equip a Fishing Rod.\nSelect bait and tap a spot on land next to water.\nPress Start. Enable Auto rejoin in Config to return after reconnecting.",
            ["2 di kiri"] = "2 left",
            ["2 di kanan"] = "2 right",
            ["2 di atas"] = "2 above",
            ["4 di atas"] = "4 overhead",
            ["Block dan seed"] = "Block and seed",
            Atur = "Set up",
            ["Block dan mode"] = "Block and mode",
            ["World selesai"] = "Completed worlds",
            Bahan = "Materials",
            ["Petak dan stok"] = "Tiles and supply",
            ["Seed dan block"] = "Seeds and blocks",
            ["Petak pack"] = "Pack tiles",
            ["Auto rejoin"] = "Auto Rejoin",
            ["Cari item lewat kategori, nama, atau ID."] = "Search by category, name or ID.",
            ["Pilih kategori atau cari item dengan nama dan ID."] = "Choose a category or search by name and ID.",
            Lisensi = "License",
            ["World farm"] = "Farm worlds",
            ["Petak seed / block"] = "Seed / block tiles",
            ["World aktif"] = "Active worlds",
            ["Save Seed dan Auto Buy Pack"] = "Save Seed and Auto Buy Pack",
            ["Drop block dan seed"] = "Block and seed drops",
            ["World save"] = "Save world",
            ["Pesan dan interval"] = "Messages and interval",
            Pembelian = "Purchase",
            Perjalanan = "Travel",
            ["Sesi dan akun"] = "Session and account",
            ["Pengaturan farm"] = "Farm settings",
            ["Progres sesi"] = "Session progress",
            ["Pilih slot di world ini"] = "Pick tiles in this world",
            ["Simpan · Atur"] = "Set storage",
            ["PnB · Atur"] = "Set PnB",
            ["Pilih petak untuk menyimpan seed dan block."] = "Select seed and block storage tiles.",
            ["Simpan posisi PnB di world ini."] = "Save the PnB position in this world.",
            ["Siap dimulai"] = "Ready to start",
            ["Siap memindai"] = "Ready to scan",
            ["Pemain aktif"] = "Active players",
            ["Masuk world farm dulu"] = "Enter a farm world first",
            ["Tampilan dan preferensi akun"] = "Appearance and account preferences",
            ["World save & Save Seed"] = "Save world & Save Seed",
            ["Buka menu"] = "Open menu",
            ["Dihentikan dari Mini HUD"] = "Stopped from Mini HUD",
            Tampilan = "Appearance",
            ["Buka semua"] = "Expand all",
            Ringkas = "Collapse",
            Utilitas = "Utilities",
            ["Panduan pemula"] = "Beginner guide",
            Terhubung = "Connected",
            Buka = "Open",
            ["Mode galian"] = "Dig mode",
            ["Dirt saja"] = "Dirt only",
            ["Biarkan background tetap terpasang"] = "Keep the background in place",
            ["Gali juga Cave Background di jalur farm"] = "Also remove Cave Background along the farm route",
            ["Mode galian berubah; nyalakan lagi Build Dirt Farm"] = "Dig mode changed. Restart Build Dirt Farm",
            ["Daftar pesan"] = "Message list",
            ["Satu pesan per baris"] = "One message per line",
            ["Template pesan"] = "Message templates",
            ["Template aktif"] = "Active template",
            ["Nama baru"] = "New name",
            ["Daftar utama"] = "Main list",
            ["Simpan salinan"] = "Save copy",
            ["Hapus template"] = "Delete template",
            ["Nama template sudah ada"] = "Template name already exists",
            ["Isi nama template dahulu"] = "Enter a template name first",
            ["Daftar utama tidak bisa dihapus"] = "The main list cannot be deleted",
            ["Posisi aktif"] = "Active position",
            ["Tanpa posisi"] = "No fixed position",
            ["Kode warna"] = "Colour codes",
            ["Minimal dua kode warna berbeda"] = "Enter at least two different colour codes",
            ["Pratinjau berikutnya"] = "Next message preview",
            ["Batas 200 karakter per pesan"] = "Limit of 200 characters per message",
            ["Kode warna berganti tiap pesan"] = "Cycle colour codes after each message",
            ["Posisi tersimpan"] = "Saved positions",
            ["Kode dipisahkan dengan spasi"] = "Separate codes with spaces",
            ["Hapus posisi"] = "Delete position",
            Template = "Template",
            ["Tidak ada posisi aktif"] = "No active position",
            ["Posisi menetap"] = "Stay position",
            ["Simpan di sini"] = "Save here",
            ["Posisi tidak bisa dipijak"] = "Cannot stand on this tile",
            ["Menuju posisi tersimpan"] = "Moving to saved position",
            ["Sudah di posisi tersimpan"] = "At saved position",
            ["Masuk ke world yang tersimpan dahulu"] = "Enter the saved world first",
            ["Gagal mencapai posisi tersimpan"] = "Could not reach saved position",
            ["Matikan Auto Spam sebelum mengubah posisi"] = "Turn Auto Spam off before changing position",
            ["Menunggu mendarat"] = "Waiting to land",
            ["Tidak ada jalur ke posisi tersimpan"] = "No route to saved position",
            ["World berubah, Auto Spam dihentikan"] = "World changed, Auto Spam stopped",
            ["Biaya pembelian"] = "Purchase cost",
            ["Pilih pack dan petak Storage."] = "Choose a pack and storage tiles.",
            ["Beli satu pack dengan gems, simpan hasilnya, lalu ulangi sampai target."] = "Buy one pack with gems, store its contents and repeat up to the limit.",
            ["Masuk world save, pilih pack dan jumlah. Tekan Pilih petak, ketuk Display Box atau petak kosong, lalu Selesai. Tekan Mulai untuk membeli."] = "Enter the storage world and select a pack and quantity. Select Pick tiles, tap a Display Box or empty tile, then Done. Press Start to buy.",
            ["Jumlah pack"] = "Pack count",
            ["Beli dengan gems dan simpan di world ini."] = "Spend gems and store items in this world.",
            ["Auto Buy Pack selesai"] = "Auto Buy Pack complete",
            ["Auto Buy Pack dihentikan"] = "Auto Buy Pack stopped",
            ["Pilih petak penyimpanan pack dahulu"] = "Select pack storage tiles first",
            ["Stok berubah, drop dibatalkan"] = "Inventory changed, drop cancelled",
            ["Menunggu pembelian berikutnya"] = "Waiting for next purchase",
            ["World berubah, Auto Buy Pack dihentikan"] = "World changed, Auto Buy Pack stopped",
            ["Pembelian belum terkonfirmasi"] = "Purchase unconfirmed",
            ["Harga pack berubah"] = "Pack price changed",
            ["Menunggu saldo gems"] = "Waiting for gem balance",
            ["Gems tidak cukup"] = "Not enough gems",
            ["Tas penuh"] = "Backpack full",
            ["Toko tidak tersedia"] = "Shop unavailable",
            ["Tidak ada item yang bisa disimpan"] = "No items to store",
            ["Hentikan fitur aktif dahulu"] = "Stop the active feature first",
            ["Jumlah pack tidak valid"] = "Invalid pack quantity",
            ["Auto Rotasi"] = "Auto Rotation",
            ["Auto Kerja"] = "Auto Work",
            ["Scan world"] = "Scan world",
            ["Hasil scan"] = "Scan results",
            ["Terakhir scan"] = "Last scan",
            ["Belum scan"] = "Not scanned yet",
            ["Tidak ada item melayang"] = "No floating items",
            ["Tekan Scan dahulu"] = "Press Scan first",
            ["Mode scan"] = "Scan mode",
            ["Filter item"] = "Filter item",
            ["Ringkasan world"] = "World summary",
            ["Semua (lengkap)"] = "All (complete)",
            ["Seed ditanam (pohon)"] = "Planted seeds (trees)",
            ["Terpasang (pohon & block)"] = "Placed (trees & blocks)",
            ["Item melayang (floating)"] = "Floating items (drops)",
            ["Isi Display Box"] = "Display Box contents",
            ["Tidak ada item"] = "No items found",
            ["Tidak ada item cocok"] = "No matching items",
            ["Tidak ada seed ditanam"] = "No planted seeds",
            ["Tidak ada isi Display Box"] = "No Display Box contents",
            ["Tidak ada block terpasang"] = "No placed blocks",
            ["Tekan Scan untuk cek pohon, block & drop"] = "Press Scan to count trees, blocks & drops",
            Salin = "Copy",
            Tersalin = "Copied",
            Pesan = "Message",
            Interval = "Interval",
            Kalimat = "Text",
            ["Kirim setiap (detik)"] = "Send every (seconds)",
            ["Kalimat yang dikirim otomatis"] = "Text sent automatically",
            ["Mengirim kalimat ke chat world setiap interval."] = "Sends the text to the world chat every interval.",
            ["Isi kalimat Auto Spam dahulu"] = "Enter the Auto Spam text first",
            ["Block yang dipasang"] = "Block to place",
            ["Auto Put Block dihentikan"] = "Auto Put Block stopped",
            ["Petak stok block"] = "Block stock tiles",
            ["Opsional · belum dipilih"] = "Optional · not selected",
            ["Multi world"] = "Multi world",
            ["Multi world (auto next)"] = "Multi world (auto next)",
            ["Ulangi daftar (loop)"] = "Repeat list (loop)",
            ["World (pisah spasi/koma)"] = "Worlds (space/comma separated)",
            Tambah = "Add",
            ["Daftar world Auto Kerja"] = "Auto Kerja world list",
            ["Save seed terpisah"] = "Separate seed save",
            ["Save seed setelah plant"] = "Save leftover seeds after plant",
            ["World save seed"] = "Seed save world",
            ["Petak save seed"] = "Seed save tiles",
            ["Pindahkan sisa seed setelah plant ke world save terpisah."] = "Move leftover seeds after plant to a separate save world.",
            ["Otomatis /warp ke world berikutnya setelah world selesai."] = "Automatically /warp to the next world once the current world is done.",
            ["Setelah world terakhir selesai, ulang dari world pertama."] = "After the last world finishes, restart from the first world.",
            ["Deteksi admin"] = "Detect admins",
            ["Deteksi pemain tanpa akses"] = "Detect players without access",
            ["Door to door"] = "Door to door",
            ["Pilih door"] = "Pick door",
            ["Pindah lewat door yang sudah diatur destination-nya"] = "Travel through doors with a set destination",
            ["Warp ke %s"] = "Warp to %s",
            ["Pemain dengan akses World Lock atau izin guild, selain owner."] = "Players with World Lock or guild access, excluding the owner.",
            ["Pemain lain tanpa izin khusus, termasuk di world publik atau tanpa World Lock."] = "Players without special access, including in public or unlocked worlds.",
            ["Kirim sekali"] = "Send once",
            Terkirim = "Sent",
            Terakhir = "Last",
            ["Belum ada hasil"] = "No results yet",
            ["Tekan Scan di kartu Scan world"] = "Press Scan in the Scan world card",
            ["Isi semua petak kosong di kotak HL berizin dengan block pilihan."] = "Fills every empty tile in the allowed HL boxes with the chosen block.",
            ["Masuk world, pilih mode, lalu tekan Scan. Ringkasan pohon, drop, Display Box, FG dan BG mencakup seluruh world.\nFilter item membatasi daftar dan total hasil. Gunakan Lihat list untuk membuka tabel lengkap."] = "Enter a world, choose a mode and press Scan. Trees, drops, Display Boxes, FG and BG are totals for the whole world.\nThe item filter narrows the list and filtered total. Open the list for the full table.",
            ["Isi satu pesan per baris. Pesan dikirim berurutan. Perubahan disimpan ke template aktif.\nAtur interval dan Auto Colour. Pakai Kirim sekali untuk satu pesan, atau tekan Mulai untuk mengulang. Tekan Stop untuk berhenti.\nSimpan di sini mengunci posisi di world ini. Aktifkan Auto rejoin di Config untuk kembali setelah rejoin. Hapus posisi untuk berjalan bersama fitur lain."] = "Enter one message per line. Messages are sent in order. Changes are saved to the active template.\nSet the interval and Auto Colour. Send once sends one message. Press Start to repeat and Stop to finish.\nSave here locks your position in this world. Enable Auto rejoin in Config to return after rejoining. Clear the position to run alongside other features.",
            ["Rotasi farm"] = "Farm rotation",
            Rotasi = "Rotation",
            Profil = "Profile",
            Sesi = "Session",
            Versi = "Version",
            Perangkat = "Device",
            ["Fitur aktif"] = "Active feature",
            ["Lama sesi"] = "Session time",
            ["Tidak ada"] = "None",
            ["Pengguna Nexora"] = "Nexora users",
            ["Memuat..."] = "Loading...",
            ["Tidak tersedia"] = "Unavailable",
            ["Menu world"] = "World menu",
            ["akun %d hari"] = "account age: %d days",
            [" · akun %d hari"] = " · account age: %d days",
            ["%d orang"] = "%d users",
            BERJALAN = "RUNNING",
            MENUNGGU = "WAITING",
            Siap = "Ready",
            ["Belum ada pilihan"] = "No options yet",
            ["Tidak ada di tas"] = "None in backpack",
            ["Stok berubah. Pilih lagi."] = "Stock changed. Select again.",
            ["Gagal membaca isi tas."] = "Could not read the backpack.",
            ["Pilih..."] = "Select...",
            Ganti = "Change",
            Pakai = "Use",
            Pilih = "Select",
            ["Cari nama..."] = "Search by name...",
            ["Cari nama"] = "Search by name",
            ["Cara pakai"] = "How to use",
            Masalah = "Problem",
            Penyebab = "Cause",
            Solusi = "Solution",
            Mulai = "Start",
            ["Pilih aktivitas"] = "Choose activity",
            ["Jeda sebelum lanjut"] = "Resume delay",
            ["Timer berhenti · 0 = mati"] = "Stop timer · 0 = off",
            menit = "min",
            ["Pratinjau chat"] = "Chat preview",
            Warna = "Colors",
            Jalankan = "Run",
            Pengaturan = "Settings",
            Alat = "Tools",
            Penyimpanan = "Storage",
            ["Pasang & pecah"] = "Place & break",
            ["Block & mode"] = "Block & mode",
            ["Block yang dipecah"] = "Block to break",
            ["Peran akun"] = "Account role",
            ["Mode PnB"] = "PnB mode",
            ["Mode kerja"] = "Work mode",
            ["Pengaturan PnB"] = "PnB settings",
            ["Atur di sini"] = "Set here",
            ["Hapus tempat"] = "Clear position",
            Hapus = "Remove",
            ["Simpan tempat ini"] = "Save this position",
            ["Tempat PnB"] = "PnB position",
            ["Pola kerja"] = "Work pattern",
            ["Jeda langkah"] = "Step delay",
            ["Kirim setiap"] = "Send every",
            ["0 berarti tanpa batas"] = "0 means unlimited",
            ["Posisi PnB world ini"] = "PnB position in this world",
            ["Patokan PnB di world ini"] = "PnB anchor in this world",
            Posisi = "Position",
            ["Belum diatur"] = "Not configured",
            ["Belum diisi"] = "Not entered",
            ["Belum dipilih"] = "Not selected",
            ["Belum ada"] = "None yet",
            Kiri = "Left",
            Kanan = "Right",
            Atas = "Above",
            Bawah = "Below",
            ["2 block atas (Recommended)"] = "2 blocks above (Recommended)",
            ["2 block atas"] = "2 blocks above",
            ["2 block di kiri"] = "2 blocks on the left",
            ["2 block di kanan"] = "2 blocks on the right",
            ["Seluruh world (Place > Break)"] = "Whole world (Place > Break)",
            AMAN = "SAFE",
            ["Pasang seluruh world"] = "Placing across world",
            ["Pecah sambil jalan"] = "Breaking while walking",
            ["Mengambil stok Block"] = "Fetching Block stock",
            ["Mengambil sisa drop"] = "Collecting remaining drops",
            ["Tidak perlu (mode World)"] = "Not needed (World mode)",
            ["4 block di atas kepala"] = "4 blocks overhead",
            ["Break only (kerja sama, tanpa collect)"] = "Break only (co-op, no collection)",
            ["Otomatis (jarak terdekat)"] = "Automatic (nearest distance)",
            ["Jalan saja"] = "Walk only",
            ["Gerakan Harvest diganti; nyalakan lagi"] = "Harvest movement changed; restart the feature",
            ["Gerakan penyimpanan"] = "Storage movement",
            ["Gerakan Storage"] = "Storage movement",
            ["Gerakan ambil stok"] = "Stock pickup movement",
            ["Menunggu respawn untuk ambil stok Auto Put Block"] = "Waiting to respawn before collecting Auto Put Block stock",
            ["Gerakan penyimpanan diganti; nyalakan lagi"] = "Storage movement changed; restart the feature",
            ["Mode panen"] = "Harvest mode",
            ["Mode panen diganti; nyalakan lagi"] = "Harvest mode changed; restart the feature",
            ["Normal (pukul)"] = "Normal (punch)",
            ["Jika Fuel Pack habis"] = "When Fuel Pack runs out",
            ["Berhenti otomatis"] = "Stop automatically",
            ["Tetap lanjut (tanpa Fuel Pack)"] = "Keep going (without Fuel Pack)",
            ["Auto pasang robot"] = "Auto place robot",
            ["Jeda langkah (dtk)"] = "Step delay (s)",
            ["Jika tool habis"] = "When a tool runs out",
            ["Jeda (lanjut nanti / manual)"] = "Pause (resume later / manual)",
            ["Menyerah (Give up!)"] = "Give up!",
            ["Petak & stok"] = "Tile & stock",
            ["Petak operasi"] = "Surgery tile",
            ["Stok robot & tool"] = "Robot & tool stock",
            ["Cek tool"] = "Check tools",
            Menyerah = "Give up",
            ["Menyiapkan perjalanan ke penyimpanan"] = "Preparing storage trip",
            ["Mencari jalur ke penyimpanan"] = "Finding a route to storage",
            ["Mencari jalur keluar penyimpanan"] = "Finding a route out of storage",
            ["Jalan saja: tidak ada jalur penyimpanan tanpa respawn"] = "Walk only: no storage route without respawning",
            ["Jalan saja: tidak ada jalur kembali ke tempat PnB tanpa respawn"] = "Walk only: no return route to PnB without respawning",
            ["Pilih Seed (tanam & panen)"] = "Select Seed (plant & harvest)",
            ["Pilih Block / Seed"] = "Select Block / Seed",
            ["Tanam semua petak kosong"] = "Plant all empty tiles",
            ["Panen pohon yang matang"] = "Harvest ripe trees",
            ["Auto Plant menanam di petak kosong; Auto Harvest memanen pohon matang dan mengambil drop. Bisa dinyalakan bersamaan. Dikerjakan dari baris paling bawah."] = "Auto Plant fills empty tiles; Auto Harvest harvests ripe trees and collects drops. Both can run together, starting from the bottom row.",
            ["Harvest seluruh farm, kumpulkan hasil, PnB sampai Block habis, Plant lagi, lalu lanjut ke world berikutnya. Setelah world terakhir, ulang dari world pertama."] = "Harvest the farm, collect drops, PnB until Blocks run out, replant, and continue to the next world. After the last world, repeat from the first.",
            ["Pasang block, pecahkan, ambil drop, lalu ulangi. Seed penuh disimpan di petak simpan Seed; Block diambil dari petak simpan Block saat habis."] = "Place blocks, break them, collect drops, and repeat. Full Seed stacks go to Seed storage. Refill Blocks from Block storage until exhausted, then stop.",
            ["Harvest > Collect > PnB > Plant > world berikutnya"] = "Harvest > Collect > PnB > Plant > next world",
            ["Nama world"] = "World name",
            ["Tambah world"] = "Add world",
            ["Daftar world farm"] = "Farm world list",
            ["Daftar world selesai"] = "Completed worlds",
            ["Daftar world"] = "World list",
            ["Lihat list"] = "View list",
            ["Jumlah world aktif"] = "Active world count",
            ["Jumlah world per putaran"] = "Worlds per round",
            ["Progres rotasi"] = "Rotation progress",
            ["Progres farm"] = "Farm progress",
            ["Progres belum dihitung"] = "Progress not calculated",
            ["Progres belum bisa dihitung"] = "Progress unavailable",
            Progres = "Progress",
            ["Putaran ini"] = "This round",
            ["Total selesai"] = "Total completed",
            ["Putaran baru (Next World)"] = "New round (Next World)",
            ["Putaran baru siap. Total dan daftar world selesai tetap disimpan."] = "New round ready. The total and completed world list are preserved.",
            ["Panjang nama"] = "Name length",
            ["Gaya nama"] = "Name style",
            ["Mudah dibaca"] = "Readable",
            ["Huruf + angka"] = "Letters + numbers",
            ["4 karakter"] = "4 characters",
            ["5 karakter"] = "5 characters",
            Pola = "Pattern",
            ["Hitung target tanpa mulai"] = "Count targets without starting",
            ["Cek world (tanpa mulai)"] = "Check world (without starting)",
            ["Cek world"] = "Check world",
            ["Cek kotak (tanpa mulai)"] = "Check boxes (without starting)",
            ["Cek kotak"] = "Check boxes",
            ["HL pengecualian"] = "Excluded HL",
            ["Pilih HL pengecualian"] = "Select excluded HL",
            ["Pilih HL"] = "Select HL",
            ["Belum ada pengecualian"] = "No exclusions",
            ["Cakupan HL / SL"] = "HL / SL coverage",
            ["Area yang dilewati"] = "Skipped areas",
            Teratur = "Ordered",
            Acak = "Random",
            ["Desain farm"] = "Farm design",
            ["Block bangunan"] = "Building block",
            ["Jenis platform"] = "Platform type",
            ["Mulai dari"] = "Start from",
            ["Bawah dulu · gali lantai bawah"] = "Bottom first · dig lower floors",
            ["Atas dulu · bangun lantai atas"] = "Top first · build upper floors",
            ["Dirt farm 1 baris"] = "Dirt farm: 1 row",
            ["Dirt farm 2 baris"] = "Dirt farm: 2 rows",
            ["Dirt + platform 1 baris"] = "Dirt + platform: 1 row",
            ["1 baris kosong, ujung tangga"] = "1 empty row, stair ends",
            ["1 baris kosong, ujung platform"] = "1 empty row, platform ends",
            ["2 baris kosong, untuk Auto PnB"] = "2 empty rows, for Auto PnB",
            ["Lihat rute Dirt Farm"] = "View Dirt Farm route",
            ["Lihat rute"] = "View route",
            ["Rute dan progres"] = "Route and progress",
            ["Estimasi bahan dan stok"] = "Material estimates and inventory",
            ["Stok robot dan tool"] = "Robot and tool stock",
            ["Pilih petak"] = "Select tiles",
            ["%d petak dipilih"] = "%d tiles selected",
            ["%d HL/SL dilewati"] = "%d HL/SL skipped",
            ["%d HL/SL dikecualikan di %s"] = "%d HL/SL excluded in %s",
            ["%d petak · mulai (%d,%d)%s"] = "%d tiles · start (%d,%d)%s",
            Selesai = "Done",
            Kosongkan = "Clear",
            Batal = "Cancel",
            ["Seed: belum"] = "Seed: missing",
            ["Seed: siap"] = "Seed: ready",
            ["Block: belum"] = "Block: missing",
            ["Block: siap"] = "Block: ready",
            ["Posisi: belum"] = "Position: missing",
            ["Posisi: siap"] = "Position: ready",
            ["Belum ada world farm. Tambahkan nama world di tab Auto Rotasi."] = "No farm worlds yet. Add a world name in Auto Rotation.",
            ["Belum ada world yang selesai."] = "No completed worlds yet.",
            ["World %d/%d: %s | %s | putaran %d"] = "World %d/%d: %s | %s | round %d",
            ["World %d/%d: %s\nTahap: %s | Putaran: %d"] = "World %d/%d: %s\nStage: %s | Round: %d",
            ["Timer berhenti (menit, 0 = mati)"] = "Stop timer (minutes, 0 = off)",
            ["Webhook Discord"] = "Discord Webhook",
            Fitur = "Feature",
            Berjalan = "Running",
            Dijeda = "Paused",
            Berhenti = "Stopped",
            Aktif = "Active",
            Nonaktif = "Inactive",
            ["World aktif"] = "Active world",
            ["World target"] = "Target world",
            ["World asal"] = "Source world",
            ["World tujuan"] = "Destination world",
            ["World yang sudah di-clear"] = "Cleared worlds",
            ["Progres Clear World"] = "Clear World progress",
            ["Depan / background"] = "Foreground / background",
            ["Dilindungi / tanpa izin"] = "Protected / no permission",
            ["Item disimpan"] = "Items stored",
            ["Cari world"] = "Find world",
            ["Pindah world"] = "Change world",
            ["Pasang lock"] = "Place lock",
            ["Siapkan penyimpanan"] = "Prepare storage",
            karakter = "characters",
            ["Posisi PnB"] = "PnB position",
            ["Seluruh world"] = "Entire world",
            ["Save world"] = "Storage world",
            ["Penyimpanan Save Seed"] = "Seed storage",
            ["Seed tersimpan"] = "Seeds stored",
            ["Waktu"] = "Time",
            ["Ada hasil yang belum terambil."] = "Some drops are not collected yet.",
            ["Ada lava di jalan."] = "There is lava in the way.",
            ["Ada petak yang belum bisa di-Plant."] = "Some tiles cannot be planted yet.",
            ["Ada pohon yang belum bisa diambil."] = "Some trees cannot be harvested yet.",
            ["Area ini dikunci pemiliknya."] = "This area is locked by its owner.",
            ["Atur posisi PnB di World Farm."] = "Set the PnB spot in World Farm.",
            ["Atur ulang posisi PnB."] = "Set the PnB spot again.",
            ["Auto rejoin belum siap"] = "Auto rejoin not ready",
            ["Auto rejoin mati"] = "Auto rejoin is off",
            ["Balik ke posisi PnB."] = "Go back to the PnB spot.",
            ["Bawa Tractor, atau ganti Mode Harvest."] = "Carry a Tractor or change Harvest mode.",
            ["Belum di world farm"] = "Not in a farm world",
            ["Block/Seed belum dipilih"] = "No Block/Seed selected",
            ["Buka jalannya, lalu tekan Mulai."] = "Clear the way, then press Start.",
            ["Butuh mode key."] = "Needs key mode.",
            ["Cek lagi nama world-nya."] = "Check the world name.",
            ["Nama world salah"] = "Invalid world name",
            ["Gagal"] = "Failed",
            ["Pakai 1-24 huruf atau angka, tanpa spasi."] = "Use 1-24 letters or digits, no spaces.",
            ["Cek petak di World Save."] = "Check the World Save tiles.",
            ["Cek petak simpan di Storage."] = "Check the storage tiles in Storage.",
            ["Cek petak simpan, mungkin penuh."] = "Check the storage tile, it may be full.",
            ["Coba Mulai lagi. Kalau berulang, lapor pembuat skrip."] = "Press Start again. If it repeats, tell the author.",
            ["Dekatkan karakter."] = "Move your character closer.",
            ["Dirt habis. Tambah Dirt di tas."] = "Out of Dirt. Add some to your bag.",
            ["File akun rusak. Buka menu Config."] = "Account file is damaged. Open the Config menu.",
            ["Fuel Pack habis"] = "Out of Fuel Packs",
            ["Gagal masuk world"] = "Could not enter world",
            ["Gagal pindah world"] = "World change failed",
            ["Game baru update. Tunggu skrip terbaru."] = "The game updated. Wait for a new script.",
            ["Game lagi lag. Coba lagi."] = "The game is lagging. Try again.",
            ["Game tidak merespons. Coba lagi."] = "The game is not responding. Try again.",
            ["Geser karakter sedikit."] = "Nudge your character.",
            ["Hapus nama yang dobel."] = "Remove the duplicate name.",
            ["Isi World Farm."] = "Fill in World Farm.",
            ["Isi World Save."] = "Fill in World Save.",
            ["Jalan tertutup"] = "Path blocked",
            ["Jalankan ulang skripnya."] = "Run the script again.",
            ["Kamu pindah world. Tekan Mulai lagi."] = "You changed world. Press Start again.",
            ["Karakter tertahan"] = "Character stuck",
            ["Kosongkan petaknya atau buka jalannya."] = "Empty the tile or clear the way.",
            ["Kosongkan sebagian isi tas."] = "Free some bag space.",
            ["Kosongkan tempat menaruh block."] = "Clear the spot where blocks go.",
            ["Lepas tombol pukul."] = "Release the punch button.",
            ["Lewati rintangannya sendiri."] = "Get past the obstacle yourself.",
            ["Maksimal 10 world."] = "10 worlds at most.",
            ["Masuk ke world farm dulu."] = "Enter a farm world first.",
            ["Masuk sendiri, lalu tekan Mulai."] = "Enter it yourself, then press Start.",
            ["Masuk world lagi, lalu tekan Mulai."] = "Enter the world again, then press Start.",
            ["Masuk world, lalu tekan Mulai."] = "Enter a world, then press Start.",
            ["Menu belum siap"] = "Menu not ready",
            ["Menunggu terlalu lama"] = "Waiting too long",
            ["Nyalakan Auto Plant atau Auto Harvest."] = "Turn on Auto Plant or Auto Harvest.",
            ["Nyalakan Auto rejoin di menu Config."] = "Turn on Auto rejoin in the Config menu.",
            ["Pack belum dipilih"] = "No pack selected",
            ["Pack tidak dijual"] = "Pack not on sale",
            ["Pakai world lain untuk World Save."] = "Use another world for World Save.",
            ["Petak Pack belum dipilih"] = "Pack tile not selected",
            ["Petak Seed belum dipilih"] = "Seed tile not selected",
            ["Petak Seed bermasalah"] = "Seed tile problem",
            ["Petak simpan tidak aman"] = "Unsafe storage tile",
            ["Petak tidak bisa dicapai"] = "Tiles unreachable",
            ["Pilih 1 sampai 10 world."] = "Choose 1 to 10 worlds.",
            ["Pilih Block atau Seed dulu."] = "Select a Block or Seed first.",
            ["Pilih Seed dulu."] = "Select a Seed first.",
            ["Pilih pack dulu."] = "Select a pack first.",
            ["Pilih pack lain."] = "Pick another pack.",
            ["Pilih petak Pack di World Save."] = "Select a Pack tile in World Save.",
            ["Pilih petak Seed di World Save."] = "Select a Seed tile in World Save.",
            ["Pilih petak lain di World Save."] = "Pick another tile in World Save.",
            ["Pilih petaknya di World Farm."] = "Select the tile in World Farm.",
            ["Pilih ulang checkpoint."] = "Pick the checkpoint again.",
            ["Pindah sendiri, lalu tekan Mulai."] = "Move there yourself, then press Start.",
            ["Pintu world tertutup atau tidak ada."] = "The world door is blocked or missing.",
            ["Pohon tidak bisa dicapai"] = "Trees unreachable",
            ["Posisi PnB belum disimpan"] = "PnB spot not saved",
            ["Rotasi terkunci"] = "Rotation locked",
            ["Seed belum dipilih"] = "No Seed selected",
            ["Selesai"] = "Done",
            ["Sudah tidak ada yang bisa dikerjakan."] = "Nothing left to work on.",
            ["Tambah Fuel Pack, atau ganti Mode Harvest."] = "Add Fuel Packs or change Harvest mode.",
            ["Tambah Seed atau Block."] = "Add Seeds or Blocks.",
            ["Tractor tidak ada"] = "No Tractor",
            ["Tunggu karakter mendarat."] = "Wait until your character lands.",
            ["Tunggu pohonnya matang."] = "Wait for the tree to ripen.",
            ["Tunggu sebentar, lalu tekan Mulai."] = "Wait a moment, then press Start.",
            ["Tutup menu atau chat di game."] = "Close the game menu or chat.",
            ["Tutup tas atau chat di game."] = "Close the bag or chat.",
            ["World Save belum diisi"] = "World Save is empty",
            ["World Save sama dengan farm"] = "World Save matches a farm",
            ["Item pack disimpan"] = "Pack items stored",
            ["ambil sisa seed"] = "Collect remaining seeds",
            ["simpan seed -> %s"] = "Store seeds in %s",
            ["simpan pack -> %s"] = "Store packs in %s",
            ["Cara pindah"] = "Travel method",
            ["Batas loop"] = "Loop limit",
            ["Loop selesai"] = "Loops completed",
            ["Petak item"] = "Item tiles",
            ["item lainnya"] = "more items",
            ["Stok tool terendah"] = "Lowest tool stock",
            ["Tool yang habis"] = "Missing tools",
            ["Otomatis (Surg-E lalu Train-E)"] = "Automatic (Surg-E, then Train-E)",
            ["Train-E (8558 · latihan)"] = "Train-E (8558 · practice)",
            Menang = "Wins",
            ["Pohon matang"] = "Ripe trees",
            Semua = "All",
            ["Seed ditanam"] = "Planted seeds",
            Terpasang = "Placed",
            Melayang = "Floating",
            ["Block terpasang (FG)"] = "Placed blocks (FG)",
            tumpukan = "piles",
            kotak = "boxes",
            tumbuh = "growing",
            mtg = "ripe",
            tmb = "growing",
            ["Tutup menu game atau geser karakter sedikit secara manual."] = "Close the game menu or move the character slightly by hand.",
            ["petak lainnya"] = "more tiles",
            ["1 petak"] = "1 tile",
            ["Batas tampilan"] = "Display limit",
            ["Sebagian detail disingkat. Lihat daftar penuh di Nexora."] = "Some details were shortened. View the complete lists in Nexora.",
            Keterangan = "Details",
            ["Langkah berikutnya"] = "Next step",
            ["Fitur menunggu sebelum melanjutkan."] = "The feature is waiting to continue.",
            ["Fitur berhenti karena terjadi kesalahan."] = "The feature stopped after an error.",
            ["Buka panel Masalah di Nexora untuk melihat detail."] = "Open the problem panel in Nexora for details.",
            ["Karakter tidak bergerak saat fitur berjalan."] = "The character is not moving while the feature is active.",
            ["Memperbarui profil..."] = "Updating profile...",
            ["Profil belum terkonfirmasi"] = "Profile unconfirmed",
            ["Webhook sedang sibuk"] = "Webhook busy",
            ["Tempel ID pesan"] = "Paste message ID",
            ["Message ID tidak valid"] = "Invalid message ID",
            ["Hapus URL"] = "Remove URL",
            ["Pesan lama belum terhapus"] = "Old message not deleted yet",
            ["Pesan baru belum terhapus"] = "New message not deleted yet",
            ["Pesan pengganti belum valid"] = "Replacement message unverified",
            ["Pesan tidak ditemukan"] = "Message not found",
            ["Memeriksa pesan..."] = "Checking message...",
            ["Pesan lama hilang, dijadwalkan ulang"] = "Message missing, update queued",
            ["Pesan terkirim, ID gagal disimpan"] = "Sent, could not save message ID",
            ["ID pesan tidak diterima"] = "No message ID received",
            Terjadwal = "Queued",
            ["Aksi sesi"] = "Session actions",
            Akun = "Account",
            Disembunyikan = "Hidden",
            ["Level Growblox"] = "Growblox level",
            ["Slot inventori"] = "Inventory slots",
            ["Gems di tas"] = "Gems balance",
            ["Selisih gems sesi"] = "Session gems change",
            ["World Lock di tas"] = "World Locks in bag",
            Perlengkapan = "Equipment",
            ["Progres fitur"] = "Feature progress",
            ["Info world"] = "World info",
            ["Info world (lanjutan)"] = "World info (continued)",
            Panen = "Harvest",
            ["Belum ada data"] = "No data yet",
            ["Dalam antrean"] = "Queued",
            ["Target saat ini"] = "Current target",
            ["World belum diisi"] = "World not configured",
            Sebelumnya = "Previous",
            ["Ambil dari world asal"] = "Pick up in the source world",
            ["Antar ke world tujuan"] = "Deliver to the destination world",
            ["Tanpa batas"] = "Unlimited",
            ["Block tersisa"] = "Blocks remaining",
            ["Block dipasang"] = "Blocks placed",
            ["Block dipecah"] = "Blocks broken",
            ["Target tersisa"] = "Targets remaining",
            ["Pesan game terkirim"] = "Game messages sent",
            ["Pack dibeli"] = "Packs purchased",
            ["Item direcycle"] = "Items recycled",
            ["Item diantar"] = "Items moved",
            ["Operasi selesai"] = "Operations completed",
            ["Pohon ditanam"] = "Trees planted",
            ["Pohon dipanen"] = "Trees harvested",
            ["Block dibersihkan"] = "Blocks cleared",
            ["Siklus selesai"] = "Cycles completed",
            Putaran = "Round",
            ["Total hasil"] = "Scan total",
            ["baris lainnya"] = "more rows",
            ["SEED DITANAM / POHON"] = "PLANTED SEEDS / TREES",
            ["ITEM MELAYANG (FLOATING)"] = "FLOATING ITEMS",
            ["ISI DISPLAY BOX"] = "DISPLAY BOX CONTENTS",
            ["BLOCK DEPAN (FG)"] = "FOREGROUND BLOCKS (FG)",
            ["URL webhook"] = "Webhook URL",
            ["Tempel URL Discord"] = "Paste Discord URL",
            ["URL tersimpan"] = "URL saved",
            ["URL tidak valid"] = "Invalid URL",
            ["Simpan URL dulu"] = "Save the URL first",
            Simpan = "Save",
            ["Gagal menyimpan"] = "Could not save",
            ["Kirim tes"] = "Send test",
            ["Mengirim..."] = "Sending...",
            ["HTTP tidak tersedia"] = "HTTP unavailable",
            ["Koneksi gagal"] = "Connection failed",
            ["Gagal (HTTP %d)"] = "Failed (HTTP %d)",
            ["Saat pemain lain masuk world"] = "When another player enters the world",
            ["Tidak ada tindakan"] = "Do nothing",
            ["Jeda & lanjut otomatis"] = "Pause & auto-resume",
            ["Stop semua fitur"] = "Stop all features",
            ["Deteksi owner"] = "Detect owner",
            ["Pemilik World Lock. Jika OFF, tindakan di atas tidak berlaku untuk owner."] = "The World Lock owner. Turn off to ignore the owner.",
            ["Jeda sebelum lanjut (detik)"] = "Resume delay (seconds)",
            Mati = "Off",
            ["Mencegah kick karena idle 20 menit."] = "Prevents being kicked after 20 minutes idle.",
            ["Masuk lagi ke world dan lanjutkan fitur setelah terlempar ke menu atau dipindah server."] = "Rejoin the world and resume after returning to the menu or changing servers.",
            ["Mematikan render 3D dan membatasi FPS."] = "Disable 3D rendering and limit FPS.",
            ["Tampilkan petak di world"] = "Show tiles in the world",
            ["Seed per tanam"] = "Seeds per batch",
            ["Tempat berdiri"] = "Standing position",
            ["Hapus semua"] = "Clear all",
            Akses = "Access",
            Terbuka = "Available",
            Terkunci = "Locked",
            ["Lanjut ke world berikutnya"] = "Continue to the next world",
            ["Sebagian world"] = "Part of the world",
            ["Total world selesai"] = "Total completed worlds",
            ["World selesai terakhir"] = "Last completed worlds",
            ["World tersimpan"] = "Saved worlds",
            ["Target terlalu jauh dari karakter."] = "The target is too far from the character.",
            ["Tunggu karakter mendarat; bila tersangkut, gerakkan sedikit secara manual."] = "Wait for the character to land; move it slightly if stuck.",
            ["Tunggu pohon matang, atau break pohon itu manual bila ingin lanjut sekarang."] = "Wait for the tree to ripen, or break it manually to continue now.",
            ["Tutup inventory dan chat. Bila tetap, drop 1 item secara manual sekali, lalu nyalakan lagi."] = "Close inventory and chat. If this persists, drop one item manually, then restart.",
            ["Tutup menu game atau geser karakter sedikit secara manual. Bila tetap diam, tekan Stop lalu nyalakan lagi."] = "Close the game menu or move the character slightly. If still stuck, press Stop and restart.",
            ["Tutup menu game, tunggu lag reda, lalu nyalakan lagi."] = "Close the game menu, wait for lag to settle, then restart.",
            ["Tutup menu/inventory/chat; skrip lanjut sendiri."] = "Close the menu/inventory/chat; the script will resume automatically.",
            ["Tombol pukul sedang ditekan manual."] = "The punch button is being held manually.",
            ["Tombol jalan ditekan tetapi posisi karakter tidak berubah (tersangkut di sudut, lag, atau menu game terbuka)."] = "Movement is held but the character is stuck (a corner, lag, or an open game menu).",
            ["Karakter tertahan dan tidak bergerak"] = "The character is stuck",
            ["Dirt/block pijakan di inventory habis."] = "No Dirt/foothold blocks remain in the inventory.",
            ["Karakter pindah atau keluar world saat fitur berjalan."] = "The character changed or left the world while a feature was running.",
            ["Di %s karakter ada %s di (%d,%d) yang menghalangi jalan."] = "To the %s of the character, %s at (%d,%d) blocks the route.",
            ["Di %s karakter ada lubang dalam mulai (%d,%d)."] = "To the %s of the character, a deep gap starts at (%d,%d).",
            ["Tile di %s karakter (%d,%d) terkunci (tidak punya izin edit)."] = "The tile to the %s at (%d,%d) is locked (no edit permission).",
            ["Pijakan di %s karakter (%d,%d) adalah %s."] = "The foothold to the %s at (%d,%d) is %s.",
            ["Di atas kepala karakter ada %s di (%d,%d) sehingga tidak bisa melompat."] = "%s at (%d,%d) is overhead, preventing jumps.",
            ["Break %s di (%d,%d) secara manual."] = "Break %s at (%d,%d) manually.",
            ["Break %s di (%d,%d) secara manual, lalu skrip bisa jalan normal lagi (nyalakan lagi bila sudah berhenti)."] = "Break %s at (%d,%d) manually, then resume the script (restart if stopped).",
            ["Isi lubang di (%d,%d) dengan block atau buat tangga secara manual."] = "Fill the gap at (%d,%d) with blocks or build stairs manually.",
            ["Ganti %s di (%d,%d) dengan Dirt/block biasa secara manual."] = "Replace %s at (%d,%d) with Dirt/normal blocks manually.",
            ["Penyimpanan %s %s: %d petak"] = "Storage %s %s: %d tiles",
            ["Pilih petak %s · %s"] = "Select %s tiles · %s",
            ["Ketuk petak di world"] = "Tap tiles in the world",
            ["World berubah; batalkan lalu pilih ulang"] = "World changed; cancel and select again",
            ["Ketuk blok HL/SL yang ingin dilewati"] = "Tap the HL/SL block to exclude",
            ["Pengaturan umum"] = "General settings",
            Performa = "Performance",
            ["Hemat performa"] = "Performance saver",
            Perlindungan = "Protection",
            ["Pemain lain"] = "Other players",
            Notifikasi = "Notification",
            ["Berhenti otomatis"] = "Auto stop",
            ["Timer berhenti"] = "Stop timer",
            ["Sensor nama"] = "Hide names",
            ["Batas FPS"] = "FPS limit",
            ["Aktivitas terakhir"] = "Last activity",
            ["Status sesi"] = "Session status",
            ["Unload skrip"] = "Unload script",
            ["Tutup script"] = "Close script",
            ["Terakhir selesai"] = "Last completed",
            ["Pilih seed"] = "Select seed",
            Tutup = "Close",
            Kembali = "Back",
            Menutup = "Closing",
            ["OFF. Isi daftar world, pilih Seed dan jumlah world."] = "OFF. Add worlds, select a Seed and world count.",
            ["Pilih Break atau Put Block."] = "Choose Break or Put Block.",
            ["Siapkan bahan dan rute farm."] = "Prepare the materials and farm route.",
            ["Periksa target sebelum mulai."] = "Check targets before starting.",
            ["OFF. Pilih Seed lalu nyalakan Auto Plant."] = "OFF. Select a Seed and enable Auto Plant.",
            ["OFF. Pilih block lalu nyalakan Auto PnB."] = "OFF. Select a block and enable Auto PnB.",
            ["Auto PnB selesai · stok Block habis"] = "Auto PnB complete · Block stock exhausted",
            ["Auto PnB · memastikan stok Block habis"] = "Auto PnB · confirming Block stock is exhausted",
            ["Menunggu PnB tuntas: stok Block dan seluruh hasil PnB harus selesai diambil"] = "Waiting for PnB to finish: all Blocks and PnB drops must be collected",
            ["Block habis; melanjutkan Plant pada petak kosong"] = "Blocks exhausted; continuing to Plant on empty tiles",
            ["Harvest matang selesai; menyiapkan PnB dari stok Block"] = "Ripe harvest complete; preparing PnB from Block stock",
            ["Menunggu stok Block atau Seed untuk melanjutkan rotasi"] = "Waiting for Block or Seed stock to continue rotation",
            ["Menunggu data tanaman siap sebelum melanjutkan rotasi"] = "Waiting for crop data before continuing rotation",
            ["Menunggu Seed di petak simpan Seed"] = "Waiting for Seeds in Seed storage",
            ["Menunggu petak simpan Seed dan jalurnya"] = "Waiting for Seed storage and a usable route",
            ["Menunggu petak penyimpanan dan jalur yang tersedia"] = "Waiting for storage tiles and a usable route",
            ["Menunggu petak penyimpanan yang dipilih"] = "Waiting for the selected storage tiles",
            ["Menunggu respawn ke pintu/checkpoint untuk menyimpan hasil panen"] = "Waiting for respawn at the door/checkpoint to store the harvest",
            ["Menunggu respawn ke pintu untuk menyimpan hasil panen"] = "Waiting for respawn at the door to store the harvest",
            ["Menunggu respawn ke pintu untuk mengambil Seed di petak simpan"] = "Waiting for respawn to refill Seeds from storage",
            ["Respawn untuk penyimpanan belum terkonfirmasi"] = "Storage respawn not confirmed",
            ["Auto PnB: %s (%s)"] = "Auto PnB: %s (%s)",
            ["Auto PnB aktif · %s · %s"] = "Auto PnB active · %s · %s",
            ["Auto PnB: mengambil drop %s di (%d,%d) · stok %d"] = "Auto PnB: collecting %s at (%d,%d) · stock %d",
            ["Auto PnB: kembali ke posisi kerja dengan %d %s"] = "Auto PnB: returning to work with %d %s",
            ["Auto PnB: posisi kerja baru di (%d,%d)"] = "Auto PnB: new work position at (%d,%d)",
            ["Auto PnB · berjalan ke tempat PnB (%d,%d)"] = "Auto PnB · walking to PnB position (%d,%d)",
            ["Auto PnB · menuju tempat PnB (%d,%d)"] = "Auto PnB · going to PnB position (%d,%d)",
            ["Auto PnB · merapat ke tempat PnB (%d,%d)"] = "Auto PnB · aligning at PnB position (%d,%d)",
            ["Auto PnB · menunggu mendarat"] = "Auto PnB · waiting to land",
            ["Auto PnB · respawn ke pintu lalu menuju tempat PnB"] = "Auto PnB · respawning, then returning to the PnB position",
            ["kembali ke posisi kerja"] = "returning to work",
            ["memasang block"] = "placing blocks",
            ["memecahkan block"] = "breaking blocks",
            ["mengambil drop"] = "collecting drops",
            ["mencari drop di world"] = "searching the world for drops",
            ["Mencari drop di world"] = "Searching the world for drops",
            ["Kembali ke posisi kerja"] = "Returning to work",
            ["Kembali ke titik kerja"] = "Returning to work",
            ["Mencari ruang kerja"] = "Finding work space",
            ["Menuju tempat PnB tersimpan"] = "Going to saved PnB position",
            ["Hasil PnB di (%d,%d) belum terjangkau · ditunda, dicoba lagi %.0f detik lagi"] = "PnB drop at (%d,%d) unreachable · retrying in %.0f seconds",
            ["Break only: menunggu block dipasang akun collector"] = "Break only: waiting for the collector to place blocks",
            ["Break only: memecahkan %s di (%d,%d) · pecah %d"] = "Break only: breaking %s at (%d,%d) · broken %d",
            ["Menyimpan %s ke petak (%d,%d)"] = "Storing %s at tile (%d,%d)",
            ["Menyimpan %s: menghadap petak"] = "Storing %s: facing storage",
            ["Menyimpan %s: drop ke petak"] = "Storing %s: dropping into storage",
            ["Menyimpan %s: merapat ke samping petak (%d,%d)"] = "Storing %s: aligning beside tile (%d,%d)",
            ["Menyimpan %s: drop ditolak, mencoba sisi lain petak"] = "Storing %s: drop refused, trying the other side",
            ["Menyimpan %s: drop belum terkonfirmasi, kirim ulang"] = "Storing %s: drop not confirmed, retrying",
            ["Menyimpan %s: mengambil kembali tumpukan petak"] = "Storing %s: collecting the storage pile again",
            ["Menyimpan %s: kembalikan ke petak dari sisi kerja"] = "Storing %s: returning items from the work side",
            ["Jalur penyimpanan terputus; kembali lewat pintu"] = "Storage route interrupted; retrying via respawn",
            ["Posisi drop menyentuh tumpukan lain; mencari sisi aman"] = "Drop position touches another pile; finding a safe side",
            ["%s: menjauh dari tumpukan yang baru disimpan"] = "%s: moving away from the stored pile",
            ["%s: mengambil drop %s di (%d,%d)"] = "%s: collecting %s at (%d,%d)",
            ["%s: memanen %s di (%d,%d) dari (%d,%d)"] = "%s: harvesting %s at (%d,%d) from (%d,%d)",
            ["%s: %s %s di (%d,%d)"] = "%s: %s %s at (%d,%d)",
            ["Menunggu %d pohon %s matang"] = "Waiting for %d %s trees to ripen",
            Tahap = "Stage",
            Mode = "Mode",
            stok = "stock",
            posisi = "position",
            patokan = "anchor",
            Blok = "Block",
            ["Siklus selesai"] = "Completed cycles",
            ["Seed disimpan"] = "Seeds stored",
            stack = "stacks",
            Peran = "Role",
            dipecah = "broken",
            Ditanam = "Planted",
            Dipanen = "Harvested",
            ["Stack disimpan"] = "Stacks stored",
            ["Pohon tumbuh"] = "Growing trees",
            matang = "ripe",
            tanam = "plant",
            panen = "harvest",
            menanam = "planting",
            memanen = "harvesting",
            berjalan = "walking",
            berhenti = "stopped",
            dihentikan = "stopped",
            aktif = "active",
            tersimpan = "saved",
            terkunci = "locked",
            Menunggu = "Waiting for",
            menunggu = "waiting for",
            Menyiapkan = "Preparing",
            menyiapkan = "preparing",
            Memeriksa = "Checking",
            memeriksa = "checking",
            Memasang = "Placing",
            Memecahkan = "Breaking",
            Mengambil = "Collecting",
            Menyimpan = "Storing",
            Menuju = "Going to",
            menuju = "going to",
            selesai = "complete",
            habis = "exhausted",
            ["belum siap"] = "not ready",
            ["belum terkonfirmasi"] = "not confirmed",
            ["belum terjangkau"] = "unreachable",
            ["tidak terjangkau"] = "unreachable",
            ["tidak ada jalur"] = "no route",
            jalur = "route",
            ["petak simpan Block"] = "Block storage tiles",
            ["petak simpan Seed"] = "Seed storage tiles",
            ["petak simpan"] = "storage tiles",
            ["petak kosong"] = "empty tiles",
            petak = "tiles",
            ["lantai bawah"] = "lower floors",
            ["lantai atas"] = "upper floors",
            lantai = "floor",
            baris = "row",
            ["pintu masuk"] = "entrance",
            pintu = "door",
            checkpoint = "checkpoint",
            penyimpanan = "storage",
            tanaman = "crops",
            pohon = "trees",
            putaran = "round",
            berikutnya = "next",
            detik = "seconds",
            dtk = "sec",
            mnt = "min",
            jam = "hours",
            sisa = "remaining",
            perlu = "needed",
            lagi = "more",
            dari = "from",
            ["di tas"] = "in bag",
            ["di tanah"] = "on ground",
            di = "at",
            ke = "to",
            dan = "and",
            atau = "or",
            untuk = "for",
            ["semua fitur"] = "all features",
            ["Semua fitur OFF"] = "All features OFF",
            ["Dihentikan. Progres tersimpan."] = "Stopped. Progress saved.",
            ["Auto PnB dihentikan"] = "Auto PnB stopped",
            ["Auto Plant/Harvest dihentikan"] = "Auto Plant/Harvest stopped",
            ["Auto Rotasi dihentikan; progres tersimpan"] = "Auto Rotation stopped; progress saved",
            ["Auto Kerja dihentikan"] = "Auto Work stopped",
            ["Clear World dihentikan; mulai lagi untuk melanjutkan"] = "Clear World stopped; restart to resume",
            ["Block/Seed belum dipilih."] = "No Block/Seed selected.",
            ["Karakter belum berada di dalam world."] = "Character is not inside a world.",
            ["Inventory penuh untuk item itu."] = "Inventory is full for that item.",
            ["Karakter masih di udara atau jatuh."] = "Character is airborne or falling.",
            ["Tidak ada jalur aman keluar dari penyimpanan"] = "No safe route out of storage",
            ["Tidak ada jalur menuju petak simpan hasil panen"] = "No route to harvest storage",
            ["Tidak ada jalur menuju tempat PnB tersimpan"] = "No route to the saved PnB position",
            ["Respawn atau checkpoint tidak terkonfirmasi game (lag atau menu terbuka)."] = "The game has not confirmed the respawn/checkpoint (lag or an open menu).",
            ["Area itu dikunci (World Lock/akses) sehingga skrip tidak boleh mengedit."] = "This area is locked; the script has no permission to edit it.",
            ["Minta akses ke pemilik lock atau pindah ke area yang bisa diedit."] = "Ask the lock owner for access or move to an editable area.",
            ["Pakai di area yang bisa Anda edit atau minta akses ke pemilik lock."] = "Use an editable area or ask the lock owner for access.",
            ["Isi Seed/block ke inventory atau ke petak penyimpanan."] = "Add Seeds/Blocks to your inventory or storage tiles.",
            ["Isi Dirt (atau block bangunan) ke inventory; skrip memakainya sebagai pijakan sementara."] = "Add Dirt (or building blocks) to your inventory for temporary footholds.",
            ["Jalan menuju tujuan tertutup atau tidak bisa dilewati (block penghalang, lubang/celah, atau tumpukan item)."] = "The route is blocked by blocks, gaps, or item piles.",
            ["Buka jalannya secara manual (break block penghalang atau isi lubang dengan block), lalu nyalakan lagi."] = "Clear a route manually (break obstacles or fill gaps), then restart.",
            ["Game/server tidak merespons aksi (lag, block tidak bisa dipecah/ditaruh di situ, atau terhalang)."] = "The game/server is not responding (lag, blocked actions, or invalid placement).",
            ["Coba pukul/taruh block itu manual untuk memastikan bisa; tunggu lag reda lalu nyalakan lagi."] = "Try breaking/placing the block manually; wait for lag to settle, then restart.",
            ["Petak penyimpanan (Seed/Block) di tab ini belum dipilih, semua petaknya penuh, atau jalan ke petak itu tertutup."] = "Select Seed/Block storage in this tab, free some space, and check the route.",
            ["Di kartu Penyimpanan tab ini tekan Pilih petak lalu ketuk petak di world (bisa beberapa), dan buka jalan ke petak itu."] = "In this tab's Storage card, click Select tiles, tap one or more world tiles, and clear a route to them.",
            ["Pintu masuk world (White Door) tidak ditemukan atau ruang di sekitarnya tertutup."] = "The White Door is missing or the space around it is blocked.",
            ["Pastikan world punya pintu masuk dan area di bawah/samping pintu tidak tertutup block."] = "Check the world entrance and clear the area below/beside it.",
            ["Jalankan ulang skrip. Bila tetap muncul, skrip perlu diperbarui untuk versi game ini (kirim pesan ini ke pembuat skrip)."] = "Reload the script. If this persists, send this error to the developer; the script may need an update for this game version.",
            ["Muat ulang versi skrip terbaru. Jika error terulang, kirim teks error ini ke pembuat skrip."] = "Reload the latest script. If this persists, send this error text to the developer.",
            ["Muat ulang versi skrip terbaru. Jika masih terjadi, kirim teks error ini ke pembuat skrip."] = "Reload the latest script. If this persists, send this error text to the developer.",
            ["Kembalikan karakter ke tempat PnB (atau simpan Tempat PnB supaya otomatis ke sana), lalu nyalakan lagi."] = "Return to the PnB position (or save a PnB position for automatic return), then restart.",
            ["Karakter keluar dari baris kerja PnB (terdorong, jatuh, atau digerakkan manual)."] = "The character left the PnB row (pushed, fell, or moved manually).",
            ["Tempat PnB yang disimpan tidak bisa dipakai (lantainya hilang, terhalang, atau jalannya tertutup)."] = "The saved PnB position is unusable: its floor is missing, it is obstructed, or the route is blocked.",
            ["Berdiri di tempat baru lalu tekan Simpan tempat PnB, atau tekan Hapus tempat PnB."] = "Stand at a new position and save it, or clear the saved PnB position.",
            ["Game baru di-update atau executor tidak mendukung fungsi yang dipakai skrip."] = "The game was updated or the executor does not support a required function.",
            ["Game belum mengizinkan drop (inventory/chat terbuka, jeda drop game, atau tampilan HP berbeda)."] = "The game is not allowing drops (open inventory/chat, drop cooldown, or mobile layout).",
            ["Item tidak berhasil di-drop ke petak simpan (petak penuh tumpukan, terhalang, atau drop ditolak game)."] = "The storage drop failed (full tile, obstruction, or game refusal).",
            ["Game mengeluarkan karakter ke menu world dan skrip tidak berhasil masuk kembali."] = "The game returned to the world menu and the script could not rejoin.",
            ["Dekatkan karakter ke area kerja, lalu nyalakan lagi."] = "Move closer to the work area, then restart.",
            ["Ada Lava di jalur atau pijakan."] = "There is Lava on the route or foothold.",
            ["Bawa Dirt di inventory (dipakai untuk menutup Lava). Bila tetap diam, ganti Lava itu dengan block biasa secara manual."] = "Carry Dirt to cover Lava. If still stuck, replace the Lava with a normal block manually.",
            ["Ada pohon yang belum matang di jalur atau target."] = "An unripe tree blocks the route or target.",
            ["Petak tempat menaruh block tidak kosong atau lantai di bawahnya tidak utuh."] = "The placement tile is occupied or its floor is incomplete.",
            ["Fitur tidak bisa dilanjutkan otomatis"] = "The feature cannot resume automatically",
            ["Berhenti karena error"] = "Stopped due to an error",
            Gagal = "Failed",
            Peringatan = "Warning",
            ["Tekan Cek world atau nyalakan Clear World."] = "Click Check world or enable Clear World.",
            ["Memeriksa progres farm..."] = "Checking farm progress...",
            ["Progres farm belum bisa dihitung (masuk world dengan pintu masuk)."] = "Farm progress unavailable (enter a world with an entrance).",
            ["Masuk world dengan pintu masuk."] = "Enter a world with an entrance.",
            Memulai = "Starting",
            ["Notifikasi saja"] = "Notify only",
            ["Hentikan semua fitur"] = "Stop all features",
            ["Jangan lakukan apa-apa"] = "Do nothing",
            Tampilkan = "Show",
            Sembunyikan = "Hide",
            Lihat = "View",
            Refresh = "Refresh",
            belum = "missing",
            siap = "ready",
            ["nyalakan lagi"] = "restart",
            nyalakan = "enable",
            tekan = "click",
            ["pilih ulang"] = "select again",
            terhalang = "blocked",
            ["tanpa izin"] = "without permission",
            ["izin edit"] = "edit permission",
            izin = "permission",
            berubah = "changed",
            disimpan = "saved",
            dipilih = "selected",
            ["tidak valid"] = "invalid",
            ["tidak ditemukan"] = "not found",
            ["tidak bisa"] = "cannot",
            gagal = "failed",
            tetap = "still",
            kosong = "empty",
            penuh = "full",
            sementara = "temporary",
            berbahaya = "dangerous",
            tujuan = "destination",
            pekerjaan = "work",
            ["posisi kerja"] = "work position",
            ["tempat kerja"] = "work position",
            ["hasil PnB"] = "PnB drops",
            ["hasil panen"] = "harvest drops",
            hasil = "drops",
            jumlah = "count",
            batas = "limit",
            akses = "access",
            ulang = "repeat",
            seluruh = "all",
            otomatis = "automatically",
            manual = "manually",
            setelah = "after",
            sebelum = "before",
            saat = "when",
            kemudian = "then",
            lalu = "then",
            lanjut = "continue",
            melanjutkan = "continuing",
            ["kehabisan waktu"] = "timed out",
            periksa = "check",
            harus = "must",
            minimal = "minimum",
            dekat = "near",
            ["luar jangkauan"] = "out of range",
            jarak = "distance",
            pilihan = "selection",
            nama = "name",
            huruf = "letters",
            angka = "numbers",
            spasi = "spaces",
            ditolak = "refused",
            terkonfirmasi = "confirmed",
            konfirmasi = "confirmation",
            ["berjalan ke"] = "walking to",
            mendarat = "landing",
            merapat = "aligning",
            ["respawn penutup"] = "final respawn",
            ["celah naik"] = "climb gap",
            ["pijakan naik"] = "climbing foothold",
            ["gali lantai bawah"] = "dig lower floors",
            ["bangun lantai atas"] = "build upper floors",
            ["cari material Dirt"] = "find Dirt materials",
            ["menunggu pekerjaan berikutnya"] = "waiting for more work",
            ["Berdiri di lantai utuh (atau simpan Tempat PnB).\nPilih block dan mode PnB.\nKosongkan petak target sesuai mode: 2 di kiri, 2 di kanan, atau 3 di atas kepala.\nPilih Peran akun (Break only untuk akun kedua di petak yang sama).\nNyalakan Auto PnB."] = "Stand on a solid floor (or save a PnB position).\nSelect a block and PnB mode.\nClear the target tiles for that mode: 2 on the left, 2 on the right, or 2 above.\nChoose the account role (Break only for a second account on the same tile).\nEnable Auto PnB. It stops when Block stock is exhausted.",
            ["Pilih Seed tanaman.\nAtur Penyimpanan Seed/Block: tekan Pilih petak, lalu ketuk petak di world.\nNyalakan Auto Plant, Auto Harvest, atau keduanya."] = "Select a crop Seed.\nConfigure Seed/Block Storage: click Select tiles, then tap world tiles.\nEnable Auto Plant, Auto Harvest, or both.\nChoose Storage movement: Automatic, Respawn, or Walk only. The same choice applies to Auto PnB and Auto Rotation.",
            ["Buka Pengaturan farm. Pilih block atau seed yang ada di tas, mode Harvest, dan mode PnB.\nTambahkan hingga 10 world di World farm, lalu pilih jumlah world aktif.\nAtur petak penyimpanan seed dan block serta posisi PnB di setiap world.\nTekan Mulai. Tekan Stop untuk berhenti dan Mulai untuk melanjutkan."] = "Open Farm settings. Select a block or seed from your backpack, a harvest mode and a PnB mode.\nAdd up to 10 farm worlds and set the number of active worlds.\nSet seed and block storage tiles and the PnB position in each world.\nPress Start. Press Stop to pause and Start to resume.",
            ["Pilih desain, arah mulai, dan block bangunan. Pilih jenis platform kalau desainnya memakai platform.\nAtur Storage untuk Seed dan Block bila perlu. Cek estimasi bahan lewat Lihat rute.\nTekan Mulai untuk membangun atau melanjutkan progres. Tekan Stop untuk berhenti."] = "Choose a design, starting direction and building block. Select a platform type if the design uses platforms.\nSet up Seed and Block Storage if needed. View the route to check material estimates.\nPress Start to build or resume progress. Press Stop to finish.",
            ["Bawa Dirt untuk pijakan dan pilih petak Storage di world yang bisa diedit.\nTekan Cek world untuk memeriksa target. Tekan Mulai untuk membersihkan world.\nAktifkan Next World jika ingin lanjut ke world berikutnya. Storage disiapkan dekat pintu tiap world."] = "Bring Dirt for footholds and choose Storage tiles in a world you can edit.\nPress Check to inspect the targets. Press Start to clear the world.\nEnable Next World to continue. Storage is set up near the entrance to each world.",
            ["Pilih Break untuk memecah block atau Put Block untuk mengisi petak kosong. Untuk Put Block, pilih block dan atur petak stok bila perlu.\nPilih pola Teratur atau Acak. Tandai HL/SL yang perlu dilewati lewat Pilih petak. Pengecualian disimpan per world.\nTekan Cek kotak untuk memeriksa izin Break. Atur Multi world jika diperlukan, lalu tekan Mulai."] = "Choose Break to break blocks or Put Block to fill empty tiles. For Put Block, choose a block and optional stock tiles.\nSelect Ordered or Random. Use Select tiles to mark HL/SL areas to skip. Exclusions are saved per world.\nCheck the area for Break permissions. Configure Multi world if needed, then press Start.",
            ["Nyalakan opsi yang diperlukan; pilihan tersimpan.\nPemain lain: pilih tindakan dan aktifkan kategori pemicunya. Kategori OFF diabaikan. Jeda berakhir setelah semua pemain yang dipantau pergi.\nTimer berhenti dihitung sejak sebuah fitur dinyalakan; 0 = mati."] = "Enable the options you need; choices are saved.\nOther players: choose an action and enable the roles that trigger it. Disabled roles are ignored. Pauses end once all monitored players leave.\nThe stop timer starts when a feature starts; 0 disables it.",
            ["Membangun farm bertingkat dari block pilihan (bawaan Dirt): gali lantai bawah sampai bedrock, lalu bangun lantai atas. Saat block habis, skrip menjalankan Plant/Harvest untuk Seed block itu dulu lalu lanjut."] = "Build a farm using your selected block (Dirt by default): dig lower floors to bedrock, then build upper floors. When Blocks run out, plant/harvest their Seeds before continuing.",
            ["Menghancurkan semua block depan + background dari baris teratas ke bawah sambil berjalan; Lava di pijakan ditambal Dirt. Tidak menyentuh bedrock, pintu, lock, block khusus dan area tanpa izin."] = "Break foreground and background blocks from top to bottom while walking. Cover Lava footholds with Dirt. Bedrock, doors, locks, special blocks, and areas without permission are preserved.",
            ["Memecahkan block depan dan background dalam area HL/SL yang mengizinkan break, termasuk Vent. Tandai HL akses masuk sebagai pengecualian agar seluruh areanya dilewati. Lock tetap dilindungi."] = "Break foreground/background blocks in HL/SL areas with native break permission, including Vent. Exclude entrance HL areas to skip their coverage. Locks stay protected.",
            ["Tampilkan jalur Dirt Farm di world"] = "Show the Dirt Farm route in the world",
            Cek = "Check",
            Tanaman = "Crops",
            ["Semua block dengan izin break HL"] = "All blocks with HL break permission",
            Sisa = "Remaining",
            ["Sesi ini"] = "This session",
            ["block depan"] = "foreground blocks",
            dibersihkan = "cleared",
            diambil = "collected",
            tersisa = "remaining",
            pukulan = "hits",
            aksi = "actions",
            ["Dirt pijakan"] = "Dirt footholds",
            Dilindungi = "Protected",
            ["Tanpa izin"] = "Without permission",
            ["di dalam kotak (drop tidak diambil)"] = "inside boxes (drops are not collected)",
            ["Percobaan nama"] = "Name attempts",
            ["total selesai"] = "total completed",
            ["tanpa seed"] = "no seeds",
            ["Jumlah world harus 1-10"] = "World count must be 1-10",
            ["Nomor world harus 1-10"] = "World number must be 1-10",
            ["Nama world: 1-24 huruf/angka, tanpa spasi"] = "World name: 1-24 letters/digits, no spaces",
            ["Daftar world sudah penuh (10)"] = "World list is full (10)",
            ["Daftar world maksimal 10"] = "World list allows at most 10 entries",
            ["Pilih Seed tanaman terlebih dahulu"] = "Select a crop Seed first",
            ["Pilih block dari inventory terlebih dahulu"] = "Select a block from inventory first",
            ["Pilih Block / Seed rotasi terlebih dahulu"] = "Select a rotation Block / Seed first",
            ["Pilih di daftar pada tab fitur itu; daftar diperbarui setiap kali dibuka."] = "Choose from the list in that feature's tab; it refreshes whenever opened.",
            ["Block bangunan harus solid dan punya Seed"] = "Building blocks must be solid and have a Seed",
            ["Item ini bukan platform"] = "This item is not a platform",
            ["Berdiri di lantai dulu (jangan sambil melompat)"] = "Stand on the floor first (do not jump)",
            ["Tempat PnB harus di atas lantai padat"] = "The PnB position must be on solid ground",
            ["Tempat PnB tersimpan tidak bisa dipijak lagi; simpan ulang atau hapus"] = "The saved PnB position is no longer walkable; save it again or clear it",
            ["Tempat PnB disimpan di (%d,%d) · world %s"] = "PnB position saved at (%d,%d) · world %s",
            ["Tempat PnB dihapus; Auto PnB mulai dari posisi berdiri"] = "PnB position cleared; Auto PnB starts from your current position",
            ["Block diganti; nyalakan lagi Auto PnB"] = "Block changed; restart Auto PnB",
            ["Seed diganti; nyalakan lagi Auto Plant"] = "Seed changed; restart Auto Plant",
            ["Mode PnB diganti; nyalakan fitur lagi"] = "PnB mode changed; restart the feature",
            ["Peran akun diganti; nyalakan lagi Auto PnB"] = "Account role changed; restart Auto PnB",
            ["Menunggu jalur menuju hasil PnB"] = "Waiting for a route to PnB drops",
            ["Menunggu petak target kosong"] = "Waiting for the target tile to be empty",
            ["Auto PnB berhenti: tidak ada jalur kembali ke posisi kerja"] = "Auto PnB stopped: no route back to work",
            ["Auto PnB belum siap"] = "Auto PnB is not ready",
            ["Posisi lama terhalang; mencari tempat PnB baru"] = "Old position blocked; finding a new PnB position",
            ["Menuju posisi PnB lain yang memiliki ruang"] = "Going to another PnB position with room",
            ["Menunggu jalur menuju posisi PnB yang memiliki ruang"] = "Waiting for a route to a PnB position with room",
            ["Target Auto PnB belum berubah; periksa penempatan atau server"] = "PnB target unchanged; check placement or server",
            ["Petak Auto PnB berubah atau izin edit hilang"] = "PnB tiles changed or edit permission was lost",
            ["Petak target Auto PnB berada di luar jangkauan"] = "PnB target tile is out of range",
            ["Posisi pemain berpindah baris; nyalakan ulang Auto PnB"] = "The character changed rows; restart Auto PnB",
            ["Pemain belum kembali ke lantai Auto PnB"] = "The character has not returned to the PnB floor",
            ["Drop Auto PnB belum diterima server"] = "The server has not accepted the PnB drop",
            ["Rute ke drop tidak selesai; periksa tangga/lantai"] = "Drop route timed out; check stairs/floors",
            ["Rute penampungan hasil panen tidak selesai"] = "Harvest storage route timed out",
            ["Perjalanan penampungan hasil panen tidak selesai"] = "Harvest storage trip timed out",
            ["Belum keluar dari area penyimpanan dalam 2 menit"] = "Could not leave storage within 2 minutes",
            ["Belum sampai ke tempat PnB tersimpan dalam 2 menit"] = "Could not reach the PnB position within 2 minutes",
            ["Ruang PnB atas terbuka; mengambil hasil lalu lanjut PnB"] = "Overhead PnB space cleared; collecting drops before resuming",
            ["Menyiapkan PnB atas: membuka petak (%d,%d)"] = "Preparing overhead PnB: clearing tile (%d,%d)",
            ["Petak target Auto PnB berisi block yang dilindungi/tidak bisa dibuka"] = "The PnB target contains a protected/unbreakable block",
            ["Ruang PnB atas terhalang block dilindungi atau tanpa izin"] = "Overhead PnB space is protected or lacks permission",
            ["Menunggu ruang pasang %s di (%d,%d)"] = "Waiting for space to place %s at (%d,%d)",
            ["Menunggu konfirmasi drop"] = "Waiting for drop confirmation",
            ["Memeriksa kembali baris yang belum selesai"] = "Rechecking the unfinished row",
            ["Pendaratan berubah; mencari pijakan tujuan"] = "Landing changed; finding a destination foothold",
            ["Pendaratan platform terlewat; mencari rute lagi"] = "Platform landing missed; replanning",
            ["Pemain turun dari rute kerja; menghitung ulang"] = "The character fell from the work route; replanning",
            ["Gerakan terhenti; rute diperiksa ulang"] = "Movement stopped; rechecking the route",
            ["Blok menghalangi jalan; mencari rute lain"] = "A block obstructs the route; finding another route",
            ["Auto Recycle / Trash"] = "Auto Recycle / Trash",
            ["Auto recycle/trash"] = "Auto recycle/trash",
            ["Otomatis recycle item terpilih saat mencapai batas max."] = "Automatically recycle selected items once they reach the max limit.",
            ["Item terpilih"] = "Selected items",
            ["Belum ada item"] = "No items selected",
            ["Recycle saat jumlah"] = "Recycle at count",
            ["Terhapus sesi"] = "Recycled this session",
            ["Pilih item recycle"] = "Select recycle items",
            ["Cari nama atau ID item..."] = "Search item name or ID...",
            Populer = "Popular",
            Terpilih = "Selected",
            ["Salin PnB"] = "Copy PnB",
            ["Salin Rotasi"] = "Copy Rotation",
            ["Auto buy pack"] = "Auto Buy Pack",
            ["Beli pack otomatis pakai gems & drop ke world save yang sama."] = "Automatically buy packs with gems & drop to the same save world.",
            ["Pilih pack"] = "Select pack",
            ["Drop tiap (pack)"] = "Drop every (packs)",
            ["Petak save pack"] = "Pack save tiles",
            ["Status buy pack"] = "Buy pack status",
            ["Save seed & Buy pack"] = "Save seed & Buy pack",
            ["World save bersama"] = "Shared save world",
            ["Save Seed"] = "Save Seed",
            ["Isi nama world save dahulu"] = "Enter the save world name first",
            ["Pindahkan sisa seed setelah plant ke world save bersama."] = "Move leftover seeds to the shared save world after planting.",
            ["Contoh: SAVE1 (dipakai Seed & Pack)"] = "Example: SAVE1 (seeds and packs)",
            ["Penyimpanan akun"] = "Account storage",
            ["Status file"] = "File status",
            Cadangkan = "Back up",
            ["Reset file rusak"] = "Reset corrupt file",
            ["Sehat · cadangan aktif"] = "Healthy · backup active",
            ["Sehat · belum ada cadangan"] = "Healthy · no backup yet",
            ["Dipulihkan otomatis dari cadangan"] = "Auto-recovered from backup",
            ["File rusak · cadangan tidak tersedia"] = "Corrupt file · no backup available",
            ["Versi / akun file tidak cocok"] = "File version / account mismatch",
            ["Cadangan akun diperbarui"] = "Account backup updated",
            ["File akun belum dibuat"] = "Account file not created yet",
            ["File akun masih sehat"] = "Account file is healthy",
            ["File akun dipulihkan dari cadangan"] = "Account file restored from backup",
            ["File akun rusak direset (arsip disimpan ke .corrupt.json)"] = "Corrupt account file reset (archived to .corrupt.json)",
            ["File akun rusak dipulihkan otomatis dari cadangan"] = "Corrupt account file auto-recovered from backup",
            ["File akun rusak · buka Config > Penyimpanan akun untuk reset aman"] = "Corrupt account file · open Config > Account storage for safe reset",
            ["File penyimpanan akun terpotong atau rusak (biasanya karena Roblox crash saat menyimpan)."] = "The account storage file was truncated or corrupted (usually after a Roblox crash while saving).",
            ["Buka tab Config lalu tekan Reset file rusak pada kartu Penyimpanan akun (file lama tetap diarsipkan ke .corrupt.json), atau hapus file tersebut lalu muat ulang skrip."] = "Open the Config tab and click Reset corrupt file in the Account storage card (the damaged file is archived to .corrupt.json), or delete that file and reload the script.",
        }
        local a, n, e, m = {}, {}, {}, setmetatable({}, { __mode = "k" })
        for L, y in pairs(translations) do
            if L:find("%%") then
                local I, E, p = 0, {}, 1
                local function c(L)
                    return ((L:gsub("%%%%", "%%")):gsub("([%%%^%$%(%)%.%[%]%*%+%-%?])", "%%%1"))
                end
                while true do
                    local y, k = L:find("%%[%d%.]*[dsf]", p)
                    if not y then
                        table.insert(E, c(L:sub(p)))
                        break
                    end
                    table.insert(E, c(L:sub(p, y - 1)))
                    table.insert(E, "(.-)")
                    I += 1
                    p = k + 1
                end
                local k = table.concat(E)
                table.insert(n, { pattern = "^" .. (k .. "$"), value = y, captures = I })
            else
                local I = L:lower()
                local E = I:sub(1, 1)
                a[E] = a[E] or {}
                table.insert(a[E], { key = I, value = y })
            end
        end
        for L, y in pairs(a) do
            table.sort(y, function(L, y)
                return #L.key > #y.key
            end)
        end
        table.sort(n, function(L, y)
            return #L.pattern > #y.pattern
        end)
        local o = 0
        local function translate(L)
            if L == "Auto buy pack" then return "Auto Buy Pack" end
            if L == "Gerakan penyimpanan" then return language == "en" and "Storage movement" or "Gerakan Storage" end
            if L == "Seed per tanam" then return language == "en" and "Seeds per Plant" or "Seed per Plant" end
            if L:find("Isi World save di langkah 1 dahulu", 1, true) == 1 then
                L = L:gsub("^Isi World save di langkah 1 dahulu", "Isi nama world save dahulu")
            end
            if displayNames[L] then return displayNames[L] end
            if tabKeys[L] then return L end
            if language ~= "en" or L == "" then
                local keep = {
                    ["Tanaman"] = "Plant/Harvest", ["Penyimpanan"] = "Storage", ["Panen"] = "Harvest",
                    ["Mode panen"] = "Mode Harvest",
                    ["Tanam semua petak kosong"] = "Plant semua petak kosong",
                    ["Panen pohon yang matang"] = "Harvest pohon yang matang",
                    ["Jalankan tanam, panen, atau keduanya."] = "Jalankan Plant, Harvest, atau keduanya.",
                    ["Panen, kumpulkan, PnB, tanam lagi."] = "Harvest, kumpulkan, PnB, Plant lagi.",
                    ["Auto PnB · melewati penyimpanan menuju sisa block"] = "Auto PnB · melewati Storage menuju sisa block",
                    ["Save seed setelah plant"] = "Save seed setelah Plant",
                    ["Pindahkan sisa seed setelah plant ke world save bersama."] = "Pindahkan sisa seed setelah Plant ke world save bersama.",
                    ["Panen, kumpulkan, PnB, lalu tanam kembali."] = "Harvest, kumpulkan, PnB, lalu Plant lagi.",
                }
                if language ~= "en" and keep[L] then return keep[L] end
                return L
            end
            local y, I = L:match("^(@[%w_]+)(.*)$")
            if y then
                return y .. translate(I)
            end
            if L:match("^%d+%. [A-Z0-9]+$") then
                return L
            end
            local E = L:match("^(%d+%. [A-Z0-9]+)  %(aktif%)$")
            if E then
                return E .. "  (active)"
            end
            if translations[L] then
                return translations[L]
            end
            if e[L] then
                return e[L]
            end
            local p
            for y, I in ipairs(n) do
                local E = { L:match(I.pattern) }
                if #E == I.captures then
                    for L, f in ipairs(E) do
                        E[L] = translations[f] or f
                    end
                    local L, y = pcall(string.format, I.value, table.unpack(E))
                    if L then
                        p = y
                        break
                    end
                end
            end
            if not p then
                local y, I, E = L:lower(), {}, 1
                while E <= #L do
                    local p
                    if E == 1 or not (y:sub(E - 1, E - 1)):match("[%w_]") then
                        for L, c in ipairs(a[y:sub(E, E)] or {}) do
                            local k = (E + #c.key) - 1
                            if y:sub(E, k) == c.key and not (y:sub(k + 1, k + 1)):match("[%w_]") then
                                table.insert(I, c.value)
                                E = k + 1
                                p = true
                                break
                            end
                        end
                    end
                    if not p then
                        table.insert(I, L:sub(E, E))
                        E += 1
                    end
                end
                p = table.concat(I)
            end
            if o >= 512 then
                table.clear(e)
                o = 0
            end
            e[L] = p
            o += 1
            return p
        end
        function window.SetLanguage(L, y)
            assert(y == "id" or y == "en", "Invalid language")
            language = y
            for L, y in pairs(m) do
                for y, I in pairs(y) do
                    I.writing = true
                    I.rendered = I.literal and I.source or translate(I.source)
                    L[y] = I.rendered
                    I.writing = false
                end
            end
            if L.OnLanguageChanged then
                L.OnLanguageChanged()
            end
        end
        function window.GetLanguage(L)
            return language
        end
        function window.Literal(L, y)
            for L, I in pairs(m[y] or {}) do
                I.literal, I.writing = true, true
                I.rendered = I.source
                y[L] = I.rendered
                I.writing = false
            end
            return y
        end
        window.Translate = function(L, f)
            return translate(f)
        end
        local N, t, x, Y
        local rgb = Color3.fromRGB
        local theme = {
            base = rgb(0, 0, 0),
            card = rgb(8, 8, 8),
            border = rgb(52, 52, 52),
            text = rgb(255, 255, 255),
            muted = rgb(189, 189, 189),
            track = rgb(16, 16, 16),
            idle = rgb(120, 120, 120),
            selected = rgb(49, 49, 49),
            accent = rgb(255, 255, 255),
            soil = rgb(133, 88, 55),
            badge = rgb(32, 32, 32),
            run = rgb(0, 255, 71),
            wait = rgb(190, 190, 190),
            warning = rgb(255, 131, 0),
            error = rgb(255, 32, 41),
            off = rgb(135, 135, 135),
            warnBg = rgb(63, 51, 30),
            errorBg = rgb(69, 36, 32),
            stop = rgb(0, 0, 0),
            runBg = rgb(41, 60, 36),
        }
        local uiResources = {
            layout = {
                groups = {},
                controls = {},
                fields = {},
                extra = {},
                advanced = true,
                activityControls = {},
            },
            head = rgb(8, 8, 8),
            hint = theme.muted,
            dark = rgb(0, 0, 0),
            runText = rgb(205, 205, 205),
            stopEdge = rgb(72, 72, 72),
            white = rgb(255, 255, 255),
            regular = Enum.Font.BuilderSans,
            rows = {},
            heads = {},
            edges = setmetatable({}, { __mode = "k" }),
            pads = setmetatable({}, { __mode = "k" }),
            icons = {},
        }
        window.icons = uiResources.icons
        uiResources.layout.rows = {}
        function uiResources.remember(L, y, I, E)
            local p = uiResources.layout.rows
            p[L] = p[L] or {}
            E.row, E.title = I, y
            p[L][y] = E
            return E
        end
        local s = { run = "BERJALAN", wait = "MENUNGGU", error = "ERROR", off = "OFF" }
        local i = {
            body = Enum.Font.BuilderSansMedium,
            bold = Enum.Font.BuilderSansBold,
            mono = Enum.Font.RobotoMono,
        }
        local b = uiInputService.KeyboardEnabled ~= false
        local K, w = 852, 600
        local B
        window.OnLanguageChanged = function()
            if uiResources.layout.mounted then
                uiResources.layout.updateHeader()
            end
            if uiResources.layout.placeTabs then uiResources.layout.placeTabs() end
            if uiResources.redrawAlerts then uiResources.redrawAlerts() end
            if uiResources.layout.refreshHud then uiResources.layout.refreshHud() end
        end
        local function R(L, y, I)
            local E = Instance.new(L)
            for L, f in pairs(I or {}) do
                E[L] = f
            end
            E.Parent = y
            if B then
                B(E, L)
            end
            return E
        end
        local function Q(L, y)
            local I = L:Connect(y)
            table.insert(window.connections, I)
            return I
        end
        B = function(L, y)
            local I = y == "TextBox" and { "PlaceholderText" }
                or ((y == "TextLabel" or y == "TextButton") and { "Text" } or {})
            for y, I in ipairs(I) do
                local E = { source = L[I] or "" }
                m[L] = m[L] or {}
                m[L][I] = E
                local function p()
                    E.writing = true
                    E.rendered = translate(E.source)
                    L[I] = E.rendered
                    E.writing = false
                end
                (L:GetPropertyChangedSignal(I)):Connect(function()
                    if E.writing or L[I] == E.rendered then
                        return
                    end
                    E.source = L[I]
                    if not E.literal then
                        p()
                    end
                end)
                p()
            end
        end
        local function v(L, y)
            if tweenService.Create then
                (
                    tweenService:Create(
                        L,
                        TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                        y
                    )
                ):Play()
                return
            end
            for f, X in pairs(y) do
                L[f] = X
            end
        end
        local function Z(L, y)
            R("UICorner", L, { CornerRadius = UDim.new(0, y) })
        end
        local function F(L, y)
            return R("UIStroke", L, {
                Color = y or theme.border,
                Thickness = 1,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
            })
        end
        do
            uiResources.raised, uiResources.lip = rgb(16, 16, 16), rgb(77, 77, 77)
            uiResources.leaf, uiResources.leafEdge, uiResources.ink =
                rgb(255, 255, 255), rgb(252, 252, 252), rgb(15, 15, 15)
            uiResources.commands = setmetatable({}, { __mode = "k" })
            local I = {
                Warp = { theme.base, theme.border, theme.text },
                Hapus = { theme.base, theme.border, theme.text },
            }
            function uiResources.command(L, y)
                local E = I[y]
                if not E then
                    return
                end
                uiResources.commands[L] = y
                L.BackgroundColor3 = E[1]
                uiResources.edges[L].Color = E[2]
                L.TextColor3 = E[3]
            end
        end
        local function h(L, y, I, E)
            return R("Frame", L, {
                Size = y,
                Position = I or UDim2.new(),
                BorderSizePixel = 0,
                BackgroundColor3 = E or theme.base,
                BackgroundTransparency = E and 0 or 1,
            })
        end
        local function M(L, y, I, E)
            return R("TextLabel", L, {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Text = y,
                Font = i.body,
                TextSize = I or 14,
                TextColor3 = E and theme.muted or theme.text,
                TextXAlignment = Enum.TextXAlignment.Left,
            })
        end
        local function P(L, y, I)
            local E = R("TextButton", L, {
                BackgroundColor3 = theme.track,
                BorderSizePixel = 0,
                AutoButtonColor = true,
                Text = y,
                TextColor3 = theme.text,
                TextSize = 14,
                Font = i.body,
            })
            Z(E, 6)
            if I then
                R(
                    "UIGradient",
                    E,
                    { Rotation = 90, Color = ColorSequence.new(rgb(255, 255, 255), rgb(194, 209, 195)) }
                )
            end
            return E
        end
        local function U(L, y, I, E)
            local p = M(L, y, 14, E ~= false)
            p.Size, p.AutomaticSize = UDim2.new(1, 0, 0, 0), Enum.AutomaticSize.Y
            p.TextWrapped, p.TextYAlignment, p.LayoutOrder = true, Enum.TextYAlignment.Top, I
            p.LineHeight = 1.15
            return p
        end
        -- Outline traced from the supplied Nexora monogram, in a 2048-unit square.
        local function V(parent, size, x, y)
            local mark = R("Frame", parent, {
                Name = "NexoraMark", BackgroundColor3 = rgb(12,12,14), BorderSizePixel = 0,
                Position = UDim2.fromOffset(x,y), Size = UDim2.fromOffset(size,size),
            })
            Z(mark, 6)
            for _, path in ipairs({
                {1139,955, 685,498, 685,1426, 811,1304, 811,810, 1237,1237, 1237,744, 1363,621, 1363,1550, 909,1093},
            }) do
                for j=1,#path-2,2 do
                    local x1,y1,x2,y2 = path[j],path[j+1],path[j+2],path[j+3]
                    local dx,dy = x2-x1,y2-y1
                    R("Frame",mark,{
                        BorderSizePixel=0, BackgroundColor3=rgb(250,250,255),
                        AnchorPoint=Vector2.new(.5,.5),
                        Position=UDim2.fromScale((x1+x2)/4096,(y1+y2)/4096),
                        Size=UDim2.new((math.sqrt(dx*dx+dy*dy)+48)/2048,0,0,math.max(1,size/34)),
                        Rotation=math.deg(math.atan2(dy,dx)),
                    })
                end
            end
            return mark
        end
        local function S(L, y)
            local I = h(L, UDim2.fromOffset(8, 8), UDim2.new(0, y, 0.5, 0), theme.idle)
            I.AnchorPoint = Vector2.new(0, 0.5)
            Z(I, 4)
            return I
        end
        -- Each entry describes a 24-unit path and one 72 px tile in the same order.
        -- The atlas is the normal rendering path. Without custom textures, use
        -- the same outline data, including on buttons whose icon changes live.
        do
            local paths = {
                { "profile", "M16.25 7.5Q16.3 9.3 15 10.5Q13.8 11.8 12 11.8Q10.2 11.8 9 10.5Q7.8 9.3 7.8 7.5Q7.8 5.7 9 4.5Q10.2 3.3 12 3.3Q13.8 3.3 15 4.5Q16.3 5.7 16.3 7.5M4 21V19Q4 14.8 12 14.8Q20 14.8 20 19V21H4" },
                { "refresh", "M3 10Q4 3.5 12 3.5Q18 3.5 21 9M21 4V9H16M21 14Q20 20.5 12 20.5Q6 20.5 3 15M3 20V15H8" },
                { "farm", "M12 13V10Q4 10 4 3Q12 3 12 10Q12 3 20 3Q20 10 12 10M4 13H20Q21.5 13 21.5 14.5V19.5Q21.5 21 20 21H4Q2.5 21 2.5 19.5V14.5Q2.5 13 4 13M8.5 13V21M15.5 13V21" },
                { "pickaxe", "M3 21L15.5 8.5M6 4Q18 4 20 18L6 4M14 6L17 3L21 7L18 10" },
                { "sprout", "M12 21V15Q12 6 22 4Q22 14 12 15Q12 8 2 8Q3 16 12 16M6 21H18" },
                { "clear", "M20 2L12 10M14 8L17 11Q16 17 11 21H3Q7 17 7 12L11 6L14 8M7 12L14 17M10 17L7 21M17 21H21" },
                { "helmet", "M4 15V13Q4 7 9 6M15 6Q20 7 20 13V15M9 12V5Q9 3 11 3H13Q15 3 15 5V12M4 15H20Q22 15 22 17V18Q22 20 20 20H4Q2 20 2 18V17Q2 15 4 15" },
                { "shop", "M5 7H19L21 20Q21 21 20 21H4Q3 21 3 20L5 7M8.5 10V6Q8.5 2 12 2Q15.5 2 15.5 6V10" },
                { "drop", "M12 2V14M7 9L12 14L17 9M3 13V19Q3 21 5 21H19Q21 21 21 19V13" },
                { "fish", "M7 6Q17 6 22 12Q17 18 7 18L2 6Q12 12 2 18L7 6M15 8Q12 12 15 16M18 12H18.1" },
                { "surg", "M8 7V5Q8 3 10 3H14Q16 3 16 5V7M5 7H19Q22 7 22 10V18Q22 21 19 21H5Q2 21 2 18V10Q2 7 5 7M12 11V17M9 14H15" },
                { "scan", "M3 8V3H8M16 3H21V8M21 16V21H16M8 21H3V16M8 9L12 7L16 9V15L12 17L8 15V9M8 9L12 11L16 9M12 11V17" },
                { "megaphone", "M3 10L17 4V18L3 14V10M6 15L8 21H11L10 16M21 9V13" },
                { "config", "M9 5L10 2H14L15 5L18 5L21 9L19 12L21 15L18 19L15 19L14 22H10L9 19L6 19L3 15L5 12L3 9L6 5L9 5M15.1 12Q15.1 13.3 14.2 14.2Q13.3 15.1 12 15.1Q10.7 15.1 9.8 14.2Q8.9 13.3 8.9 12Q8.9 10.7 9.8 9.8Q10.7 8.9 12 8.9Q13.3 8.9 14.2 9.8Q15.1 10.7 15.1 12" },
                { "search", "M17.8 10.5Q17.8 13.5 15.7 15.7Q13.5 17.8 10.5 17.8Q7.5 17.8 5.3 15.7Q3.2 13.5 3.2 10.5Q3.2 7.5 5.3 5.3Q7.5 3.2 10.5 3.2Q13.5 3.2 15.7 5.3Q17.8 7.5 17.8 10.5M16 16L21 21" },
                { "chevron", "M5 9L12 16L19 9" },
                { "box", "M3 7L12 2L21 7V17L12 22L3 17V7L12 12L21 7M12 12V22" },
                { "archive", "M3.5 4H20.5Q22 4 22 5.5V7.5Q22 9 20.5 9H3.5Q2 9 2 7.5V5.5Q2 4 3.5 4M4 9V19Q4 21 6 21H18Q20 21 20 19V9M10 13H14" },
                { "pin", "M12 22Q4 14 4 10Q4 2 12 2Q20 2 20 10Q20 14 12 22M14.8 10Q14.8 11.2 14 12Q13.2 12.8 12 12.8Q10.8 12.8 10 12Q9.2 11.2 9.2 10Q9.2 8.8 10 8Q10.8 7.2 12 7.2Q13.2 7.2 14 8Q14.8 8.8 14.8 10" },
                { "grid", "M4.5 3H8.5Q10 3 10 4.5V8.5Q10 10 8.5 10H4.5Q3 10 3 8.5V4.5Q3 3 4.5 3M4.5 14H8.5Q10 14 10 15.5V19.5Q10 21 8.5 21H4.5Q3 21 3 19.5V15.5Q3 14 4.5 14M15.5 3H19.5Q21 3 21 4.5V8.5Q21 10 19.5 10H15.5Q14 10 14 8.5V4.5Q14 3 15.5 3M15.5 14H19.5Q21 14 21 15.5V19.5Q21 21 19.5 21H15.5Q14 21 14 19.5V15.5Q14 14 15.5 14" },
                { "x", "M5 5L19 19M19 5L5 19" },
                { "replace", "M3 7H20L16 3M21 17H4L8 21" },
                { "stop", "M7 6H17Q18 6 18 7V17Q18 18 17 18H7Q6 18 6 17V7Q6 6 7 6" },
                { "locate", "M19.5 12Q19.5 15.1 17.3 17.3Q15.1 19.5 12 19.5Q8.9 19.5 6.7 17.3Q4.5 15.1 4.5 12Q4.5 8.9 6.7 6.7Q8.9 4.5 12 4.5Q15.1 4.5 17.3 6.7Q19.5 8.9 19.5 12M12 2V6M12 18V22M2 12H6M18 12H22M12 12H12.1" },
                { "check", "M21.5 12Q21.5 15.9 18.7 18.7Q15.9 21.5 12 21.5Q8.1 21.5 5.3 18.7Q2.5 15.9 2.5 12Q2.5 8.1 5.3 5.3Q8.1 2.5 12 2.5Q15.9 2.5 18.7 5.3Q21.5 8.1 21.5 12M8 12L11 15L16.5 9.5" },
                { "clock", "M21.3 12Q21.3 15.9 18.6 18.6Q15.9 21.3 12 21.3Q8.1 21.3 5.4 18.6Q2.7 15.9 2.7 12Q2.7 8.1 5.4 5.4Q8.1 2.7 12 2.7Q15.9 2.7 18.6 5.4Q21.3 8.1 21.3 12M12 6V12L16 14" },
                { "users", "M13 8Q13 9.7 11.8 10.8Q10.7 12 9 12Q7.3 12 6.2 10.8Q5 9.7 5 8Q5 6.3 6.2 5.2Q7.3 4 9 4Q10.7 4 11.8 5.2Q13 6.3 13 8M2 20Q2 15 9 15Q16 15 16 20M16 4Q22 8 16 12M19 15Q22 16 22 20" },
                { "hammer", "M3 18L13 8M6 21L16 11M3 18L6 21M7 4Q13 1 17 5L22 10L18 14L7 4" },
                { "bars", "M4 20V13M12 20V4M20 20V9M2 20H22" },
                { "sliders", "M3 7H6M12 7H21M3 17H12M18 17H21M12 7Q12 8.2 11.1 9.1Q10.2 10 9 10Q7.8 10 6.9 9.1Q6 8.2 6 7Q6 5.8 6.9 4.9Q7.8 4 9 4Q10.2 4 11.1 4.9Q12 5.8 12 7M18 17Q18 18.2 17.1 19.1Q16.2 20 15 20Q13.8 20 12.9 19.1Q12 18.2 12 17Q12 15.8 12.9 14.9Q13.8 14 15 14Q16.2 14 17.1 14.9Q18 15.8 18 17" },
                { "shield", "M12 2L20 5V11Q20 18 12 22Q4 18 4 11V5L12 2M8.5 11.5L11 14L16 9" },
                { "gauge", "M4 19Q2 17 2 13Q2 4 12 4Q22 4 22 13Q22 17 20 19H4M12 15L17 10M6 12H6.2M12 8V8.2" },
                { "dashed", "M3 8V3H8M16 3H21V8M21 16V21H16M8 21H3V16M3 12H21" },
                { "pie", "M10 3Q2 5 3 14Q4 21 12 21Q19 21 21 14H10V3M14 3Q20 4 21 10H14V3" },
                { "wall", "M3.5 3H20.5Q22 3 22 4.5V19.5Q22 21 20.5 21H3.5Q2 21 2 19.5V4.5Q2 3 3.5 3M2 9H22M2 15H22M12 3V9M7 9V15M17 9V15M12 15V21" },
                { "flag", "M5 22V4Q8 1 13 4Q17 6 20 3V14Q17 16 13 14Q8 11 5 14" },
                { "eye", "M2 12Q12 -3 22 12Q12 27 2 12M15.25 12Q15.3 13.3 14.3 14.3Q13.3 15.3 12 15.3Q10.7 15.3 9.7 14.3Q8.8 13.3 8.8 12Q8.8 10.7 9.7 9.7Q10.7 8.8 12 8.8Q13.3 8.8 14.3 9.7Q15.3 10.7 15.3 12" },
                { "packageSearch", "M10 20L3 16V7L12 2L21 7V10M3 7L12 12L21 7M12 12V14M20 16Q20 17.7 18.8 18.8Q17.7 20 16 20Q14.3 20 13.2 18.8Q12 17.7 12 16Q12 14.3 13.2 13.2Q14.3 12 16 12Q17.7 12 18.8 13.2Q20 14.3 20 16M19 19L22 22" },
                { "send", "M2 10L22 2L15 22L11 14L2 10M11 14L22 2" },
                { "recycle", "M8 7L11 2H13L17 9M12 8L17 9L18 4M19 13L22 18L21 20H13M16 16L12 20L16 23M8 20H3L2 18L6 11M8 16L6 11L1 13" },
                { "trash", "M3 6H21M9 6V3H15V6M5 6L6 21H18L19 6M10 10V17M14 10V17" },
                { "gem", "M2 9L6 4H18L22 9L12 21L2 9H22M12 4L8 9L12 21L16 9L12 4" },
                { "globe", "M21.5 12Q21.5 15.9 18.7 18.7Q15.9 21.5 12 21.5Q8.1 21.5 5.3 18.7Q2.5 15.9 2.5 12Q2.5 8.1 5.3 5.3Q8.1 2.5 12 2.5Q15.9 2.5 18.7 5.3Q21.5 8.1 21.5 12M2.5 12H21.5M12 2.5Q3 12 12 21.5Q21 12 12 2.5" },
                { "play", "M6 4L20 12L6 20V4" },
                { "lock", "M7 10H17Q19 10 19 12V19Q19 21 17 21H7Q5 21 5 19V12Q5 10 7 10M8 10V6Q8 2 12 2Q16 2 16 6V10M12 14V17" },
                { "help", "M21.5 12Q21.5 15.9 18.7 18.7Q15.9 21.5 12 21.5Q8.1 21.5 5.3 18.7Q2.5 15.9 2.5 12Q2.5 8.1 5.3 5.3Q8.1 2.5 12 2.5Q15.9 2.5 18.7 5.3Q21.5 8.1 21.5 12M9 9Q9 6 12 6Q15 6 15 9Q15 11 12 12V13M12 17V17.2" },
                { "minus", "M4 12H20" },
                { "plus", "M4 12H20M12 4V20" },
                { "expand", "M13 4H20V11M20 4L13 11M4 13V20H11M4 20L11 13" },
                { "unfold", "M6 8L12 2L18 8M6 16L12 22L18 16" },
                { "signal", "M3 20V17M9 20V13M15 20V9M21 20V4" },
                { "platform", "M2 10L6 6H22L18 10H2V17H18L22 13V6M18 10V17" },
                { "info", "M21.5 12Q21.5 15.9 18.7 18.7Q15.9 21.5 12 21.5Q8.1 21.5 5.3 18.7Q2.5 15.9 2.5 12Q2.5 8.1 5.3 5.3Q8.1 2.5 12 2.5Q15.9 2.5 18.7 5.3Q21.5 8.1 21.5 12M12 11V17M12 7V7.2" },
            }
            local icons = uiResources.icons
            for index, entry in ipairs(paths) do icons[entry[1]] = index end
            local atlas, ready
            local bindings = setmetatable({}, { __mode = "k" })
            local function drawOutline(icon, index)
                local holder = h(icon, UDim2.fromScale(1, 1))
                holder.Name = "Outline"
                local x, y = 0, 0
                local function line(u, v)
                    local dx, dy = u-x, v-y
                    local length = math.sqrt(dx*dx + dy*dy)
                    local stroke = h(holder, UDim2.fromScale((length+1.6)/24, 2/24),
                        UDim2.fromScale((x+u)/48, (y+v)/48), icon.ImageColor3)
                    stroke.AnchorPoint = Vector2.new(.5, .5)
                    stroke.Rotation = math.deg(math.atan2(dy, dx))
                    Z(stroke, 2)
                    x, y = u, v
                end
                for command, args in paths[index][2]:gmatch("([MLHVQ])([^MLHVQ]+)") do
                    local a, b, c, d = args:match("([%d.-]+) *([%d.-]*) *([%d.-]*) *([%d.-]*)")
                    a, b, c, d = tonumber(a), tonumber(b), tonumber(c), tonumber(d)
                    if command == "M" then x, y = a, b
                    elseif command == "L" then line(a, b)
                    elseif command == "H" then line(a, y)
                    elseif command == "V" then line(x, a)
                    else
                        local sx, sy = x, y
                        local steps = math.clamp(math.ceil((math.abs(sx-2*a+c)+math.abs(sy-2*b+d))/4), 1, 6)
                        for step = 1, steps do
                            local t = step / steps
                            local s = 1-t
                            line(s*s*sx + 2*s*t*a + t*t*c, s*s*sy + 2*s*t*b + t*t*d)
                        end
                    end
                end
            end
            local function refresh(icon)
                local index = bindings[icon]
                if not index or not icon.Parent then return end
                local previous = icon:FindFirstChild("Outline")
                if previous then previous:Destroy() end
                if atlas and icon.Image ~= atlas then icon.Image = atlas end
                if ready and (not atlas or not icon.IsLoaded) then drawOutline(icon, index) end
            end
            function uiResources.setIcon(icon, index)
                if not paths[index] then index = icons.box end
                if bindings[icon] == index then return end
                bindings[icon] = index
                icon.ImageRectOffset = Vector2.new((index-1)%8*72, math.floor((index-1)/8)*72)
                refresh(icon)
            end
            function uiResources.icon(parent, index, size, color)
                local icon = R("ImageLabel", parent, {
                    Name = "Icon", BackgroundTransparency = 1, BorderSizePixel = 0,
                    Size = UDim2.fromOffset(size, size), ImageRectSize = Vector2.new(72, 72),
                    Image = "", ImageColor3 = color or theme.text,
                })
                icon:GetPropertyChangedSignal("ImageColor3"):Connect(function()
                    local holder = icon:FindFirstChild("Outline")
                    if holder then
                        for _, stroke in ipairs(holder:GetChildren()) do stroke.BackgroundColor3 = icon.ImageColor3 end
                    end
                end)
                icon:GetPropertyChangedSignal("IsLoaded"):Connect(function()
                    if icon.IsLoaded then
                        local outline = icon:FindFirstChild("Outline")
                        if outline then outline:Destroy() end
                    end
                end)
                uiResources.setIcon(icon, index)
                return icon
            end
            local function fallback()
                if ready or not window.alive then return end
                ready = true
                for icon in pairs(bindings) do refresh(icon) end
            end
            task.delay(2, fallback)
            task.spawn(function()
                local ok, uri = pcall(function()
                    local asset = getcustomasset or getsynasset
                    if not asset or not writefile then return end
                    local file = "Nexora-icons-8b09740c.png"
                    if not (isfile and isfile(file)) then
                        local bytes = game:HttpGet("https://raw.githubusercontent.com/maLoyInc/Sein-bro/main/assets/nexora-icons-8b09740c.png")
                        if #bytes ~= 52580 or bytes:sub(1,8) ~= string.char(137,80,78,71,13,10,26,10) then return end
                        writefile(file, bytes)
                    end
                    return asset(file)
                end)
                if not window.alive then return end
                if ok and type(uri) == "string" and uri ~= "" then
                    atlas = uri
                    for icon in pairs(bindings) do refresh(icon) end
                else
                    fallback()
                end
            end)
        end
        function uiResources.centerIcon(parent, index, size, color)
            local icon = uiResources.icon(parent, index, size, color)
            icon.AnchorPoint, icon.Position = Vector2.new(.5,.5), UDim2.fromScale(.5,.5)
            return icon
        end
        -- Compensate for the button's text padding and re-centre after translation.
        function uiResources.actionGlyph(button, icon, pad)
            pad = pad or R("UIPadding", button)
            pad.PaddingLeft, pad.PaddingRight = UDim.new(0, 22), UDim.new(0, 0)
            icon.Size, icon.AnchorPoint = UDim2.fromOffset(16,16), Vector2.new(0,.5)
            local function place()
                icon.Position = UDim2.new(.5, -22 - math.floor(button.TextBounds.X/2), .5, 0)
            end
            button:GetPropertyChangedSignal("TextBounds"):Connect(place)
            place()
            return icon
        end
        local function A(L, y, I)
            local glyph = uiResources.icon(L, uiResources.icons.chevron, 14, I or theme.muted)
            glyph.Position, glyph.AnchorPoint = UDim2.new(1, y, .5, 0), Vector2.new(1, .5)
            return glyph
        end
        local function D(L, y, I)
            local E = I < 20
            local p = E and 2 or 3
            local c = P(L, "")
            c:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(1,0)
            c.Size, c.AnchorPoint, c.Position =
                UDim2.fromOffset(y, I), Vector2.new(1, 0.5), UDim2.new(1, 0, 0.5, 0)
            c.AutoButtonColor, c.BackgroundColor3 = false, theme.idle
            local k = h(c, UDim2.fromOffset(I - p * 2, I - p * 2), UDim2.new(0, p, 0.5, 0), theme.text)
            k.AnchorPoint = Vector2.new(0, 0.5)
            Z(k, I / 2)
            return c,
                function(L)
                    v(k, {
                        Position = UDim2.new(0, L and (y - I) + p or p, 0.5, 0),
                        BackgroundColor3 = L and uiResources.dark
                            or theme.text,
                    })
                    v(c, { BackgroundColor3 = L and theme.run or theme.idle })
                end
        end
        local function j(L, I)
            local E = { moved = false }
            local p, c, k
            Q(L.InputBegan, function(L)
                if
                    L.UserInputType == Enum.UserInputType.MouseButton1
                    or L.UserInputType == Enum.UserInputType.Touch
                then
                    p, c, k, E.moved = L, L.Position, I.Position, false
                end
            end)
            Q(uiInputService.InputChanged, function(L)
                if p and (L.UserInputType == Enum.UserInputType.MouseMovement or L == p) then
                    local y = L.Position - c
                    if math.abs(y.X) + math.abs(y.Y) > 6 then
                        E.moved = true
                    end
                    if E.moved then
                        I.Position = k + UDim2.fromOffset(y.X, y.Y)
                        if E.constrain then
                            E.constrain()
                        end
                    end
                end
            end)
            Q(uiInputService.InputEnded, function(L)
                if L ~= p then
                    return
                end
                p = nil
                if E.moved and E.onDrop then
                    E.onDrop()
                end
            end)
            return E
        end
        local l = R("ScreenGui", (game:GetService("Players")).LocalPlayer:WaitForChild("PlayerGui"), {
            Name = "SeinUI",
            AutoLocalize = false,
            ResetOnSpawn = false,
            DisplayOrder = 1000,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
            IgnoreGuiInset = true,
        })
        pcall(function() l.ScreenInsets = Enum.ScreenInsets.None end)
        local J = R("Frame", l, {
            Name = "Window",
            Size = UDim2.fromOffset(K, w),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundColor3 = theme.base,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            Active = true,
            Visible = false,
        })
        Z(J, 10)
        J.BackgroundColor3 = rgb(0, 0, 0)
        local q = F(J, Color3.new(1, 1, 1))
        local O = R("UIScale", J, {})
        local function H(L, y, I, p)
            if tweenService.Create then
                local tween = tweenService:Create(
                    L,
                    TweenInfo.new(I or 0.22, p or Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
                    y
                )
                tween:Play()
                return tween
            end
            for f, X in pairs(y) do
                L[f] = X
            end
        end
        local u = workspace.CurrentCamera
        uiResources.layout.dialogs = {}
        function uiResources.layout.maxZoom(L)
            return uiInputService.TouchEnabled and (L.X >= L.Y and 0.8) or 1
        end
        function uiResources.layout.fitDialogs()
            local L = uiResources.layout
            for y, I in pairs(L.dialogs) do
                y.Scale = L.mounted and math.min(1, ((L.width or K) - 20) / I[1], ((L.height or w) - 20) / I[2])
                    or 1
            end
        end
        function uiResources.dialog(L, y, I)
            local E = R("UIScale", L, { Name = "DialogScale", Scale = 1 })
            local p = { y, I }
            uiResources.layout.dialogs[E] = p
            uiResources.layout.fitDialogs()
            return p
        end
        local function LE()
            local L = u.ViewportSize
            if uiResources.layout.mounted then
                local y = l.AbsoluteSize
                if
                    y and (
                        y.X > 100 and (y.Y > 100 and (y.X <= L.X and (y.Y <= L.Y and (L.X < 740 or L.Y < 536))))
                    )
                then
                    L = y
                end
                uiResources.layout.resize(L)
                return
            end
            uiResources.layout.fitDialogs()
            local y = math.min(1, (L.X - 24) / K, (L.Y - 24) / w)
            O.Scale = math.clamp(y, 0.25, 1)
        end
        LE()
        Q(u:GetPropertyChangedSignal("ViewportSize"), LE)
        local fE = h(J, UDim2.new(1, 0, 0, 52), nil, theme.base)
        fE.Active = true
        Z(fE, 10)
        uiResources.layout.logo = V(fE, 28, 14, 12)
        local XE = M(fE, 'Nexora', 18)
        XE.RichText = true
        XE.Position, XE.Size, XE.Font =
            UDim2.fromOffset(50, 0), UDim2.fromOffset(78, 52), Enum.Font.BuilderSansExtraBold
        local GE = M(fE, uiOptions.version, 11, true)
        GE.Position, GE.Size = UDim2.fromOffset(130, 3), UDim2.fromOffset(56, 52)
        XE.Font, XE.TextSize = i.body, 16
        local IE = P(fE, "")
        IE.Position, IE.Size = UDim2.new(1, -42, 0, 11), UDim2.fromOffset(30, 30)
        local EE = P(fE, "")
        if EE then
            EE.Name, EE.Position, EE.Size = "Help", UDim2.new(1, -78, 0, 11), UDim2.fromOffset(30, 30)
            EE.TextColor3, EE.TextSize, EE.Visible = theme.text, 16, false
        end
        uiResources.centerIcon(IE, uiResources.icons.minus, 18)
        uiResources.centerIcon(EE, uiResources.icons.help, 18)
        uiResources.layout.rule = h(J, UDim2.new(1, 0, 0, 1), UDim2.fromOffset(0, 52), theme.border)
        uiResources.layout.bottom = h(J, UDim2.new(1, 0, 0, 1), UDim2.new(0, 0, 1, -36), theme.border)
        local featureIcons = {
            ["Dashboard"] = uiResources.icons.profile,
            ["Auto Rotasi"] = uiResources.icons.refresh,
            ["Build Dirt Farm"] = uiResources.icons.farm,
            ["Auto PnB"] = uiResources.icons.pickaxe,
            ["Auto Plant/Harvest"] = uiResources.icons.sprout,
            ["Clear World"] = uiResources.icons.clear,
            ["Auto Kerja"] = uiResources.icons.helmet,
            ["Auto Buy Pack"] = uiResources.icons.shop,
            ["Auto Move"] = uiResources.icons.drop,
            ["Auto Fishing"] = uiResources.icons.fish,
            ["Auto Surg"] = uiResources.icons.surg,
            ["Growscan"] = uiResources.icons.scan,
            ["Auto Spam"] = uiResources.icons.megaphone,
            ["Misc"] = uiResources.icons.config,
        }
        local zE = {}
        local aE = {
            {
                tab = "Dashboard",
                page = "ProfilePage",
                owner = "dashboard",
                settings = "Pengaturan",
                tools = "Alat",
                plain = true,
                off = "",
            },
            {
                tab = "Auto Rotasi",
                page = "RotationPage",
                owner = "rotation",
                settings = "Rotasi",
                tools = "Daftar world",
                badge = uiOptions.rotationLocked and "LOCKED" or nil,
                locked = uiOptions.rotationLocked,
                off = "OFF. Isi daftar world, pilih Seed dan jumlah world.",
                about = "Harvest seluruh farm, kumpulkan hasil, PnB sampai Block habis, Plant lagi, lalu lanjut ke world berikutnya. Setelah world terakhir, ulang dari world pertama.",
                howto = "Buka Pengaturan farm. Pilih block atau seed yang ada di tas, mode Harvest, dan mode PnB.\nTambahkan hingga 10 world di World farm, lalu pilih jumlah world aktif.\nAtur petak penyimpanan seed dan block serta posisi PnB di setiap world.\nTekan Mulai. Tekan Stop untuk berhenti dan Mulai untuk melanjutkan.",
            },
            {
                tab = "Build Dirt Farm",
                page = "BuildPage",
                owner = "build",
                settings = "Pengaturan",
                tools = "Alat",
                off = "Siapkan bahan dan rute farm.",
                about = "Membangun farm bertingkat dari block pilihan (bawaan Dirt): gali lantai bawah sampai bedrock, lalu bangun lantai atas. Saat block habis, skrip menjalankan Plant/Harvest untuk Seed block itu dulu lalu lanjut.",
                howto = "Pilih desain, arah mulai, dan block bangunan. Pilih jenis platform kalau desainnya memakai platform.\nAtur Storage untuk Seed dan Block bila perlu. Cek estimasi bahan lewat Lihat rute.\nTekan Mulai untuk membangun atau melanjutkan progres. Tekan Stop untuk berhenti.",
            },
            {
                tab = "Auto PnB",
                page = "AutoFarmPage",
                owner = "autofarm",
                settings = "Block & mode",
                tools = "Tempat PnB",
                off = "OFF. Pilih block lalu nyalakan Auto PnB.",
                about = "Pasang block, pecahkan, ambil drop, lalu ulangi. Seed penuh disimpan di petak simpan Seed; Block diambil dari petak simpan Block saat habis.",
                howto = "Berdiri di lantai utuh (atau simpan Tempat PnB).\nPilih block dan mode PnB.\nKosongkan petak target sesuai mode: 2 di kiri, 2 di kanan, atau 3 di atas kepala.\nPilih Peran akun (Break only untuk akun kedua di petak yang sama).\nNyalakan Auto PnB.",
            },
            {
                tab = "Auto Plant/Harvest",
                page = "AutoPlantPage",
                owner = "plant",
                settings = "Tanaman",
                tools = "Alat",
                off = "OFF. Pilih Seed lalu nyalakan Auto Plant.",
                about = "Auto Plant menanam di petak kosong; Auto Harvest memanen pohon matang dan mengambil drop. Bisa dinyalakan bersamaan. Dikerjakan dari baris paling bawah.",
                howto = "Pilih Seed tanaman.\nAtur Penyimpanan Seed/Block: tekan Pilih petak, lalu ketuk petak di world.\nNyalakan Auto Plant, Auto Harvest, atau keduanya.",
            },
            {
                tab = "Clear World",
                page = "ClearWorldPage",
                owner = "clear",
                settings = "Pengaturan",
                tools = "Alat",
                off = "Periksa target sebelum mulai.",
                about = "Menghancurkan semua block depan + background dari baris teratas ke bawah sambil berjalan; Lava di pijakan ditambal Dirt. Tidak menyentuh bedrock, pintu, lock, block khusus dan area tanpa izin.",
                howto = "Bawa Dirt untuk pijakan dan pilih petak Storage di world yang bisa diedit.\nTekan Cek world untuk memeriksa target. Tekan Mulai untuk membersihkan world.\nAktifkan Next World jika ingin lanjut ke world berikutnya. Storage disiapkan dekat pintu tiap world.",
            },
            {
                tab = "Auto Kerja",
                page = "AutoKerjaPage",
                owner = "kerja",
                settings = "Target",
                tools = "Alat",
                off = "Pilih Break atau Put Block.",
                about = "Memecahkan block depan dan background dalam area HL/SL yang mengizinkan break, termasuk Vent. Tandai HL akses masuk sebagai pengecualian agar seluruh areanya dilewati. Lock tetap dilindungi.",
                howto = "Pilih Break untuk memecah block atau Put Block untuk mengisi petak kosong. Untuk Put Block, pilih block dan atur petak stok bila perlu.\nPilih pola Teratur atau Acak. Tandai HL/SL yang perlu dilewati lewat Pilih petak. Pengecualian disimpan per world.\nTekan Cek kotak untuk memeriksa izin Break. Atur Multi world jika diperlukan, lalu tekan Mulai.",
            },
            {
                tab = "Auto Buy Pack",
                page = "BuyPackPage",
                owner = "pack",
                settings = "Pengaturan",
                tools = "Penyimpanan",
                badge = uiOptions.rotationLocked and "LOCKED" or nil,
                locked = uiOptions.rotationLocked,
                off = "Pilih pack dan petak Storage.",
                about = "Beli satu pack dengan gems, simpan hasilnya, lalu ulangi sampai target.",
                howto = "Masuk world save, pilih pack dan jumlah. Tekan Pilih petak, ketuk Display Box atau petak kosong, lalu Selesai. Tekan Mulai untuk membeli.",
            },
            {
                tab = "Auto Move",
                page = "AutoDropPage",
                owner = "move",
                settings = "Pengaturan",
                tools = "Alat",
                off = "Pilih petak asal dan tujuan.",
                about = "Memindahkan item dari petak asal di world asal ke petak tujuan di world tujuan lewat /warp atau door, bolak-balik sesuai batas loop (0 = sampai petak asal kosong).",
                howto = "Isi world asal dan tujuan. Di tiap world, tekan Pilih petak untuk menandai lokasi item atau Display Box.\nKalau memakai Door to door, pilih door di kedua world. Atur Loop atau isi 0 untuk lanjut sampai stok habis atau tujuan penuh.\nTekan Mulai. Item sejenis di tas ikut dipindah. Aktifkan Auto rejoin di Config untuk pindah server.",
            },
            {
                tab = "Auto Fishing",
                page = "AutoFishingPage",
                owner = "fishing",
                settings = "Pengaturan",
                tools = "Alat",
                off = "Pakai pancing dan pilih bait di tas.",
                about = "Kembali ke daratan pilihan dan memancing di air sekitar.",
                howto = "Pakai Fishing Rod.\nPilih bait dan ketuk pijakan di darat dekat air.\nTekan Mulai. Aktifkan Auto rejoin di Config untuk kembali setelah relog.",
            },
            {
                tab = "Auto Surg",
                page = "AutoSurgPage",
                owner = "surg",
                settings = "Pengaturan",
                tools = "Alat",
                off = "Periksa stok robot dan tool.",
                about = "Menjalankan operasi Surg-E (4296) dan Train-E (8558) otomatis memakai solver berbasis state pasien & peta usable langsung dari server.",
                howto = "Siapkan 13 tool bedah, termasuk minimal satu tiap jenis untuk Train-E. Pilih Surg-E, Train-E, atau Otomatis untuk memprioritaskan Surg-E.\nUntuk memasang robot dari tas, pilih petak operasi dan aktifkan Auto pasang robot. Tanpa petak, Surgery mencari robot yang sudah terpasang.\nAtur jeda, Loop dan tindakan jika tool habis. Tekan Mulai. Kalau sesi dijeda, lengkapi tool lalu tekan Mulai lagi atau pilih Menyerah.",
            },
            {
                tab = "Growscan",
                page = "GrowscanPage",
                owner = "growscan",
                settings = "Pengaturan",
                tools = "Alat",
                plain = true,
                off = "",
                howto = "Masuk world, pilih mode, lalu tekan Scan. Ringkasan pohon, drop, Display Box, FG dan BG mencakup seluruh world.\nFilter item membatasi daftar dan total hasil. Gunakan Lihat list untuk membuka tabel lengkap.",
            },
            {
                tab = "Auto Spam",
                page = "AutoSpamPage",
                owner = "spam",
                settings = "Pengaturan",
                tools = "Alat",
                plain = true,
                off = "",
                howto = "Isi satu pesan per baris. Pesan dikirim berurutan. Perubahan disimpan ke template aktif.\nAtur interval dan Auto Colour. Pakai Kirim sekali untuk satu pesan, atau tekan Mulai untuk mengulang. Tekan Stop untuk berhenti.\nSimpan di sini mengunci posisi di world ini. Aktifkan Auto rejoin di Config untuk kembali setelah rejoin. Hapus posisi untuk berjalan bersama fitur lain.",
            },
            {
                tab = "Misc",
                page = "ConfigPage",
                owner = "misc",
                settings = "Pengaturan",
                tools = "Alat",
                plain = true,
                off = "",
                howto = "Nyalakan opsi yang diperlukan; pilihan tersimpan.\nPemain lain: pilih tindakan dan aktifkan kategori pemicunya. Kategori OFF diabaikan. Jeda berakhir setelah semua pemain yang dipantau pergi.\nTimer berhenti dihitung sejak sebuah fitur dinyalakan; 0 = mati.",
            },
        }
        local nE, eE, mE, oE, gE, NE = {}, {}, {}, {}, {}, {}
        local function scrollPane(L, y, I)
            local E = R("ScrollingFrame", y, {
                Position = UDim2.fromOffset(L, 116),
                Size = UDim2.new(0, I or 318, 1, -162),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScrollBarThickness = 3,
                ScrollBarImageColor3 = theme.idle,
                CanvasSize = UDim2.new(),
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
            })
            R("UIListLayout", E, { Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder })
            R("UIPadding", E, {
                PaddingTop = UDim.new(0, 1),
                PaddingBottom = UDim.new(0, 2),
                PaddingLeft = UDim.new(0, 1),
                PaddingRight = UDim.new(0, 6),
            })
            return E
        end
        local xE = {}
        local function YE(L, y, I, E, p, c)
            local k = R("Frame", L, {
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundColor3 = c and theme.track or theme.card,
                BorderSizePixel = 0,
                LayoutOrder = I,
            })
            xE[k] = F(k)
            do
                Z(k, 12)
                if c then
                    R("UIPadding", k, {
                        PaddingTop = UDim.new(0, 8),
                        PaddingBottom = UDim.new(0, 8),
                        PaddingLeft = UDim.new(0, 12),
                        PaddingRight = UDim.new(0, 12),
                    })
                end
                R("UIListLayout", k, {
                    Padding = UDim.new(0, c and 6 or 0),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                })
                if not y then
                    return k
                end
                local L = h(k, UDim2.new(1, 0, 0, 30), nil, uiResources.head)
                L.Name, L.LayoutOrder = "Heading", 0
                Z(L, 12)
                h(L, UDim2.new(1, 0, 0, 12), UDim2.new(0, 0, 1, -12), uiResources.head)
                E = E or uiResources.cardIcons[y] or uiResources.icons.sliders
                if E then
                    local y = uiResources.icon(L, E, 17, theme.text)
                    y.AnchorPoint, y.Position = Vector2.new(0, 0.5), UDim2.new(0, 14, 0.5, 0)
                end
                local I = M(L, y, 12, true)
                I.Position, I.Size = UDim2.fromOffset(E and 39 or 14, 0), UDim2.new(1, -150, 1, 0)
                if p then
                    local y = M(L, p, 12)
                    y.AnchorPoint, y.Position, y.Size =
                        Vector2.new(1, 0), UDim2.new(1, -14, 0, 0), UDim2.new(0, 140, 1, 0)
                    y.TextXAlignment, y.TextColor3, y.Font =
                        Enum.TextXAlignment.Right, uiResources.hint, uiResources.regular
                end
                table.insert(uiResources.layout.groups, { frame = k, heading = I, head = L, text = y })
                uiResources.heads[k] = true
                return k, L
            end
        end
        uiResources.cardIcons = {
            Tampilan = uiResources.icons.sliders,
            ["Tempat memancing"] = uiResources.icons.fish,
            ["Siklus PnB World"] = uiResources.icons.refresh,
            ["Next World"] = uiResources.icons.globe,
            ["Biaya pembelian"] = uiResources.icons.gem,
            ["Auto Buy Pack"] = uiResources.icons.shop,
            ["Webhook Discord"] = uiResources.icons.send,
            ["Posisi menetap"] = uiResources.icons.pin,
            ["Auto Colour"] = uiResources.icons.sliders,
            ["Daftar pesan"] = uiResources.icons.megaphone,
            ["Template pesan"] = uiResources.icons.archive,
            Status = uiResources.icons.bars,
            Penyimpanan = uiResources.icons.archive,
            ["Progres farm"] = uiResources.icons.bars,
            Progres = uiResources.icons.pie,
            Sesi = uiResources.icons.clock,
            Perlindungan = uiResources.icons.shield,
            Performa = uiResources.icons.gauge,
            ["Pemain lain"] = uiResources.icons.users,
            ["Berhenti otomatis"] = uiResources.icons.clock,
            Pengaturan = uiResources.icons.sliders,
            Alat = uiResources.icons.hammer,
            ["Auto Recycle / Trash"] = uiResources.icons.recycle,
            ["Save seed terpisah"] = uiResources.icons.archive,
            ["Pengaturan PnB"] = uiResources.icons.pickaxe,
            ["Daftar world farm"] = uiResources.icons.globe,
            ["Multi world"] = uiResources.icons.grid,
            ["Auto Put Block"] = uiResources.icons.box,
            ["Batas loop"] = uiResources.icons.refresh,
            ["Petak & stok"] = uiResources.icons.box,
            ["HL pengecualian"] = uiResources.icons.shield,
            ["Scan world"] = uiResources.icons.packageSearch,
            ["Hasil scan"] = uiResources.icons.bars,
            ["Auto Spam"] = uiResources.icons.megaphone,
            ["Daftar world"] = uiResources.icons.grid,
            ["Penyimpanan akun"] = uiResources.icons.archive,
        }
        uiResources.tabGroups = {
            ["Build Dirt Farm"] = { "Farm", uiResources.icons.farm },
            ["Auto PnB"] = { "Pasang & pecah", uiResources.icons.pickaxe },
            ["Auto Buy Pack"] = { "Auto Buy Pack", uiResources.icons.shop },
            ["Auto Rotasi"] = { "Rotasi farm", uiResources.icons.refresh },
            ["Auto Plant/Harvest"] = { "Tanam & panen", uiResources.icons.sprout },
            ["Clear World"] = { "Pengaturan", uiResources.icons.sliders },
            ["Auto Kerja"] = { "Kotak kerja", uiResources.icons.helmet },
        }
        uiResources.headless = { Profil = true, ["Pengguna Nexora"] = true }
        uiResources.dropIcons = {
            ["Pilih bait"] = uiResources.icons.fish,
            ["Pilih Block / Seed"] = uiResources.icons.box,
            ["Pilih block"] = uiResources.icons.box,
            ["Block bangunan"] = uiResources.icons.wall,
            ["Pilih Seed (tanam & panen)"] = uiResources.icons.sprout,
            ["Block yang dipecah"] = uiResources.icons.dashed,
            ["Block yang dipasang"] = uiResources.icons.box,
            ["Desain farm"] = uiResources.icons.grid,
            ["Mode galian"] = uiResources.icons.dashed,
            ["Peran akun"] = uiResources.icons.users,
            ["Tujuan checkpoint"] = uiResources.icons.flag,
            ["Jenis platform"] = uiResources.icons.platform,
            ["Pilih pack"] = uiResources.icons.shop,
        }
        uiResources.itemDrops = {
            ["Pilih bait"] = true,
            ["Pilih Block / Seed"] = true,
            ["Pilih block"] = true,
            ["Block bangunan"] = true,
            ["Pilih Seed (tanam & panen)"] = true,
            ["Block yang dipecah"] = true,
            ["Jenis platform"] = true,
            ["Block yang dipasang"] = true,
        }
        function uiResources.optionSprite(L, y, I)
            if y and y.sprite ~= nil then
                return y.sprite or nil
            end
            return L.itemSprites and y and I or nil
        end
        uiResources.dropNames = {
            ["Pilih Block / Seed"] = "Block / Seed",
            ["Pilih block"] = "Block",
            ["Mode PnB"] = "Pola",
            ["Pilih Seed (tanam & panen)"] = "Seed",
        }
        uiResources.segments = {
            ["Mode PnB"] = {
                { "left2", "Kiri" },
                { "right2", "Kanan" },
                { "up2", "Atas", "RECOMMENDED" },
                { "world", "World", "AMAN" },
            },
            ["Aksi kerja"] = { { "break", "Break" }, { "put", "Put Block" } },
            ["Mode kerja"] = { { "ordered", "Teratur" }, { "random", "Acak", "RECOMMENDED" } },
        }
        uiResources.actionRows = {
            ["Lihat rute Dirt Farm"] = { "Lihat rute", "Tampilkan jalur Dirt Farm di world", "Lihat" },
            ["Cek world (tanpa mulai)"] = { "Cek world", "Hitung target tanpa mulai", "Cek" },
            ["Cek kotak (tanpa mulai)"] = { "Cek kotak", "Hitung target tanpa mulai", "Cek" },
            ["Refresh checkpoint"] = { "Checkpoint", "Muat ulang daftar checkpoint", "Refresh" },
        }
        uiResources.buttonRows = {
            ["Simpan tempat ini"] = {
                caption = "Tempat berdiri",
                value = "Patokan PnB di world ini",
                icon = uiResources.icons.pin,
            },
        }
        uiResources.short = { ["Simpan tempat ini"] = "Atur di sini", ["Hapus tempat"] = "Hapus" }
        local textService = game:GetService("TextService")
        function uiResources.measure(label, width)
            return textService:GetTextSize(label.Text, label.TextSize, label.Font,
                Vector2.new(math.max(1, width or 2000), 2000))
        end
        function uiResources.row(L, y)
            local I = h(L, UDim2.new(1, 0, 0, y + 14))
            I.LayoutOrder = #L:GetChildren() + 1
            R("UIPadding", I, {
                PaddingTop = UDim.new(0, 7),
                PaddingBottom = UDim.new(0, 7),
                PaddingLeft = UDim.new(0, 14),
                PaddingRight = UDim.new(0, 14),
            })
            uiResources.rows[L] = (uiResources.rows[L] or 0) + 1
            if uiResources.heads[L] or uiResources.rows[L] > 1 then
                h(I, UDim2.new(1, 28, 0, 1), UDim2.fromOffset(-14, -7), theme.border)
            end
            return I
        end
        function uiResources.block(L, y)
            local I = uiResources.row(L, 0)
            I.Size, I.AutomaticSize = UDim2.new(1, 0, 0, 0), Enum.AutomaticSize.Y
            local E = R("Frame", I, {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
            })
            R("UIListLayout", E, { Padding = UDim.new(0, y or 6), SortOrder = Enum.SortOrder.LayoutOrder })
            return E, I
        end
        function uiResources.slot(L, y)
            local I = h(L, UDim2.fromOffset(30, 30), UDim2.new(0, 0, 0.5, 0), theme.track)
            I.AnchorPoint = Vector2.new(0, 0.5)
            Z(I, 8)
            local E = { slot = I, edge = F(I, y.color or theme.border) }
            E.glyph = uiResources.icon(I, y.icon, 16, y.color or theme.text)
            E.glyph.AnchorPoint, E.glyph.Position = Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5)
            E.badge = M(I, "", 10)
            E.badge.AnchorPoint, E.badge.Position, E.badge.Size =
                Vector2.new(1, 1), UDim2.new(1, 5, 1, 5), UDim2.fromOffset(0, 14)
            E.badge.AutomaticSize, E.badge.BackgroundTransparency, E.badge.BackgroundColor3 =
                Enum.AutomaticSize.X, 0, theme.base
            E.badge.TextXAlignment, E.badge.Visible = Enum.TextXAlignment.Center, false
            Z(E.badge, 6)
            F(E.badge)
            R("UIPadding", E.badge, { PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4) })
            E.icon = y.icon
            return E
        end
        -- Navigation glyphs are rebound when the shared icon atlas loads.
        -- Separate layers keep this refresh from replacing an item's image.
        local function itemLayer(parent, name)
            return R("ImageLabel", parent, {
                Name = name, BackgroundTransparency = 1, BorderSizePixel = 0,
                Size = UDim2.fromScale(1,1), ResampleMode = Enum.ResamplerMode.Pixelated, Image = "",
            })
        end
        local function paintItem(layer, sprite)
            layer.ImageRectOffset, layer.ImageRectSize = sprite.offset, sprite.size
            layer.ImageColor3 = typeof(sprite.color) == "Color3" and sprite.color or theme.text
            if layer.Image ~= sprite.image then layer.Image = sprite.image end
        end
        function uiResources.sprite(slot, item)
            local sprite
            if item and window.ItemSprite then
                local ok, result = pcall(window.ItemSprite, item)
                if ok then sprite = result end
            end
            if not sprite or not sprite.image or sprite.image == "" then
                if slot.art then slot.art:Destroy() end
                slot.art, slot.overlay = nil, nil
                slot.glyph.Visible = true
                return false
            end
            -- A partly transparent tile must never have a generic glyph behind it.
            -- IsLoaded can be false while the atlas is already being rendered.
            slot.glyph.Visible = false
            if not slot.art then
                local art = itemLayer(slot.slot, "ItemImage")
                slot.art, slot.badge.ZIndex = art, 2
                art:GetPropertyChangedSignal("IsLoaded"):Connect(function()
                    if slot.art == art and art.Parent and art.IsLoaded then
                        slot.glyph.Visible, art.Visible = false, true
                    end
                end)
            end
            local art = slot.art
            local changed = art.Image ~= sprite.image
            paintItem(art, sprite)
            art.Visible = changed or art.IsLoaded or art.Visible
            slot.glyph.Visible = not art.Visible
            if sprite.platform then
                -- The platform occupies the top strip of a 32px tile. Centre
                -- that strip without scaling it into a solid square.
                art.ImageRectSize = Vector2.new(32,16)
                art.Position, art.Size = UDim2.new(0,2,.375,0), UDim2.new(1,-4,.5,-2)
            else
                art.Position, art.Size = UDim2.fromOffset(2,2), UDim2.new(1,-4,1,-4)
            end
            if sprite.over then
                slot.overlay = slot.overlay or itemLayer(art, "SeedOverlay")
                paintItem(slot.overlay, sprite.over)
            elseif slot.overlay then
                slot.overlay:Destroy()
                slot.overlay = nil
            end
            if changed and not art.IsLoaded then
                task.delay(4, function()
                    if not window.alive or slot.art ~= art or not art.Parent
                        or art.Image ~= sprite.image or art.IsLoaded then return end
                    local ok, status = pcall(function()
                        return game:GetService("ContentProvider"):GetAssetFetchStatus(sprite.image)
                    end)
                    if ok and (status == Enum.AssetFetchStatus.Failure or status == Enum.AssetFetchStatus.TimedOut) then
                        art.Visible, slot.glyph.Visible = false, true
                    end
                end)
            end
            return true
        end
        function uiResources.button(L, y, I, E)
            local p = R("TextButton", L, {
                BackgroundColor3 = uiResources.raised,
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Text = y,
                TextColor3 = theme.text,
                TextSize = 12,
                Font = i.body,
                AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.fromOffset(0, 26),
            })
            Z(p, 8)
            local c = F(p, uiResources.lip)
            uiResources.edges[p] = c
            uiResources.command(p, y)
            local k =
                R("UIPadding", p, { PaddingLeft = UDim.new(0, I and 29 or 11), PaddingRight = UDim.new(0, 11) })
            uiResources.pads[p] = k
            local z
            if I then
                z = uiResources.icon(p, I, 14, theme.text)
                z.AnchorPoint, z.Position = Vector2.new(0, 0.5), UDim2.new(0, -20, 0.5, 0)
            end
            return p, c, z, k
        end
        function uiResources.width(L, f)
            return (#L * 6.5 + 24) + (f and 18 or 0)
        end
        function uiResources.actions(L, y)
            local I = h(L, UDim2.fromOffset(0, 32), UDim2.new(1, 0, 0.5, 0))
            I.Name = "RowActions"
            I.AnchorPoint, I.AutomaticSize = Vector2.new(1, 0.5), Enum.AutomaticSize.X
            R("UIListLayout", I, {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 8),
                SortOrder = Enum.SortOrder.LayoutOrder,
            })
            local E, p = {}, 0
            for L, y in ipairs(y) do
                local c = uiResources.button(I, y[1], y[3])
                c.Name = "RowAction"
                c.Size = UDim2.fromOffset(0, 32)
                c.TextSize, c.Font = 14, i.bold
                c.LayoutOrder = L
                if y[2] then
                    Q(c.Activated, y[2])
                end
                E[L], p = c, p + uiResources.width(y[1], y[3]) + 8
            end
            return E, p
        end
        function uiResources.text(L, y, I, E, p, c, k)
            local z = ((E and 13 or 0) + 17) + (c and 15 or 0)
            local a = math.floor(((k or z) - z) / 2)
            local n = (-y - I) - 8
            local e, m
            if E then
                e = M(L, E, 11)
                e.Position, e.Size, e.TextColor3, e.Font =
                    UDim2.fromOffset(y, a), UDim2.new(1, n, 0, 13), uiResources.hint, uiResources.regular
                e.TextTruncate = Enum.TextTruncate.AtEnd
                a += 13
            end
            local o = M(L, p or "", 13)
            o.Position, o.Size, o.TextTruncate =
                UDim2.fromOffset(y, a), UDim2.new(1, n, 0, 17), Enum.TextTruncate.AtEnd
            if c then
                m = M(L, c, 12, true)
                m.Position, m.Size, m.Font, m.TextTruncate =
                    UDim2.fromOffset(y, a + 17),
                    UDim2.new(1, n, 0, 15),
                    uiResources.regular,
                    Enum.TextTruncate.AtEnd
            end
            return o, e, m
        end
        function uiResources.tap(L)
            local y = P(L, "")
            y.Position, y.Size, y.BackgroundTransparency, y.AutoButtonColor =
                UDim2.fromOffset(-14, -7), UDim2.new(1, 28, 1, 14), 1, false
            return y
        end
        function uiResources.progress(L)
            local y = uiResources.block(L, 6)
            local I = h(y, UDim2.new(1, 0, 0, 16))
            I.LayoutOrder = 1
            local E = M(I, "", 12)
            E.Size, E.TextTruncate = UDim2.new(1, -60, 1, 0), Enum.TextTruncate.AtEnd
            local p = M(I, "", 12, true)
            p.AnchorPoint, p.Position, p.Size, p.TextXAlignment =
                Vector2.new(1, 0), UDim2.new(1, 0, 0, 0), UDim2.new(0, 56, 1, 0), Enum.TextXAlignment.Right
            local c = h(y, UDim2.new(1, 0, 0, 6), nil, theme.track)
            c.LayoutOrder = 2
            Z(c, 3)
            local k = h(c, UDim2.fromScale(0, 1), nil, theme.run)
            Z(k, 3)
            local z = M(y, "", 11, true)
            z.Size, z.AutomaticSize, z.LayoutOrder, z.Font =
                UDim2.new(1, 0, 0, 0), Enum.AutomaticSize.Y, 3, uiResources.regular
            z.TextWrapped = true
            return { left = E, right = p, fill = k, note = z }
        end
        local function WE(L, y)
            local I = h(L, UDim2.new(1, 0, 0, 8), nil, theme.track)
            I.LayoutOrder = y
            Z(I, 4)
            local E = h(I, UDim2.fromScale(0, 1), nil, theme.run)
            Z(E, 4)
            return E
        end
        for L, y in ipairs(aE) do
            farmConfig.breathe()
            local E = P(J, displayNames[y.tab] or y.tab)
            E.TextXAlignment, E.BackgroundColor3, E.TextSize = Enum.TextXAlignment.Left, theme.base, 15
            E.BackgroundTransparency, E.AutoButtonColor = 1, false
            zE[y.tab] = uiResources.icon(E, featureIcons[y.tab], 19, theme.text)
            zE[y.tab].Name = "FeatureIcon"
            zE[y.tab].AnchorPoint = Vector2.new(0, .5)
            local p = S(E, -15)
            p.Size, p.Position, p.Visible = UDim2.fromOffset(7, 7), UDim2.new(0, -15, 0.5, 5), false
            nE[y.tab], oE[y.owner], gE[y.tab], NE[y.owner] = E, p, y.owner, y.tab
            if y.badge then
                local L = M(E, y.badge, 10)
                L.AnchorPoint, L.Position, L.Size =
                    Vector2.new(1, 0.5), UDim2.new(1, 45, 0.5, 0), UDim2.fromOffset(40, 16)
                L.Font, L.TextColor3, L.TextXAlignment = i.bold, theme.accent, Enum.TextXAlignment.Center
                L.BackgroundTransparency, L.BackgroundColor3 = 0, theme.track
                Z(L, 4)
            end
            local c = R("Frame", J, {
                Name = y.page,
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                Visible = false,
            })
            -- One scroll position per tab, independent of screen orientation.
            local z = scrollPane(12, c, K-24)
            z.Name = "FeatureContent"
            if y.tab ~= "Dashboard" then
                z:FindFirstChildOfClass("UIListLayout").Padding = UDim.new(0, 10)
            end
            local n = uiResources.tabGroups[y.tab]
            local e = YE(z, n and n[1] or nil, 20, n and n[2])
            if y.plain then e.Visible = false end
            local m = YE(z, nil, 10, nil, nil, true)
            local o = { tab = y.tab, off = y.off, stops = {}, starts = {} }
            local g = h(m, UDim2.new(1, 0, 0, 34))
            g.LayoutOrder = 1
            if not y.plain or y.tab == "Growscan" or y.tab == "Auto Spam" then
                o.stateRow = g
            end
            o.message = U(m, y.off, 2, false)
            o.message.TextSize, o.message.Font = 16, i.bold
            o.detail = U(m, "", 3)
            o.detail.Visible = false
            do
                g.AutomaticSize = Enum.AutomaticSize.Y
                o.lamp = S(g, 0)
                o.lamp.AnchorPoint, o.lamp.Position = Vector2.new(0, 0.5), UDim2.fromOffset(0, 17)
                local L = R("Frame", g, {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Position = UDim2.fromOffset(18, 0),
                    Size = UDim2.new(1, -130, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                })
                R("UIListLayout", L, { Padding = UDim.new(0, 1), SortOrder = Enum.SortOrder.LayoutOrder })
                o.message.Parent, o.message.AutomaticSize, o.message.TextWrapped =
                    L, Enum.AutomaticSize.None, false
                o.message.Size, o.message.TextSize, o.message.Font, o.message.LayoutOrder =
                    UDim2.new(1, 0, 0, 18), 13, i.body, 1
                o.message.TextTruncate, o.message.TextYAlignment =
                    Enum.TextTruncate.AtEnd, Enum.TextYAlignment.Center
                o.detail.Parent, o.detail.TextSize, o.detail.Font, o.detail.LayoutOrder =
                    L, 11, uiResources.regular, 2
                o.detail.LineHeight, o.detail.TextYAlignment = 1.1, Enum.TextYAlignment.Top
            end
            o.statusCard = m
            o.statusStroke = xE[m]
            m.Visible = o.stateRow ~= nil
            mE[y.owner] = o
            local N = not y.plain
            local t = N and e or YE(z, y.settings, 30)
            local x = N and e or YE(z, y.tools, 50)
            if not N then
                t.Visible, x.Visible = false, false
            end
            uiResources.howto = uiResources.howto or {}
            uiResources.howto[y.tab] = y.howto
            eE[y.tab] = {
                page = c,
                feature = e,
                settings = t,
                tools = x,
                content = z,
                box = o,
                locked = y.locked,
            }
        end
        -- Keep the original tab buttons and their activation, lock and status handlers.
        do
            local layout = uiResources.layout
            local rail = R("Frame",J,{
                Name="TopFeatureNavigation", BackgroundColor3=theme.base, BorderSizePixel=0, ZIndex=7,
            })
            local strip = R("ScrollingFrame",rail,{
                Name="Tabs", BackgroundTransparency=1, BorderSizePixel=0, ClipsDescendants=true,
                ScrollingDirection=Enum.ScrollingDirection.Y, CanvasSize=UDim2.new(),
                ScrollBarThickness=0, ScrollBarImageColor3=theme.muted,
            })
            local outlines, captions, lockBadges, locks = {}, {}, {}, {}
            local overflowCount = 0
            local tabSize, gap = 14, 8
            -- Keep identifiers and search results intact. Only the top row uses short labels.
            local titles = {
                Dashboard = {"Profile", "Profile"},
                ["Auto Rotasi"] = {"Rotasi", "Rotation"},
                ["Build Dirt Farm"] = {"Dirt Farm", "Dirt Farm"},
                ["Auto PnB"] = {"P&B", "P&B"},
                ["Auto Plant/Harvest"] = {"Plant/Harvest", "Plant/Harvest"},
                ["Clear World"] = {"Clear World", "Clear World"},
                ["Auto Kerja"] = {"Kerja", "Kerja"},
                ["Auto Buy Pack"] = {"Auto Buy Pack", "Auto Buy Pack"},
                ["Auto Move"] = {"Auto Drop", "Auto Drop"},
                ["Auto Fishing"] = {"Fishing", "Fishing"},
                ["Auto Surg"] = {"Surgery", "Surgery"},
                Growscan = {"Growscan", "Growscan"},
                ["Auto Spam"] = {"Spam", "Spam"},
                Misc = {"Config", "Config"},
            }
            uiResources.tabTitles = titles
            local more=P(rail,"")
            more.Name="MoreTabs"
            more.Position,more.Size=UDim2.new(1,-48,0,6),UDim2.fromOffset(40,40)
            more.BackgroundColor3=theme.base
            local moreEdge=F(more)
            local chevron=uiResources.centerIcon(more,uiResources.icons.chevron,19)
            chevron.Name="Chevron"
            local cover=R("TextButton",J,{
                Name="DismissMoreTabs", Text="", BorderSizePixel=0, BackgroundColor3=theme.base,
                BackgroundTransparency=.65, AutoButtonColor=false, ZIndex=8, Visible=false,
            })
            local panel=R("Frame",J,{
                Name="MoreTabsMenu", BackgroundColor3=rgb(16,16,18), BorderSizePixel=0,
                Active=true, ClipsDescendants=true, ZIndex=9, Visible=false,
            })
            Z(panel,12)
            F(panel,rgb(68,68,72))
            local heading=window:Literal(M(panel,"",14))
            heading.Position,heading.Size=UDim2.fromOffset(14,0),UDim2.new(1,-28,0,40)
            heading.Font,heading.TextColor3=i.bold,theme.text
            h(panel,UDim2.new(1,-28,0,1),UDim2.fromOffset(14,40),theme.border)
            local list=R("ScrollingFrame",panel,{
                Name="HiddenTabs", BackgroundTransparency=1, BorderSizePixel=0,
                ScrollingDirection=Enum.ScrollingDirection.Y, CanvasSize=UDim2.new(),
                ScrollBarThickness=3, ScrollBarImageColor3=theme.muted, ClipsDescendants=true,
            })
            function layout.closeOverflow()
                cover.Visible,panel.Visible=false,false
                chevron.Rotation=0
                more.BackgroundColor3,moreEdge.Color=theme.base,theme.border
            end
            Q(cover.Activated,layout.closeOverflow)
            Q(more.Activated,function()
                if panel.Visible then
                    layout.closeOverflow()
                elseif overflowCount>0 then
                    cover.Visible,panel.Visible=true,true
                    chevron.Rotation=180
                    more.BackgroundColor3,moreEdge.Color=rgb(34,34,38),theme.text
                    list.CanvasPosition=Vector2.new()
                end
            end)
            Q(uiInputService.InputBegan,function(input,processed)
                if not processed and panel.Visible and input.KeyCode==Enum.KeyCode.Escape then
                    layout.closeOverflow()
                end
            end)
            local preferences=P(fE,"")
            preferences.Name="OpenSettings"
            preferences.BackgroundTransparency=1
            preferences.Size=UDim2.fromOffset(38,38)
            local sliders=uiResources.icon(preferences,uiResources.icons.config,19,theme.text)
            sliders.AnchorPoint,sliders.Position=Vector2.new(.5,.5),UDim2.fromScale(.5,.5)
            Q(preferences.Activated,function() window:SelectTab("Misc") end)
            for _,tab in ipairs(aE) do
                local name=tab.tab
                local button=nE[name]
                button.Parent=strip
                lockBadges[name]=button:FindFirstChildOfClass("TextLabel")
                if lockBadges[name] then
                    local badge=lockBadges[name]
                    badge.Position,badge.Size=UDim2.new(1,-20,.5,0),UDim2.fromOffset(43,18)
                    local lock=uiResources.icon(button,uiResources.icons.lock,14,theme.muted)
                    lock.Position=UDim2.new(1,-22,.5,-7)
                    locks[name]=lock
                end
                button.Name=displayNames[name] or name
                button.AutoLocalize=false
                button.BackgroundTransparency,button.TextTransparency=0,1
                button:FindFirstChildOfClass("UICorner").CornerRadius=UDim.new(1,0)
                outlines[name]=R("UIStroke",button,{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Thickness=1})
                local caption=window:Literal(M(button,"",tabSize))
                captions[name]=caption
                caption.Name,caption.AutoLocalize="FeatureTitle",false
                caption.TextXAlignment,caption.TextTruncate=Enum.TextXAlignment.Left,Enum.TextTruncate.AtEnd
                oE[tab.owner].AnchorPoint=Vector2.new(.5,.5)
                oE[tab.owner].Position=UDim2.new(1,-10,.5,0)
                Q(button.MouseEnter,function()
                    if window.activeTab~=name then button.BackgroundColor3=rgb(40,40,42) end
                end)
                Q(button.MouseLeave,function()
                    if window.activeTab~=name then button.BackgroundColor3=button.Parent==list and rgb(25,25,28) or theme.base end
                end)
            end
            function layout.paintTabs()
                for name,button in pairs(nE) do
                    local on=window.activeTab==name
                    local ink=on and theme.base or theme.text
                    button.BackgroundColor3=on and theme.text or (button.Parent==list and rgb(25,25,28) or theme.base)
                    outlines[name].Color=on and theme.text or theme.border
                    outlines[name].Transparency=(not on and (layout.side or 0)>0) and 1 or 0
                    captions[name].Font=i.body
                    captions[name].TextColor3=eE[name].locked and theme.muted or ink
                    zE[name].ImageColor3=ink
                    button.AutoButtonColor=false
                end
            end
            local function fitCaption(tab,onBar,width,listed)
                local name=tab.tab
                local caption,icon=captions[name],zE[name]
                local size=icon.Size.X.Offset
                local lang=language=="en" and 2 or 1
                local labels=titles[name]
                local label=onBar and labels[lang] or displayNames[name] or nE[name].Text
                local right=tab.badge and (onBar and 28 or 70) or 10
                local textSize = tabSize
                local space=width-right-size-8-9
                local function measure(value)
                    local ok,bounds=pcall(function()
                        return game:GetService("TextService"):GetTextSize(value,textSize,i.body,Vector2.new(1000,40))
                    end)
                    return ok and bounds and bounds.X or #value*8
                end
                local length=math.ceil(measure(label))
                if onBar and length+2>space and name=="Auto Buy Pack" then
                    textSize=math.clamp(math.floor(tabSize*space/length),11,tabSize)
                    length=math.ceil(measure(label))
                end
                if onBar and length+2>space and labels[lang+2] then
                    textSize=tabSize
                    label=labels[lang+2]
                    length=math.ceil(measure(label))
                end
                local centered=math.floor((width-size-8-length-(tab.badge and 16 or 0))/2)
                local inset=onBar and math.max(8,math.min(centered,width-size-8-right-length-2)) or 12
                if listed then inset=10 end
                icon.Position=UDim2.new(0,inset,.5,0)
                caption.Text,caption.TextSize=label,textSize
                caption.TextScaled=onBar and length>space and not labels[lang+2]
                caption.Position=UDim2.fromOffset(inset+size+8,0)
                caption.Size=UDim2.new(1,-inset-size-8-right,1,0)
                if lockBadges[name] then
                    lockBadges[name].Visible=not onBar
                    locks[name].Visible=onBar
                end
            end
            function layout.placePreferences()
                local narrow = layout.mobile
                local home = window.activeTab == "Dashboard"
                preferences.Position = UDim2.new(1, narrow and (home and -201 or -238) or (home and -251 or -373), 0, narrow and 5 or 8)
            end
            local groups = {
                { "", "", { "Dashboard" } },
                { "Farming", "Farming", { "Auto Rotasi", "Auto PnB", "Auto Plant/Harvest" } },
                { "Automation", "Automation", { "Build Dirt Farm", "Clear World", "Auto Kerja", "Auto Buy Pack", "Auto Move", "Auto Fishing", "Auto Surg", "Auto Spam" } },
                { "Tools", "Tools", { "Growscan", "Misc" } },
            }
            local headings, specs = {}, {}
            for _,tab in ipairs(aE) do specs[tab.tab]=tab end
            for index,group in ipairs(groups) do
                if group[1]~="" then
                    local label=window:Literal(M(strip,"",12))
                    label.Name,label.TextColor3,label.Font="GroupTitle",theme.muted,i.bold
                    headings[index]=label
                end
            end
            local function placeSidebar()
                local side,top=layout.side,56
                rail.Position,rail.Size=UDim2.fromOffset(0,top),UDim2.fromOffset(side,(layout.height or w)-top-36)
                strip.Position,strip.Size=UDim2.fromOffset(0,0),UDim2.new(1,-1,1,0)
                strip.ScrollBarThickness=3
                local y=8
                for index,group in ipairs(groups) do
                    local label=headings[index]
                    if label then
                        label.Visible=true
                        label.Text=group[language=="en" and 2 or 1]
                        label.Position,label.Size=UDim2.fromOffset(18,y+6),UDim2.fromOffset(side-28,18)
                        y=y+28
                    end
                    for _,name in ipairs(group[3]) do
                        local button=nE[name]
                        button.Parent=strip
                        button.Position,button.Size=UDim2.fromOffset(8,y),UDim2.fromOffset(side-18,34)
                        button:FindFirstChildOfClass("UICorner").CornerRadius=UDim.new(0,8)
                        fitCaption(specs[name],true,side-18,true)
                        y=y+36
                    end
                end
                strip.CanvasSize=UDim2.fromOffset(0,y+8)
                overflowCount,more.Visible=0,false
                layout.closeOverflow()
                layout.paintTabs()
            end
            function layout.placeTabs()
                local narrow=layout.mobile
                local width=layout.width or K
                local top=narrow and 48 or 56
                layout.placePreferences()
                local listed=(layout.side or 0)>0
                preferences.Visible=not listed
                if listed then
                    placeSidebar()
                    return
                end
                for _,label in pairs(headings) do label.Visible=false end
                strip.ScrollBarThickness,strip.CanvasSize,strip.CanvasPosition=0,UDim2.new(),Vector2.new()
                rail.Position,rail.Size=UDim2.fromOffset(0,top),UDim2.new(1,0,0,52)
                local margin=narrow and 12 or 16
                local viewport=width-2*margin-(40+gap)
                strip.Position,strip.Size=UDim2.fromOffset(margin-2,0),UDim2.fromOffset(viewport+4,52)
                more.Position=UDim2.new(1,-margin-40,0,6)
                -- Use equal slots. Keep Dashboard first and promote overflow selections into the last slot.
                local slots=math.min(#aE,math.max(2,math.floor((viewport+gap)/146)))
                local available=viewport-(slots-1)*gap
                local pillWidth=math.floor(available/slots)
                local active=1
                for index,tab in ipairs(aE) do
                    if tab.tab==window.activeTab then active=index break end
                end
                local panelWidth=math.min(width-24,width>=690 and 650 or 350)
                local columns=width>=690 and 2 or 1
                local cellWidth=math.floor((panelWidth-28-8*(columns-1))/columns)
                local x,hidden=2,0
                for index,tab in ipairs(aE) do
                    local button=nE[tab.tab]
                    local onBar=index<slots or index==(active>slots and active or slots)
                    local widthOnBar=pillWidth + (index<=available%slots and 1 or 0)
                    if onBar then
                        button.Parent=strip
                        button.Size,button.Position=UDim2.fromOffset(widthOnBar,40),UDim2.fromOffset(x,6)
                        button:FindFirstChildOfClass("UICorner").CornerRadius=UDim.new(1,0)
                        x=x+widthOnBar+gap
                    else
                        button.Parent=list
                        button.Size=UDim2.fromOffset(cellWidth,40)
                        button.Position=UDim2.fromOffset(2+(hidden%columns)*(cellWidth+8),2+math.floor(hidden/columns)*46)
                        button:FindFirstChildOfClass("UICorner").CornerRadius=UDim.new(0,8)
                        hidden=hidden+1
                    end
                    fitCaption(tab,onBar,onBar and widthOnBar or cellWidth)
                end
                overflowCount=hidden
                more.Visible=hidden>0
                local contentHeight=math.max(0,math.ceil(hidden/columns)*46)
                local panelHeight=math.min(contentHeight+54,math.max(100,(layout.height or w)-top-52-12))
                cover.Position,cover.Size=UDim2.fromOffset(0,top+52),UDim2.new(1,0,1,-top-52)
                panel.Position,panel.Size=UDim2.new(1,-panelWidth-12,0,top+52),UDim2.fromOffset(panelWidth,panelHeight)
                heading.Text=language=="en" and "More menus" or "Menu lainnya"
                list.Position,list.Size=UDim2.fromOffset(10,46),UDim2.new(1,-20,1,-54)
                list.CanvasSize=UDim2.fromOffset(0,contentHeight)
                if hidden==0 then layout.closeOverflow() end
                layout.paintTabs()
            end

            layout.placeTabs()
        end
        local TE, rE, sE, iE
        do
            uiResources.buildBar = uiResources.progress(YE(eE["Build Dirt Farm"].content, "Progres farm", 35))
            uiResources.clearBar = uiResources.progress(YE(eE["Clear World"].content, "Progres", 15))
            uiResources.buildBar.left.Text, uiResources.clearBar.left.Text =
                "Memeriksa progres farm...", "Progres belum dihitung"
            uiResources.clearBar.note.Text = "Tekan Cek world atau nyalakan Clear World."
        end
        local KE = P(l, "")
        KE.Name, KE.Position, KE.Size, KE.Visible =
            "Restore", UDim2.new(0, 14, 1, -64), UDim2.fromOffset(280, 36), false
        KE.BackgroundColor3 = theme.base
        Z(KE, 8)
        F(KE)
        local wE = S(KE, 136)
        local BE = M(KE, "Nexora", 16)
        local function QE(L)
            if L == "Auto Plant" then
                L = "Auto Plant/Harvest"
            end
            local y = eE[L] or eE["Build Dirt Farm"]
            return y.feature, y.settings, y.tools, y
        end
        local vE = {}
        local function ZE(L)
            local y, I, E, p = QE(L)
            vE[p] = vE[p] or YE(p.content, "Penyimpanan", 40, nil, "khusus tab ini")
            return vE[p]
        end
        function window.SetVisible(L, y)
            uiResources.layout.closeOverflow()
            l.Enabled, L.hidden = true, false
            J.Visible, KE.Visible = y, not y
            if not y and uiResources.layout.refreshHud then uiResources.layout.refreshHud() end
            if uiResources.layout.mounted and uiResources.layout.saveHud then
                uiResources.layout.saveHud()
            end
        end
        function window.SetHidden(L, y)
            uiResources.layout.closeOverflow()
            l.Enabled, L.hidden = not y, y == true
        end
        Q(IE.Activated, function()
            window:SetVisible(false)
        end)
        local FE = j(KE, KE)
        Q(KE.Activated, function()
            if not FE.moved then
                window:SetVisible(true)
            end
        end)
        function window.SelectTab(L, y)
            y = tabKeys[y] or y
            if y == "Auto Plant" then
                y = "Auto Plant/Harvest"
            end
            if eE[y] and eE[y].locked then
                L:Notify("Terkunci. Pakai mode key.", gE[y])
                return
            end
            if not eE[y] then return end
            local I = L.activeTab
            L.activeTab = y
            L.activeOwner = gE[y]
            L.selectedTab = displayNames[y] or y
            for L, E in pairs(eE) do
                local p = L == y
                local c = p and theme.base
                    or (E.locked and theme.idle)
                    or rgb(227,227,229)
                if p and (not E.page.Visible and I ~= nil) then
                    E.page.Position = UDim2.fromOffset(0, 10)
                    H(E.page, { Position = UDim2.new() }, 0.22)
                end
                E.page.Visible = p
                nE[L].TextColor3 = c
                nE[L].Font = p and i.bold
                    or (uiResources.layout.mounted and Enum.Font.BuilderSansMedium or i.body)
            end
            uiResources.layout.closeOverflow()
            uiResources.layout.placeTabs()
            if uiResources.layout.mounted then
                for _, field in ipairs(uiResources.layout.fields) do
                    local control = field.control
                    if control.itemSprites and control.OnOpen and field.row:IsDescendantOf(eE[y].page) then
                        control.refreshStock()
                    end
                end
            end
            if y == "Auto PnB" and (uiResources.layout.mounted and L.refreshSpot) then
                L.refreshSpot()
            end
            if uiResources.layout.mounted then
                uiResources.layout.updateHeader()
            end
            if EE then
                EE.Visible = uiResources.howto[y] ~= nil
                    or (uiResources.layout.mounted == true and y == "Dashboard")
            end
            if t then
                t(false)
            end
        end
        function window.Reveal(y)
            if J.Visible or KE.Visible then
                return
            end
            uiResources.layout.mount(y)
            uiResources.layout.placeTabs()
            do
                for L, y in pairs(eE) do
                    local I = y.box
                    if I.action and (not I.dedicatedAction and (#I.starts == 1 and I.starts[1].row)) then
                        I.starts[1].row.Visible = false
                    end
                end
            end
            if uiResources.layout.mounted and uiResources.layout.hudState.minimized then
                KE.Visible = true
                return
            end
            J.Visible = true
            local I = O.Scale
            O.Scale = I * 0.94
            J.Position = UDim2.fromScale(0.5, 0.5)
            uiResources.layout.revealTween = H(O, { Scale = I }, 0.32, Enum.EasingStyle.Back)
        end
        do
            local function L(L, y)
                return language == "en" and y or L
            end
            local function y(L, y, I, E, p, c, k, z, a)
                local n = M(L, y, k, z)
                n.Position, n.Size = UDim2.fromOffset(I, E), UDim2.new(1, -I - p, 0, c)
                n.TextTruncate = Enum.TextTruncate.AtEnd
                if a then
                    n.Font = i.bold
                end
                return n
            end
            local function I(L, y, I, E, p, c)
                local k, z = uiResources.button(L, y, nil, p)
                k.AutomaticSize, k.Size = Enum.AutomaticSize.None, UDim2.fromOffset(E, 34)
                k.Position, k.Font, k.TextSize = UDim2.new(1, I, 0.5, -17), i.bold, 15
                if p then
                    k.BackgroundColor3, k.TextColor3, z.Color =
                        uiResources.leaf, uiResources.ink, uiResources.leafEdge
                end
                k.Activated:Connect(c)
                return k
            end
            local function E(L, I, E, p, c)
                local k = R("TextButton", J, {
                    Name = L,
                    Text = "",
                    AutoButtonColor = false,
                    BorderSizePixel = 0,
                    BackgroundColor3 = rgb(0, 0, 0),
                    BackgroundTransparency = 0.38,
                    Size = UDim2.fromScale(1, 1),
                    ZIndex = 20,
                })
                local z = h(k, UDim2.fromOffset(p, c), UDim2.fromScale(0.5, 0.5), theme.base)
                z.AnchorPoint, z.Active = Vector2.new(0.5, 0.5), true
                Z(z, 14)
                F(z, uiResources.lip)
                uiResources.dialog(z, p, c)
                local a = z:FindFirstChildOfClass("UIScale")
                local function n()
                    if t ~= n then
                        return
                    end
                    t, k.Visible = nil, false
                    if a then
                        uiResources.layout.dialogs[a] = nil
                    end
                    k:Destroy()
                end
                t = n
                k.Activated:Connect(n)
                local e = uiResources.icon(z, E, 20, theme.accent)
                e.Position = UDim2.fromOffset(18, 16)
                y(z, I, 48, 0, 53, 52, 19, false, true)
                local m = R("TextButton", z, {
                    Text = "",
                    BackgroundTransparency = 1,
                    Size = UDim2.fromOffset(40, 40),
                    Position = UDim2.new(1, -46, 0, 6),
                });
                (uiResources.icon(m, uiResources.icons.x, 18, theme.muted)).Position = UDim2.fromOffset(11, 11)
                m.Activated:Connect(n)
                h(z, UDim2.new(1, 0, 0, 1), UDim2.fromOffset(0, 51), theme.border)
                local o = h(z, UDim2.new(1, 0, 0, 60), UDim2.new(0, 0, 1, -60))
                h(o, UDim2.new(1, 0, 0, 1), nil, theme.border)
                return z, o, n
            end
            local function p(L, y, I, E)
                return R("ScrollingFrame", L, {
                    Name = "SheetList",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Position = UDim2.fromOffset(12, y),
                    Size = UDim2.new(1, -20, 0, I),
                    CanvasSize = UDim2.fromOffset(0, E),
                    ScrollingDirection = Enum.ScrollingDirection.Y,
                    ScrollBarThickness = E > I and 4 or 0,
                    ScrollBarImageColor3 = theme.muted,
                    ScrollBarImageTransparency = 0.35,
                    ClipsDescendants = true,
                })
            end
            local function z(L, I, E, p, c)
                local k = h(L, UDim2.new(1, 0, 0, 116), UDim2.fromOffset(0, I))
                local z = uiResources.icon(k, c, 26, theme.muted)
                z.Position = UDim2.new(0.5, -13, 0, 9)
                local a = y(k, E, 16, 43, 16, 23, 17, false, true)
                local n = y(k, p, 20, 67, 20, 43, 14, true)
                a.TextXAlignment, n.TextXAlignment = Enum.TextXAlignment.Center, Enum.TextXAlignment.Center
                n.TextWrapped, n.TextYAlignment = true, Enum.TextYAlignment.Top
                return k
            end
            function uiResources.showChoice(c, k, a, n)
                local e = #a > 6
                local m = e and 111 or 62
                local o, N = {}, c.Value
                local t = math.min(500, (uiResources.layout.width or 860) - 24)
                local x = ((translate(k)):gsub("^Pilih ", "")):gsub("^Select ", "")
                local Y = L("Pilih ", "Select ") .. x:gsub("^%u", string.lower)
                if k == "Mode panen" then
                    n = uiResources.icons.sprout
                end
                local W = 0
                for y, I in ipairs(a) do
                    local E, p = string.match(I.label, "^(.-) · (%d+)$")
                    local z = I.sub or (p and p .. L(" di tas", " in backpack"))
                    if not z and k == "Mode panen" then
                        if I.value == "normal" then
                            z = L("Pukul pohon yang sudah matang.", "Punch ripe trees.")
                        elseif I.value == "tractor" then
                            z = L(
                                "Panen dengan traktor. Membutuhkan Fuel Pack.",
                                "Harvest with a tractor. Requires a Fuel Pack."
                            )
                        end
                    end
                    E = I.name or E or I.label
                    local a = uiResources.optionSprite(c, I, I.value)
                    local searchable = type(I.search) == "string" and I.search or ""
                    if a then searchable ..= " " .. tostring(a) end
                    local e = string.lower(searchable .. " " .. E .. " " .. translate(E))
                    local menuIcon = k == "menu" and I.icon
                    local inset = menuIcon and 46 or (a and c.pairItems) and 96 or a and 58 or 14
                    local bounds = Vector2.new(t - 26 - inset - 42, 120)
                    local titleHeight = math.clamp(math.ceil(textService:GetTextSize(translate(E),16,i.bold,bounds).Y)+2, 21, 42)
                    local subHeight = z and math.clamp(math.ceil(textService:GetTextSize(translate(z),14,i.body,bounds).Y)+2, 19, 54) or 0
                    local n = math.max(z and 56 or 46, titleHeight+subHeight+16)
                    table.insert(o, {
                        value = I.value, name = E, sub = z, sprite = a, seed = I.seedSprite, seedOnly = I.seedOnly,
                        height = n, hay = e, menuIcon = menuIcon, inset = inset,
                        titleHeight = titleHeight, subHeight = subHeight,
                    })
                    W += n
                end
                local s = 0
                for L, y in ipairs(o) do
                    if s + y.height > 336 then
                        break
                    end
                    s += y.height
                end
                if #o == 0 then
                    s = 120
                end
                local b, K, w = E("SeinPicker", Y, n or uiResources.icons.sliders, t, (m + s) + 70)
                local B = p(b, m, s, W)
                local Q = false
                local v = I(K, c.startChoice and "Mulai" or "Pakai", -114, 98, true, function()
                    if not Q then
                        return
                    end
                    w()
                    if c.itemSprites and c.OnOpen then
                        if not c.refreshStock() then return end
                        if not c.available(N) then
                            window:Notify("Stok berubah. Pilih lagi.")
                            c.Open()
                            return
                        end
                    end
                    if N ~= nil and N ~= c.Value then
                        c:Set(N)
                    end
                end)
                I(K, "Batal", -207, 84, false, w)
                local function C()
                    Q = false
                    for L, y in ipairs(o) do
                        local I = y.button.Visible and y.value == N and N ~= nil
                        y.button.BackgroundTransparency = I and 0 or 1
                        y.check.Visible = I
                        y.title.TextColor3 = I and uiResources.leaf or theme.text
                        if y.ring then
                            y.ring.Visible = not I
                        end
                        if I then
                            Q = true
                        end
                    end
                    v.Active, v.BackgroundTransparency, v.TextTransparency = Q, Q and 0 or 0.6, Q and 0 or 0.4
                end
                for L, I in ipairs(o) do
                    local E = I.height - 2
                    local p = R("TextButton", B, {
                        Text = "",
                        Name = "Choice",
                        BackgroundColor3 = theme.selected,
                        BorderSizePixel = 0,
                        AutoButtonColor = false,
                        Size = UDim2.new(1, -6, 0, E),
                    })
                    I.button = p
                    Z(p, 9)
                    local c = I.inset
                    if I.menuIcon then
                        local glyph = uiResources.icon(p, I.menuIcon, 20, theme.text)
                        glyph.Position = UDim2.new(0, 14, .5, -10)
                    elseif I.sprite then
                        local function preview(id, icon, left)
                            local slot = uiResources.slot(p, { icon = icon })
                            slot.slot.Position = UDim2.new(0, left, .5, 0)
                            slot.slot.Size = UDim2.fromOffset(34, 34)
                            uiResources.sprite(slot, id)
                        end
                        local first = I.seedOnly and uiResources.icons.sprout or n or uiResources.icons.box
                        preview(I.sprite, first, I.inset == 96 and not I.seed and 30 or 10)
                        if I.seed then preview(I.seed, uiResources.icons.sprout, 50) end
                    else
                        local L = h(p, UDim2.fromOffset(14, 14), UDim2.new(1, -30, 0.5, -7))
                        Z(L, 7)
                        F(L, theme.muted)
                        I.ring = L
                    end
                    local top = math.floor((E-I.titleHeight-I.subHeight)/2)
                    I.title = y(p, I.name, c, top, 42, I.titleHeight, 16, false, true)
                    I.title.TextWrapped = true
                    if I.sub then
                        local sub = y(p, I.sub, c, top+I.titleHeight, 42, I.subHeight, 14, true)
                        sub.TextWrapped = true
                    end
                    I.check = uiResources.icon(p, uiResources.icons.check, 19, theme.accent)
                    I.check.Position = UDim2.new(1, -33, 0.5, -10)
                    p.Activated:Connect(function()
                        N = I.value
                        C()
                    end)
                end
                local M, P
                local function U(y)
                    local I, E, scroll = 0, 0, 0
                    for L, p in ipairs(o) do
                        local c = y == "" or p.hay:find(y, 1, true) ~= nil
                        p.button.Visible = c
                        if c then
                            p.button.Position = UDim2.fromOffset(0, I + 1)
                            if y == "" and N ~= nil and p.value == N then
                                scroll = math.max(0, I - math.floor((s-p.height)/2))
                            end
                            I += p.height
                            E += 1
                        end
                    end
                    B.CanvasSize = UDim2.fromOffset(0, I)
                    B.CanvasPosition = Vector2.new(0, math.min(scroll,math.max(0,I-s)))
                    B.ScrollBarThickness = I > s and 4 or 0
                    C()
                    if M then
                        M.Text = tostring(E) .. L(" hasil", " results")
                    end
                    if E == 0 and not P then
                        P = z(
                            b,
                            m + math.floor((s - 116) / 2),
                            #o == 0 and L("Belum ada pilihan", "No options yet")
                                or L("Item tidak ditemukan", "No matches"),
                            #o == 0
                                    and L(
                                        "Periksa isi tasmu lalu buka kembali.",
                                        "Check your backpack and reopen this list."
                                    )
                                or L("Coba nama item yang lain.", "Try another item name."),
                            uiResources.icons.search
                        )
                    end
                    if P then
                        P.Visible = E == 0
                    end
                end
                if e then
                    local I = h(b, UDim2.new(1, -32, 0, 36), UDim2.fromOffset(16, 65), theme.card)
                    Z(I, 8)
                    F(I);
                    (uiResources.icon(I, uiResources.icons.search, 17, theme.muted)).Position =
                        UDim2.fromOffset(10, 10)
                    local E = R("TextBox", I, {
                        Text = "",
                        Name = "Filter",
                        ClearTextOnFocus = false,
                        BackgroundTransparency = 1,
                        TextColor3 = theme.text,
                        PlaceholderColor3 = theme.muted,
                        Font = i.body,
                        TextSize = 15,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        PlaceholderText = L("Cari ", "Search ") .. string.lower(x),
                        Position = UDim2.fromOffset(36, 0),
                        Size = UDim2.new(1, -46, 1, 0),
                    })
                    M = y(K, "", 18, 0, 212, 60, 14, true);
                    (E:GetPropertyChangedSignal("Text")):Connect(function()
                        U(string.lower(E.Text))
                    end)
                end
                U("")
            end
            local function a(L, y, I, E, c, k, z)
                local a = p(L, y, I, E * c)
                local n = {}
                for L = 1, math.min(E, math.ceil(I / c) + 1), 1 do
                    local y = h(a, UDim2.new(1, -6, 0, c))
                    n[L] = k(y)
                    n[L].frame = y
                end
                local function e()
                    local L = a.AbsoluteCanvasSize
                    local y = L and (L.Y > 0 and L.Y / E) or c
                    local I = math.clamp(math.floor(a.CanvasPosition.Y / y), 0, math.max(0, E - #n))
                    for L, y in ipairs(n) do
                        local E = I + L
                        if y.index ~= E then
                            y.index = E
                            y.frame.Position = UDim2.fromOffset(0, (E - 1) * c)
                            z(y, E)
                        end
                    end
                end
                a.CanvasPosition = Vector2.new();
                (a:GetPropertyChangedSignal("CanvasPosition")):Connect(e);
                (a:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(e)
                e()
            end
            local function n(L, y, E)
                I(L, "Tutup", -108, 92, true, y)
                if not E or E == "" then
                    return
                end
                local p
                p = I(L, "Salin", -208, 92, false, function()
                    local L = setclipboard or toclipboard
                    if type(L) == "function" and pcall(L, E) then
                        p.Text = translate("Tersalin")
                        task.delay(1.5, function()
                            if window.alive and p.Parent then
                                p.Text = translate("Salin")
                            end
                        end)
                    else
                        window:Notify("Executor tidak mendukung clipboard")
                    end
                end)
            end
            local function e(I, p, c, k)
                local e, m, o = c.list, c.stats, c.number
                local N = {
                    tree = L("Pohon", "Trees"),
                    floating = L("Melayang", "Floating"),
                    display = "Display Box",
                    fg = L("Block depan", "Foreground"),
                    bg = "Background",
                }
                local t, x = {}, nil
                for L, y in ipairs(e) do
                    if not x or x.kind ~= y.kind then
                        x = { kind = y.kind, header = true, count = 0 }
                        table.insert(t, x)
                    end
                    x.count += y.count
                    table.insert(t, y)
                end
                local Y = #t == 0 and 130 or math.min(288, #t * 48)
                local W, s, i = E("SeinNotepad", I, uiResources.icons.packageSearch, k, Y + 218)
                n(s, i, p)
                local b = h(W, UDim2.new(1, -32, 0, 56), UDim2.fromOffset(16, 64), theme.card)
                Z(b, 9)
                local K = { "tree", "floating", "display", "fg", "bg" }
                for L, I in ipairs(K) do
                    local E = h(b, UDim2.new(0.2, 0, 1, 0), UDim2.fromScale((L - 1) / 5, 0))
                    if L > 1 then
                        h(E, UDim2.new(0, 1, 1, -22), UDim2.fromOffset(0, 11), theme.border)
                    end
                    local p = ({ fg = "FG", bg = "BG", display = "Box", floating = "Drop" })[I]
                    local c = y(E, p or N[I], 1, 6, 1, 18, 13, true)
                    local k = y(E, o(m[I] or 0), 1, 24, 1, 24, 17, false, true)
                    c.TextXAlignment, k.TextXAlignment = Enum.TextXAlignment.Center, Enum.TextXAlignment.Center
                end
                local w = ((c.filter or "")):match("^%s*(.-)%s*$")
                local B = translate(c.mode or "Semua") .. (w ~= "" and "  /  " .. w or "")
                y(W, B, 20, 121, 118, 31, 14, true)
                local R = y(
                    W,
                    o(c.total) .. L(" item", c.total == 1 and " item" or " items"),
                    10,
                    121,
                    22,
                    31,
                    14,
                    false,
                    true
                )
                R.TextXAlignment = Enum.TextXAlignment.Right
                if #t == 0 then
                    z(
                        W,
                        154,
                        L("Tidak ada hasil", "No results"),
                        L("Coba mode atau filter lain.", "Try a different mode or filter."),
                        uiResources.icons.search
                    )
                    return
                end
                a(W, 152, Y, #t, 48, function(L)
                    local I = {}
                    I.parts = uiResources.slot(L, { icon = uiResources.icons.box })
                    I.parts.slot.Position = UDim2.new(0, 10, 0.5, 0)
                    I.title = y(L, "", 50, 0, 85, 22, 15, false, true)
                    I.note = y(L, "", 50, 24, 80, 19, 13, true)
                    I.amount = y(L, "", 0, 0, 10, 48, 16, false, true)
                    I.amount.TextXAlignment = Enum.TextXAlignment.Right
                    I.band = h(L, UDim2.new(1, 0, 0, 32), UDim2.fromOffset(0, 8), theme.card)
                    Z(I.band, 7)
                    I.kind = y(I.band, "", 10, 0, 90, 32, 14, false, true)
                    I.kind.TextColor3 = theme.accent
                    I.total = y(I.band, "", 0, 0, 10, 32, 14, false, true)
                    I.total.TextXAlignment = Enum.TextXAlignment.Right
                    return I
                end, function(L, y)
                    local I = t[y]
                    local E = I.header == true
                    L.band.Visible = E
                    L.parts.slot.Visible, L.title.Visible, L.amount.Visible = not E, not E, not E
                    L.note.Visible = false
                    if E then
                        L.kind.Text = N[I.kind] or I.kind
                        L.total.Text = o(I.count)
                    else
                        uiResources.sprite(L.parts, I.id)
                        L.title.Text, L.amount.Text = I.name, o(I.count)
                        local y = ""
                        if I.kind ~= "fg" and I.kind ~= "bg" then
                            y = c.detail(I, I.kind == "tree" and "trees" or I.kind)
                        end
                        L.note.Text, L.note.Visible = y, y ~= ""
                        L.title.Position = UDim2.fromOffset(50, y ~= "" and 4 or 13)
                    end
                end)
            end
            function uiResources.showReport(c, k, m)
                m = m or {}
                local o = math.min(uiResources.layout.width and uiResources.layout.width - 24 or 540, 540)
                if m.list then
                    return e(c, k, m, o)
                end
                local N = c == "World yang sudah di-clear"
                local t = type(k) == "string" and k or nil
                local x = type(k) == "table" and k or nil
                local Y = m.help
                if N then
                    x = {}
                    if t and t ~= "Belum ada world yang selesai." then
                        for L in t:gmatch("[^\n]+") do
                            table.insert(x, { name = L })
                        end
                    end
                end
                local W = x and #x == 0
                local s = N and 39 or 56
                local b = W and 126 or x and math.min(#x * s, 336) or 0
                if not x then
                    local L = translate(t or "")
                    local y, I = pcall(function()
                        return (game:GetService("TextService")):GetTextSize(
                            L,
                            16,
                            i.body,
                            Vector2.new(o - 52, 100000)
                        )
                    end)
                    b = math.clamp(y and I.Y + 16 or 128, 60, 340)
                end
                local K, w, B = E(
                    Y and "SeinHelp" or "SeinNotepad",
                    c,
                    N and uiResources.icons.check
                        or x and uiResources.icons.pin
                        or Y and uiResources.icons.flag
                        or uiResources.icons.eye,
                    o,
                    b + 132
                )
                if W then
                    local y = N
                            and L(
                                "World akan muncul di sini setelah selesai dibersihkan.",
                                "Completed worlds will appear here."
                            )
                        or m.empty
                        or L("Tambahkan world di tab Auto Rotasi.", "Add a world in Auto Rotation.")
                    z(
                        K,
                        68,
                        N and L("Belum ada world yang selesai", "No worlds cleared yet")
                            or L("Daftar world masih kosong", "No worlds yet"),
                        y,
                        uiResources.icons.flag
                    )
                elseif x then
                    a(K, 62, b, #x, s, function(L)
                        local E = {}
                        L.Name = "WorldNoteRow"
                        if N then
                            (uiResources.icon(L, uiResources.icons.check, 17, theme.accent)).Position =
                                UDim2.fromOffset(8, 11)
                            E.name = y(L, "", 36, 0, 12, s, 16, false, true)
                        else
                            E.name = y(L, "", 9, 6, 166, 22, 16, false, true)
                            E.status = y(L, "", 9, 28, 166, 19, 14, true)
                            for y, p in ipairs({ { "Hapus", -157, m.remove }, { "Warp", -78, m.warp } }) do
                                if p[3] then
                                    I(L, p[1], p[2], 72, false, function()
                                        local L = x[E.index]
                                        if L then
                                            p[3](L.slot)
                                        end
                                    end)
                                end
                            end
                        end
                        h(L, UDim2.new(1, -18, 0, 1), UDim2.fromOffset(9, s - 1), theme.border)
                        return E
                    end, function(L, y)
                        local I = x[y]
                        if N then
                            L.name.Text = I.name
                            return
                        end
                        L.name.Text = string.format("%d. %s%s", y, I.name, I.active and "  (aktif)" or "")
                        L.name.TextColor3 = I.active and theme.accent or theme.text
                        L.name.Position = UDim2.fromOffset(9, I.status and 6 or 17)
                        L.status.Text = I.status or ""
                        L.status.TextColor3 = I.ready and theme.accent or theme.muted
                    end)
                else
                    local L = p(K, 62, b, 0)
                    L.AutomaticCanvasSize = Enum.AutomaticSize.Y
                    L.ScrollBarThickness = 4
                    local I = y(L, t or "", 8, 6, 16, 0, 16, false)
                    I.TextWrapped, I.TextTruncate, I.TextYAlignment, I.AutomaticSize =
                        true, Enum.TextTruncate.None, Enum.TextYAlignment.Top, Enum.AutomaticSize.Y
                end
                n(w, B, not W and (not Y and t) or nil)
            end
            function window.StyleTilePicker(y, I, E, p, c, k, z, a, n, e, m)
                I.BackgroundColor3, I.Size = theme.base, UDim2.fromOffset(442, 108)
                E.Color, E.Thickness = uiResources.lip, 1
                local o = uiResources.icon(
                    I,
                    m and uiResources.icons.dashed
                        or e == "seed" and uiResources.icons.sprout
                        or uiResources.icons.box,
                    19,
                    theme.accent
                )
                o.ZIndex, o.Position = 6, UDim2.fromOffset(16, 12)
                p.Position, p.Size = UDim2.fromOffset(43, 8), UDim2.new(1, -56, 0, 24)
                p.TextSize, p.TextColor3 = 17, theme.text
                c.Position, c.Size = UDim2.fromOffset(16, 33), UDim2.new(1, -32, 0, 20)
                c.TextSize, c.TextColor3 = 14, theme.muted
                c.Text = m
                        and L(
                            "Ketuk HL/SL untuk melewati atau memilihnya kembali.",
                            "Tap an HL/SL to exclude it or include it again."
                        )
                    or L(
                        "Ketuk untuk pilih atau batal. Geser untuk memilih sebaris.",
                        "Tap to select or deselect. Drag to select a row."
                    )
                local N = h(I, UDim2.new(1, 0, 0, 1), UDim2.fromOffset(0, 60), theme.border)
                N.ZIndex = 6
                k.Position, k.Size = UDim2.fromOffset(16, 62), UDim2.new(1, -292, 0, 44)
                k.TextSize, k.TextColor3 = 14, theme.accent
                local function t(L, y, I, E)
                    L.Position, L.Size = UDim2.new(1, y, 0, 69), UDim2.fromOffset(I, 30)
                    L.Text, L.TextSize, L.AutoButtonColor = translate(L.Text), 14, false
                    L.BackgroundColor3, L.TextColor3 =
                        E and uiResources.leaf or uiResources.raised, E and uiResources.ink or theme.text
                    F(L, E and uiResources.leafEdge or uiResources.lip)
                end
                t(n, -271, 91, false)
                t(a, -172, 72, false)
                t(z, -92, 78, true)
                local x = I:FindFirstChildOfClass("UIScale") or R("UIScale", I, {})
                local function Y()
                    local L = I.Parent and I.Parent.AbsoluteSize
                    if not L or L.X <= 0 or L.Y <= 0 then
                        L = u.ViewportSize
                    end
                    x.Scale =
                        math.clamp(math.min((L.X - 20) / 442, L.Y / 500), 0.1, uiResources.layout.maxZoom(L))
                end
                (I.Parent:GetPropertyChangedSignal("AbsoluteSize")):Connect(Y)
                Y()
            end
        end
        function uiResources.showHelp()
            local L = uiResources.howto[window.activeTab]
            if window.activeTab == "Dashboard" then
                L = language == "en"
                        and "Choose a tab to open a feature. Use Info for session details or ? for help."
                    or "Pilih tab untuk membuka fitur. Ketuk Info untuk detail sesi atau ? untuk bantuan."
            end
            if not L then
                return
            end
            if t then
                t(false)
            end
            return uiResources.showReport("Cara pakai · " .. window.selectedTab, L, { help = true })
        end
        if EE then
            Q(EE.Activated, uiResources.showHelp)
        end
        function window.Notepad(L, y, I, E)
            if t then
                t(false)
            end
            return uiResources.showReport(y, I, E)
        end
        window:SelectTab("Dashboard")
        for L, y in ipairs(aE) do
            Q(nE[y.tab].Activated, function()
                if y.locked then
                    window:Notify("Terkunci. Pakai mode key.", gE[y.tab])
                    return
                end
                window:SelectTab(y.tab)
            end)
        end
        do
            local L = j(fE, J)
            L.constrain = function()
                if not uiResources.layout.mounted then
                    return
                end
                local L, y, I = l.AbsoluteSize, J.AbsoluteSize, J.Position
                if not (L and (L.X > 100 and (L.Y > 100 and (I.X and I.Y)))) then
                    return
                end
                local E, p = math.max(0, (L.X - y.X) / 2), math.max(0, (L.Y - y.Y) / 2)
                local c, k = (I.X.Scale - 0.5) * L.X + I.X.Offset, (I.Y.Scale - 0.5) * L.Y + I.Y.Offset
                if math.abs(c) > E or math.abs(k) > p then
                    J.Position = UDim2.new(0.5, math.clamp(c, -E, E), 0.5, math.clamp(k, -p, p))
                end
            end
            Q(l:GetPropertyChangedSignal("AbsoluteSize"), function()
                if uiResources.layout.mounted then
                    LE()
                    L.constrain()
                end
            end)
            uiResources.layout.constrain = L.constrain
        end
        function window.Notify(L, y, I)
            local owner = I or L.activeOwner
            if y == "" then
                uiResources.dismissAlerts("notice", owner)
                return
            end
            local text = tostring(y)
            local low = text:lower()
            local level = "info"
            if low:find("gagal", 1, true) or low:find("karena error", 1, true)
                or low:find("tidak bisa disimpan", 1, true) or low:find("file akun rusak", 1, true) then
                level = "error"
            elseif low:find("peringatan", 1, true) or low:find("terkunci", 1, true)
                or low:find("belum", 1, true) or low:find("penuh", 1, true)
                or low:find("habis", 1, true) or low:find("dijeda", 1, true)
                or low:find("tidak ", 1, true) or low:find("dahulu", 1, true)
                or low:find("dihentikan", 1, true) or low:find("kurang", 1, true)
                or low:find("sudah ada", 1, true) or low:find("dulu", 1, true)
                or low:match("^pilih ") or low:match("^batas ") or low:match("^stop ") then
                level = "warn"
            elseif low:find("disimpan", 1, true) or low:find("dipulihkan", 1, true)
                or low:find("selesai", 1, true) or low:find("ditambahkan", 1, true)
                or low:find("dilanjutkan", 1, true) or low:find("diperbarui", 1, true) then
                level = "success"
            end
            window:ShowAlert(owner, { level = level, reason = text, source = "notice" })
        end
        function x(L)
            local y = L.action
            if not y then
                return
            end
            y.Visible = L.live == true or #L.starts == 1 or L.primaryToggle ~= nil or L.chooseActivity ~= nil
            y.Text = L.live and "Stop" or "Mulai"
            y.BackgroundColor3 = L.live and theme.stop or uiResources.leaf
            y.TextColor3 = L.live and theme.text or uiResources.ink
            L.actionEdge.Color = L.live and uiResources.stopEdge or uiResources.leafEdge
            local glyph = L.live and uiResources.icons.stop or uiResources.icons.play
            if L.guide and not L.live then
                local scan = L.tab == "Clear World"
                y.Text = scan and ((uiResources.layout.mobile or language == "en") and "Cek" or "Cek world") or "Atur"
                glyph = scan and uiResources.icons.dashed or uiResources.icons.pin
                y.BackgroundColor3, L.actionEdge.Color = theme.accent, theme.accent
            end
            if L.stateRow and not L.live and not L.guide then
                y.BackgroundColor3, L.actionEdge.Color, y.TextColor3 = theme.run, theme.run, theme.base
            end
            if L.tab == "Growscan" then
                y.Text, glyph = "Scan", uiResources.icons.scan
                y.Visible = uiResources.layout.scan ~= nil
            end
            uiResources.setIcon(L.actionIcon, glyph)
            L.actionIcon.ImageColor3 = y.TextColor3
        end
        local CE = 0
        function window.SetStatus(L, y, I, E, p, c)
            if os.clock() - CE < 0.2 then
                return
            end
            CE = os.clock()
            E = s[E] and E or "off"
            -- Errors belong to the corner alert only; pages stay in their ready state.
            if E == "error" then
                E, y, I = "off", "Siap", ""
            end
            local k = E == "run" or E == "wait"
            for L, z in pairs(mE) do
                local a = p == nil or p == L
                local n = a and y or z.off
                local e = (p == L or (p == nil and L == "build")) and I or ""
                local m = uiResources.layout.mounted
                    and (
                        not a
                        or (
                            E == "off"
                            and (y == "Siap. Semua fitur OFF." or y == "OFF" or y == "Siap" or y == "Ready")
                        )
                    )
                if L == "build" and (uiResources.layout.mounted and uiResources.layout.stockNote) then
                    uiResources.layout.stockNote.Text = m and e or ""
                    if m then
                        e = ""
                    end
                end
                m = m and e == ""
                z.guide = nil
                if m then
                    n, e = uiResources.layout.idle(z)
                end
                local kind, elapsed = a and E or "off", (a and c) or ""
                if z.paintStats then
                    if L == "growscan" then kind, elapsed = "off", "" end
                    if L == "spam" and window.SpamPaused and window.SpamPaused() then
                        kind, elapsed, n, e = "wait", "", y, I
                    elseif L == "spam" and uiResources.layout.spam and uiResources.layout.spam.Value and kind == "off" then
                        kind, elapsed, n, e = "run", "", "Spam", ""
                    end
                    if kind == "off" and not m and not e:find("Peringatan:", 1, true) then
                        local message = n
                        n, e = uiResources.layout.idle(z)
                        if a and p == L and message ~= "" then n = message end
                        elapsed = ""
                    end
                    local rows, note
                    if window.ReadSession and (kind ~= "off" or L == "growscan") and not e:find("Peringatan:", 1, true) then
                        rows, note = window.ReadSession(L, elapsed, e)
                    end
                    if rows and #rows > 0 then
                        e, elapsed = note or "", ""
                        if L == "growscan" then n = "Scan selesai" end
                    end
                    if L == "growscan" and uiResources.layout.scanResults then
                        uiResources.layout.scanResults.Visible = window.scanReport ~= nil
                    elseif L == "fishing" and uiResources.layout.fishingSummary then
                        uiResources.layout.fishingSummary.Visible = rows == nil
                    end
                    z.paintStats(rows)
                end
                if z.message.Text ~= n then
                    z.message.Text = n
                end
                do
                    local L = elapsed
                    local y = (e ~= "" and L ~= "") and (e .. (" · " .. L)) or (e ~= "" and e or L)
                    if z.detail.Text ~= y then
                        z.detail.Text = y
                    end
                    z.detail.Visible = y ~= ""
                end
                z.message.TextColor3 = (a and E == "error") and theme.error or theme.text
                local o = kind
                if z.stateTag then
                    z.stateTag.Text = L == "growscan" and (window.scanReport and "Selesai" or "Siap") or s[o]
                    z.stateTag.BackgroundColor3=(o=="run" or o=="error") and theme[o] or theme.track
                    z.stateTag.TextColor3=(o=="run" or o=="error") and theme.base or theme.text
                end
                do
                    z.statusStroke.Color = o == "error" and theme.error or theme.border
                    z.statusCard.BackgroundColor3 = theme.base
                    z.detail.TextColor3 = o == "run" and uiResources.runText or theme.muted
                    z.lamp.BackgroundColor3 = o == "off" and uiResources.hint or theme[o]
                end
                if m then
                    local L = z.guide and z.tab ~= "Clear World"
                    z.lamp.BackgroundColor3 = L and theme.warning or theme.accent
                    if L then
                        z.message.TextColor3 = theme.warning
                    end
                end
                if z.stateTag and (o=="run" or o=="error") then z.lamp.BackgroundColor3=theme.base end
                z.live = (p == L and k) or (L == "spam" and kind ~= "off")
                x(z)
                local g = p == L and k
                for L, y in ipairs(z.stops) do
                    y.BackgroundColor3, y.TextColor3 =
                        g and theme.stop or theme.track, g and theme.text or theme.muted
                end
            end
            for L, y in pairs(oE) do
                y.BackgroundColor3 = (L == p and E ~= "off") and theme[E] or theme.idle
                y.Visible = L == p and E ~= "off"
            end
            local layout = uiResources.layout
            local changed = layout.owner ~= p or layout.kind ~= E
            layout.owner, layout.status, layout.kind, layout.elapsed = p, y, E, c
            if changed and layout.refreshHud then layout.refreshHud() end
            if k and p and uiResources.layout.mounted then
                uiResources.layout.rememberActivity(p)
            end
        end
        -- Two reusable cards. Timers track messages, not slots, so moving a card
        -- up or dismissing a previous notice cannot hide a newer one.
        do
            local active, cards = {}, {}
            local white = rgb(243, 243, 243)
            local colours = { error = rgb(255, 45, 45), warn = rgb(255, 150, 40), success = rgb(39, 220, 113) }
            local lastProblem
            local function dismiss(item)
                local index = table.find(active, item)
                if index then
                    table.remove(active, index)
                    uiResources.redrawAlerts()
                end
            end
            function uiResources.dismissAlerts(source, owner)
                for n = #active, 1, -1 do
                    local item = active[n]
                    if item.source == source and (not owner or item.owner == owner) then
                        table.remove(active, n)
                    end
                end
                uiResources.redrawAlerts()
            end
            -- Cards live outside the window scale. Keep text and touch targets
            -- consistent in screen pixels, wrapping the message on narrow screens.
            local textLeft, rightPad, bodyTop, margin, gap = 31, 10, 24, 10, 6
            local function createCard(index)
                local frame = h(l, UDim2.new(), UDim2.new(), rgb(14, 14, 15))
                frame.Name = index == 1 and "AlertToast" or "AlertPrevious"
                frame.AnchorPoint, frame.ZIndex = Vector2.new(1, 1), 40
                Z(frame, 10)
                F(frame, rgb(48, 48, 50)).Transparency = 0.3
                local bar = h(frame, UDim2.new(0, 4, 1, -14), UDim2.fromOffset(7, 7), white)
                bar.Name = "AlertAccent"
                Z(bar, 2)
                local function label(name, x, top, size, color)
                    local node = window:Literal(M(frame, "", size))
                    node.Name, node.Position = name, UDim2.fromOffset(x, top)
                    node.TextColor3, node.Font = color, i.bold
                    node.Size = UDim2.new(1, -x-rightPad, 0, 16)
                    return node
                end
                local mark = label("AlertMark", 14, 7, 14, white)
                mark.Size, mark.TextXAlignment = UDim2.fromOffset(14, 16), Enum.TextXAlignment.Center
                local name = label("AlertTask", textLeft, 7, 14, white)
                local body = label("AlertReason", textLeft, bodyTop, 13, rgb(215, 215, 218))
                body.TextWrapped, body.TextYAlignment = true, Enum.TextYAlignment.Top
                body.TextTruncate = Enum.TextTruncate.AtEnd
                local close = P(frame, "")
                close.Name, close.ZIndex, close.BackgroundTransparency = "AlertClose", 3, 1
                close.Size, close.AutoButtonColor = UDim2.fromScale(1, 1), false
                Q(close.Activated, function() dismiss(active[index]) end)
                return { frame=frame, bar=bar, mark=mark, name=name, body=body }
            end
            function uiResources.redrawAlerts()
                local size = u.ViewportSize
                local bounds = l.AbsoluteSize
                local screenWidth = bounds.X > 0 and math.min(bounds.X, size.X) or size.X
                local screenHeight = bounds.Y > 0 and math.min(bounds.Y, size.Y) or size.Y
                local width = math.min(264, math.floor(screenWidth * 0.75))
                local bodyWidth, bottom = width - textLeft - rightPad, margin
                for index, item in ipairs(active) do
                    local view = cards[index] or createCard(index)
                    cards[index] = view
                    local titles = uiResources.tabTitles[NE[item.owner]]
                    view.name.Text = titles and titles[language == "en" and 2 or 1] or "Nexora"
                    view.mark.Text = (item.level == "error" or item.level == "warn") and "!" or "»"
                    view.bar.BackgroundColor3 = colours[item.level] or white
                    view.body.Text = translate(item.text)
                    local measured = uiResources.measure(view.body, bodyWidth)
                    local bodyHeight = math.clamp(math.ceil(measured.Y) + 2, 18, 50)
                    local height = bodyTop + bodyHeight + 8
                    view.body.Size = UDim2.fromOffset(bodyWidth, bodyHeight)
                    view.frame.Size = UDim2.fromOffset(width, height)
                    view.frame.Position = UDim2.new(1, -margin, 1, -bottom)
                    view.frame.Visible = index == 1 or bottom + height + margin <= screenHeight
                    bottom += height + gap
                end
                for index = #active + 1, #cards do cards[index].frame.Visible = false end
            end
            Q(u:GetPropertyChangedSignal("ViewportSize"), uiResources.redrawAlerts)
            Q(l:GetPropertyChangedSignal("AbsoluteSize"), uiResources.redrawAlerts)
            function window.SetProblem(L, y, I)
                if not I then
                    if lastProblem then uiResources.dismissAlerts("problem") end
                    lastProblem = nil
                    return
                end
                local key = table.concat({ I.owner or y or "", I.level or "", I.title or "",
                    I.reason or "", tostring(I.serial or "") }, "|")
                if key == lastProblem then return end
                lastProblem = key
                uiResources.dismissAlerts("problem")
                local entry = table.clone(I)
                entry.source = "problem"
                L:ShowAlert(y, entry)
            end
            function window.ShowAlert(L, y, I)
                if not I then
                    uiResources.dismissAlerts("input", y)
                    return
                end
                local text = tostring(I.reason or I.title or "")
                text = text:gsub("^Berhenti karena error: ", ""):gsub("^Gagal: ", "")
                    :gsub("^Peringatan: ", ""):gsub("^%[.-%]:%d+: ", "")
                    :gsub("Penyimpanan", "Storage"):gsub("%s+", " "):match("^%s*(.-)%s*$")
                if text == "" then return end
                -- Keep the first sentence of verbose server replies. Do not split
                -- item names, decimal amounts or short instructions.
                if #text > 95 then
                    text = text:match("^(.-[%.%!%?])%s") or text
                end
                local owner = I.owner or y or L.activeOwner
                local item = {
                    text = text,
                    owner = owner == "kerja-chain" and "kerja" or owner == "clear-chain" and "clear" or owner,
                    level = I.level or "info",
                    source = I.source or "input",
                }
                for n = #active, 1, -1 do
                    local prev = active[n]
                    if prev.owner == item.owner and prev.text == item.text then table.remove(active, n) end
                end
                table.insert(active, 1, item)
                if #active > 2 then table.remove(active) end
                uiResources.redrawAlerts()
                local seconds = item.level == "error" and 8 or item.level == "warn" and 6 or 4
                task.delay(seconds, function()
                    if window.alive then dismiss(item) end
                end)
            end
        end
        function window.SetClearProgress(L, y, I)
            do
                local L = string.split(I, " · ")
                if string.find(L[1] or "", "^Progres %d") then
                    table.remove(L, 1)
                end
                local E = table.remove(L, 1) or I
                uiResources.clearBar.left.Text = string.upper(string.sub(E, 1, 1)) .. string.sub(E, 2)
                uiResources.clearBar.right.Text = y and string.format("%d%%", math.floor(y * 100 + 0.5)) or ""
                uiResources.clearBar.note.Text = table.concat(L, " · ")
                v(uiResources.clearBar.fill, { Size = UDim2.fromScale(math.clamp(y or 0, 0, 1), 1) })
                return
            end
        end
        function window.SetBuildProgress(L, y)
            local I = uiResources.buildBar
            if I and not y then
                I.left.Text, I.right.Text, I.note.Text =
                    "Progres belum bisa dihitung", "", "Masuk world dengan pintu masuk."
                return
            end
            if not y then
                TE.Text = "Progres farm belum bisa dihitung (masuk world dengan pintu masuk)."
                return
            end
            local E = (y.shortage or 0) > 0 and string.format("kurang %d", y.shortage) or "stok cukup"
            if I then
                I.left.Text = string.format(
                    "Lantai bawah %d/%d · atas %d/%d",
                    y.lower,
                    y.lowerTotal,
                    y.upper,
                    y.upperTotal
                )
                I.right.Text = string.format("%d%%", math.floor(y.ratio * 100 + 0.5))
                I.note.Text = string.format(
                    "Sisa %d lantai · perlu ±%d %s (%s)",
                    y.remaining,
                    y.dirt,
                    y.blockName or "Dirt",
                    E
                )
                v(I.fill, { Size = UDim2.fromScale(y.ratio, 1) })
                return
            end
            TE.Text = string.format(
                "Progres %d%%  ·  sisa %d lantai\nLantai bawah: %d dari %d selesai\nLantai atas: %d dari %d selesai\nPerlu ±%d %s lagi (%s)",
                math.floor(y.ratio * 100 + 0.5),
                y.remaining,
                y.lower,
                y.lowerTotal,
                y.upper,
                y.upperTotal,
                y.dirt,
                y.blockName or "Dirt",
                E
            )
            v(rE, { Size = UDim2.fromScale(y.ratio, 1) })
        end
        function window.Button(L, y, I, E, p)
            local c, k, z, a = QE(p)
            local n = a.box
            if E and n.stateRow then
                n.stopCall = I
                if n.action then
                    return
                end
                local L, y, E, p = uiResources.button(n.stateRow, "Mulai", uiResources.icons.play, true)
                L.AnchorPoint, L.Position = Vector2.new(1, 0.5), UDim2.new(1, 0, 0.5, 0)
                n.action, n.actionEdge, n.actionIcon = L, y, uiResources.actionGlyph(L, E, p)
                x(n)
                Q(L.Activated, function()
                    if n.tab == "Growscan" then
                        if uiResources.layout.scan then uiResources.layout.scan() end
                    elseif n.live then
                        n.stopCall()
                    elseif n.tab == "Auto Kerja" and window.OnKerjaStart then
                        window.OnKerjaStart()
                    elseif uiResources.layout.mounted and n.guide then
                        n.guide()
                    elseif n.tab == "Auto Plant/Harvest" and window.OnPlantStart then
                        window.OnPlantStart()
                    elseif uiResources.layout.mounted and n.chooseActivity then
                        n.chooseActivity()
                    elseif uiResources.layout.mounted and n.primaryToggle then
                        n.primaryToggle:Set(true)
                    elseif #n.starts == 1 then
                        n.starts[1]:Set(true)
                    end
                end)
                return
            end
            if not E then
                local L = uiResources.actionRows[y] or { y, nil, "Jalankan" }
                local E = L[2] and 32 or 18
                local p = uiResources.row(z, E)
                local c, k = uiResources.actions(p, { { L[3], I } })
                local a, n, e = uiResources.text(p, 0, k, nil, L[1], L[2], E)
                uiResources.remember(z, y, p, {
                    kind = "button",
                    button = c[1],
                    fire = I,
                    caption = a,
                    note = e,
                    used = k,
                })
                z.Visible = true
                return c[1]
            end
            local e = E and c or z
            local m = P(e, y)
            m.Size, m.LayoutOrder = UDim2.new(1, 0, 0, E and 36 or 34), #e:GetChildren() + 10
            e.Visible = true
            if E then
                m.Font, m.TextColor3 = i.bold, theme.muted
                table.insert(a.box.stops, m)
            end
            Q(m.Activated, I)
        end
        function window.SidebarButton(L, y, I)
            local E = P(fE, y)
            uiResources.layout.exit, uiResources.layout.unload = E, I
            E.Position, E.Size = UDim2.new(1, -209, 0, 9), UDim2.fromOffset(118, 34)
            E.BackgroundColor3, E.TextColor3 = theme.base, theme.muted
            F(E)
            Q(E.Activated, I)
        end
        function window.SidebarToggle(L, y, I)
            local E = h(fE, UDim2.fromOffset(168, 34), UDim2.new(1, -387, 0, 9))
            uiResources.layout.privacy = E
            R("UIPadding", E, { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 8) });
            (M(E, y, 14)).Size = UDim2.new(1, -44, 1, 0)
            local p, c = D(E, 38, 22)
            local k = { Value = false }
            uiResources.layout.privacyPaint = function()
                c(k.Value)
            end
            local layout = uiResources.layout
            layout.privacyButton, layout.privacyControl = p, k
            -- The first non-silent Set comes from the launcher's session default.
            -- Restore the per-account choice here, before applying the existing callback.
            local restoring = true
            function k.Set(L, y, E)
                local prefs = layout.hudState
                if restoring and E ~= false then
                    restoring = false
                    if type(prefs.censorNames) == "boolean" then
                        y = prefs.censorNames
                    end
                end
                L.Value = y == true
                c(L.Value)
                if E ~= false then
                    I(L.Value)
                    if prefs.censorNames ~= L.Value then
                        prefs.censorNames = L.Value
                        layout.saveHud()
                    end
                end
            end
            k:Set(false, false)
            Q(p.Activated, function()
                k:Set(not k.Value)
            end)
            return k
        end
        function window.Card(L, y, I, E)
            local p, c, k, z = QE(I)
            local a = z.content
            local n = not uiResources.headless[y] and y or nil
            if y == "Daftar world farm" then
                uiResources.layout.worldList = YE(a, n, 60 + #a:GetChildren())
                return uiResources.layout.worldList
            end
            local e = YE(a, n, 60 + #a:GetChildren())
            if y == "Hasil scan" then
                uiResources.layout.scanResults = e
            end
            return e
        end
        function window.CardHeader(L, y, I, E)
            local p = y and y:FindFirstChild("Heading")
            if not p then
                return nil
            end
            if type(I) == "string" then
                for L, y in ipairs(p:GetChildren()) do
                    if y:IsA("TextLabel") and y.Name ~= "HeaderNote" then
                        y.Text = I
                        break
                    end
                end
            end
            local k = p:FindFirstChild("HeaderNote")
            if E ~= nil then
                if not k then
                    k = M(p, "", 11)
                    k.Name = "HeaderNote"
                    k.AnchorPoint, k.Position, k.Size =
                        Vector2.new(1, 0), UDim2.new(1, -14, 0, 0), UDim2.new(0, 200, 1, 0)
                    k.TextXAlignment, k.TextColor3, k.Font = Enum.TextXAlignment.Right, uiResources.hint, i.body
                    window:Literal(k)
                end
                k.Text = tostring(E)
            end
            return k
        end
        -- Keep the caller's argument and return positions without rendering step numbers.
        local sectionNames = {
            ["WORLD SAVE BERSAMA"] = "World save bersama",
            ["SAVE SEED"] = "Save Seed",
            ["AUTO BUY PACK"] = "Auto Buy Pack",
        }
        function window.Section(L, y, I, E, p)
            local k = h(y, UDim2.new(1, 0, 0, 34), nil, uiResources.head)
            k.Name = "SectionStrip"
            k.LayoutOrder = #y:GetChildren() + 1
            uiResources.rows[y] = (uiResources.rows[y] or 0) + 1
            h(k, UDim2.new(1, 0, 0, 1), UDim2.new(), theme.border)
            local n = M(k, sectionNames[E] or E, 13, true)
            n.Position, n.Size = UDim2.fromOffset(14, 0), UDim2.new(.64, -20, 1, 0)
            n.TextTruncate = Enum.TextTruncate.AtEnd
            n.Font, n.TextColor3 = i.bold, theme.muted
            local e = M(k, p or "", 12)
            e.TextTruncate = Enum.TextTruncate.AtEnd
            e.AnchorPoint, e.Position, e.Size =
                Vector2.new(1, 0), UDim2.new(1, -14, 0, 0), UDim2.new(.36, -14, 1, 0)
            e.TextXAlignment, e.Font, e.TextColor3 = Enum.TextXAlignment.Right, i.body, uiResources.hint
            window:Literal(e)
            return e, nil, k
        end
        function uiResources.styleGuide(L, y)
            L.Visible = not y
            local I = L.Parent:FindFirstChildOfClass("UIPadding")
            if I then
                I.PaddingLeft = UDim.new(0, y and 14 or 26)
            end
        end
        function window.IndentRow(L, y, I)
            if not y then
                return nil
            end
            local E = y:FindFirstChild("IndentGuide")
            if not E then
                E = h(y, UDim2.new(0, 2, 1, 14), UDim2.fromOffset(-12, -7), I or theme.border)
                E.Name = "IndentGuide"
            elseif I then
                E.BackgroundColor3 = I
            end
            uiResources.styleGuide(E, uiResources.layout.mounted)
            return E
        end
        function window.Profile(L, y, I, E, p, k)
            do
                local L = uiResources.row(y, 34)
                local z = R("ImageLabel", L, {
                    Name = "Avatar", Visible = false,
                    Size = UDim2.fromOffset(34, 34),
                    BackgroundColor3 = theme.track,
                    BorderSizePixel = 0,
                    Image = I or "",
                })
                Z(z, 17);
                (F(z, theme.accent)).Thickness = 2
                local a = window:Literal(M(L, E, 13))
                a.Position, a.Size, a.TextTruncate =
                    UDim2.fromOffset(0, 0), UDim2.new(1, 0, 0, 18), Enum.TextTruncate.AtEnd
                local n = M(L, "@" .. (p .. (k and (" · " .. k) or "")), 12, true)
                n.Position, n.Size, n.Font, n.TextTruncate =
                    UDim2.fromOffset(0, 18),
                    UDim2.new(1, -46, 0, 16),
                    uiResources.regular,
                    Enum.TextTruncate.AtEnd
                uiResources.layout.profile = { row = L, name = a, handle = n, avatar = z, card = y }
                return { avatar = z, name = a, handle = n }
            end
        end
        function window.Info(L, y, I, E, p, c)
            local k = p and ((type(p) == "table" and p.icon ~= nil) and p or { color = p }) or nil
            local z = k ~= nil and not k.plain
            local a = 30
            local n = uiResources.row(y, a)
            local e, m, glyph = 0, nil, nil
            if k and k.plain then
                local L = uiResources.icon(n, k.icon, 18, k.color or theme.accent)
                glyph = L
                L.AnchorPoint, L.Position = Vector2.new(0, 0.5), UDim2.new(0, 0, 0.5, 0)
                e = 30
            elseif k then
                m, e = uiResources.slot(n, k), 40
            end
            local o, g = {}, 0
            if c then
                o, g = uiResources.actions(n, c)
            end
            local N, t = uiResources.text(n, e, g, I, E, nil, a)
            if I == "Terakhir scan" and c then
                uiResources.layout.scan = c[1][2]
            end
            if I and (I ~= "" and (y ~= uiResources.layout.scanResults and (c or #I < 56))) then
                uiResources.remember(
                    y,
                    I,
                    n,
                    { kind = "info", caption = t, value = N, buttons = o, parts = m, glyph = glyph, used = g }
                )
            end
            return N, o, m, n, t
        end
        function window.SetSlotSprite(L, y, I)
            if not y then
                return false
            end
            return uiResources.sprite(y, I)
        end
        function window.ItemRow(L, y, I, E, p, k, z)
            local a = uiResources.row(y, 30)
            local n = uiResources.slot(a, { icon = uiResources.icons.box })
            uiResources.sprite(n, I)
            local e = 0
            if type(z) == "function" then
                local L = P(a, "")
                L.AnchorPoint, L.Position, L.Size =
                    Vector2.new(1, 0.5), UDim2.new(1, 0, 0.5, 0), UDim2.fromOffset(24, 24)
                L.BackgroundColor3 = theme.track
                Z(L, 6)
                F(L)
                local y = uiResources.icon(L, uiResources.icons.x, 12, theme.muted)
                y.AnchorPoint, y.Position = Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5)
                Q(L.Activated, z)
                e = 30
            end
            local m = z and 72 or 110
            local o = M(a, k or "", z and 12 or 14)
            o.AnchorPoint, o.Position, o.Size =
                Vector2.new(1, 0.5), UDim2.new(1, -e, 0.5, 0), UDim2.fromOffset(m, 20)
            o.TextXAlignment, o.Font, o.TextColor3 = Enum.TextXAlignment.Right, i.bold, theme.accent
            window:Literal(o)
            local g = uiResources.text(a, 40, (m + e) + 8, nil, E, p, 30)
            window:Literal(g)
            return a, o
        end
        function window.Pair(L, y, I, E, p, c)
            local k = uiResources.row(y, 30)
            local z = h(k, UDim2.new(0.5, -6, 1, 0))
            local a = h(k, UDim2.new(0.5, -6, 1, 0), UDim2.new(0.5, 6, 0, 0))
            return uiResources.text(z, 0, 0, I, E, nil, 30), uiResources.text(a, 0, 0, p, c, nil, 30)
        end
        function window.StorageCard(L, f)
            return ZE(f)
        end
        function window.ToolsCard(L, y)
            local I, E, p = QE(y)
            p.Visible = true
            return p
        end
        function window.Buttons(L, y, I)
            do
                local L = uiResources.buttonRows[I[1][1]] or {}
                local E = 30
                local p = uiResources.row(y, E)
                local parts = L.icon and uiResources.slot(p, { icon = L.icon })
                local c = {}
                for y, I in ipairs(I) do
                    c[y] = {
                        uiResources.short[I[1]] or I[1],
                        I[2],
                        y == 1 and (L.icon and uiResources.icons.locate) or nil,
                    }
                end
                local k, z = uiResources.actions(p, c)
                local a, n = uiResources.text(p, L.icon and 40 or 0, z, L.caption, L.value or "", nil, E)
                uiResources.remember(
                    y,
                    I[1][1],
                    p,
                    { kind = "buttons", button = k[1], caption = n, note = a, used = z, parts = parts }
                )
                return k
            end
        end
        function window.TabName(L, f)
            return NE[f]
        end
        function window.Toggle(L, y, I, E, p, c)
            local k = p or QE(E)
            local z = { Value = false }
            local a, n, e
            do
                local L = c and 32 or 18
                local I = uiResources.row(k, L)
                I.Name = "ToggleRow"
                if not p then
                    I.LayoutOrder = 1
                end
                e = uiResources.tap(I)
                local E, m, o = uiResources.text(I, 0, 40, nil, y, c, L)
                a, n = D(I, 30, 17)
                uiResources.remember(k, y, I, {
                    kind = "toggle",
                    caption = E,
                    note = o,
                    toggle = a,
                    control = z,
                    repaint = n,
                })
                z.row = I
            end
            if not p or y == "Auto Put Block" or y == "Auto Spam" then
                uiResources.layout.activityControls[y] = z
            end
            if y == "Auto Spam" then
                uiResources.layout.spam = z
                function z.paintAction()
                    local box = eE["Auto Spam"].box
                    box.live = z.Value
                    x(box)
                end
            end
            function z.Set(L, y, E)
                L.Value = y == true
                n(L.Value)
                if L.paintAction then
                    L.paintAction()
                    if uiResources.layout.refreshHud then uiResources.layout.refreshHud() end
                end
                if L.updateNote and uiResources.layout.mounted then
                    L.updateNote()
                end
                if E ~= false then
                    I(L.Value)
                end
            end
            z:Set(false, false)
            Q(a.Activated, function()
                z:Set(not z.Value)
            end)
            if e then
                Q(e.Activated, function()
                    z:Set(not z.Value)
                end)
            end
            if not p then
                local L, y, I, p = QE(E)
                table.insert(p.box.starts, z)
                x(p.box)
            end
            return z
        end
        function window.Input(L, y, I, E, p, c, k, z, a)
            local n, e = QE(p)
            e = c or e
            e.Visible = true
            local m = z and 54 or 40
            local o = uiResources.row(e, m) or h(e, UDim2.new(1, 0, 0, z and m or 48))
            local g = z and h(o, UDim2.new(1, 0, 0, 36), UDim2.fromOffset(0, 24)) or o
            local N = 0
            if k then
                n, N = uiResources.actions(g, k)
            end
            local t = M(o, y, 12, true)
            t.TextTruncate = Enum.TextTruncate.AtEnd
            local x = R("TextBox", g, {
                Name = "WorldInput",
                Position = UDim2.fromOffset(74, 4),
                Size = UDim2.new(1, -74 - (N > 0 and N + 6 or 0), 1, -8),
                BackgroundColor3 = theme.track,
                BorderSizePixel = 0,
                Text = I or "",
                PlaceholderText = "Nama world",
                ClearTextOnFocus = false,
                Font = i.mono,
                TextSize = 13,
                TextColor3 = theme.text,
                PlaceholderColor3 = theme.muted,
                TextXAlignment = Enum.TextXAlignment.Left,
            })
            uiResources.remember(e, y, o, { kind = "input", caption = t, box = x, stacked = z, used = N })
            local function Y()
                if uiResources.layout.mounted then
                    return
                end
                local L = t.Text or ""
                local y = #L * 6.4
                local I, E = pcall(game.GetService, game, "TextService")
                if I and E then
                    local I, p = pcall(E.GetTextSize, E, L, 12, t.Font, Vector2.new(400, 40))
                    if I and (p and p.X > 0) then
                        y = p.X
                    end
                end
                local p = math.clamp(math.ceil(y) + 6, 68, 150)
                t.Size = UDim2.new(0, p, 1, 0)
                local c = p + 10
                x.Position = UDim2.fromOffset(c, 4)
                x.Size = UDim2.new(1, -c - (N > 0 and N + 8 or 0), 1, -8)
            end
            if z then
                t.Size = UDim2.new(1, 0, 0, 20)
                o.Size = UDim2.new(1,0,0,74)
                x.Position = UDim2.new()
                x.Size = UDim2.new(1, -(N > 0 and N + 8 or 0), 1, 0)
                x.TextTruncate = Enum.TextTruncate.AtEnd
            else
                Y()
                Q(t:GetPropertyChangedSignal("Text"), Y)
            end
            Z(x, 5)
            local W = R("UIPadding", x, { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) })
            if z and a then
                x.MultiLine, x.TextWrapped = true, true
                x.TextTruncate, x.TextYAlignment = Enum.TextTruncate.None, Enum.TextYAlignment.Top
                W.PaddingTop, W.PaddingBottom = UDim.new(0, 7), UDim.new(0, 7)
                local function L()
                    local L, y = x.Text:gsub("\n", "")
                    local I = (y + 1) * (uiResources.layout.mounted and 18 or 16)
                    local E = uiResources.layout.mounted
                            and math.max(
                                58,
                                16 * (y + 1) + 18,
                                math.ceil(x.TextBounds.Y / math.max(O.Scale, 0.1)) + 18
                            )
                        or math.max(88, I + 22, math.ceil(x.TextBounds.Y) + 22)
                    g.Size = UDim2.new(1, 0, 0, E)
                    o.Size = UDim2.new(1, 0, 0, E + 38)
                end
                Q(x:GetPropertyChangedSignal("TextBounds"), L)
                Q(x:GetPropertyChangedSignal("Text"), L)
                uiResources.layout.rows[e][y].resizeText = L
                L()
            end
            if E then
                Q(x.FocusLost, function()
                    E(x.Text, x)
                end)
            end
            return x
        end
        function window.Slider(L, I, E, p, k, z, a, n, e, m)
            local o, N = QE(n)
            if e then
                N = e
            end
            local t = uiResources.row(N, 40)
            t.Name = "SliderRow"
            if I == "Jumlah world aktif" then
                uiResources.layout.worldCount = t
            end
            N.Visible = true
            local x = m and 92 or 60
            local Y = M(t, I, 11, true)
            Y.Size = UDim2.new(1, -(x + 6), 0, 18)
            do
                Y.TextColor3, Y.Font = uiResources.hint, uiResources.regular
            end
            local W = M(t, "", 12)
            W.Position, W.Size, W.TextXAlignment, W.Font =
                UDim2.new(1, -x, 0, 0), UDim2.fromOffset(x, 18), Enum.TextXAlignment.Right, i.mono
            if m then
                window:Literal(W)
            end
            local s = P(t, "")
            s.Size, s.Position, s.BackgroundTransparency = UDim2.new(1, 0, 0, 26), UDim2.fromOffset(0, 22), 1
            local b = h(s, UDim2.new(1, 0, 0, 6), UDim2.fromOffset(0, 10), theme.track)
            Z(b, 3)
            local K = h(b, UDim2.fromScale(0, 1), nil, theme.run)
            Z(K, 3)
            local w = h(b, UDim2.fromOffset(14, 14), nil, theme.text)
            w.AnchorPoint = Vector2.new(0.5, 0.5)
            Z(w, 7)
            local B, R
            local v = ({
                ["Kirim setiap (detik)"] = "s",
                ["Jeda langkah (dtk)"] = "s",
                ["Jeda sebelum lanjut (detik)"] = "s",
                ["Timer berhenti (menit, 0 = mati)"] = "menit",
            })[I]
            local F =
                uiResources.remember(N, I, t, { kind = "slider", caption = Y, value = W, track = s, knob = w })
            local function C(L, y)
                local I = math.clamp(E + math.floor((L - E) / k + 0.5) * k, E, p)
                local c = B ~= I
                B = I
                local z = (B - E) / math.max(p - E, k)
                K.Size, w.Position = UDim2.fromScale(z, 1), UDim2.fromScale(z, 0.5)
                local n = k < 1 and (((string.format("%.2f", B)):gsub("0+$", "")):gsub("%.$", ""))
                    or string.format("%d", B)
                local e = m
                if uiResources.layout.mounted and v then
                    e = translate(v)
                end
                W.Text = e and (n .. (" " .. e)) or n
                if y and c then
                    a(B)
                end
            end
            if v then
                F.refreshUnit = function()
                    C(B, false)
                end
            end
            local function U(L)
                C(
                    E
                        + math.clamp(
                                (L.Position.X - b.AbsolutePosition.X) / math.max(b.AbsoluteSize.X, 1),
                                0,
                                1
                            )
                            * (p - E),
                    true
                )
            end
            C(z, false)
            Q(s.InputBegan, function(L)
                if
                    L.UserInputType == Enum.UserInputType.MouseButton1
                    or L.UserInputType == Enum.UserInputType.Touch
                then
                    R = L
                    U(L)
                end
            end)
            Q(uiInputService.InputChanged, function(L)
                if R and (L == R or L.UserInputType == Enum.UserInputType.MouseMovement) then
                    U(L)
                end
            end)
            Q(uiInputService.InputEnded, function(L)
                if L == R then
                    R = nil
                end
            end)
            return {
                row = t,
                Set = function(L, f, X)
                    C(f, X)
                end,
            }
        end
        local ME = {}
        function Y(L, y, I, E)
            if t then
                t(false)
            end
            return uiResources.showChoice(L, y, I, E)
        end
        function window.MultiItemPicker(L, y)
            assert(type(y) == "table" and type(y.query) == "function", "MultiItemPicker spec tidak valid")
            if t then
                t(false)
            end
            local I = ME.multi
            if not I then
                I = { cards = {}, filterButtons = {}, draft = {}, filter = "all" }
                ME.multi = I
                I.shade = R("TextButton", J, {
                    Name = "SeinMultiPicker",
                    Text = "",
                    AutoButtonColor = false,
                    BorderSizePixel = 0,
                    BackgroundColor3 = rgb(0, 0, 0),
                    BackgroundTransparency = 0.45,
                    Size = UDim2.fromScale(1, 1),
                    ZIndex = 20,
                    Visible = false,
                })
                local L = h(I.shade, UDim2.fromOffset(560, 420), UDim2.fromScale(0.5, 0.5), theme.base)
                L.AnchorPoint, L.Active = Vector2.new(0.5, 0.5), true
                I.dims = uiResources.dialog(L, 560, 420)
                Z(L, 14)
                F(L)
                local y = h(L, UDim2.new(1, 0, 0, 14), nil, theme.accent)
                Z(y, 14)
                local E = h(L, UDim2.new(1, 0, 0, 9), UDim2.fromOffset(0, 5), theme.base)
                I.icon = uiResources.icon(L, uiResources.icons.recycle, 16, theme.accent)
                I.icon.AnchorPoint, I.icon.Position = Vector2.new(0, 0.5), UDim2.new(0, 14, 0, 28)
                I.title = M(L, "", 14)
                I.title.Position, I.title.Size = UDim2.fromOffset(38, 5), UDim2.new(1, -90, 0, 46)
                I.title.TextTruncate = Enum.TextTruncate.AtEnd
                local p = P(L, "")
                p.Position, p.Size, p.BackgroundTransparency =
                    UDim2.new(1, -42, 0, 12), UDim2.fromOffset(32, 32), 1
                local z = uiResources.icon(p, uiResources.icons.x, 16, theme.muted)
                z.AnchorPoint, z.Position = Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5)
                h(L, UDim2.new(1, 0, 0, 1), UDim2.fromOffset(0, 51), theme.border)
                local a = h(L, UDim2.new(1, -28, 0, 32), UDim2.fromOffset(14, 61), theme.card)
                Z(a, 8)
                F(a)
                local n = uiResources.icon(a, uiResources.icons.search, 14, uiResources.hint)
                n.AnchorPoint, n.Position = Vector2.new(0, 0.5), UDim2.new(0, 10, 0.5, 0)
                I.search = R("TextBox", a, {
                    Position = UDim2.fromOffset(32, 0),
                    Size = UDim2.new(1, -40, 1, 0),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Text = "",
                    PlaceholderText = "Cari nama atau ID item...",
                    PlaceholderColor3 = uiResources.hint,
                    TextColor3 = theme.text,
                    Font = uiResources.regular,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    ClearTextOnFocus = false,
                })
                local e = h(L, UDim2.new(1, -28, 0, 26), UDim2.fromOffset(14, 101))
                R("UIListLayout", e, {
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 6),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                })
                for L, y in ipairs({
                    { id = "all", label = "Semua" },
                    { id = "popular", label = "Populer" },
                    { id = "bag", label = "Di tas" },
                    { id = "selected", label = "Terpilih" },
                }) do
                    local E, p = uiResources.button(e, y.label)
                    E.LayoutOrder = L
                    I.filterButtons[y.id] = { button = E, edge = p }
                    Q(E.Activated, function()
                        I.filter = y.id
                        if I.render then
                            I.render()
                        end
                    end)
                end
                I.meta = M(L, "", 11, true)
                I.meta.Position, I.meta.Size = UDim2.fromOffset(14, 132), UDim2.new(1, -28, 0, 16)
                I.meta.Font, I.meta.TextColor3 = uiResources.regular, uiResources.hint
                window:Literal(I.meta)
                I.grid = R("ScrollingFrame", L, {
                    Position = UDim2.fromOffset(14, 152),
                    Size = UDim2.new(1, -24, 1, -214),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ScrollBarThickness = 5,
                    ScrollBarImageColor3 = theme.muted,
                    CanvasSize = UDim2.new(),
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                })
                R("UIGridLayout", I.grid, {
                    CellSize = UDim2.new(0.5, -4, 0, 56),
                    CellPadding = UDim2.fromOffset(8, 8),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                })
                R("UIPadding", I.grid, {
                    PaddingTop = UDim.new(0, 1),
                    PaddingLeft = UDim.new(0, 1),
                    PaddingRight = UDim.new(0, 7),
                    PaddingBottom = UDim.new(0, 4),
                })
                I.empty = M(L, "Tidak ada item cocok", 12, true)
                I.empty.Position, I.empty.Size = UDim2.fromOffset(14, 196), UDim2.new(1, -28, 0, 24)
                I.empty.TextXAlignment, I.empty.Font, I.empty.Visible =
                    Enum.TextXAlignment.Center, uiResources.regular, false
                local m = h(L, UDim2.new(1, 0, 0, 1), UDim2.new(0, 0, 1, -53), theme.border)
                local o = h(L, UDim2.new(0.5, -18, 0, 28), UDim2.new(0, 14, 1, -40))
                R("UIListLayout", o, {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 6),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                })
                I.clearBtn = uiResources.button(o, "Kosongkan", uiResources.icons.trash)
                I.clearBtn.LayoutOrder = 1
                I.copyBtn = uiResources.button(o, "Salin")
                I.copyBtn.LayoutOrder, I.copyBtn.Visible = 2, false
                local g = h(L, UDim2.new(0.5, -18, 0, 28), UDim2.new(0.5, 4, 1, -40))
                R("UIListLayout", g, {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 8),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                })
                local N = uiResources.button(g, "Batal")
                N.LayoutOrder = 1
                local x
                I.saveBtn, x = uiResources.button(g, "Simpan", nil, true)
                I.saveBtn.LayoutOrder, I.saveBtn.BackgroundColor3, I.saveBtn.TextColor3, x.Color =
                    2, theme.accent, uiResources.dark, theme.accent
                window:Literal(I.saveBtn)
                I.panel = L
                function I.arrange()
                    local c = uiResources.layout
                    local k = math.min(470, math.max(368, (c.width or 860) - 20))
                    local z = math.min(480, math.max(364, (c.height or 560) - 20))
                    I.dims[1], I.dims[2] = k, z
                    local n = c.present
                    n(L, { Size = UDim2.fromOffset(k, z), BackgroundColor3 = theme.base })
                    n(y, { Visible = false })
                    n(E, { Visible = false })
                    n(I.icon, { Position = UDim2.fromOffset(18, 26), Size = UDim2.fromOffset(20, 20) })
                    n(I.title, {
                        TextSize = 19,
                        Font = i.bold,
                        Position = UDim2.fromOffset(48, 3),
                        Size = UDim2.new(1, -100, 0, 46),
                    })
                    n(p, { Position = UDim2.new(1, -46, 0, 6), Size = UDim2.fromOffset(40, 40) })
                    n(a, {
                        Size = UDim2.new(1, -36, 0, 36),
                        Position = UDim2.fromOffset(18, 62),
                        BackgroundColor3 = theme.card,
                    })
                    n(I.search, { TextSize = 15 })
                    n(e, { Position = UDim2.fromOffset(18, 106) })
                    for L, y in pairs(I.filterButtons) do
                        n(y.button, { TextSize = 14 })
                    end
                    n(I.grid, {
                        Position = UDim2.fromOffset(12, 142),
                        Size = UDim2.new(1, -20, 1, -260),
                        ScrollBarThickness = 4,
                    })
                    n(
                        I.grid:FindFirstChildOfClass("UIGridLayout"),
                        { CellSize = UDim2.new(1, 0, 0, 52), CellPadding = UDim2.fromOffset(0, 2) }
                    )
                    n(I.meta, {
                        Position = UDim2.new(0, 18, 1, -105),
                        Size = UDim2.new(1, -145, 0, 27),
                        TextSize = 14,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        TextColor3 = theme.muted,
                    })
                    n(o, { Position = UDim2.new(1, -119, 1, -106), Size = UDim2.fromOffset(105, 28) })
                    n(m, { Position = UDim2.new(0, 0, 1, -60) })
                    n(g, { Position = UDim2.new(0, 16, 1, -47), Size = UDim2.new(1, -32, 0, 34) })
                    n(I.copyBtn, {
                        Parent = g,
                        LayoutOrder = 0,
                        TextSize = 14,
                        Size = UDim2.fromOffset(98, 34),
                        AutomaticSize = Enum.AutomaticSize.None,
                    })
                    n(N, {
                        TextSize = 15,
                        Font = i.bold,
                        Size = UDim2.fromOffset(76, 34),
                        AutomaticSize = Enum.AutomaticSize.None,
                    })
                    n(I.clearBtn, { TextSize = 14, TextColor3 = theme.accent, BackgroundTransparency = 1 })
                    n(I.saveBtn, {
                        TextSize = 15,
                        Font = i.bold,
                        BackgroundColor3 = uiResources.leaf,
                        TextColor3 = uiResources.ink,
                        Size = UDim2.fromOffset(130, 34),
                        AutomaticSize = Enum.AutomaticSize.None,
                    })
                    n(x, { Color = uiResources.leafEdge })
                end
                function I.close()
                    I.shade.Visible = false
                    if t == I.close then
                        t = nil
                    end
                end
                function I.selectedList()
                    local L = {}
                    for y, I in pairs(I.draft) do
                        if I then
                            table.insert(L, y)
                        end
                    end
                    table.sort(L)
                    return L
                end
                function I.paintStatus()
                    local L = 0
                    for f, X in pairs(I.draft) do
                        if X then
                            L += 1
                        end
                    end
                    I.saveBtn.Text = language == "en" and "Save selection" or "Simpan pilihan"
                    local E = I.lastShown or 0
                    local p = I.lastTotal or E
                    if I.lastCapped then
                        I.meta.Text = language == "en"
                                and string.format(
                                    "Showing %d of %d matches · type more · %d selected",
                                    E,
                                    p,
                                    L
                                )
                            or string.format(
                                "Menampilkan %d dari %d hasil · ketik lagi · %d dipilih",
                                E,
                                p,
                                L
                            )
                    elseif I.lastHint then
                        I.meta.Text = language == "en"
                                and string.format("%d items · %d selected · type name/ID to search all", E, L)
                            or string.format(
                                "%d item · %d dipilih · ketik nama/ID untuk cari semua item",
                                E,
                                L
                            )
                    else
                        I.meta.Text = language == "en"
                                and string.format("%d items · %d selected · tap cards to toggle", E, L)
                            or string.format("%d item · %d dipilih · klik kartu untuk pilih/batal", E, L)
                    end
                    if (not I.lastCapped and not I.lastHint) then
                        I.meta.Text = string.format(
                            language == "en" and "%d/%d selected" or "%d/%d terpilih",
                            L,
                            I.spec.maxItems or 100
                        )
                    end
                    for L, y in pairs(I.filterButtons) do
                        local E = I.filter == L
                        y.button.BackgroundColor3 = E and theme.selected or theme.track
                        y.edge.Color = E and theme.accent or theme.border
                        y.button.Font = E and i.bold or i.body
                    end
                end
                function I.render()
                    local L = I.spec
                    if not L then
                        return
                    end
                    for L, y in ipairs(I.cards) do
                        y.link:Disconnect()
                        y.button:Destroy()
                    end
                    table.clear(I.cards)
                    local y = L.query(I.search.Text or "", I.filter, I.draft) or {}
                    local E = y.entries or {}
                    for y, E in ipairs(E) do
                        local p = R("TextButton", I.grid, {
                            Text = "",
                            AutoButtonColor = false,
                            BorderSizePixel = 0,
                            BackgroundColor3 = theme.card,
                            LayoutOrder = y,
                        })
                        Z(p, 10)
                        local k = F(p)
                        R("UIPadding", p, { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) })
                        local z = uiResources.slot(p, { icon = L.icon or uiResources.icons.box })
                        uiResources.sprite(z, E.sprite == nil and E.value or E.sprite)
                        local a = E.sub
                        local e = M(p, E.name or tostring(E.value), 16)
                        e.Position, e.Size, e.TextTruncate =
                            UDim2.fromOffset(40, a and 7 or 17),
                            UDim2.new(1, -64, 0, 18),
                            Enum.TextTruncate.AtEnd
                        window:Literal(e)
                        if a then
                            local L = M(p, a, 14, true)
                            L.Position, L.Size, L.Font, L.TextTruncate =
                                UDim2.fromOffset(40, 26),
                                UDim2.new(1, -64, 0, 19),
                                uiResources.regular,
                                Enum.TextTruncate.AtEnd
                            window:Literal(L)
                        end
                        local m = uiResources.icon(p, uiResources.icons.check, 16, theme.accent)
                        m.AnchorPoint, m.Position = Vector2.new(1, 0.5), UDim2.new(1, 0, 0.5, 0)
                        local function o()
                            local L = I.draft[E.value] == true
                            p.BackgroundColor3 = L and theme.selected or theme.card
                            k.Color = L and theme.accent or theme.border
                            e.Font = i.bold
                            k.Enabled = false
                            p.BackgroundTransparency = L and 0 or 1
                            e.TextColor3 = L and uiResources.leaf or theme.text
                            m.Visible = L
                        end
                        o()
                        local g = p.Activated:Connect(function()
                            if I.draft[E.value] then
                                I.draft[E.value] = nil
                            else
                                local y = L.maxItems or 100
                                local p = 0
                                for L, f in pairs(I.draft) do
                                    if f then
                                        p += 1
                                    end
                                end
                                if p >= y then
                                    window:Notify(string.format("Maksimal %d item terpilih", y))
                                    return
                                end
                                I.draft[E.value] = true
                            end
                            o()
                            I.paintStatus()
                        end)
                        table.insert(I.cards, { button = p, link = g })
                    end
                    local k = #E * 54 + 3
                    I.grid.CanvasSize = UDim2.fromOffset(0, k)
                    I.grid.CanvasPosition = Vector2.new()
                    I.empty.Visible = #E == 0
                    I.lastShown = #E
                    I.lastTotal = y.total or #E
                    I.lastCapped = y.capped == true
                    I.lastHint = y.hintAll == true
                    I.paintStatus()
                end
                Q(I.shade.Activated, I.close)
                Q(p.Activated, I.close)
                Q(N.Activated, I.close)
                Q(I.clearBtn.Activated, function()
                    table.clear(I.draft)
                    I.render()
                end)
                Q(I.copyBtn.Activated, function()
                    local L = I.spec
                    if L and type(L.onCopy) == "function" then
                        local y = L.onCopy()
                        if type(y) == "table" then
                            table.clear(I.draft)
                            for L, y in ipairs(y) do
                                I.draft[y] = true
                            end
                            I.render()
                        end
                    end
                end)
                Q(I.saveBtn.Activated, function()
                    local L, y = I.spec, I.selectedList()
                    I.close()
                    if L and type(L.onSave) == "function" then
                        L.onSave(y)
                    end
                end)
                Q(I.search:GetPropertyChangedSignal("Text"), function()
                    if I.shade.Visible and I.render then
                        I.render()
                    end
                end)
            end
            I.spec = y
            table.clear(I.draft)
            for L, y in ipairs(y.selected or {}) do
                I.draft[y] = true
            end
            I.filter = y.defaultFilter or "all"
            I.title.Text = y.title or "Pilih item recycle"
            uiResources.setIcon(I.icon, y.icon or uiResources.icons.recycle)
            I.search.PlaceholderText = y.placeholder or "Cari nama atau ID item..."
            I.search.Text = ""
            if y.copyLabel and type(y.onCopy) == "function" then
                I.copyBtn.Text = y.copyLabel
                I.copyBtn.Visible = true
            else
                I.copyBtn.Visible = false
            end
            I.arrange()
            uiResources.layout.fitDialogs()
            I.render()
            I.shade.Visible = true
            I.panel.Position = UDim2.new(0.5, 0, 0.5, 12)
            H(I.panel, { Position = UDim2.fromScale(0.5, 0.5) }, 0.2)
            t = I.close
            return I
        end
        function window.Dropdown(L, y, I, E, p, c, k)
            local z, a = QE(c)
            if k == "storage" then
                a = ZE(c)
            elseif k then
                a = k
            end
            local n = { Value = E, itemSprites = uiResources.itemDrops[y] == true, pairItems = y == "Pilih Block / Seed" }
            local e, m, o = {}, {}, {}
            do
                a.Visible = true
                local L, k = uiResources.dropIcons[y], uiResources.segments[y]
                local z = uiResources.dropNames[y] or y
                local e = 30
                local o = uiResources.row(a, e)
                n.row = o
                if c == "Auto Rotasi" or c == "Auto PnB" then
                    local L = uiResources.layout.controls
                    L[c] = L[c] or {}
                    L[c][y] = n
                end
                local g = not k and uiResources.tap(o) or nil
                local N = L and uiResources.slot(o, { icon = L }) or nil
                if n.pairItems then
                    N.seed = uiResources.slot(o, { icon = uiResources.icons.sprout })
                    N.seed.slot.Visible = false
                end
                function n.available(id)
                    for _, option in ipairs(m) do
                        if option.value == id then return true end
                    end
                    return false
                end
                function n.refreshStock()
                    if not n.OnOpen or pcall(n.OnOpen) then return true end
                    n:Refresh({}, nil)
                    window:Notify("Gagal membaca isi tas.")
                    return false
                end
                local function t()
                    if n.itemSprites then
                        if not n.refreshStock() then return end
                    elseif n.OnOpen then
                        pcall(n.OnOpen)
                    end
                    Y(n, z, m, L)
                end
                local x, W
                if k then
                    local L = {}
                    for y, I in ipairs(k) do
                        L[y] = {
                            I[2],
                            function()
                                if n.Value ~= I[1] then
                                    n:Set(I[1])
                                end
                            end,
                        }
                    end
                    x, W = uiResources.actions(o, L)
                    for L, y in ipairs(k) do
                        if y[3] then
                            local I = #y[3] * 6 + 10
                            local E = M(x[L], y[3], 9)
                            E.AnchorPoint, E.Position, E.Size =
                                Vector2.new(0, 0.5), UDim2.new(1, 4, 0.5, 0), UDim2.fromOffset(I, 16)
                            E.Font, E.TextColor3, E.TextXAlignment =
                                i.bold, theme.text, Enum.TextXAlignment.Center
                            E.BackgroundTransparency, E.BackgroundColor3 = 0, theme.track
                            Z(E, 4)
                            uiResources.pads[x[L]].PaddingRight = UDim.new(0, (11 + I) + 6)
                            x[L].AutomaticSize = Enum.AutomaticSize.None
                            x[L].Size = UDim2.fromOffset((uiResources.width(y[2]) + I) + 6, 26)
                            W += I + 6
                        end
                    end
                else
                    x, W = uiResources.actions(o, { { "Ganti", t, uiResources.icons.replace } })
                end
                local s, b = uiResources.text(o, L and 40 or 0, W, z, "", nil, e)
                local K = uiResources.remember(a, y, o, {
                    kind = "picker",
                    caption = b,
                    value = s,
                    actions = x[1].Parent,
                    tap = g,
                    control = n,
                    slot = N,
                    open = t,
                })
                table.insert(uiResources.layout.fields, K)
                function n.Set(L, I, E)
                    L.Value = I
                    local empty = L.itemSprites and "Tidak ada di tas" or "Belum ada pilihan"
                    s.Text, s.TextColor3 = #m == 0 and empty or "Pilih...", theme.muted
                    if N then
                        N.badge.Visible = false
                    end
                    local c
                    for _, E in ipairs(m) do
                        if E.value == I then
                            c = E
                            local label, p = string.match(E.label, "^(.-) · (%d+)$")
                            s.Text, s.TextColor3 = (N and (E.name or label)) or E.label, theme.text
                            if uiResources.layout.mounted and y == "Mulai dari" then
                                s.Text = ({ bottom = "Bawah", top = "Atas" })[I] or s.Text
                            end
                            if n.pairItems then p = E.sub end
                            if N and p then
                                N.badge.Text, N.badge.Visible = p, true
                            end
                            break
                        end
                    end
                    if N then
                        if N.seed then
                            local seed = c and c.seedSprite
                            N.seed.slot.Visible = seed ~= nil
                            uiResources.setIcon(N.glyph, c and c.seedOnly and uiResources.icons.sprout or N.icon)
                            uiResources.sprite(N.seed, seed)
                            if K.reserveCount then K.reserveCount() end
                        end
                        uiResources.sprite(N, uiResources.optionSprite(L, c, I))
                    end
                    if k then
                        for L, y in ipairs(k) do
                            local E = y[1] == I
                            x[L].BackgroundColor3, uiResources.edges[x[L]].Color =
                                E and theme.selected or theme.track, E and theme.accent or theme.border
                        end
                    end
                    if L.onSelection then L.onSelection(I) end
                    if E ~= false then
                        p(I)
                    end
                end
                function n.Refresh(L, y, I)
                    m = y
                    L.optionCount = #m
                    if L.itemSprites and not L.available(I) then I = nil end
                    L:Set(I, false)
                    if L.onRefresh then
                        L.onRefresh()
                    end
                end
                if g then
                    Q(g.Activated, t)
                end
                n.Open = t
                n.Label = b or s
                n:Refresh(I, E)
                return n
            end
        end

        do
            local y = uiResources.layout
            local I, E = rgb(0, 0, 0), rgb(8, 8, 8)
            local p = theme
            local function styleControls()
                for y, I in ipairs(l:GetDescendants()) do
                    if I:IsA("GuiObject") then
                        if I.Name == "IndentGuide" then
                            uiResources.styleGuide(I, true)
                        end
                        if uiResources.edges[I] then
                            I.AutoButtonColor = false
                            if I.Name == "RowAction" then
                                I.TextSize, I.Font = 14, i.bold
                            end
                            if I.BackgroundColor3 == theme.track then
                                I.BackgroundColor3 = uiResources.raised
                            end
                            if uiResources.commands[I] then
                                uiResources.command(I, uiResources.commands[I])
                            end
                        end
                    elseif I:IsA("UIStroke") then
                        if (uiResources.edges[I.Parent] == I and I.Color == theme.border) then
                            I.Color = uiResources.lip
                        end
                    end
                end
            end
            local function o(L, I)
                for f, X in pairs(I) do
                    L[f] = X
                end
            end
            y.present = o
            local function N(L)
                table.insert(y.extra, L)
                return L
            end
            local function t(L, y, I, E, p)
                local c = N(P(L, y))
                c.BackgroundTransparency, c.Position, c.Size =
                    1, UDim2.new(1, I, 0, 10), UDim2.fromOffset(E, 36)
                c.TextSize, c.Font = 15, i.bold
                Q(c.Activated, p)
                return c
            end
            -- Existing entry points still pass a saved style. Nexora has one layout.
            -- Compatibility entry point for older callers. Only one layout is shipped.
            function window.SetLayout(L, I)
                if y.mounted then LE() end
            end
            function window.IsR3(L)
                return true
            end
            function window.Appearance(I, E)
                y.appearance = I:Card("Tampilan", "Misc", "left")
                y.appearance.LayoutOrder = 12
            end
            function window.BindDashboard(L, I)
                y.dashboard = I
                I.start = y.startActivity
                local players = game:GetService("Players")
                local player = players.LocalPlayer
                local frames, sampledAt, nextXP = 0, os.clock(), 0
                -- Subscribe to active numeric fields. Coalesce changes until the
                -- next frame so level, XP and target are read together.
                local listeners, used = {}, {}
                local function invalidate()
                    nextXP = 0
                end
                local function watch(signal)
                    used[signal] = true
                    if not listeners[signal] then listeners[signal] = signal:Connect(invalidate) end
                end
                local function disconnectUnused()
                    for signal, link in pairs(listeners) do
                        if not used[signal] then
                            link:Disconnect()
                            listeners[signal] = nil
                        end
                    end
                end
                table.insert(window.connections, {Disconnect=function()
                    table.clear(used)
                    disconnectUnused()
                end})
                local function sampleXP(now)
                    if not I.readXP or now < nextXP then return end
                    -- Plain numeric tables and replacement folders have no change signal.
                    nextXP = now + .25
                    table.clear(used)
                    local ok, level, current, target, fraction, source = pcall(I.readXP, watch)
                    disconnectUnused()
                    I.xpReadError = not ok
                    if not ok then level, current, target, fraction, source = nil, nil, nil, nil, nil end
                    if level == I.level and current == I.xp and target == I.xpTarget
                        and fraction == I.xpFraction and source == I.xpSource then return end
                    I.level, I.xp, I.xpTarget = level, current, target
                    I.xpFraction, I.xpSource = fraction, source
                    return true
                end
                sampleXP(os.clock())
                Q(game:GetService("RunService").RenderStepped, function()
                    frames += 1
                    if sampleXP(os.clock()) and y.home and y.renderXP then
                        y.renderXP(I.level, I.xp, I.xpTarget, I.xpFraction)
                    end
                end)
                -- UpdateHome is also called on resize. Keep the FPS sampling interval independent.
                function I.sample()
                    local now = os.clock()
                    local elapsed = now - sampledAt
                    if elapsed >= 1 then
                        I.fps = math.floor(frames / elapsed + 0.5)
                        frames, sampledAt = 0, now
                    end
                    sampleXP(now)
                    I.playerCount = #players:GetPlayers()
                    local name = player:GetAttribute("GameName")
                    if type(name) ~= "string" or not name:find("%S") then
                        name = player:GetAttribute("Nick")
                    end
                    I.gameName = type(name) == "string" and name:find("%S") and name or "—"
                    I.username = player.Name
                end
            end
            function window.OnLayout(L, I)
                y.worldLists = y.worldLists or {}
                table.insert(y.worldLists, I)
            end
            local function b()
                for L, f in ipairs(y.worldLists or {}) do
                    f()
                end
            end
            local function B(L, y)
                return L.frame.Parent == y.content
            end
            local function v(L, y)
                L.folded = y
                L.arrow.Rotation = y and 0 or 180
                if L.sill then
                    o(L.sill, { Visible = not y })
                end
                o(L.frame, {
                    ClipsDescendants = y,
                    AutomaticSize = y and Enum.AutomaticSize.None or Enum.AutomaticSize.Y,
                    Size = UDim2.new(1, 0, 0, y and (L.height or 36) or 0),
                })
            end
            local C = {
                ["Auto Recycle / Trash"] = true,
                ["Auto Put Block"] = true,
                ["Save seed terpisah"] = true,
                ["Template pesan"] = true,
                ["Auto Colour"] = true,
                ["Next World"] = true,
                ["HL pengecualian"] = true,
                ["Posisi menetap"] = true,
                ["Batas loop"] = true,
                ["Berhenti otomatis"] = true,
                ["Pemain lain"] = true,
                ["Penyimpanan akun"] = true,
                Performa = true,
                ["Webhook Discord"] = true,
                ["Pengaturan PnB"] = true,
            }
            local function U()
                for L, I in pairs(y.rows) do
                    for L, I in pairs(I) do
                        if I.kind == "toggle" and I.note then
                            local L = y.advanced or I.title == "Door to door"
                            o(I.row, { Size = UDim2.new(1, 0, 0, L and 53 or 43) })
                            o(I.note, {
                                Visible = L,
                                Position = UDim2.fromOffset(0, 20),
                                Size = UDim2.new(1, -52, 0, 32),
                                TextWrapped = true,
                                TextYAlignment = Enum.TextYAlignment.Top,
                                TextSize = 14,
                                TextColor3 = theme.muted,
                            })
                            o(I.caption, { Size = UDim2.new(1, -52, L and 0 or 1, L and 18 or 0) })
                        end
                    end
                end
                for L, I in ipairs(y.groups) do
                    local E = C[I.text]
                        or (
                            B(I, eE["Auto Rotasi"])
                            and (
                                I.text == "Auto Buy Pack"
                                or I.text == "Rotasi farm"
                                or I.text == "Penyimpanan"
                            )
                        )
                    if I.optional ~= nil then
                        E = I.optional
                    end
                    v(I, not y.advanced and E == true)
                end
            end
            local function d(L)
                L.height = 40
                o(L.head, { Size = UDim2.new(1, 0, 0, L.height), BackgroundColor3 = rgb(8, 8, 8) })
                o(L.heading, {
                    TextColor3 = p.text,
                    TextSize = 16,
                    Font = i.bold,
                    Size = UDim2.new(1, -78, 1, 0),
                    TextTruncate = Enum.TextTruncate.AtEnd,
                })
                for y, I in ipairs(L.head:GetChildren()) do
                    if I:IsA("ImageLabel") then
                        o(I, { ImageColor3 = p.accent })
                    elseif I:IsA("Frame") then
                        L.sill = I
                        o(I, { BackgroundColor3 = rgb(8, 8, 8) })
                    elseif I:IsA("TextLabel") and (I ~= L.heading and I ~= L.arrow) then
                        o(I, {
                            Position = UDim2.new(1, -39, 0, 0),
                            Size = UDim2.new(0, 175, 1, 0),
                            TextTruncate = Enum.TextTruncate.AtEnd,
                        })
                    end
                end
                if not L.arrow then
                    local I = N(P(L.head, ""))
                    I.Name, I.BackgroundTransparency, I.Size, I.ZIndex = "Fold", 1, UDim2.fromScale(1, 1), 2
                    L.arrow = A(I, -14)
                    Q(I.Activated, function()
                        v(L, not L.folded)
                        y.updateHeader()
                    end)
                end
            end
            local function fitHeading(group)
                local head, title = group.head, group.heading
                local note = head:FindFirstChild("NexoraNote") or head:FindFirstChild("HeaderNote")
                if not note then
                    for _, child in ipairs(head:GetChildren()) do
                        if child:IsA("TextLabel") and child ~= title and child.Visible then note = child break end
                    end
                end
                local function arrange()
                    local width = head.AbsoluteSize.X / math.max(O.Scale, .1)
                    if width <= 0 then width = y.mobile and 344 or 630 end
                    local small = width < 440
                    title.TextSize, title.Font = small and 15 or 16, Enum.Font.BuilderSansExtraBold
                    local split, reserve = false, 0
                    if note then
                        note.TextSize, note.TextTruncate = small and 13 or 14, Enum.TextTruncate.AtEnd
                        if note.Visible and note.Text ~= "" then
                            reserve = math.min(math.ceil(uiResources.measure(note).X)+14, math.floor(width*.52))
                            split = uiResources.measure(title).X+reserve+82 > width
                        end
                        note.AnchorPoint = Vector2.new(1, 0)
                        note.Position = split and UDim2.new(1,-38,0,26) or UDim2.new(1,-40,0,0)
                        note.Size = split and UDim2.new(1,-80,0,20) or UDim2.new(0,math.max(0,reserve-10),1,0)
                        note.TextXAlignment = split and Enum.TextXAlignment.Left or Enum.TextXAlignment.Right
                    end
                    group.height = split and 54 or 40
                    head.Size = UDim2.new(1,0,0,group.height)
                    title.Position = UDim2.fromOffset(42, split and 6 or 0)
                    title.Size = split and UDim2.new(1,-82,0,21) or UDim2.new(1,-82-reserve,1,0)
                    local icon = head:FindFirstChild("Icon")
                    if icon then
                        icon.Size, icon.Position = UDim2.fromOffset(18,18), UDim2.new(0,14,.5,0)
                    end
                    if group.folded then group.frame.Size = head.Size end
                end
                Q(head:GetPropertyChangedSignal("AbsoluteSize"), arrange)
                Q(title:GetPropertyChangedSignal("Text"), arrange)
                if note then
                    Q(note:GetPropertyChangedSignal("Text"), arrange)
                    Q(note:GetPropertyChangedSignal("Visible"), arrange)
                end
                arrange()
            end
            local function S()
                for L, y in ipairs(y.groups) do
                    if B(y, eE[window.activeTab]) and (y.frame.Visible and y.folded) then
                        return true
                    end
                end
                return false
            end
            function y.updateHeader()
                local L = window.activeTab == "Dashboard"
                if y.languageLast ~= language then
                    y.languageLast = language
                    if y.messageSync then
                        y.messageSync()
                    end
                    for L, y in pairs(y.rows) do
                        for L, y in pairs(y) do
                            if y.refreshUnit then
                                y.refreshUnit()
                            end
                            if y.sync then
                                y.sync()
                            end
                        end
                    end
                end
                y.expand.Visible, y.language.Visible = not L, true
                if y.placePreferences then y.placePreferences() end
                if EE then
                    EE.Visible = L or uiResources.howto[window.activeTab] ~= nil
                end
                y.expand.Text = S() and "Buka semua" or "Ringkas"
                y.language.Text = language:upper()
            end
            local function D(L, y, I, E, p, c, k, z, a)
                local n = M(L, y, k + 2)
                n.Position, n.Size = UDim2.fromOffset(I, E), UDim2.new(p <= 0 and 1 or 0, p, 0, c)
                n.Font, n.TextColor3, n.TextTruncate = a or i.body, z or theme.text, Enum.TextTruncate.AtEnd
                return n
            end
            local function j(L, y, I, E, p, c)
                local k = h(L, UDim2.new(E <= 0 and 1 or 0, E, 0, p), UDim2.fromOffset(y, I), c)
                Z(k, 11)
                F(k)
                return k
            end
            local function H(L, y, I, E, p, c)
                local k = uiResources.icon(L, uiResources.icons[y], I, c or theme.muted)
                k.Position = UDim2.fromOffset(E, p)
                return k
            end
            local function mE(L, y, I)
                L.AnchorPoint, L.Position = Vector2.new(1, 0), UDim2.new(1, -y, 0, I)
                return L
            end
            local function oE()
                y.close = t(fE, "", -47, 34, function()
                    if y.unload then
                        y.unload()
                    end
                end)
                uiResources.centerIcon(y.close, uiResources.icons.x, 18)
                y.language = t(fE, "", -194, 42, function()
                    local L = language == "en" and "id" or "en"
                    if y.dashboard then
                        y.dashboard.language:Set(L)
                    else
                        window:SetLanguage(L)
                    end
                    y.updateHeader()
                end)
                y.expand = t(fE, "", -306, 108, function()
                    local L = not S()
                    for y, I in ipairs(y.groups) do
                        if B(I, eE[window.activeTab]) then
                            v(I, L)
                        end
                    end
                    y.updateHeader()
                end)
                y.expandIcon = uiResources.centerIcon(y.expand, uiResources.icons.unfold, 16)
                y.expandPad = R("UIPadding", y.expand, {})
                y.language.Size = UDim2.fromOffset(49, 36)
                y.langRule = N(h(fE, UDim2.fromOffset(1, 19), UDim2.new(1, -144, 0, 18), theme.border))
                R("UIPadding", y.language, { PaddingLeft = UDim.new(0, 16) })
                local globe = uiResources.icon(y.language, uiResources.icons.globe, 16)
                globe.Position = UDim2.fromOffset(-16, 10)
            end
            local function gE()
                o(fE, { Size = UDim2.new(1, 0, 0, 56), BackgroundColor3 = I, ZIndex = 8 })
                o(y.rule, { Position = UDim2.fromOffset(0, 55), ZIndex = 9 })
                o(y.logo, { Position = UDim2.fromOffset(16, 14) })
                o(XE, {
                    Text = "Nexora",
                    Position = UDim2.fromOffset(52, 0),
                    Size = UDim2.fromOffset(88, 56),
                    Font = Enum.Font.BuilderSansExtraBold,
                    TextSize = 23,
                })
                o(GE, { Position = UDim2.fromOffset(141, 2), TextSize = 13 })
                o(IE, { Position = UDim2.new(1, -87, 0, 13), BackgroundTransparency = 1 })
                o(EE, { Position = UDim2.new(1, -129, 0, 13), BackgroundTransparency = 1 })
                o(y.bottom, { Visible = false })
                if y.exit then
                    o(y.exit, { Visible = false })
                end
                if y.appearance and y.dashboard and y.dashboard.language then
                    local row = y.dashboard.language.row
                    o(row, { Parent = y.appearance, LayoutOrder = 1, Visible = true })
                end
            end
            do
                local I = type(uiOptions.hudState) == "table" and uiOptions.hudState or {}
                local function E(L)
                    return type(L) == "number" and (L >= 0 and (L <= 1 and L)) or 0.5
                end
                y.hudState = {
                    x = E(I.x),
                    y = E(I.y),
                    minimized = I.minimized == true,
                    folded = I.folded == true,
                    lastActivity = type(I.lastActivity) == "string" and I.lastActivity or nil,
                }
                if type(I.censorNames) == "boolean" then
                    y.hudState.censorNames = I.censorNames
                end
                function y.saveHud()
                    if not y.mounted or not y.hud then
                        return
                    end
                    local I = y.hudState
                    I.minimized, I.folded = KE.Visible, not y.hud.Visible
                    if uiOptions.save then
                        uiOptions.save("MiniHudState", table.clone(I))
                    end
                end
            end
            -- Resolve only registered UI controls. Saved JSON never supplies a callback.
            function y.activityControl(key)
                local owner = (key == "harvest" or key == "both") and "plant" or key == "put" and "kerja" or key
                local tab = NE[owner]
                local page = tab and eE[tab]
                if not page or page.locked then return nil end
                local controls = y.activityControls
                if key == "put" then return controls["Auto Put Block"], owner end
                if key == "harvest" then return controls["Auto Harvest"], owner end
                if owner == "plant" then return controls["Auto Plant"], owner end
                local box = page.box
                return controls[tab] or box.primaryToggle or (#box.starts == 1 and box.starts[1] or nil), owner
            end
            function y.rememberActivity(owner)
                local key = owner
                local controls = y.activityControls
                if owner == "plant" then
                    local plant, harvest = controls["Auto Plant"], controls["Auto Harvest"]
                    if harvest and harvest.Value then
                        key = plant and plant.Value and "both" or "harvest"
                    elseif not (plant and plant.Value) then
                        return
                    end
                elseif owner == "kerja" and controls["Auto Put Block"] and controls["Auto Put Block"].Value then
                    key = "put"
                end
                if y.hudState.lastActivity ~= key and y.activityControl(key) then
                    y.hudState.lastActivity = key
                    y.saveHud()
                end
            end
            function y.lastActivity()
                local key = y.hudState.lastActivity
                local control, owner = y.activityControl(key)
                if not control then
                    key = uiOptions.rotationLocked and "autofarm" or "rotation"
                    control, owner = y.activityControl(key)
                end
                return key, owner, control
            end
            function y.startActivity()
                if y.starting or y.kind == "run" or y.kind == "wait" then return end
                local key, owner, control = y.lastActivity()
                if not control or not window.alive then return end
                y.starting = true
                local ok, err = pcall(function()
                    control:Set(true)
                    if key == "both" and control.Value then
                        local harvest = y.activityControls["Auto Harvest"]
                        if harvest and not harvest.Value then harvest:Set(true) end
                    end
                    if owner == "plant" and window.OnPlantStart then window.OnPlantStart() end
                end)
                if not ok then window:Notify(tostring(err), owner) end
                task.delay(0.5, function() y.starting = false end)
            end
            -- The HUD is anchored by the saved fraction of available drag space.
            -- Recompute the space when switching between folded, idle and running.
            local function tE(dragging)
                if not y.mounted or not y.hud then return end
                local viewport, bounds = u.ViewportSize, l.AbsoluteSize
                local width = bounds.X > 100 and math.min(bounds.X, viewport.X) or viewport.X
                local height = bounds.Y > 100 and math.min(bounds.Y, viewport.Y) or viewport.Y
                local cardHeight = not y.hud.Visible and 68 or y.hudLive and 283 or 198
                local scale = math.min(y.maxZoom(viewport), width / 344, height / 283)
                y.hudScale.Scale = scale
                KE.Size = UDim2.fromOffset(344, cardHeight)
                local saved = y.hudState
                local w, h = 344 * scale, cardHeight * scale
                if dragging then
                    local pos = KE.Position
                    if width > w then
                        saved.x = math.clamp((width * pos.X.Scale + pos.X.Offset) / (width - w), 0, 1)
                    end
                    if height > h then
                        saved.y = math.clamp((height * pos.Y.Scale + pos.Y.Offset) / (height - h), 0, 1)
                    end
                end
                KE.Position = UDim2.new(saved.x, -saved.x * w, saved.y, -saved.y * h)
            end
            local function xE()
                local white, tile = rgb(255,255,255), rgb(18,18,18)
                if y.hud then return end
                KE.BackgroundColor3, KE.AutoButtonColor = theme.base, false
                for _, child in ipairs(KE:GetChildren()) do
                    if child:IsA("UICorner") then child.CornerRadius = UDim.new(0,18)
                    elseif child:IsA("UIStroke") then child.Enabled = false end
                end
                y.hudScale = R("UIScale", KE, { Scale = 1 })
                y.hud = h(KE, UDim2.new(1,0,1,-65), UDim2.fromOffset(0,65))
                y.hud.Name, y.hud.Visible = "HudDetails", not y.hudState.folded
                FE.constrain, FE.onDrop = function() tE(true) end, y.saveHud

                local mark = h(KE, UDim2.fromOffset(34,34), UDim2.fromOffset(18,17), tile)
                mark.Name = "NexoraMark"
                Z(mark, 9)
                local letter = D(mark, "N", 0,0,34,34,14,white,i.bold)
                letter.TextXAlignment = Enum.TextXAlignment.Center
                BE.Name, BE.Position, BE.Size = "HudBrand", UDim2.fromOffset(63,17), UDim2.fromOffset(71,34)
                BE.Font, BE.TextColor3 = Enum.Font.BuilderSansExtraBold, white
                wE.Name, wE.Position = "HudDot", UDim2.fromOffset(136,34)
                y.running = window:Literal(D(KE,"",150,17,96,34,10,white,i.bold))
                y.running.Name = "HudStatus"

                local function open() window:SetVisible(true) end
                local fold = t(KE, "", 0, 36, function()
                    y.hud.Visible = not y.hud.Visible
                    y.foldLine.Visible = not y.hud.Visible
                    tE()
                    y.saveHud()
                end)
                fold.Name, fold.Position = "HudFold", UDim2.fromOffset(252,16)
                h(fold, UDim2.fromOffset(11,2), UDim2.fromOffset(12,17), white)
                y.foldLine = h(fold, UDim2.fromOffset(2,11), UDim2.fromOffset(17,12), white)
                y.foldLine.Visible = not y.hud.Visible
                local expand = t(KE, "", 0, 36, open)
                expand.Name, expand.Position = "HudExpand", UDim2.fromOffset(292,16)
                uiResources.centerIcon(expand, uiResources.icons.expand, 16, white)

                y.hudSession = h(y.hud, UDim2.fromOffset(308,77), UDim2.fromOffset(18,0))
                y.hudSession.Name = "HudSession"
                y.hudTitle = window:Literal(D(y.hudSession,"",0,0,308,21,13,white,i.bold))
                y.hudTitle.Name = "HudActivity"
                y.hudHint = window:Literal(D(y.hudSession,"",0,23,308,18,10,theme.muted))
                y.hudHint.Name = "HudContext"
                y.hudTrack = h(y.hudSession, UDim2.fromOffset(272,6), UDim2.fromOffset(0,60), rgb(34,34,34))
                y.hudTrack.Name = "HudTrack"
                Z(y.hudTrack, 3)
                y.hudFill = h(y.hudTrack, UDim2.fromScale(0,1))
                y.hudFill.Name, y.hudFill.BackgroundTransparency = "HudFill", 0
                Z(y.hudFill, 3)
                y.hudPercent = D(y.hudSession,"",273,53,35,20,10,white,i.bold)
                y.hudPercent.Name, y.hudPercent.TextXAlignment = "HudPercent", Enum.TextXAlignment.Right
                y.hudNote = window:Literal(D(y.hudSession,"",0,50,308,20,10,theme.muted))
                y.hudNote.Name = "HudNote"

                y.hudStats = h(y.hud, UDim2.fromOffset(308,55))
                y.hudStats.Name = "HudStats"
                y.hudCells = {}
                for index = 1, 3 do
                    local cell = h(y.hudStats, UDim2.fromOffset(97,55), UDim2.fromOffset((index-1)*105,0), tile)
                    cell.Name = "HudStat" .. index
                    Z(cell, 10)
                    local caption = D(cell, "", 10,8,77,16,10,theme.muted)
                    local value = window:Literal(D(cell,"",10,26,77,20,12,white,i.bold))
                    caption.Name, value.Name = "Caption", "Value"
                    value.TextScaled, value.TextWrapped = true, false
                    R("UITextSizeConstraint", value, { MinTextSize=10, MaxTextSize=14 })
                    y.hudCells[index] = { caption=caption, value=value }
                end
                y.hudOpen = t(y.hud, "Buka menu", 0, 150, open)
                y.hudStop = t(y.hud, "Stop", 0, 150, function()
                    if y.hudLive and y.dashboard and y.dashboard.stop then y.dashboard.stop() end
                end)
                y.hudOpen.Name, y.hudStop.Name = "HudOpen", "HudStop"
                for _, button in ipairs({ y.hudOpen, y.hudStop }) do
                    button.BackgroundTransparency, button.TextSize, button.Font = 0, 14, i.body
                    button:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(0,11)
                end
                y.hudEdge = F(y.hudOpen, rgb(60,60,60))
                y.hudStop.BackgroundColor3, y.hudStop.TextColor3 = rgb(220,0,0), white
                y.hudStop.Position, y.hudStop.Size = UDim2.fromOffset(176,152), UDim2.fromOffset(150,48)
                R("UIPadding", y.hudStop, {PaddingLeft=UDim.new(0,16)})
                h(y.hudStop, UDim2.fromOffset(10,10), UDim2.new(.5,-31,.5,-5), white)
                tE()
            end
            function y.paintHud(dashboard, gems, report, ratio)
                local owner, kind = y.owner, y.kind or "off"
                if kind == "off" and y.spam and y.spam.Value then owner, kind = "spam", "run" end
                local live, en = kind == "run" or kind == "wait", language == "en"
                if y.hudLive ~= live then
                    y.hudLive = live
                    y.hudSession.Visible, y.hudStop.Visible, y.hudEdge.Enabled = live, live, live
                    y.hudStats.Position = UDim2.fromOffset(18, live and 84 or 0)
                    y.hudOpen.Position = UDim2.fromOffset(18, live and 152 or 68)
                    y.hudOpen.Size = UDim2.fromOffset(live and 150 or 308, 48)
                    y.hudOpen.BackgroundColor3 = live and theme.base or rgb(255,255,255)
                    y.hudOpen.TextColor3 = live and theme.text or theme.base
                    tE()
                end
                local tint = kind == "run" and rgb(0,224,100) or kind == "wait" and theme.warning or theme.text
                y.running.Text = live and (kind == "wait" and (en and "Waiting" or "Menunggu")
                    or (en and "Running" or "Berjalan")) or (en and "Ready" or "Siap")
                y.running.TextColor3, wE.BackgroundColor3 = tint, tint
                local function stat(index, label, value)
                    local cell = y.hudCells[index]
                    cell.caption.Text, cell.value.Text = label, tostring(value or "—")
                end
                local world = dashboard.world.Text
                stat(3, "Waktu", live and owner == y.owner and y.elapsed or dashboard.uptime.Text)
                if not live then
                    stat(1, "World", world)
                    stat(2, "Gems", gems)
                    return
                end
                local data = {}
                if dashboard.readHud then
                    local ok, result = pcall(dashboard.readHud, owner, report)
                    if ok and result then data = result end
                end
                stat(1, "Gems", gems)
                stat(2, data.label or "World", data.value or world)
                local titles = uiResources.tabTitles[NE[owner]]
                local title = titles and titles[en and 2 or 1] or "Nexora"
                local context = world
                if data.phase then
                    local phase = ({
                        harvest="Harvest", pnb="PnB", plant="Plant",
                        ["seed-take"]=en and "Take Seed" or "Ambil Seed",
                        ["seed-drop"]=en and "Store Seed" or "Simpan Seed",
                        ["pack-drop"]=en and "Store Pack" or "Simpan Pack",
                    })[data.phase] or data.phase
                    title ..= " · " .. phase
                    context = string.format("%s · World %d/%d · %s %d", world,
                        data.index or 1, data.count or 1, en and "Round" or "Putaran", data.round or 1)
                end
                y.hudTitle.Text, y.hudHint.Text = title, context
                local progress = data.ratio
                if owner == "build" or owner == "clear" then
                    local bar = owner == "build" and uiResources.buildBar or uiResources.clearBar
                    progress = bar.right.Text ~= "" and ratio or nil
                end
                y.hudTrack.Visible, y.hudPercent.Visible = progress ~= nil, progress ~= nil
                y.hudNote.Visible = progress == nil
                if progress then
                    progress = math.clamp(progress,0,1)
                    y.hudFill.Size, y.hudFill.BackgroundColor3 = UDim2.fromScale(progress,1), tint
                    y.hudPercent.Text = string.format("%d%%", math.floor(progress*100 + .5))
                else
                    y.hudNote.Text = data.cycles and ((en and "Cycles · " or "Siklus · ") .. data.cycles)
                        or (owner == "spam" and (en and "Sending messages" or "Mengirim pesan"))
                        or window:Translate(y.status or "")
                end
            end
            local function WE(L)
                local row = j(L, 0, 0, 0, 78, theme.base)
                row.Name = "SessionStats"
                y.stats, y.cells, y.metrics = {}, {}, row
                local icons = { "clock", "gem", "signal", "users", "gauge" }
                for index, label in ipairs({ "Session", "Gems", "Ping", "Pemain aktif", "FPS" }) do
                    local cell = h(row, UDim2.fromScale(0.2, 1))
                    local divider = h(cell, UDim2.new(0, 1, 1, 0), nil, theme.border)
                    divider.Name = "Divider"
                    H(cell, icons[index], 15, 12, 2, theme.text)
                    local caption = D(cell, label, 31, 0, -33, 18, 12, theme.muted)
                    caption.TextScaled = true
                    R("UITextSizeConstraint", caption, { MinTextSize = 10, MaxTextSize = 14 })
                    y.stats[index] = D(cell, "—", 12, 20, -15, 29, 19, theme.text, i.bold)
                    y.cells[index] = cell
                end
            end
            local function TE(L)
                local y = tostring(L)
                local I = language == "en" and "," or "."
                local E = ((y:reverse()):gsub("(%d%d%d)", "%1" .. I)):reverse()
                if E:sub(1, 1) == I then
                    return E:sub(2)
                end
                return E
            end
            local function rE(L)
                local I, E, p = "—", "—", nil
                if L.read then
                    local y, c, k, z = pcall(L.read)
                    if y then
                        p = z
                        if type(c) == "number" then
                            L.base = L.base or c
                            I = string.format("%+d", c - L.base)
                        end
                        if type(k) == "number" then
                            E = string.format("%.0f ms", k * 1000)
                        end
                    end
                end
                y.stats[1].Text, y.stats[2].Text, y.stats[3].Text = L.uptime.Text, I, E
                y.stats[4].Text = tostring(L.playerCount or "—")
                y.stats[5].Text = tostring(L.fps or "—")
                if
                    y.clearInfo
                    and (L.clearStock and (window.activeTab == "Clear World" or not y.clearInitialized))
                then
                    local I, E, p = pcall(L.clearStock)
                    if I and (type(E) == "number" and type(p) == "number") then
                        y.clearInfo.caption.Text = L.world.Text
                        y.clearInfo.note.Text = TE(E) .. (" Dirt · " .. (TE(p) .. " Seed"))
                        y.clearInitialized = true
                    end
                end
                local idle = not y.kind or y.kind == "off"
                local a, n = y.status or "", nil
                if not idle and p and (p.harvestTarget and (p.harvested and p.harvestTarget > 0)) then
                    n = p.harvested / p.harvestTarget
                elseif not idle and (y.owner == "build" or y.owner == "clear") then
                    local L = y.owner == "build" and uiResources.buildBar or uiResources.clearBar
                    a = L.left.Text .. ("  " .. L.right.Text)
                    n = L.fill.Size.X and L.fill.Size.X.Scale
                end
                if n and (p and (p.harvestTarget and p.harvested)) then
                    a = string.format(
                        "%s · %s / %s %s",
                        language == "en" and "Harvest" or "Panen",
                        TE(p.harvested),
                        TE(p.harvestTarget),
                        language == "en" and "trees" or "pohon"
                    )
                end
                local e = n and string.format("%.1f%%", n * 100) or ""
                -- Only show measurable progress for the feature that owns this session.
                for tab,page in pairs(eE) do
                    local box = page.box
                    if box.meter then
                        local visible = tab == y.current and y.owner ~= nil and n ~= nil and y.kind ~= "off"
                        box.meter.Visible = visible
                        if visible then
                            box.meterFill.Size = UDim2.fromScale(math.clamp(n,0,1),1)
                            box.meterFill.BackgroundColor3 = y.fill.BackgroundColor3
                            box.meterLabel.Text = language=="id" and e:gsub("%.",",") or e
                        end
                    end
                end
                y.paintHud(L, I:gsub("%d+", TE), p, n)
                -- The mini HUD has its own status. Idle dashboard cards only need real progress.
                if idle then
                    n = nil
                    if a == "Siap. Semua fitur OFF." or a == "Siap. Semua fitur dimatikan."
                        or a == "Siap" or a == "Ready" or a == "OFF" then
                        a = ""
                    end
                end
                if idle and y.current == "Auto Rotasi" and y.farmData then
                    a = string.format(
                        language == "en" and "%d of %d worlds ready" or "%d dari %d world siap",
                        y.ready or 0,
                        y.farmData.count
                    )
                    n = (y.ready or 0) / math.max(y.farmData.count, 1)
                end
                y.progressHint.Text = a
                local m = n and string.format("%.1f%%", n * 100) or ""
                y.percent.Text = language == "id" and m:gsub("%.", ",") or m
                y.fill.Parent.Visible = n ~= nil
                y.progressHint.Visible = n ~= nil or (a ~= "" and a ~= y.summary.Text and translate(a) ~= y.summary.Text)
                y.fill.Size = UDim2.fromScale(math.clamp(n or 0, 0, 1), 1)
            end
            function y.refreshHud()
                if y.mounted and y.hud and y.stats and y.dashboard then rE(y.dashboard) end
            end
            local function dashboardBanner(parent)
                local image = R("ImageLabel", parent, {
                    Name = "WinterFest", Size = UDim2.fromScale(1, 1), BorderSizePixel = 0,
                    BackgroundColor3 = rgb(24, 55, 108), ScaleType = Enum.ScaleType.Crop,
                })
                Z(image, 12)
                y.bannerImage = image
                -- Tint only the artwork. A missing cosmetic effect must never block mount.
                local ok, gradient = pcall(function()
                    return R("UIGradient", image, {
                        Color = ColorSequence.new(rgb(24, 32, 58), rgb(255, 255, 255)),
                    })
                end)
                if ok then y.bannerTint = gradient end
                -- Keep the profile usable even when local image loading is unavailable.
                task.spawn(function()
                    local ok, uri = pcall(function()
                        local asset = getcustomasset or getsynasset
                        if not asset or not writefile then return end
                        local file = "Nexora-winterfest-a868a797.jpg"
                        if not (isfile and isfile(file)) then
                            local bytes = game:HttpGet("https://raw.githubusercontent.com/maLoyInc/Sein-bro/main/assets/dashboard-winterfest-a868a797.jpg")
                            if #bytes ~= 579366 or bytes:sub(1, 2) ~= string.char(255, 216) then return end
                            writefile(file, bytes)
                        end
                        return asset(file)
                    end)
                    if ok and type(uri) == "string" and image.Parent then image.Image = uri end
                end)
            end
            local function mountExperience(parent)
                local cyan, ink = rgb(95, 228, 255), rgb(9, 16, 32)
                local ring = h(parent, UDim2.new(), nil, rgb(58, 75, 101))
                ring.Name, ring.AnchorPoint = "ExperienceRing", Vector2.new(.5,.5)
                Z(ring, 100)
                local mask = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(.499, 0),
                    NumberSequenceKeypoint.new(.501, 1), NumberSequenceKeypoint.new(1, 1),
                })
                -- Two fixed clips let the gradient sweep clockwise from 12 o'clock.
                local function half(right)
                    local clip = h(ring, UDim2.fromScale(.5,1), UDim2.fromScale(right and .5 or 0,0))
                    clip.ClipsDescendants = true
                    local disk = h(clip, UDim2.fromScale(2,1), UDim2.fromScale(right and -1 or 0,0), cyan)
                    Z(disk, 100)
                    return R("UIGradient", disk, {Transparency=mask}), clip
                end
                local first, rightClip = half(true)
                local second, leftClip = half(false)
                local center = h(ring, UDim2.new(1,-8,1,-8), UDim2.fromOffset(4,4), ink)
                Z(center, 100)
                local function chip(name, width)
                    local label = window:Literal(M(parent, "", 13))
                    label.Name, label.AnchorPoint = name, Vector2.new(.5,.5)
                    label.Size, label.ZIndex = UDim2.fromOffset(width,22), 3
                    label.Font, label.TextXAlignment = i.bold, Enum.TextXAlignment.Center
                    label.BackgroundTransparency, label.BackgroundColor3 = 0, ink
                    Z(label, 12)
                    F(label, rgb(64, 103, 133))
                    return label
                end
                local level, percent = chip("PlayerLevel",68), chip("XPPercent",68)
                percent.TextColor3 = cyan
                local amount = window:Literal(M(parent, "", 14))
                amount.Name, amount.Font, amount.TextColor3 = "XPAmount", i.bold, cyan
                amount.TextScaled = true
                R("UITextSizeConstraint", amount, { MinTextSize=10, MaxTextSize=14 })

                function y.layoutXP(left, size, textLeft, width)
                    local mid, radius = left + size/2, size/2 + 7
                    ring.Size = UDim2.fromOffset(2*radius,2*radius)
                    ring.Position = UDim2.new(0,mid,.5,0)
                    level.Position = UDim2.new(0,mid,.5,-radius)
                    percent.Position = UDim2.new(0,mid,.5,radius)
                    amount.Position, amount.Size = UDim2.new(0,textLeft,.5,40), UDim2.fromOffset(width,21)
                end
                function y.renderXP(lv, current, target, fraction)
                    -- Numeric amounts take precedence over a bar mid-animation.
                    local ratio = current and target and target > 0 and math.clamp(current / target, 0, 1)
                        or fraction
                    local angle = (ratio or 0) * 360
                    rightClip.Visible, leftClip.Visible = angle > 0, angle > 180
                    first.Rotation, second.Rotation = math.min(angle, 180), math.max(angle, 180)
                    level.Text = "LV. " .. (lv and tostring(lv) or "—")
                    if ratio then
                        local hundredths = math.min(ratio < 1 and 9999 or 10000, math.floor(ratio * 10000 + .5))
                        local text = string.format("%.2f", hundredths / 100):gsub("%.00$", "")
                        percent.Text = (language == "id" and text:gsub("%.", ",") or text) .. "%"
                    else
                        percent.Text = "—%"
                    end
                    amount.Text = "XP  " .. (current and TE(current) or "—") .. " / "
                        .. (target and target > 0 and TE(target) or "—")
                end
            end
            local function privatePortrait(parent)
                local circle = h(parent, UDim2.fromOffset(132, 132), nil, rgb(12, 12, 14))
                circle.Name, circle.AnchorPoint = "NexoraPrivatePortrait", Vector2.new(0, 0.5)
                Z(circle, 100)
                F(circle, theme.text).Thickness = 2
                -- Keep a local monogram visible until the supplied artwork has loaded.
                local mark = V(circle, 100, 0, 0)
                mark.Size, mark.BackgroundTransparency = UDim2.fromScale(1, 1), 1
                local image = R("ImageLabel", circle, {
                    Name = "NexoraLogo", BackgroundTransparency = 1, BorderSizePixel = 0,
                    Size = UDim2.fromScale(1, 1), Image = "", Visible = false,
                })
                Z(image, 100)
                task.spawn(function()
                    local ok, uri = pcall(function()
                        local asset = getcustomasset or getsynasset
                        if not asset or not writefile then return end
                        local file = "Nexora-profile-f4395df3.png"
                        if not (isfile and isfile(file)) then
                            local bytes = game:HttpGet("https://raw.githubusercontent.com/maLoyInc/Sein-bro/main/assets/nexora-profile-f4395df3.png")
                            if #bytes ~= 168706 or bytes:sub(1,8) ~= string.char(137,80,78,71,13,10,26,10) then return end
                            writefile(file, bytes)
                        end
                        return asset(file)
                    end)
                    if not (ok and type(uri) == "string" and uri ~= "" and window.alive and image.Parent) then return end
                    local function showLogo()
                        local ready = image.Image ~= "" and image.IsLoaded
                        image.Visible, mark.Visible = ready, not ready
                    end
                    Q(image:GetPropertyChangedSignal("IsLoaded"), showLogo)
                    image.Image = uri
                    showLogo()
                end)
                return circle
            end
            local function sE()
                local I, p = y.profile, y.dashboard
                if not I or not p then
                    return
                end
                if not y.home then
                    local k = N(h(eE.Dashboard.content, UDim2.new(1, 0, 0, 465)))
                    k.Name, k.LayoutOrder, y.home = "NexoraProfile", 4, k
                    y.farm = h(k, UDim2.new(1, 0, 0, 260))
                    dashboardBanner(y.farm)
                    mountExperience(y.farm)
                    -- Reuse the local player's headshot, including existing privacy controls.
                    local portrait = I.avatar
                    portrait.Parent, portrait.Visible = y.farm, false
                    y.privatePortrait = privatePortrait(y.farm)
                    portrait.ZIndex, y.privatePortrait.ZIndex = 2, 2
                    Q(portrait:GetPropertyChangedSignal("Image"), function()
                        window:UpdateHome()
                    end)
                    portrait.AnchorPoint = Vector2.new(0, 0.5)
                    portrait:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(1, 0)
                    local badge = h(portrait, UDim2.fromScale(.29, .29), UDim2.fromScale(.7, .7), theme.base)
                    badge.Rotation = 14
                    Z(badge, 5)
                    F(badge, theme.text)
                    local logo = h(badge, UDim2.fromScale(.62, .62), UDim2.fromScale(.19, .19), theme.text)
                    h(logo, UDim2.fromScale(.3, .3), UDim2.fromScale(.35, .35), theme.base)
                    y.handle = window:Literal(D(y.farm, "", 0, 0, 180, 22, 15, theme.text, i.bold))
                    y.greeting = window:Literal(D(y.farm, "", 0, 0, 220, 54, 44, theme.text, Enum.Font.BuilderSansExtraBold))
                    y.whereIcon = h(y.farm, UDim2.fromOffset(9, 9), nil, theme.run)
                    Z(y.whereIcon, 5)
                    y.where = window:Literal(D(y.farm, "", 0, 0, 220, 23, 14, theme.text, i.bold))
                    local g = t(y.farm, "", -52, 40, function()
                        local en = language == "en"
                        local sources = en and {data="Player data", panel="Game profile", bar="Game bar"}
                            or {data="Data pemain", panel="Profil game", bar="Bar game"}
                        local xpStatus = p.xpReadError and (en and "Read failed" or "Gagal membaca")
                            or sources[p.xpSource] or (en and "Incomplete data" or "Data belum lengkap")
                        if p.readXP and not (p.level and p.xp and p.xpTarget) then
                            local trace = {}
                            local ok, lv, xp, target = pcall(p.readXP, nil, trace)
                            if ok then
                                local missing = {}
                                if not lv then table.insert(missing, "Level") end
                                if not xp then table.insert(missing, "XP") end
                                if not target then table.insert(missing, "Target") end
                                if #missing > 0 then
                                    xpStatus ..= (en and "\nMissing  ·  " or "\nBelum terbaca  ·  ") .. table.concat(missing, ", ")
                                    xpStatus ..= (en and "\nXP fields  ·  " or "\nKolom XP  ·  ")
                                        .. (#trace > 0 and table.concat(trace, ", ") or (en and "None" or "Tidak ada"))
                                end
                            end
                        end
                        window:Notepad(
                            window:Translate("Sesi dan akun"),
                            table.concat({
                                "Nexora " .. uiOptions.version,
                                y.handle.Text,
                                y.greeting.Text,
                                "",
                                "XP  ·  " .. xpStatus,
                                "World  ·  " .. p.world.Text,
                                "Session" .. "  ·  " .. p.uptime.Text,
                                window:Translate("Fitur aktif")
                                    .. ("  ·  " .. (p.feature and p.feature.Text or "—")),
                                window:Translate("Perangkat")
                                    .. ("  ·  " .. (p.device and p.device.Text or "—")),
                                "Executor  ·  " .. tostring(p.executor or "—"),
                            }, "\n")
                        )
                    end)
                    y.dashboardInfo = g
                    g.Name, g.Size = "SessionInfo", UDim2.fromOffset(40, 40)
                    g.BackgroundColor3, g.BackgroundTransparency = rgb(5, 19, 43), 0.22
                    g:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(1, 0)
                    local edge = F(g, rgb(192, 224, 255))
                    edge.Transparency = 0.58
                    uiResources.centerIcon(g, uiResources.icons.info, 23)
                    Q(g.MouseEnter, function()
                        g.BackgroundColor3, edge.Transparency = rgb(18, 65, 119), 0.1
                    end)
                    Q(g.MouseLeave, function()
                        g.BackgroundColor3, edge.Transparency = rgb(5, 19, 43), 0.58
                    end)
                    local x = j(k, 0, 151, 0, 115, theme.base)
                    x.Name, y.sessionCard = "Session", x
                    y.activityTitle = D(x, "Aktivitas terakhir", 16, 10, 190, 22, 13, theme.muted, i.bold)
                    y.stopButton = P(x,"Berhenti")
                    y.stopButton.BackgroundColor3 = theme.base
                    F(y.stopButton,uiResources.stopEdge)
                    Q(y.stopButton.Activated,function()
                        if y.dashboard.stop then y.dashboard.stop() end
                    end)
                    y.badge = h(x, UDim2.fromOffset(42, 42), UDim2.fromOffset(17, 16), theme.selected)
                    Z(y.badge, 10)
                    y.featureIcon = H(y.badge, "refresh", 22, 10, 10, theme.accent)
                    y.activity = D(x, "", 71, 14, -222, 23, 18, theme.text, Enum.Font.BuilderSansExtraBold)
                    y.tag = D(x, "", 176, 15, 71, 23, 11, theme.accent, i.bold)
                    y.tag.BackgroundTransparency, y.tag.TextXAlignment = 0, Enum.TextXAlignment.Center
                    Z(y.tag, 13)

                    y.summary = D(x, "", 71, 39, -230, 18, 13, theme.muted)
                    local Y = t(x, "Mulai", -133, 116, function()
                        if y.dashboard.start then y.dashboard.start() end
                    end)
                    y.go = Y
                    Y.Font = Enum.Font.BuilderSansExtraBold
                    Y.BackgroundTransparency, Y.BackgroundColor3, Y.TextColor3 =
                        0, uiResources.leaf, uiResources.ink
                    Y.Position, Y.Size = UDim2.new(1, -133, 0, 19), UDim2.fromOffset(116, 35)
                    uiResources.actionGlyph(Y, uiResources.icon(Y, uiResources.icons.play, 16, uiResources.ink))
                    F(Y, uiResources.leafEdge)
                    y.progressHint = D(x, "", 17, 69, -106, 20, 12)
                    y.percent = mE(D(x, "", 0, 0, 76, 20, 12, theme.text, i.bold), 17, 69)
                    y.percent.TextXAlignment = Enum.TextXAlignment.Right
                    local b = h(x, UDim2.new(1, -34, 0, 7), UDim2.fromOffset(17, 94), rgb(36, 36, 36))
                    Z(b, 4)
                    y.fill = h(b, UDim2.fromScale(0, 1), nil, theme.run)
                    Z(y.fill, 4)
                    WE(k)
                end
                o(I.card, { Visible = false })
                if p.session then
                    o(p.session, { Visible = false })
                end
                if p.users then
                    o(p.users, { Visible = false })
                end
            end
            function window.UpdateHome(I)
                if not y.mounted or not y.home then
                    return
                end
                local p, z = y.dashboard, y.profile
                p.sample()
                y.renderXP(p.level, p.xp, p.xpTarget, p.xpFraction)
                local hidden = z.avatar.Image == "" or (y.privacyControl and y.privacyControl.Value == true) or false
                z.avatar.Visible, y.privatePortrait.Visible = not hidden, hidden
                y.handle.Text = hidden and "@******" or "@" .. (p.username or "—")
                y.greeting.Text = hidden and "******" or (p.gameName or "—")
                local live = y.kind == "run" or y.kind == "wait"
                local key, owner, control = y.lastActivity()
                y.current = (live and NE[y.owner]) or NE[owner] or (uiOptions.rotationLocked and "Auto PnB" or "Auto Rotasi")
                uiResources.setIcon(y.featureIcon, featureIcons[y.current])
                local labels = { plant = "Auto Plant", harvest = "Auto Harvest", put = "Auto Put Block" }
                y.activity.Text = (y.current == NE[owner] and labels[key]) or displayNames[y.current] or y.current
                local a = y.kind or "off"
                y.tag.Text = ((language == "en" and {
                    off = "Idle",
                    run = "Running",
                    wait = "Waiting",
                    error = "Error",
                } or { off = "Siap", run = "Berjalan", wait = "Menunggu", error = "Error" }))[a] or s[a]
                y.tag.Visible = a ~= "off"
                y.tag.BackgroundColor3 = a == "run" and theme.run or a == "error" and theme.error or theme.track
                y.tag.TextColor3 = (a == "run" or a == "error") and theme.base or theme.text
                y.fill.BackgroundColor3 = a == "run" and theme.run or theme.muted
                y.stopButton.Visible = live and type(p.stop) == "function"
                y.go.Visible = not live and control ~= nil
                if y.surgNote then
                    y.surgNote.Text = y.owner == "surg" and (a ~= "off" and y.tag.Text) or translate("Nonaktif")
                end

                y.where.Text = p.world.Text .. ("   ·   " .. window:Translate("Terhubung"))
                y.summary.Text = (live or a == "error") and y.status
                    or (
                        y.current == "Auto Rotasi" and y.farmData
                            and string.format(
                                language == "en" and "World %d of %d  ·  %s" or "World %d dari %d  ·  %s",
                                y.farmData.index or 1,
                                y.farmData.count,
                                y.farmData.worlds[y.farmData.index or 1] or "—"
                            )
                        or p.world.Text
                    )
                if y.locationKey ~= p.world.Text then
                    y.locationKey = p.world.Text
                    b()
                end
                rE(p)
            end
            local function QE(L, y)
                local I = N(h(L, UDim2.fromOffset(38, 38), UDim2.new(0, 0, 0.5, -19), theme.selected))
                Z(I, 10)
                uiResources.centerIcon(I, featureIcons[y], 22, theme.accent)
                return I
            end
            local function ZE()
                for L, I in pairs(eE) do
                    local E = I.box
                    if E.stateRow then
                        if L == "Growscan" and not E.action then
                            window:Button("Scan", function() end, true, L)
                        elseif L == "Auto Spam" and y.spam then
                            E.primaryToggle = y.spam
                            window:Button("Stop", function()
                                if window.OnSpamStop then window.OnSpamStop() else y.spam:Set(false) end
                            end, true, L)
                            o(y.spam.row, { Visible = false })
                        end
                        if L == "Auto Plant/Harvest" and not E.chooseActivity then
                            local p = y.rows[I.feature]
                            local k = p and p["Auto Plant"]
                            local z = p and p["Auto Harvest"]
                            if k and z then
                                E.chooseActivity = function()
                                    local I = { startChoice = true }
                                    function I.Set(I, p)
                                        if y.mounted and (not E.live and window.activeTab == L) then
                                            local L = p == "plant" and k or z
                                            if not L.control.Value then
                                                L.control:Set(true)
                                            end
                                        end
                                    end
                                    Y(I, "aktivitas", {
                                        {
                                            value = "plant",
                                            label = "Auto Plant",
                                            sub = "Tanam semua petak kosong",
                                        },
                                        {
                                            value = "harvest",
                                            label = "Auto Harvest",
                                            sub = "Panen pohon yang matang",
                                        },
                                    }, uiResources.icons.sprout)
                                end
                            end
                        end
                        if L == "Auto Buy Pack" or L == "Auto Fishing" or L == "Auto Surg" then
                            local p = y.rows[I.feature]
                            local k = p and p[L]
                            if k and k.control then
                                if L == "Auto Buy Pack" and not E.action then
                                    E.dedicatedAction = true
                                    window:Button("Stop", function()
                                        k.control:Set(false)
                                    end, true, L)
                                end
                                if E.action then
                                    E.primaryToggle = k.control
                                    o(k.row, { Visible = false })
                                end
                            end
                        end
                        E.message.Font, E.detail.TextSize = i.bold, 14
                        if E.action then
                            o(E.action, {
                                AutomaticSize = Enum.AutomaticSize.None,
                                Size = UDim2.fromOffset(100, 34),
                                Font = Enum.Font.BuilderSansExtraBold,
                                TextSize = 15,
                            })
                        end
                        if L == "Auto Rotasi" and (y.worldCount and y.worldList) then
                            o(y.worldCount, { Parent = y.worldList, LayoutOrder = 90 })
                        end
                        local k = y.controls[L]
                        if k and (k["Gerakan penyimpanan"] and vE[I]) then
                            o(k["Gerakan penyimpanan"].row, { Parent = vE[I], LayoutOrder = 92 })
                        end
                    elseif L == "Misc" and not I.bar then
                        local bar = N(h(I.page, UDim2.new(1, -218, 0, 45)))
                        I.bar, I.badge = bar, QE(bar, L)
                        I.caption = M(bar, "Pengaturan umum", 18)
                        I.caption.Font = i.bold
                        I.hint = M(bar, "Tampilan dan preferensi akun", 14, true)
                        I.hint.TextTruncate = Enum.TextTruncate.AtEnd
                        I.primary = t(bar, "Tutup script", -130, 130, function()
                            if y.unload then y.unload() end
                        end)
                        I.primary.BackgroundTransparency = 0
                        I.primary.Font, I.primary.TextSize = i.bold, 15
                        I.primary.BackgroundColor3, I.primary.TextColor3 = uiResources.raised, theme.text
                        F(I.primary, uiResources.lip)
                    end
                end
            end
            function window.FarmTable(L, I, E, z)
                y.farmData = E
                local a, n, e, m = {}, nil, false, 0
                local o
                local function g(L, y, E)
                    local p = h(I, UDim2.new(1, 0, 0, y))
                    p.Name, p.LayoutOrder, p.Visible = E, L, false
                    h(p, UDim2.new(1, 0, 0, 1), nil, rgb(36, 36, 36))
                    return p
                end
                local function N(L, y, I, E, c)
                    local k = P(L, y)
                    k.TextSize, k.Font, k.Size, k.AutoButtonColor = 14, i.bold, UDim2.fromOffset(I, 28), false
                    k.AnchorPoint = Vector2.new(0, 0.5)
                    k.TextTruncate = Enum.TextTruncate.AtEnd
                    if c then
                        k.BackgroundTransparency, k.TextColor3 = 1, p.muted
                    else
                        k.BackgroundColor3 = rgb(36, 36, 36)
                        F(k, theme.border)
                    end
                    Q(k.Activated, E)
                    return k
                end
                local t = g(2, 29, "WorldLegend")
                D(t, "World", 14, 3, 145, 23, 12, p.muted)
                local x = D(t, "Petak seed / block", 0, 3, 190, 23, 12, p.muted)
                local T = D(t, "Posisi PnB", 0, 3, 106, 23, 12, p.muted)
                x.TextXAlignment, T.TextXAlignment = Enum.TextXAlignment.Center, Enum.TextXAlignment.Center
                local s = g(30, 44, "EditFarm")
                local b = D(s, "", 14, 1, -213, 42, 12, p.muted)
                local K = {}
                for L, y in ipairs({
                    { "Seed", z.seed },
                    { "Block", z.block },
                    { "PnB", z.pnb },
                    { "Hapus", z.clear },
                }) do
                    local I = N(s, y[1], L == 4 and 56 or 54, y[2])
                    I.Position = UDim2.new(1, -250 + (L - 1) * 61, 0.5, 0)
                    if L == 4 then
                        I.BackgroundColor3 = rgb(0, 0, 0)
                    end
                    K[L] = I
                end
                local function w(L, y)
                    if n and (n.index == L and n.kind == y) then
                        n = nil
                    else
                        n = { index = L, kind = y, name = E.worlds[L] }
                    end
                    o()
                end
                for L = 1, 10, 1 do
                    local y = g(2 + L * 2, 38, "FarmRow" .. L)
                    local I = H(y, "check", 16, 14, 15, p.accent)
                    local E =
                        window:Literal(D(y, "", 38, 0, 100, 46, 14, p.text, Enum.Font.BuilderSansExtraBold))
                    local k = N(y, "", 163, function()
                        w(L, "storage")
                    end)
                    local n = N(y, "", 110, function()
                        w(L, "pnb")
                    end)
                    local function e(L, y)
                        R("UIPadding", L, { PaddingLeft = UDim.new(0, 24), PaddingRight = UDim.new(0, 6) })
                        local I = H(L, y, 14, -10, 7, p.muted)
                        I.AnchorPoint = Vector2.new(0, 0.5)
                        I.Position = UDim2.new(0, -17, 0.5, 0)
                        return I
                    end
                    local m = e(k, "archive")
                    local t = e(n, "pin")
                    local x = N(y, "Warp", 52, function()
                        z.warp(L)
                    end)
                    uiResources.edges[x] = x:FindFirstChildOfClass("UIStroke")
                    x.TextColor3, x.BackgroundColor3 = theme.text, theme.track
                    local Y = N(y, "", 27, function()
                        z.up(L)
                        o()
                    end, true)
                    Y.Name = "MoveUp"
                    uiResources.centerIcon(Y, uiResources.icons.chevron, 16, p.muted).Rotation = 180
                    local T = N(y, "Hapus", 28, function()
                        z.remove(L)
                        o()
                    end, true)
                    T.BackgroundColor3, T.TextTransparency = rgb(0, 0, 0), 1
                    uiResources.centerIcon(T, uiResources.icons.x, 16)
                    a[L] = {
                        row = y,
                        mark = I,
                        title = E,
                        store = k,
                        spot = n,
                        warp = x,
                        up = Y,
                        remove = T,
                        archive = m,
                        pin = t,
                    }
                end
                local B = g(32, 46, "ManageWorlds")
                local C = N(B, "Tambah world", 116, function()
                    e = not e
                    o()
                end, true)
                C.TextColor3, C.Position = p.accent, UDim2.new(0, 14, 0.5, 0)
                C.TextXAlignment = Enum.TextXAlignment.Left
                R("UIPadding", C, { PaddingLeft = UDim.new(0, 24) })
                H(C, "plus", 16, -24, 6, p.accent)
                local M = N(B, "Lihat list", 78, function()
                    if z.all then
                        z.all()
                    end
                end, true)
                M.Position = UDim2.new(0, 136, 0.5, 0)
                local U = mE(D(B, "World aktif", 0, 0, 99, 46, 12, p.muted), 101, 0)
                U.TextXAlignment = Enum.TextXAlignment.Right
                local d = N(B, "", 80, function()
                    if m == 0 then
                        e = true
                        o()
                        return
                    end
                    local L = {}
                    for y = 1, m, 1 do
                        L[y] = { value = y, label = y .. (" / " .. m) }
                    end
                    Y({
                        Value = E.count,
                        Set = function(L, y)
                            z.count(y)
                            o()
                        end,
                    }, "World aktif", L, uiResources.icons.grid)
                end)
                d.Position = UDim2.new(1, -94, 0.5, 0)
                R("UIPadding", d, { PaddingRight = UDim.new(0, 13) })
                A(d, -3, p.muted)
                local V = g(34, 56, "AddFarm")
                local S = R("TextBox", V, {
                    Position = UDim2.fromOffset(14, 10),
                    Size = UDim2.new(1, -146, 0, 36),
                    BackgroundColor3 = p.base,
                    ClearTextOnFocus = false,
                    Text = "",
                    PlaceholderText = "Nama world",
                    TextSize = 14,
                    Font = i.body,
                    TextColor3 = p.text,
                    PlaceholderColor3 = p.muted,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                })
                R("UIPadding", S, { PaddingLeft = UDim.new(0, 10) })
                Z(S, 7)
                F(S, p.border)
                local function j()
                    local L = m
                    z.add(S.Text)
                    o()
                    if m > L then
                        S.Text = ""
                        e = false
                        o()
                    end
                end
                Q(S.FocusLost, function(L)
                    if L then
                        j()
                    end
                end)
                local l = N(V, "Tambah", 109, j)
                l.Size = UDim2.fromOffset(108,36)
                l.Position, l.BackgroundColor3, l.TextColor3 =
                    UDim2.new(1, -122, 0.5, 0), uiResources.leaf, uiResources.ink
                local function J(L, y)
                    L.TextColor3 = y and p.text or p.wait
                    L.BackgroundColor3 = y and rgb(36, 36, 36) or theme.track
                end
                o = function()
                    local L, I = y.mounted == true, y.mobile
                    local c, o, g = 0, 0, nil
                    local N = z.world()
                    local Y = false
                    if n and E.worlds[n.index] ~= n.name then
                        n = nil
                    end
                    for y, k in ipairs(a) do
                        local a = E.worlds[y]
                        k.row.Visible = L and (type(a) == "string" and a ~= "")
                        if k.row.Visible then
                            c += 1
                            local L, n, e, m = z.setup(a)
                            local N = y <= E.count
                            if N and L then
                                o += 1
                            end
                            if N and (not L and not g) then
                                g = {
                                    index = y,
                                    kind = (n == "—" or e == "—") and "storage" or "pnb",
                                    name = a,
                                }
                            end
                            Y = m == "Auto"
                            k.mark.ImageColor3 = theme.text
                            uiResources.setIcon(k.mark, L and uiResources.icons.check or uiResources.icons.pin)
                            k.title.Text, k.title.TextColor3 = a, N and p.text or p.muted
                            k.store.Text = (n == "—" and e == "—") and "Simpan · Atur" or n .. (" / " .. e)
                            k.spot.Text = m == "—" and "PnB · Atur" or "(" .. (m .. ")")
                            J(k.store, n ~= "—" and e ~= "—")
                            J(k.spot, m ~= "—")
                            k.archive.ImageColor3 = theme.text
                            k.pin.ImageColor3 = theme.text
                            k.spot.Visible = not Y
                            k.up.Visible = y > 1
                            k.row.Size = UDim2.new(1, 0, 0, I and 86 or 46)
                            k.title.Size = UDim2.new(1, I and -171 or (Y and -372 or -466), 0, 46)
                            local t = 23
                            k.warp.Position = UDim2.new(1, -121, 0, t)
                            k.warp.Size = UDim2.fromOffset(52, 30)
                            k.up.Position = UDim2.new(1, -65, 0, t)
                            k.remove.Position = UDim2.new(1, -36, 0, t)
                            k.store.Position = I and UDim2.fromOffset(14, 62)
                                or UDim2.new(1, Y and -322 or -418, 0, 23)
                            k.store.Size = I and UDim2.new(Y and 1 or 0.55, Y and -28 or -18, 0, 32)
                                or UDim2.fromOffset(Y and 190 or 175, 30)
                            k.spot.Position = I and UDim2.new(0.55, 4, 0, 62) or UDim2.new(1, -235, 0, 23)
                            k.spot.Size = I and UDim2.new(0.45, -18, 0, 32) or UDim2.fromOffset(106, 30)
                        end
                    end
                    m, y.ready, y.missing, y.filled = c, o, g, c
                    t.Visible, B.Visible, V.Visible = L and (not I and c > 0), L and c>0, L and (e or c == 0)
                    x.Size = UDim2.fromOffset(Y and 190 or 175,23)
                    x.Position, T.Position = UDim2.new(1, Y and -322 or -418, 0, 3), UDim2.new(1, -235, 0, 3)
                    T.Visible = not Y
                    C.Visible, M.Visible = c < 10, c > 0
                    M.Position = UDim2.new(0, c == 10 and 14 or 136, 0.5, 0)
                    d.Text = math.min(E.count, c) .. (" / " .. c)
                    U.Visible = not I or not C.Visible
                    s.Visible = L and n ~= nil
                    if n then
                        local L = n.name == N
                        s.LayoutOrder = 3 + n.index * 2
                        b.Size = UDim2.new(1, L and -265 or -23, 0, 42)
                        b.Text = L and (n.kind == "storage" and "Pilih petak" or "Posisi PnB world ini")
                            or (
                                (language == "en" and "Warp to " or "Warp ke ")
                                .. (n.name .. (language == "en" and " first." or " dulu."))
                            )
                        for y, I in ipairs(K) do
                            I.Visible = L and (n.kind == "storage" and y <= 2 or n.kind == "pnb" and y > 2)
                            I.Position = UDim2.new(1, (y % 2 == 1 and -132 or -70), 0.5, 0)
                        end
                        if L then
                            b.Size = UDim2.new(1, -155, 0, 42)
                        end
                    end
                    if y.countNote then
                        y.countNote.Text = math.min(E.count, c) .. (language == "en" and " active" or " aktif")
                    end
                    if y.saveNote then
                        local L = E.saveSeed and E.buyPack
                        y.saveNote.Text = L and "Seed + Pack"
                            or E.saveSeed and "Seed"
                            or E.buyPack and "Pack"
                            or "Nonaktif"
                        y.saveNote.TextColor3 = (E.saveSeed or E.buyPack) and p.accent or p.muted
                    end
                end
                y.editMissing = function()
                    local L = y.farmsGroup
                    if L then
                        v(L, false)
                        y.updateHeader()
                    end
                    if y.missing then
                        n = y.missing
                    else
                        n = nil
                        e = true
                    end
                    o()
                    local pane = eE["Auto Rotasi"].content
                    local target = y.missing and a[y.missing.index].row or V
                    task.defer(function()
                        if not window.alive or window.activeTab ~= "Auto Rotasi" or not target.Parent then return end
                        local top = target.AbsolutePosition.Y - pane.AbsolutePosition.Y
                        local bottom = top + target.AbsoluteSize.Y + (y.missing and 48*O.Scale or 0)
                        local delta = math.min(0,top-8) + math.max(0,bottom-pane.AbsoluteSize.Y+8)
                        pane.CanvasPosition = Vector2.new(0,math.max(0,pane.CanvasPosition.Y+delta))
                        if target == V and V.Visible then S:CaptureFocus() end
                    end)
                end
                y.drawTable = o
                return o
            end
            local CE = {
                ["Auto Rotasi"] = {
                    "Panen, kumpulkan, PnB, lalu tanam kembali.",
                    "Harvest, collect, place and break, then replant.",
                },
                ["Build Dirt Farm"] = {
                    "Siapkan bahan dan periksa rute sebelum membangun.",
                    "Prepare materials and check the route before building.",
                },
                ["Auto PnB"] = {
                    "Pasang block, pecahkan, lalu kumpulkan hasilnya.",
                    "Place blocks, break them and collect the drops.",
                },
                ["Auto Plant/Harvest"] = {
                    "Jalankan tanam, panen, atau keduanya.",
                    "Run planting, harvesting or both.",
                },
                ["Clear World"] = {
                    "Periksa target sebelum membersihkan world.",
                    "Check targets before clearing the world.",
                },
                ["Auto Kerja"] = {
                    "Pilih Break atau Put Block, lalu atur pola kerja dan pengecualian.",
                    "Choose Break or Put Block.",
                },
                ["Auto Buy Pack"] = {
                    "Periksa biaya dan petak untuk setiap pembelian.",
                    "Check the price and storage for each purchase.",
                },
                ["Auto Move"] = {
                    "Pilih petak asal dan tujuan, termasuk Display Box.",
                    "Choose the source and destination, including Display Boxes.",
                },
                ["Auto Fishing"] = {
                    "Pakai pancing dan pilih bait di tas.",
                    "Equip a rod and choose bait from your backpack.",
                },
                ["Auto Surg"] = { "Periksa stok robot dan tool.", "Check the robot and tool inventory." },
            }
            local hE = {
                ["Auto Rotasi"] = {
                    "Panen, kumpulkan, PnB, tanam lagi.",
                    "Harvest, collect, PnB and replant.",
                },
                ["Build Dirt Farm"] = { "Periksa bahan dan rute farm.", "Check materials and the farm route." },
                ["Auto PnB"] = { "Pasang, pecahkan, ambil hasilnya.", "Place, break and collect drops." },
                ["Clear World"] = { "Cek target sebelum mulai.", "Check targets before clearing." },
                ["Auto Kerja"] = {
                    "Pilih Break atau Put Block.",
                    "Choose Break or Put Block.",
                },
                ["Auto Buy Pack"] = { "Cek harga dan petak simpan.", "Check the price and storage tiles." },
                ["Auto Move"] = { "Pilih petak asal dan tujuan.", "Select source and destination tiles." },
            }
            function y.idle(I)
                local E = I.tab
                local p = language == "en"
                local z, a = "Siap dimulai", CE[E] and CE[E][p and 2 or 1] or ""
                if y.mobile and hE[E] then
                    a = hE[E][p and 2 or 1]
                end
                I.guide = nil
                if E == "Growscan" then
                    z, a = "Siap memindai", "Pilih mode lalu tekan Scan."
                elseif E == "Auto Spam" then
                    a = "Satu pesan per baris."
                elseif E == "Auto Rotasi" and y.farmData then
                    if y.missing then
                        z = y.missing.name .. (p and " · not ready" or " · belum siap")
                        a = y.missing.kind == "storage" and "Pilih petak untuk menyimpan seed dan block."
                            or "Simpan posisi PnB di world ini."
                        I.guide = y.editMissing
                    elseif (y.filled or 0) < y.farmData.count then
                        z = p and "Add a world" or "Tambah world"
                        a = p and "Enter a farm name or reduce the active world count."
                            or "Isi world farm atau kurangi jumlah world aktif."
                        I.guide = y.editMissing
                    else
                        z = string.format(
                            p and "Ready for %d worlds" or "Siap memutar %d world",
                            y.farmData.count
                        )
                    end
                elseif E == "Clear World" and (uiOptions.canCheck and uiOptions.canCheck()) then
                    local L = y.rows[eE[E].feature] and y.rows[eE[E].feature]["Cek world (tanpa mulai)"]
                    if L then
                        z = p and "Inspect this world" or "Periksa world dahulu"
                        I.guide = L.fire
                    end
                end
                return window:Translate(z), window:Translate(a)
            end
            -- Running statistics shown as boxes, parsed from each feature's status text.
            do
                local clock = "(%d+:%d%d[:%d]*)"
                local phases = { harvest = "Harvest", collect = "Collect", pnb = "PnB", plant = "Plant" }
                -- P&B reports are four lines (Break only: three). Extra lines mean a warning, kept as text.
                local function firstOf(...)
                    local patterns = { ... }
                    return function(raw)
                        for _, pattern in ipairs(patterns) do
                            local value = raw:match(pattern)
                            if value then return value end
                        end
                        return nil
                    end
                end
                uiResources.runStats = {
                    ["Auto PnB"] = {
                        matches = function(raw)
                            local _, breaks = raw:gsub("\n", "")
                            local expected = raw:match("^[^\n]*Break only") and 2 or 3
                            return breaks == expected and raw:find("\nMode: ", 1, true) ~= nil
                                and raw:find("\nBlock: ", 1, true) ~= nil
                        end,
                        fields = {
                            { "Tahap", function(raw)
                                local line = raw:match("^[^\n]*")
                                local phase = line:match(" · (.+)$") or line:match(": (.+)$")
                                return phase and (phase:gsub("^%l", string.upper))
                            end },
                            { "Peran", function(raw)
                                local line = raw:match("^[^\n]*")
                                if line:find("Put & Break", 1, true) then return "Put & Break" end
                                if line:find("Break only", 1, true) then return "Break only" end
                                return "PnB + Collect"
                            end },
                            { "Mode", function(raw)
                                local mode = raw:match("\nMode: ([^\n]+)")
                                return mode and (mode:match("^(.-) · ") or mode)
                            end },
                            { "Batas", function(raw)
                                local mode = raw:match("\nMode: ([^\n]+)")
                                local limit = mode and mode:match(" · (.+)$")
                                if limit and (limit:find("(", 1, true)) then return nil end
                                return limit
                            end, optional = true },
                            { "Posisi", "\nMode: [^\n]-%((%-?[%d%-]+,%-?[%d%-]+)%)", optional = true },
                            { "Block", function(raw)
                                local block = raw:match("\nBlock: ([^\n]+)")
                                return block and (block:match("^(.-) · ") or block)
                            end },
                            { "Stok", firstOf("\nBlock: [^\n]- · stok (%d+)", "\nBlock: [^\n]- · stock (%d+)",
                                "\nBlock: [^\n]- · (MAGPLANT)"), optional = true },
                            { "Seed", "Seed (%d+/200)", optional = true },
                            { "Terpasang", firstOf("Terpasang: (%d+)", "Placed: (%d+)"), optional = true },
                            { "Dipecah", firstOf("Dipecah: (%d+)", "Broken: (%d+)", "broken: (%d+)", "dipecah (%d+)", "broken (%d+)"),
                                optional = true },
                            { "Siklus selesai", firstOf("Siklus selesai: (%d+)", "Completed cycles: (%d+)",
                                "Cycles completed: (%d+)"), optional = true },
                            { "Seed disimpan", firstOf("Seed disimpan (%d+)", "Seeds stored:? (%d+)",
                                "Disimpan (%d+)", "saved (%d+) stack"), optional = true },
                            { "Waktu", clock },
                        },
                    },
                    ["Auto Plant/Harvest"] = {
                        matches = function(raw) return raw:find("Ditanam %d") ~= nil end,
                        fields = {
                            { "Seed", "Seed (%d+)" }, { "Dirt", "Dirt ([%d/]+)" },
                            { "Planted", "Ditanam (%d+)" }, { "Harvested", "Dipanen (%d+)" },
                            { "Stack disimpan", "Stack disimpan (%d+)" }, { "Pohon tumbuh", "Pohon tumbuh (%d+)" },
                            { "Pohon matang", "matang (%d+)" }, { "Waktu", clock },
                        },
                    },
                    ["Auto Rotasi"] = {
                        -- A save warning must stay readable, so keep the plain text then.
                        matches = function(raw)
                            return raw:find("^World %d+/%d+: ") ~= nil and raw:find(" | ", 1, true) ~= nil
                                and raw:find("Peringatan", 1, true) == nil and raw:find("Warning", 1, true) == nil
                        end,
                        fields = {
                            { "World", "^World (%d+/%d+)" },
                            { "Nama world", "^World %d+/%d+: ([^\n]+)" },
                            { "Tahap", function(raw)
                                local phase = raw:match("\n[^:\n]+: ([^|\n]+) |")
                                if not phase then return nil end
                                if phase:find(" -> ", 1, true) then phase = phase:match("^(.-) %->") end
                                return phases[phase] or (phase:gsub("^%l", string.upper))
                            end },
                            { "Putaran", " | [^:\n]+: (%d+)" },
                            { "Gems putaran ini", "Gems: ([%d%.,]+)", optional = true },
                            { "Gems di tas", "Saldo: ([%d%.,]+)", optional = true },
                            { "Harvest", "Harvest: (%d+/%d+)", optional = true },
                            { "Plant", "Plant: (%d+)", optional = true },
                            { "Block di tas", "Block: (%d+)", optional = true },
                            { "Seed di tas", "Seed: (%d+/200)", optional = true },
                            { "Siklus PnB", "Siklus: (%d+)", optional = true },
                            { "Pack dibeli", "Pack: (%d+)", optional = true },
                            { "World save", "\n[Ss]ave [Ss]eed: ([%w_]+)", optional = true },
                            { "Seed tersimpan", "\n[Ss]ave [Ss]eed: [%w_]+ · [^:\n]+: (%d+)", optional = true },
                            { "Waktu", clock },
                        },
                    },
                }
            end
            -- These pages receive actual values, independent of translated status prose.
            uiResources.statPages = {
                ["Build Dirt Farm"]=true, ["Clear World"]=true, ["Auto Kerja"]=true,
                ["Auto Buy Pack"]=true, ["Auto Move"]=true, ["Auto Fishing"]=true,
                ["Auto Surg"]=true, ["Auto Spam"]=true, Growscan=true,
            }
            function uiResources.mountStats(box)
                local grid = h(box.statusCard, UDim2.new(1,0,0,0))
                grid.Name, grid.LayoutOrder, grid.Visible = "RunStats", 4, false
                local cells, last = {}, nil
                function box.paintStats(rows)
                    local columns = (y.width or K) < 570 and 2 or 4
                    if last == rows and box.statColumns == columns then return end
                    last, box.statColumns = rows, columns
                    local count = rows and #rows or 0
                    local slot = 0
                    for index = 1, count do
                        local entry = rows[index]
                        local cell = cells[index]
                        if not cell then
                            local frame = h(grid, UDim2.new(), UDim2.new(), theme.track)
                            frame.Name = "Stat" .. index
                            Z(frame, 8)
                            local label = window:Literal(M(frame, "", 11, true))
                            local value = window:Literal(M(frame, "", 15))
                            label.Name, value.Name = "StatLabel", "StatValue"
                            label.Position, label.Size = UDim2.fromOffset(10,5), UDim2.new(1,-20,0,14)
                            value.Position, value.Size = UDim2.fromOffset(10,21), UDim2.new(1,-20,0,19)
                            value.Font = i.bold
                            label.TextTruncate, value.TextTruncate = Enum.TextTruncate.AtEnd, Enum.TextTruncate.AtEnd
                            cell = {frame=frame, label=label, value=value}
                            cells[index] = cell
                        end
                        local span = entry[3] and 2 or 1
                        if slot % columns + span > columns then slot += 1 end
                        local column = slot % columns
                        cell.frame.Visible = true
                        if cell.columns ~= columns or cell.slot ~= slot or cell.span ~= span then
                            cell.columns, cell.slot, cell.span = columns, slot, span
                            cell.frame.Size = UDim2.new(span/columns, 8*span/columns-8, 0,46)
                            cell.frame.Position = UDim2.new(column/columns,8*column/columns,0,math.floor(slot/columns)*54)
                        end
                        local value = tostring(entry[2])
                        if cell.label.Text ~= entry[1] then cell.label.Text = entry[1] end
                        if cell.value.Text ~= value then cell.value.Text = value end
                        slot += span
                    end
                    for index=count+1,#cells do cells[index].frame.Visible = false end
                    grid.Size = UDim2.new(1,0,0,math.max(0,math.ceil(slot/columns)*54-8))
                    grid.Visible = count > 0
                end
                box.resizeStats = function() box.paintStats(last) end
            end
            -- Session controls belong to the first card in the same list as
            -- the settings. On phones the description moves below the button.
            local function layoutSession(box)
                local row, card = box.stateRow, box.statusCard
                if not box.stateTag then
                    card.Name = "Session"
                    local pad = card:FindFirstChildOfClass("UIPadding")
                    o(pad, { PaddingTop=UDim.new(0,10), PaddingBottom=UDim.new(0,10),
                        PaddingLeft=UDim.new(0,14), PaddingRight=UDim.new(0,14) })
                    card:FindFirstChildOfClass("UIListLayout").Padding = UDim.new(0,10)
                    local tag = M(row,"OFF",12)
                    box.stateTag = tag
                    tag.Name, tag.Size, tag.Font = "SessionState", UDim2.fromOffset(76,18), i.bold
                    tag.TextSize = 10
                    tag.TextXAlignment = Enum.TextXAlignment.Center
                    tag.BackgroundTransparency, tag.BackgroundColor3 = 0, theme.track
                    Z(tag,8)
                    R("UIPadding",tag,{PaddingLeft=UDim.new(0,12)})
                    local tile = h(row,UDim2.fromOffset(48,38),UDim2.fromOffset(14,0),theme.track)
                    tile.Name = "SessionIcon"
                    Z(tile,10)
                    local edge = F(tile,theme.border)
                    local art = uiResources.icon(tile,featureIcons[box.tab],21,theme.text)
                    art.AnchorPoint,art.Position = Vector2.new(.5,.5),UDim2.fromScale(.5,.5)
                    local function tint()
                        local colour = tag.BackgroundColor3~=theme.track and tag.BackgroundColor3 or tag.TextColor3
                        art.ImageColor3,edge.Color = colour,colour
                    end
                    Q(tag:GetPropertyChangedSignal("BackgroundColor3"),tint)
                    Q(tag:GetPropertyChangedSignal("TextColor3"),tint)
                    tint()
                    box.lamp.Parent, box.lamp.Size = tag, UDim2.fromOffset(6,6)
                    box.lamp.AnchorPoint = Vector2.new(.5,.5)
                    local function centerLamp()
                        box.lamp.Position = UDim2.new(.5,-math.floor(uiResources.measure(tag).X/2)-7,.5,0)
                    end
                    Q(tag:GetPropertyChangedSignal("Text"),centerLamp)
                    centerLamp()
                    local text = box.message.Parent
                    text:FindFirstChildOfClass("UIListLayout").Padding = UDim.new(0,3)
                    o(box.message,{TextWrapped=true,TextTruncate=Enum.TextTruncate.None,
                        AutomaticSize=Enum.AutomaticSize.Y,TextSize=18,Size=UDim2.new(1,0,0,22)})
                    if box.action then
                        box.action.AnchorPoint = Vector2.new(1,0)
                        box.action.Position = UDim2.new(1,0,0,0)
                        box.action.Size = UDim2.fromOffset(132,44)
                    end
                    if uiResources.statPages[box.tab] then uiResources.mountStats(box) end
                    local spec = uiResources.runStats[box.tab]
                    if spec then
                        local detail, home = box.detail, box.detail.Parent
                        local grid = h(card,UDim2.new(1,0,0,92))
                        grid.Name, grid.LayoutOrder, grid.Visible = "RunStats", detail.LayoutOrder, false
                        local store = h(card,UDim2.new(1,0,0,0))
                        store.Visible = false
                        local cells, values = {}, {}
                        for index, field in ipairs(spec.fields) do
                            local cell = h(grid,UDim2.new(.25,-6,0,42),UDim2.new(),theme.track)
                            cell.Name = "Stat" .. index
                            Z(cell,8)
                            local name = M(cell,field[1],11,true)
                            name.Position,name.Size = UDim2.fromOffset(10,4),UDim2.new(1,-14,0,14)
                            local value = M(cell,"",15)
                            value.Name = "StatValue"
                            value.Position,value.Size = UDim2.fromOffset(10,20),UDim2.new(1,-14,0,18)
                            value.Font, value.TextTruncate = i.bold, Enum.TextTruncate.AtEnd
                            cells[index], values[index] = cell, value
                        end
                        local function refresh()
                            local raw = detail.Text
                            local parsed = spec.matches(raw)
                            if parsed then
                                local shown = 0
                                for index, field in ipairs(spec.fields) do
                                    local value
                                    if type(field[2]) == "function" then
                                        value = field[2](raw)
                                    else
                                        value = raw:match(field[2])
                                    end
                                    values[index].Text = value or "-"
                                    -- An optional box disappears instead of showing a dash.
                                    cells[index].Visible = value ~= nil or not field.optional
                                    if cells[index].Visible then
                                        local column = shown % 4
                                        cells[index].Position = UDim2.new(column*.25,column*2,0,math.floor(shown/4)*48)
                                        shown += 1
                                    end
                                end
                                grid.Size = UDim2.new(1,0,0,math.ceil(shown/4)*48-6)
                            end
                            detail.Parent = parsed and store or home
                            grid.Visible = parsed and detail.Visible
                        end
                        Q(detail:GetPropertyChangedSignal("Text"),refresh)
                        Q(detail:GetPropertyChangedSignal("Visible"),refresh)
                        refresh()
                    end
                    box.meter = h(card,UDim2.new(1,0,0,20))
                    box.meter.LayoutOrder, box.meter.Visible = 8, false
                    local track = h(box.meter,UDim2.new(1,-70,0,6),UDim2.fromOffset(0,7),theme.track)
                    Z(track,3)
                    box.meterFill = h(track,UDim2.fromScale(0,1),nil,theme.run)
                    Z(box.meterFill,3)
                    box.meterLabel = M(box.meter,"",14)
                    box.meterLabel.Position, box.meterLabel.Size = UDim2.new(1,-68,0,0), UDim2.fromOffset(68,20)
                    box.meterLabel.TextXAlignment = Enum.TextXAlignment.Right
                end
                if box.resizeStats then box.resizeStats() end
                local narrow = y.width < 680
                box.stateTag.Position = UDim2.fromOffset(0,40)
                row.Size = UDim2.new(1,0,0,58)
                local text = box.message.Parent
                text.Position = narrow and UDim2.fromOffset(0,66) or UDim2.fromOffset(90,4)
                text.Size = UDim2.new(1,narrow and 0 or (box.action and -236 or -90),0,0)
            end
            local function placePane(pane, left, width, top)
                pane.Position = UDim2.fromOffset((y.side or 0) + left - 1, top - 1)
                pane.Size = UDim2.new(0, width + 7, 1, -top - 11)
                pane.ScrollBarThickness = 2
            end
            local function UE(L)
                if not y.mounted then
                    return
                end
                local I = L == eE.Dashboard
                local E = y.mobile and 12 or 16
                local width = (y.width or K) - 2*E
                local c = L.content
                local k = y.mobile and 100 or 108
                local listed = (y.side or 0) > 0
                local z = I and (listed and 62 or k + 10) or (listed and 114 or k + 62)
                local a = L.box
                if L.bar then
                    L.bar.Position, L.bar.Size =
                        UDim2.fromOffset((y.side or 0) + E, listed and 61 or k + 9), UDim2.new(0, width, 0, 44)
                    L.badge.Visible = not y.mobile
                    local I = y.mobile and 0 or L.dot and 64 or 51
                    L.caption.TextTruncate = Enum.TextTruncate.AtEnd
                    if L.dot then
                        L.dot.Visible = true
                        L.dot.Position = UDim2.fromOffset(y.mobile and 0 or 50, 9)
                        if y.mobile then
                            I = 13
                        end
                    end
                    L.caption.Position, L.hint.Position = UDim2.fromOffset(I, 2), UDim2.fromOffset(I, 23)
                    local c = L == eE.Misc and (y.mobile and 108 or 117) or y.mobile and 94 or 108
                    L.primary.TextSize = y.mobile and 14 or 15
                    L.primary.Size, L.primary.Position = UDim2.fromOffset(c, 34), UDim2.new(1, -c, 0, 5)
                    L.caption.Size, L.hint.Size =
                        UDim2.new(1, (-I - c) - 8, 0, 20), UDim2.new(1, (-I - c) - 8, 0, 19)
                elseif a.stateRow then
                    z = listed and 62 or k + 10
                    layoutSession(a)
                end
                placePane(c, E, width, z)
            end
            local function dE(L)
                if not y.home then
                    return
                end
                local mobile = L
                local narrow = mobile and y.width < 650
                local stats = narrow and 126 or 76
                local activity = mobile and 180 or 106
                -- Reserve space for both cards, their gaps and the pane padding on short phones.
                local available = y.height + eE.Dashboard.content.Size.Y.Offset - stats - activity - 30
                local banner = mobile and math.min(186, available) or math.clamp(y.height - 351, 145, 298)
                local top = banner + stats + 24
                y.home.Size = UDim2.new(1, 0, 0, top + activity + 3)
                y.farm.Size = UDim2.new(1, 0, 0, banner)
                local size = mobile and 70 or math.min(132, banner - 48)
                local avatar = y.profile.avatar
                avatar.Position, avatar.Size = UDim2.new(0, mobile and 12 or 24, 0.5, 0), UDim2.fromOffset(size, size)
                y.privatePortrait.Position, y.privatePortrait.Size = avatar.Position, avatar.Size
                local left = size + (mobile and 25 or 45)
                local width = mobile and y.width - left - 37 or 305
                y.layoutXP(mobile and 12 or 24, size, left, width)
                y.dashboardInfo.Position = UDim2.new(1, mobile and -48 or -52, 0, mobile and 8 or 12)
                -- Keep the star and snow line visible near the native 3:1 ratio.
                local ratio = (y.width - (mobile and 24 or 32)) / banner
                y.bannerImage.ScaleType = (ratio >= 2.8 and ratio <= 3.55) and Enum.ScaleType.Stretch or Enum.ScaleType.Crop
                if y.bannerTint then
                    y.bannerTint.Offset = Vector2.new(mobile and 0.22 or -0.22, 0)
                end
                y.handle.Position, y.handle.Size = UDim2.new(0, left, 0.5, -61), UDim2.fromOffset(mobile and width - 48 or width, 23)
                y.greeting.Position, y.greeting.Size = UDim2.new(0, left, 0.5, -38), UDim2.fromOffset(width, 52)
                y.greeting.TextSize = mobile and 31 or 44
                y.whereIcon.Position = UDim2.new(0, left, 0.5, 22)
                y.where.Position, y.where.Size = UDim2.new(0, left + 17, 0.5, 15), UDim2.fromOffset(width - 17, 23)
                y.metrics.Position, y.metrics.Size = UDim2.fromOffset(0, banner + 12), UDim2.new(1, 0, 0, stats)
                for index, cell in ipairs(y.cells) do
                    local second = narrow and index > 2
                    local columns = narrow and (second and 3 or 2) or 5
                    local col = second and index - 3 or index - 1
                    cell.Size = UDim2.new(1 / columns, 0, 0, 49)
                    cell.Position = UDim2.new(col / columns, 0, 0, narrow and (second and 69 or 8) or 13)
                    cell.Divider.Visible = col > 0
                    y.stats[index].TextSize = mobile and 18 or 22
                end
                y.sessionCard.Position, y.sessionCard.Size = UDim2.fromOffset(0, top), UDim2.new(1, 0, 0, activity)
                y.badge.Visible = true
                y.badge.Position = UDim2.fromOffset(16, 39)
                y.activityTitle.Position, y.activityTitle.Size = UDim2.fromOffset(16, 9), UDim2.fromOffset(148, 22)
                y.tag.Position, y.tag.Size = UDim2.new(mobile and 1 or 0, mobile and -104 or 169, 0, 8), UDim2.fromOffset(88, 24)
                y.activity.Position = UDim2.fromOffset(68, 36)
                y.activity.Size = mobile and UDim2.new(1,-84,0,26) or UDim2.fromOffset(281,26)
                y.summary.Position = UDim2.fromOffset(68, 63)
                y.summary.Size = mobile and UDim2.new(1,-84,0,20) or UDim2.fromOffset(281,20)
                y.progressHint.Position = UDim2.fromOffset(mobile and 16 or 365, mobile and 85 or 33)
                y.progressHint.Size = UDim2.new(1, mobile and -105 or -616, 0, 21)
                y.percent.Position = UDim2.new(1, mobile and -16 or -169, 0, mobile and 85 or 33)
                y.fill.Parent.Position = UDim2.fromOffset(mobile and 16 or 365, mobile and 111 or 64)
                y.fill.Parent.Size = UDim2.new(1, mobile and -32 or -534, 0, 6)
                y.go.Position = mobile and UDim2.fromOffset(16,126) or UDim2.new(1,-151,0,32)
                y.go.Size = mobile and UDim2.new(1,-32,0,39) or UDim2.fromOffset(135,39)
                y.stopButton.Position, y.stopButton.Size = y.go.Position, y.go.Size
            end

            local function windowSize(viewport)
                local portrait = viewport.X < 760 and viewport.X <= viewport.Y
                -- All tabs share the same viewport-based size, including Profile.
                local zoom = math.min(y.maxZoom(viewport), portrait and 1 or .92)
                local availableX = viewport.X - math.clamp(viewport.X * (portrait and .08 or .14), 24, 144)
                local availableY = viewport.Y - math.clamp(viewport.Y * .10, 28, 84)
                local side = portrait and 0 or 176
                local width = portrait and math.clamp(math.floor(availableX), 372, 640)
                    or math.clamp(math.floor(availableX / zoom) - side, 720, K)
                local minHeight = portrait and 620 or 492
                local maxHeight = portrait and 724 or math.round(width * w / K)
                local scale = math.clamp(math.min(availableX / (width + side), availableY / minHeight), .1, zoom)
                local height = math.clamp(math.floor(availableY / scale + (portrait and .5 or 0)), minHeight, maxHeight)
                return portrait, width, height, scale, side
            end
            function y.resize(L)
                tE()
                if y.revealTween then
                    y.revealTween:Cancel()
                    y.revealTween = nil
                end
                local I, width, height, scale, side = windowSize(L)
                y.side = side
                y.mobile, y.width, y.height = I, width, height
                O.Scale = scale
                local E = I
                local a = E and 48 or 56
                o(J, { Size = UDim2.fromOffset(width + side, height) })
                if y.constrain then
                    y.constrain()
                end
                o(fE, { Size = UDim2.new(1, 0, 0, a) })
                o(y.rule, { Position = UDim2.fromOffset(0, a - 1) })
                o(y.logo, { Visible = true, Position = UDim2.fromOffset(E and 10 or 16,E and 10 or 14) })
                o(XE, { Visible = true, TextSize = E and 19 or 23, Position = UDim2.fromOffset(E and 43 or 52,0), Size = UDim2.fromOffset(88,a) })
                o(GE, { Visible = not E })
                o(IE, { Position = UDim2.new(1, E and -74 or -87, 0, E and 9 or 13) })
                o(EE, { Position = UDim2.new(1, E and -112 or -129, 0, E and 9 or 13) })
                y.close.Position = UDim2.new(1, E and -38 or -46, 0, E and 6 or 10)
                y.language.Position = UDim2.new(1, I and -159 or -206, 0, E and 6 or 10)
                y.langRule.Visible = not I
                y.langRule.Position = UDim2.new(1, -144, 0, 18)
                y.expand.Position = UDim2.new(1, I and -196 or -328, 0, E and 8 or 12)
                y.expand.Size = UDim2.fromOffset(I and 34 or 112, 31)
                y.expand.TextTransparency = I and 1 or 0
                y.expandPad.PaddingLeft = UDim.new(0, I and 0 or 20)
                y.expandIcon.Position = I and UDim2.fromScale(.5,.5) or UDim2.new(0, -10, .5, 0)
                y.placeTabs()
                if uiResources.clearBar.summary then
                    uiResources.clearBar.summary.TextWrapped = true
                    uiResources.clearBar.summary.AutomaticSize = Enum.AutomaticSize.Y
                    uiResources.clearBar.summary.Size = UDim2.new(1, 0, 0, 20)
                end
                for L, f in pairs(eE) do
                    UE(f)
                end
                y.sizeFields()
                dE(I)
                if ME.multi then
                    ME.multi.arrange()
                end
                b()
                window:UpdateHome()
                y.updateHeader()
                y.fitDialogs()
            end
            local function VE(L)
                local I = L.row
                local E = 50
                local p = .48
                L.fieldWidth = p
                local c = L.title
                if c == "Desain farm" then c = "Pola farm" end
                if c == "Pilih Block / Seed" then c = "Block dan seed" end
                if c == "Pilih Seed (tanam & panen)" then
                    c = "Pilih seed"
                end
                local k = 1 - p
                o(I, { Size = UDim2.new(1, 0, 0, E) })
                o(L.actions, { Visible = false })
                o(L.caption, {
                    Position = UDim2.new(),
                    Size = UDim2.new(k, -6, 1, 0),
                    Font = i.bold,
                    TextColor3 = theme.text,
                    TextSize = 15,
                    Text = c,
                })
                if not L.box then
                    L.box = N(h(I, UDim2.new(), nil, rgb(16, 16, 16)))
                    Z(L.box, 7)
                    if not L.tap then
                        L.tap = N(uiResources.tap(I))
                        Q(L.tap.Activated, L.open)
                    end
                    F(L.box, rgb(72, 72, 72))
                    A(L.box, -9)
                end
                o(L.tap, { ZIndex = 3 })
                L.box.Name = "PickerField"
                L.box.Size, L.box.Position = UDim2.new(p,0,0,34), UDim2.new(k,0,.5,-17)
                local inset = L.slot and 38 or 12
                o(L.value, {
                    Parent = L.box, Position = UDim2.fromOffset(inset, 0),
                    Size = UDim2.new(1,-inset-29,1,0), TextTruncate = Enum.TextTruncate.AtEnd,
                    TextSize = 15, Font = i.bold,
                })
                if L.slot and not L.countBound then
                    L.countBound = true
                    local slot, count = L.slot, L.slot.badge
                    o(slot.slot, {Parent=L.box, BackgroundTransparency=1,
                        Position=UDim2.new(0,8,.5,0), Size=UDim2.fromOffset(22,22)})
                    slot.edge.Enabled = false
                    if slot.seed then
                        o(slot.seed.slot, {Parent=L.box, BackgroundTransparency=1,
                            Position=UDim2.new(0,34,.5,0), Size=UDim2.fromOffset(22,22)})
                        slot.seed.edge.Enabled = false
                    end
                    o(count, {Name="StockCount", Parent=L.box, AnchorPoint=Vector2.new(1,.5),
                        Position=UDim2.new(1,-30,.5,0), Size=UDim2.fromOffset(0,19), TextSize=12})
                    local function reserveCount()
                        L.stockWidth = count.Visible and math.max(30, math.ceil(uiResources.measure(count).X)+18) or 0
                        L.valueInset = slot.seed and slot.seed.slot.Visible and 64 or inset
                        if L.arrange then L.arrange() end
                    end
                    L.reserveCount = reserveCount
                    Q(count:GetPropertyChangedSignal("Visible"), reserveCount)
                    Q(count:GetPropertyChangedSignal("Text"), reserveCount)
                    reserveCount()
                end
            end
            local function SE(L)
                local y, I = L.row, L.caption
                if L.kind == "picker" then
                    VE(L)
                    return
                end
                if I then
                    o(I, { TextColor3 = theme.text, TextSize = 15, Font = i.bold })
                end
                if L.kind == "toggle" then
                    if L.title == "Auto recycle/trash" then I.Text = "Buang item otomatis" end
                    o(y, { Size = UDim2.new(1, 0, 0, 43) })
                    o(I, { Position = UDim2.new(), Size = UDim2.new(1, -52, 1, 0) })
                    if not L.scale then
                        L.scale = R("UIScale", L.toggle, { Scale = 1 })
                    end
                    o(L.toggle, { Size = UDim2.fromOffset(30, 17) })
                    local E = L.toggle:FindFirstChildOfClass("UICorner")
                    if E then
                        o(E, { CornerRadius = UDim.new(0.5, 0) })
                    end
                    o(L.scale, { Scale = 1.2 })
                elseif L.kind == "slider" then
                    if L.title == "Recycle saat jumlah" then I.Text = "Batas jumlah" end
                    if L.title == "Jeda sebelum lanjut (detik)" then
                        o(I, { Text = "Jeda sebelum lanjut" })
                    end
                    if L.title == "Timer berhenti (menit, 0 = mati)" then
                        o(I, { Text = "Timer berhenti · 0 = mati" })
                    end
                    if L.title == "Jeda langkah (dtk)" or L.title == "Kirim setiap (detik)" then
                        o(I, { Text = L.title == "Jeda langkah (dtk)" and "Jeda langkah" or "Kirim setiap" })
                    end
                    o(y, { Size = UDim2.new(1, 0, 0, 46) })
                    o(I, {
                        Position = UDim2.new(),
                        Size = UDim2.new(0.4, -4, 1, 0),
                        TextTruncate = Enum.TextTruncate.AtEnd,
                    })
                    o(L.value, {
                        Position = UDim2.fromScale(0.4, 0),
                        Size = UDim2.new(0.12, -7, 1, 0),
                        TextColor3 = theme.accent,
                        Font = i.bold,
                        TextSize = 15,
                    })
                    o(L.track, { Size = UDim2.new(0.48, -10, 0, 26), Position = UDim2.new(0.52, 10, 0.5, -13) })
                    o(L.knob, { BackgroundColor3 = theme.accent })
                elseif L.kind == "input" then
                    o(L.box, { Font = i.body, TextSize = 15, BackgroundColor3 = theme.base })
                    if not L.stroke then
                        L.stroke = F(L.box)
                        L.stroke.Enabled = false
                    end
                    o(L.stroke, { Enabled = true })
                    if not L.stacked then
                        o(y, { Size = UDim2.new(1, 0, 0, 48) })
                        local E = L.used > 0 and L.used + 10 or 0
                        local p = L.used > 0 and 0.32 or 0.586
                        o(I, { Position = UDim2.new(), Size = UDim2.new(p, -8, 1, 0) })
                        o(L.box, { Position = UDim2.new(p, 0, 0.5, -15), Size = UDim2.new(1 - p, -E, 0, 31) })
                    end
                elseif L.kind == "info" or L.kind == "button" or L.kind == "buttons" then
                    local detail = L.value or L.note
                    if detail then
                        detail.TextColor3, detail.TextSize = theme.muted, 14
                        detail.TextYAlignment = Enum.TextYAlignment.Top
                    end
                    if L.parts and L.title ~= "Item terpilih" then
                        L.parts.edge.Enabled = false
                        L.parts.slot.BackgroundTransparency = 1
                        L.parts.slot.Size = UDim2.fromOffset(18,18)
                        L.parts.glyph.Size = UDim2.fromOffset(18,18)
                        L.parts.glyph.ImageColor3 = theme.text
                    elseif L.glyph then
                        L.glyph.ImageColor3 = theme.text
                    end
                end
            end
            -- All widths here are in the unscaled window, including touch layouts.
            -- Size the text and its actions together whenever a translation, value
            -- or visible button changes. The row's padding is 14 x 7 on each side.
            local function fitRow(field)
                local row, title = field.row, field.caption
                local kind, actions = field.kind, row:FindFirstChild("RowActions")
                if not title or not title.Visible or field.stacked then return end
                if kind == "picker" and not field.fieldWidth then return end
                local function arrange()
                    if not row.Parent then return end
                    local scale = math.max(O.Scale,.1)
                    local width = row.AbsoluteSize.X / scale
                    if width < 1 then
                        width = (y.width or K) - (y.mobile and 24 or 32)
                    end
                    local small = width < 460
                    local inner = math.max(80, width - 28)
                    local used = 0
                    if actions and actions.Visible then
                        used = actions.AbsoluteSize.X / scale
                        if used == 0 then used = field.used or 0 end
                        if used > 0 then used += 12 end
                    end
                    title.TextSize = small and 14 or 15
                    local function lines(label, available, minimum)
                        label.TextWrapped = true
                        return math.max(minimum, math.ceil(uiResources.measure(label, available).Y)+2)
                    end
                    if kind == "picker" and field.value.Parent == field.box then
                        local fraction = small and .60 or field.fieldWidth
                        local value = field.value
                        value.TextSize = small and 14 or 15
                        local left, stock = field.valueInset or 12, field.stockWidth or 0
                        -- On narrow screens give the item name and the two counts their own lines.
                        local below = field.control.pairItems and stock > 0 and inner < 460
                        local inset = left + 29 + (below and 0 or stock)
                        local stacked = below or (field.control.pairItems and inner*fraction-inset < 108)
                            or uiResources.measure(title).X > inner*(1-fraction)-12
                            or uiResources.measure(value).X > inner*fraction-inset
                        local start = stacked and 0 or 1-fraction
                        local top = stacked and 24 or 0
                        title.Size = stacked and UDim2.new(1,0,0,20) or UDim2.new(start,-12,1,0)
                        local height = math.max(36,lines(value,inner*(1-start)-inset,18)+8)
                        value.Position = UDim2.fromOffset(left,0)
                        value.Size = UDim2.new(1,-inset,1,below and -22 or 0)
                        if field.control.pairItems then
                            local badge = field.slot.badge
                            badge.AnchorPoint = below and Vector2.new(0,1) or Vector2.new(1,.5)
                            badge.Position = below and UDim2.new(0,left,1,-6) or UDim2.new(1,-30,.5,0)
                            if below then height += 22 end
                        end
                        field.box.Position = UDim2.new(start,0,0,top)
                        field.box.Size = UDim2.new(1-start,0,0,height)
                        row.Size = UDim2.new(1,0,0,top+height+14)
                    elseif kind == "slider" then
                        local stacked = width < 540 or uiResources.measure(title).X > inner*.52-104
                        local height = stacked and lines(title,inner-100,20) or 36
                        row.Size = UDim2.new(1,0,0,stacked and height+44 or 50)
                        title.Size = stacked and UDim2.new(1,-100,0,height) or UDim2.new(.52,-104,1,0)
                        field.value.Size = stacked and UDim2.fromOffset(94,height) or UDim2.fromOffset(88,36)
                        field.value.Position = stacked and UDim2.new(1,-94,0,0) or UDim2.new(.52,-100,0,0)
                        field.value.TextSize = small and 14 or 15
                        field.track.Size = UDim2.new(stacked and 1 or .48,-14,0,26)
                        field.track.Position = stacked and UDim2.fromOffset(7,height+3) or UDim2.new(.52,7,.5,-13)
                    elseif kind == "input" then
                        local start = used > 0 and .34 or small and .40 or .52
                        local stacked = inner*(1-start)-used < 150 or uiResources.measure(title).X > inner*start-12
                        if stacked then start = 0 end
                        local top = stacked and 24 or 0
                        if field.help then
                            local labelWidth = stacked and inner or inner*start-12
                            local height = lines(field.help,labelWidth,18)
                            title.Size = UDim2.new(stacked and 1 or start,-12,0,19)
                            field.help.Position, field.help.Size = UDim2.fromOffset(0,20), UDim2.new(stacked and 1 or start,-12,0,height)
                            top = stacked and height+26 or 0
                        else
                            title.Size = stacked and UDim2.new(1,0,0,20) or UDim2.new(start,-12,1,0)
                        end
                        row.Size = UDim2.new(1,0,0,top+(field.help and not stacked and 54 or 50))
                        field.box.Position = stacked and UDim2.fromOffset(0,top) or UDim2.new(start,0,.5,-18)
                        field.box.Size = UDim2.new(1-start,-used,0,36)
                        if actions then actions.Position = stacked and UDim2.new(1,0,0,top+18) or UDim2.new(1,0,.5,0) end
                    elseif kind == "toggle" then
                        local note = field.note
                        local height = lines(title,inner-52,19)
                        local detail = note and note.Visible and lines(note,inner-52,17) or 0
                        local total = height + (detail>0 and detail+3 or 0)
                        local content = math.max(34,total+4)
                        local top = math.floor((content-total)/2)
                        row.Size = UDim2.new(1,0,0,content+14)
                        title.Position, title.Size = UDim2.fromOffset(0,top), UDim2.new(1,-52,0,height)
                        if detail > 0 then
                            note.Position, note.Size = UDim2.fromOffset(0,top+height+3), UDim2.new(1,-52,0,detail)
                        end
                    elseif kind == "info" or kind == "buttons" or kind == "button" then
                        local detail = field.value or field.note
                        local icon = field.glyph or field.parts and field.parts.slot
                        local inset = icon and icon.Size.X.Offset+10 or 0
                        local stacked = used>0 and inner-inset-used < math.max(140,uiResources.measure(title).X)
                        local reserve = inset + (stacked and 0 or used)
                        local available = inner-reserve
                        local heading = lines(title,available,19)
                        local body = 0
                        if detail then
                            detail.TextSize = small and 13 or 14
                            body = lines(detail,available,17)+3
                        end
                        local height = math.max(34,heading+body)
                        local top = math.floor((height-heading-body)/2)+2
                        row.Size = UDim2.new(1,0,0,height+18+(stacked and 40 or 0))
                        title.Position, title.Size = UDim2.fromOffset(inset,top), UDim2.new(1,-reserve,0,heading)
                        if detail then
                            detail.Position = UDim2.fromOffset(inset,top+heading+3)
                            detail.Size = UDim2.new(1,-reserve,0,body-3)
                        end
                        if icon then icon.Position = UDim2.fromOffset(0,math.floor(height/2)+2) end
                        if actions then
                            actions.AnchorPoint = stacked and Vector2.new(1,1) or Vector2.new(1,.5)
                            actions.Position = stacked and UDim2.new(1,0,1,-2) or UDim2.new(1,0,.5,0)
                        end
                    end
                end
                Q(row:GetPropertyChangedSignal("AbsoluteSize"), arrange)
                Q(title:GetPropertyChangedSignal("Text"), arrange)
                if actions then Q(actions:GetPropertyChangedSignal("AbsoluteSize"), arrange) end
                local detail = field.note or (kind ~= "slider" and field.value)
                if detail then Q(detail:GetPropertyChangedSignal("Text"), arrange) end
                field.arrange = arrange
                arrange()
            end
            function y.sizeFields()
                for card, fields in pairs(y.rows) do
                    if card:IsDescendantOf(eE.Dashboard.page) then continue end
                    for _, field in pairs(fields) do
                        if field.row.Parent and card ~= y.worldList and field.row ~= y.worldCount then
                            if field.arrange then field.arrange() else fitRow(field) end
                        end
                    end
                end
            end
            local function AE(L, I)
                return ((y.rows[L] or {}))[I]
            end
            local function DE(L, y, I, E)
                local p = AE(L, y)
                if p and I then
                    o(p.row, { Parent = I, LayoutOrder = E })
                end
                return p
            end
            local function jE(L, y, I)
                if not L or not y or L == y then
                    return
                end
                for L, E in ipairs(L:GetChildren()) do
                    if E:IsA("GuiObject") and E.Name ~= "Heading" then
                        o(E, { Parent = y, LayoutOrder = I + E.LayoutOrder })
                    end
                end
                o(L, { Visible = false })
            end
            local function lE(L, I, E, p, c)
                local k = y.byTab[L][I]
                if not k then
                    return
                end
                if E then
                    o(k.heading, { Text = E })
                end
                if p then
                    o(k.frame, { LayoutOrder = p })
                end
                k.optional = c
                return k.frame
            end
            local function JE(L, I)
                if not L then
                    return
                end
                local E = L:FindFirstChild("Heading")
                if not E then
                    return
                end
                local p = E:FindFirstChild("NexoraNote")
                if not p then
                    for I, E in ipairs(E:GetChildren()) do
                        if E:IsA("TextLabel") and E ~= y.byFrame[L].heading then
                            o(E, { Visible = false })
                        end
                    end
                    p = N(mE(D(E, "", 0, 0, 175, 36, 14, theme.muted), 39, 0))
                    p.Name, p.TextXAlignment = "NexoraNote", Enum.TextXAlignment.Right
                else
                    for I, E in ipairs(E:GetChildren()) do
                        if E:IsA("TextLabel") and (E ~= p and E ~= y.byFrame[L].heading) then
                            o(E, { Visible = false })
                        end
                    end
                end
                p.Text = I
                return p
            end
            function y.mountGroups()
                y.byTab, y.byFrame = {}, {}
                local function L(L, I, E, p)
                    local c = YE(eE[L].content, I, p, uiResources.icons[E])
                    return c
                end
                L("Growscan", "Webhook Discord", "send", 80)
                L("Auto Move", "World tujuan", "pin", 27)
                L("Auto Surg", "Auto Surg", "surg", 22)
                for L, I in pairs(eE) do
                    local E = {}
                    y.byTab[L] = E
                    for L, p in ipairs(y.groups) do
                        if B(p, I) then
                            E[p.text], y.byFrame[p.frame] = p, p
                        end
                    end
                end
            end
            local function OE(L, y)
                local I = AE(L, y)
                if not I then
                    return
                end
                local E = JE(L, "")
                if not E then
                    return
                end
                E.TextTruncate = Enum.TextTruncate.AtEnd
                if not I.updateNote then
                    if I.kind == "toggle" then
                        I.updateNote = function()
                            E.Text = I.control.Value and "Aktif" or "Nonaktif"
                        end
                        I.control.updateNote = I.updateNote
                    elseif I.kind == "picker" then
                        I.updateNote = function()
                            E.Text = I.value.Text
                        end
                        Q(I.value:GetPropertyChangedSignal("Text"), I.updateNote)
                    end
                end
                if I.updateNote then
                    I.updateNote()
                end
            end
            function window.ShowPnBPosition(L, I, E)
                y.spotText = E and "Tidak perlu (mode World)"
                    or (I and string.format("(%d,%d)", I.x, I.y) or "Belum diatur")
                if y.mounted and y.spotNote then
                    y.spotNote.Text = y.spotText
                end
            end
            local function HE(L, I, E, p)
                if not L then
                    return
                end
                local c = AE(L, "Satu pesan per baris")
                local z = AE(E, "Template aktif")
                local a = AE(p, "Auto Colour")
                local n = AE(p, "Kode warna")
                local e = AE(I, "Terkirim")
                local m = AE(I, "Terakhir")
                local o = JE(L, "")
                local t = JE(E, "")
                local x = JE(p, "")
                if not y.messageSync then
                    if o then
                        o.TextTruncate = Enum.TextTruncate.AtEnd
                    end
                    if c then
                        c.badge = N(M(c.row, "", 14, true))
                        c.badge.Position, c.badge.Size = UDim2.new(1, -54, 0, 0), UDim2.fromOffset(54, 17)
                        c.badge.TextXAlignment = Enum.TextXAlignment.Right
                    end
                    local I
                    if e and m then
                        I = N(M(L, "", 14, true))
                        I.Size, I.LayoutOrder, I.TextTruncate =
                            UDim2.new(1, 0, 0, 32), 49, Enum.TextTruncate.AtEnd
                        R("UIPadding", I, { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) })
                    end
                    local function E()
                        if not y.mounted then
                            return
                        end
                        local L = language == "en"
                        if z and o then
                            o.Text = z.value.Text
                        end
                        if c then
                            local L = 0
                            for y in c.box.Text:gmatch("[^\r\n]+") do
                                if y:find("%S") then
                                    L += 1
                                end
                            end
                            c.badge.Text = tostring(L)
                        end
                        if I then
                            local y = m.value.Text ~= "-" and m.value.Text or "—"
                            I.Text = string.format(
                                L and "Sent · %s      Last · %s" or "Terkirim · %s      Terakhir · %s",
                                e.value.Text,
                                y
                            )
                        end
                        if t and z then
                            local y = z.control.optionCount or 0
                            t.Text = y > 0 and (y .. (L and (y > 1 and " templates") or " template"))
                                or z.value.Text
                        end
                        if x and a then
                            local y = 0
                            if n then
                                for L in n.box.Text:gmatch("%S+") do
                                    y += 1
                                end
                            end
                            x.Text = (a.control.Value and translate("Aktif") or translate("Nonaktif"))
                                .. (y > 0 and (" · " .. (y .. (L and " colors" or " warna"))) or "")
                        end
                    end
                    local function p(L)
                        if L then
                            Q(L:GetPropertyChangedSignal("Text"), E)
                        end
                    end
                    p(c and c.box)
                    p(n and n.box)
                    p(e and e.value)
                    p(m and m.value)
                    p(z and z.value)
                    if z then
                        z.control.onRefresh = E
                    end
                    if a then
                        a.control.updateNote = E
                    end
                    y.messageSync = E
                end
                y.messageSync()
            end
            function y.compose()
                for L, I in pairs(y.rows) do
                    local harvest, fuel = I["Mode panen"], I["Jika Fuel Pack habis"]
                    if harvest and fuel then
                        harvest.control.onSelection = function(value)
                            fuel.row.Visible = value == "tractor"
                        end
                        harvest.control.onSelection(harvest.control.Value)
                    end
                    if L.Parent and L ~= y.worldList and not L:IsDescendantOf(eE.Dashboard.page) then
                        for L, y in pairs(I) do
                            if y.row.Parent then
                                SE(y)
                            end
                        end
                    end
                end
                local function L(L, y)
                    local I = lE(L, "Penyimpanan", nil, 40, y)
                    if I then
                        JE(I, L == "Auto Buy Pack" and "Petak pack" or "Seed dan block")
                        DE(eE[L].feature, "Gerakan penyimpanan", I, 30)
                        DE(I, "Tampilkan petak di world", I, 35)
                    end
                    return I
                end
                do
                    local I = "Build Dirt Farm"
                    local E = lE(I, "Farm", "Pengaturan farm dan bahan", 20)
                    y.stockNote = JE(E, "")
                    DE(E, "Block bangunan", E, 10)
                    local platform = DE(E, "Jenis platform", E, 11)
                    local design = AE(E, "Desain farm")
                    if platform and design then
                        design.control.onSelection = function(value)
                            platform.row.Visible = value == 4
                        end
                        design.control.onSelection(design.control.Value)
                    end
                    DE(E, "Seed per tanam", E, 12)
                    L(I, true)
                    local c = lE(I, "Progres farm", "Rute dan progres", 50)
                    local k = DE(E, "Lihat rute Dirt Farm", c, 30)
                    if k and k.note then
                        o(k.caption, { Text = "Dirt Farm" })
                        o(k.note, { Text = "Estimasi bahan dan stok" })
                        o(k.button, { Text = "Lihat rute" })
                    end
                end
                do
                    local I = "Auto PnB"
                    local E = lE(I, "Pasang & pecah", "P&B", 20)
                    local batch = lE(I, "Siklus PnB World", nil, 21)
                    if E then
                        local L = DE(E, "Pilih block", E, 12)
                        if L then
                            local y = JE(E, L.value.Text)
                            if y and not L.linkedNote then
                                L.linkedNote = true
                                Q(L.value:GetPropertyChangedSignal("Text"), function()
                                    y.Text = L.value.Text
                                end)
                            end
                        end
                        DE(E, "Mode PnB", E, 14)
                        DE(E, "Peran akun", E, 16)
                        local c = DE(E, "Simpan tempat ini", E, 17)
                        DE(E, "Tutup Steam Door BFG", E, 18)
                        if c and (c.note and c.caption) then
                            o(c.caption, { Text = "Tempat PnB" })
                            o(c.note, { Text = y.spotText or "Belum diatur" })
                            y.spotNote = c.note
                            o(c.button, { Text = "Simpan di sini" })
                        end
                    end
                    -- The World PnB limit is a farm setting, so it sits inside the main card.
                    -- The frame is kept (not its rows) because the launcher hides it outside World mode.
                    if E and batch then
                        o(batch, { Parent = E, LayoutOrder = 15, BackgroundTransparency = 1 })
                        local edge = batch:FindFirstChildOfClass("UIStroke")
                        if edge then
                            o(edge, { Enabled = false })
                        end
                        local head = batch:FindFirstChild("Heading")
                        if head then
                            o(head, { Visible = false })
                        end
                    end
                    lE(I, "Auto Recycle / Trash", nil, 50, true)
                    if L(I, false) then
                        local movement = AE(eE[I].feature, "Gerakan penyimpanan")
                        if movement then
                            o(movement.caption, { Text = "Gerakan Storage" })
                        end
                    end
                end
                do
                    local y = "Auto Plant/Harvest"
                    local I = lE(y, "Tanam & panen", "Plant/Harvest", 20)
                    DE(I, "Pilih Seed (tanam & panen)", I, 4)
                    DE(I, "Auto Plant", I, 6)
                    DE(I, "Auto Harvest", I, 8)
                    DE(I, "Mode panen", I, 10)
                    DE(I, "Jika Fuel Pack habis", I, 11)
                    L(y, true)
                end
                do
                    local I = "Clear World"
                    local E = lE(I, "Pengaturan")
                    local c = lE(I, "Next World", nil, 50, true)
                    OE(c, "Lanjut ke world berikutnya")
                    local k = lE(I, "Progres", "Target dan progres", 15)
                    local z = DE(E, "Cek world (tanpa mulai)", k, 30)
                    if z and z.button then
                        o(z.button, { Text = "Cek world" })
                        if z.note and (y.dashboard and y.dashboard.clearStock) then
                            o(z.caption, { Text = z.caption.Text })
                            o(z.note, { Text = z.note.Text })
                            y.clearInfo, y.clearInitialized = z, false
                        end
                    end
                    local a = uiResources.clearBar
                    o(a.left.Parent, { Visible = false })
                    o(a.note, { Visible = false })
                    if not a.summary then
                        local L = N(M(a.note.Parent, "", 14, true))
                        L.LayoutOrder, L.Size, L.TextTruncate =
                            3, UDim2.new(1, 0, 0, 20), Enum.TextTruncate.AtEnd
                        local function y()
                            local y = {}
                            for L, I in ipairs({ a.right, a.left, a.note }) do
                                if I.Text ~= "" then
                                    table.insert(y, I.Text)
                                end
                            end
                            L.Text = table.concat(y, " · ")
                        end
                        for L, I in ipairs({ a.right, a.left, a.note }) do
                            Q(I:GetPropertyChangedSignal("Text"), y)
                        end
                        y()
                        a.summary = L
                    end
                    DE(E, "Putaran baru (Next World)", c, 60)
                    L(I, true)
                    if c and AE(c, "Putaran ini") then
                        for L, f in ipairs({
                            "Putaran ini",
                            "Total world selesai",
                            "World selesai terakhir",
                            "Daftar world selesai",
                        }) do
                            DE(c, f, c, 40 + L)
                        end
                        local L = AE(c, "World selesai terakhir")
                        local y = AE(c, "Daftar world selesai")
                        if L and (y and (y.buttons and y.buttons[1])) then
                            o(L.caption, { Text = "Terakhir selesai" })
                            o(y.buttons[1].Parent, { Parent = L.row })
                            o(y.row, { Visible = false })
                            o(L.value, { Size = UDim2.new(1, -y.used - 18, 0, 17) })
                            o(L.caption, { Size = UDim2.new(1, -y.used - 18, 0, 18) })
                        end
                    end
                    if E and (k and c) then
                        o(E, { Visible = false })
                    end
                end
                do
                    local L = "Auto Kerja"
                    local y = lE(L, "Kotak kerja", "Mode kerja", 20)
                    local I = lE(L, "HL pengecualian")
                    local E = AE(I, "Area yang dilewati")
                    if E and E.buttons[1] then
                        o(E.caption, { Text = "HL pengecualian" })
                        o(E.buttons[1], { Text = "Pilih petak" })
                    end
                    jE(I, y, 20)
                    local p = DE(y, "Mode kerja", y, 2)
                    if p then
                        o(p.caption, { Text = "Pola kerja" })
                    end
                    local c = DE(y, "Cek kotak (tanpa mulai)", y, 80)
                    if c and c.button then
                        o(c.row, { Size = UDim2.new(1, 0, 0, 46) })
                        o(c.caption, { Visible = false })
                        if c.note then
                            o(c.note, { Visible = false })
                        end
                        o(
                            c.button.Parent,
                            { AutomaticSize = Enum.AutomaticSize.None, Size = UDim2.new(1, 0, 0, 30) }
                        )
                        o(c.button, {
                            AutomaticSize = Enum.AutomaticSize.None,
                            Size = UDim2.new(1, 0, 0, 30),
                            Text = "Cek kotak",
                        })
                    end
                    local action = DE(y, "Aksi kerja", y, 1)
                    local k = lE(L, "Auto Put Block", "Put Block", 25, false)
                    local toggle = AE(k, "Auto Put Block")
                    if action and k and toggle and window.OnKerjaStart then
                        o(toggle.row, { Visible = false })
                        action.control.onSelection = function(mode)
                            k.Visible = mode == "put"
                        end
                        action.control.onSelection(action.control.Value)
                    end
                    OE(lE(L, "Multi world", nil, 30, true), "Multi world (auto next)")
                end
                do
                    local L = "Growscan"
                    local I = lE(L, "Scan world", "Pengaturan scan", 20)
                    local E = lE(L, "Hasil scan", nil, 25)
                    local p = lE(L, "Webhook Discord", nil, 30, true)
                    local webhook = DE(I, "Webhook Discord", p, 10)
                    o(p, { Visible = webhook ~= nil })
                    local summary = AE(I, "Ringkasan world")
                    if summary then o(summary.row, { Visible = false }) end
                    if E then o(E, { Visible = window.scanReport ~= nil }) end
                    local c = AE(I, "Terakhir scan")
                    if c and (c.buttons and (c.buttons[1] and y.scan)) then
                        o(c.buttons[1], { Visible = false })
                        o(c.value, { Size = UDim2.new(1, c.buttons[2] and -115 or 0, 0, 18) })
                    end
                end
                do
                    local y = "Auto Buy Pack"
                    local pack = lE(y, y, "Pembelian", 20)
                    DE(pack, "Pilih pack", pack, 2)
                    DE(pack, "Jumlah pack", pack, 3)
                    jE(lE(y, "Biaya pembelian"), pack, 10)
                    L(y, false)
                end
                do
                    local L = "Auto Move"
                    local y = lE(L, "Daftar world", "World asal", 20)
                    local I = lE(L, "Batas loop", "Rute dan loop", 30, false)
                    local E = lE(L, "World tujuan", nil, 27)
                    for L, I in pairs({ Asal = "World asal", Tujuan = "World tujuan" }) do
                        local E = AE(y, L)
                        if E then
                            o(E.caption, { Text = I })
                        end
                    end
                    local door = DE(y, "Door to door", I, 2)
                    local source, destination = AE(y, "Door asal"), AE(y, "Door tujuan")
                    if door and source and destination then
                        door.control.updateNote = function()
                            source.row.Visible = door.control.Value
                            destination.row.Visible = door.control.Value
                        end
                        door.control.updateNote()
                    end
                    for L, f in ipairs({ "Tujuan", "Petak tujuan", "Door tujuan" }) do
                        DE(y, f, E, L)
                    end
                    if #eE[L].box.starts == 1 and eE[L].box.action then
                        o(eE[L].feature, { Visible = false })
                    end
                end
                do
                    local location = lE("Auto Fishing", "Tempat memancing", "Posisi dan bait", 20)
                    local feature = eE["Auto Fishing"].feature
                    if location then
                        jE(feature, location, 0)
                        DE(feature, "Pilih bait", location, 1)
                        for order, key in ipairs({ "Posisi darat", "Petak air", "Pancing", "Sisa bait", "Sesi memancing" }) do
                            local field = DE(location, key, location, order + 1)
                            if field and key == "Sesi memancing" then y.fishingSummary = field.row end
                        end
                    end
                end
                do
                    local L = "Auto Surg"
                    local I = eE[L].feature
                    local E = lE(L, L, "Robot dan operasi", 20)
                    jE(I, E, 0)
                    for L, f in ipairs({
                        "Target",
                        "Auto pasang robot",
                        "Jeda langkah (dtk)",
                        "Loop",
                        "Jika tool habis",
                    }) do
                        DE(I, f, E, L)
                    end
                    local p = lE(L, "Petak & stok", "Petak dan stok", 30)
                    local c = AE(p, "Stok robot & tool")
                    if c then
                        o(c.caption, { Text = "Stok robot dan tool" })
                    end
                    if p then
                        y.surgNote = JE(p, "")
                    end
                    local k = AE(I, "Loop")
                    if k then
                        o(k.row, { Size = UDim2.new(1, 0, 0, 54) })
                        o(k.caption, { Size = UDim2.new(0.45, 0, 0, 19) })
                        if not k.help then
                            k.help = N(M(k.row, "0 berarti tanpa batas", 14, true))
                            k.help.Position, k.help.Size = UDim2.fromOffset(0, 20), UDim2.new(0.45, 0, 0, 18)
                            k.help.TextTruncate = Enum.TextTruncate.AtEnd
                        end
                        o(k.box, {
                            Position = UDim2.new(0.48, 0, 0.5, -15),
                            Size = UDim2.new(0.52, -k.used - 12, 0, 31),
                            PlaceholderText = "0",
                            TextXAlignment = Enum.TextXAlignment.Right,
                        })
                    end
                end
                do
                    local L = "Auto Spam"
                    local I = lE(L, "Daftar pesan", "Pesan dan interval", 20)
                    local E = lE(L, "Auto Spam")
                    local p = lE(L, "Status", nil, 50, true)
                    if I and E then
                        DE(E, "Kirim setiap (detik)", I, 24)
                        jE(E, I, 25)
                        local L = AE(I, "Pratinjau berikutnya")
                        local c = AE(p, "Status")
                        if L and (c and (c.buttons and c.buttons[1])) then
                            o(c.buttons[1].Parent, { Parent = L.row })
                            o(L.value, { Size = UDim2.new(1, -c.used - 16, 0, 18), TextColor3 = theme.accent })
                            o(L.caption, { Size = UDim2.new(1, -c.used - 16, 0, 18) })
                            -- HE keeps the last successful message or send error in the main card.
                            o(p, { Visible = false })
                        else
                            jE(p, I, 36)
                        end
                    end
                    OE(lE(L, "Posisi menetap", nil, 40, true), "Posisi aktif")
                    HE(I, p, lE(L, "Template pesan", nil, 30, true), lE(L, "Auto Colour", nil, 35, true))
                end
                do
                    local L = "Misc"
                    local I = lE(L, "Perlindungan", nil, 20)
                    DE(I, "Auto rejoin", I, 5)
                    DE(I, "Anti-AFK", I, 6)
                    if y.privacy and y.appearance then
                        o(y.privacy, { Parent = y.appearance, LayoutOrder = 2, Size = UDim2.new(1, 0, 0, 43) })
                        local L = y.privacy:FindFirstChildOfClass("UIPadding")
                        local E = y.privacyButton:FindFirstChildOfClass("UICorner")
                        if E then
                            o(E, { CornerRadius = UDim.new(0.5, 0) })
                        end
                        if L then
                            o(L, { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) })
                        end
                        if not y.privacyLine then
                            y.privacyLine =
                                N(h(y.privacy, UDim2.new(1, 28, 0, 1), UDim2.fromOffset(-14, 0), theme.border))
                        end
                        local p = y.privacy:FindFirstChildOfClass("TextLabel")
                        if p then
                            o(p, { Font = i.bold, TextSize = 15 })
                        end
                    end
                    OE(lE(L, "Performa"), "Hemat performa")
                    for f, X in ipairs({
                        "Performa",
                        "Webhook Discord",
                        "Pemain lain",
                        "Berhenti otomatis",
                        "Penyimpanan akun",
                        "Tampilan",
                    }) do
                        lE(L, X, nil, 20 + f, true)
                    end
                end
                do
                    local L = "Auto Rotasi"
                    local I = lE(L, "Daftar world farm", "World farm", 14)
                    if I then
                        y.farmsGroup = y.byFrame[I]
                        y.countNote = JE(I, "")
                        if y.drawTable then
                            for L, y in pairs(y.rows[I] or {}) do
                                if
                                    y.title == "Nama world"
                                    or y.title == "Tambah world"
                                    or y.title == "World tersimpan"
                                then
                                    o(y.row, { Visible = false })
                                end
                            end
                            if y.worldCount then
                                o(y.worldCount, { Visible = false })
                            end
                        end
                    end
                    lE(L, "Auto Recycle / Trash", nil, 60, true)
                    local E = lE(L, "Penyimpanan", nil, 30, true)
                    if E then
                        local movement = DE(eE[L].feature, "Gerakan penyimpanan", E, 30)
                        if movement then
                            o(movement.caption, { Text = "Gerakan Storage" })
                        end
                        DE(E, "Tampilkan petak di world", E, 35)
                        JE(E, "Drop block dan seed")
                    end
                    local p = lE(L, "Save seed terpisah", "Save Seed dan Auto Buy Pack", 40, true)
                    local c = p and AE(p, "World save seed")
                    if c then
                        o(c.caption, { Text = "World save" })
                    end
                    local farm = lE(L, "Rotasi farm", "Pengaturan farm", 11)
                    local pnb = lE(L, "Pengaturan PnB", nil, 24, true)
                    DE(farm, "Pilih Block / Seed", farm, 2)
                    DE(farm, "Mode panen", farm, 3)
                    DE(farm, "Jika Fuel Pack habis", farm, 4)
                    DE(pnb, "Mode PnB", farm, 5)
                    DE(farm, "Progres rotasi", I, 36)
                    -- Its spot buttons already exist per world in the farm list.
                    if pnb then
                        o(pnb, { Visible = false })
                    end
                    y.saveNote = JE(p, "")
                end
            end
            local function uE()
                o(J, { BackgroundColor3 = theme.base })
                o(J:FindFirstChildOfClass("UICorner"), { CornerRadius = UDim.new(0, 17) })
                o(q, { Color = theme.border })
                y.mountGroups()
                gE()
                ZE()
                for L, y in ipairs(y.groups) do
                    d(y)
                    if y.text == "Save seed terpisah" then
                        o(y.heading, { Text = "World save & Save Seed" })
                    end
                end
                y.compose()
                for _, group in ipairs(y.groups) do
                    if not B(group,eE.Dashboard) then fitHeading(group) end
                end
                U()
                xE()
                sE()
            end
            function y.mount(L)
                if y.mounted then
                    return
                end
                y.mounted = true
                styleControls()
                if y.privacyPaint then
                    y.privacyPaint()
                end
                for L, y in pairs(y.rows) do
                    for L, y in pairs(y) do
                        if y.repaint and y.row.Parent then
                            y.repaint(y.control.Value)
                        end
                        if y.refreshUnit then
                            y.refreshUnit()
                        end
                        if y.resizeText then
                            y.resizeText()
                        end
                        if y.kind == "picker" and y.title == "Mulai dari" then
                            y.control:Set(y.control.Value, false)
                        end
                    end
                end
                y.height = nil
                if not y.close then
                    oE()
                end
                for L, y in ipairs(y.extra) do
                    y.Visible = true
                end
                uE()
                L:UpdateHome()
                for L, y in pairs(eE) do
                    local E = y.box
                    x(E)
                end
                if y.spam then
                    y.spam.paintAction()
                end
                b()
                LE()
                y.placeTabs()
                L:SelectTab(L.activeTab)
                print("[Nexora] Profile ready")
            end
        end
        function window.OnDestroy(L, f)
            N = f
        end
        local function UE()
            if not window.alive then
                return false
            end
            window.alive = false
            for L, f in ipairs(window.connections) do
                f:Disconnect()
            end
            table.clear(window.connections)
            if N then
                N()
            end
            return true
        end
        function window.Destroy(L)
            if UE() then
                l:Destroy()
            end
        end
        Q(l.Destroying, UE)
        return window
    end

return createInterface
