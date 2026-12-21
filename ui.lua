-- Nexora UI v4.54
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
        local translations = {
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
            ["1. Pakai Fishing Rod.\n2. Pilih bait dan ketuk pijakan di darat dekat air.\n3. Tekan Mulai. Aktifkan Auto rejoin di Misc untuk kembali setelah relog."] = "1. Equip a Fishing Rod.\n2. Select bait and tap a spot on land next to water.\n3. Press Start. Enable Auto rejoin in Misc to return after reconnecting.",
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
            ["Mode tampilan"] = "Display mode",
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
            ["Gems didapat"] = "Gems earned",
            ["Masuk world farm dulu"] = "Enter a farm world first",
            ["Tampilan dan preferensi akun"] = "Appearance and account preferences",
            ["World save & Save Seed"] = "Save world & Save Seed",
            ["Buka menu"] = "Open menu",
            ["Dihentikan dari Mini HUD"] = "Stopped from Mini HUD",
            Tampilan = "Appearance",
            ["Tampilan antarmuka"] = "Interface",
            Lama = "Original",
            ["Buka semua"] = "Expand all",
            Ringkas = "Collapse",
            Pemula = "Beginner",
            Lanjutan = "Advanced",
            Utilitas = "Utilities",
            ["Akses cepat"] = "Quick access",
            ["Panduan pemula"] = "Beginner guide",
            ["Buka fitur"] = "Open feature",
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
            ["Pilih pack dan petak penyimpanan."] = "Choose a pack and storage tiles.",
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
            ["1. Masuk world.\n2. Pilih Mode scan (Semua, Seed ditanam, Terpasang FG/BG, Melayang, atau Display Box).\n3. Tekan Scan untuk menghitung seluruh pohon/seed tertanam (termasuk jumlah matang & tumbuh), block/background terpasang, item melayang (Gems), dan isi Display Box.\n4. Pakai Filter item untuk mencari nama/ID tertentu, atau tekan Lihat list untuk tabel lengkap per kategori."] = "1. Enter a world.\n2. Choose a Scan mode (All, Planted seeds, Placed FG/BG, Floating, or Display Box).\n3. Press Scan to count planted seeds/trees (with ripe & growing counts), placed blocks/backgrounds, floating items (Gems), and Display Box contents.\n4. Use Filter item to search by name/ID, or press View list for the full grouped table.",
            ["1. Isi satu pesan per baris. Pesan dikirim berurutan.\n2. Simpan salinan untuk membuat template. Perubahan disimpan ke template aktif.\n3. Pilih posisi dan interval. Auto Colour menambahkan kode warna bergantian. Matikan lewat toggle atau F8.\n\nSimpan di sini mengunci posisi di world ini. Aktifkan Auto rejoin di Misc untuk kembali setelah rejoin. Hapus posisi untuk berjalan bersama fitur lain."] = "1. Enter one message per line. Messages are sent in order.\n2. Save a copy to create a template. Changes are saved to the active template.\n3. Choose a position and interval. Auto Colour cycles through colour codes. Stop with the switch or F8.\n\nSave here locks your position in this world. Enable Auto rejoin in Misc to return after rejoining. Clear the position to run alongside other features.",
            ["Rotasi farm"] = "Farm rotation",
            Rotasi = "Rotation",
            Profil = "Profile",
            Sesi = "Session",
            Versi = "Version",
            Perangkat = "Device",
            ["Fitur aktif"] = "Active feature",
            ["Lama sesi"] = "Session time",
            ["Tidak ada"] = "None",
            ["Pengguna Nexora online"] = "Nexora users online",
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
            ["Panen seluruh farm, kumpulkan hasil, PnB sampai Block habis, tanam kembali, lalu lanjut ke world berikutnya. Setelah world terakhir, ulang dari world pertama."] = "Harvest the farm, collect drops, PnB until Blocks run out, replant, and continue to the next world. After the last world, repeat from the first.",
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
            ["Tombol panik (stop + sembunyikan menu)"] = "Panic key (stop + hide menu)",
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
            ["Tutup menu game atau geser karakter sedikit secara manual. Bila tetap diam, tekan F8 lalu nyalakan lagi."] = "Close the game menu or move the character slightly. If still stuck, press F8 and restart.",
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
            ["Tombol panik"] = "Panic key",
            ["Batas FPS"] = "FPS limit",
            ["Unload skrip"] = "Unload script",
            ["Tutup script"] = "Close script",
            ["Terakhir selesai"] = "Last completed",
            ["Pilih seed"] = "Select seed",
            Tutup = "Close",
            Kembali = "Back",
            Menutup = "Closing",
            ["OFF. Isi daftar world, pilih Seed dan jumlah world."] = "OFF. Add worlds, select a Seed and world count.",
            ["OFF. Nyalakan Auto Kerja untuk mulai."] = "OFF. Enable Auto Work to start.",
            ["OFF. Nyalakan Build untuk mulai."] = "OFF. Enable Build to start.",
            ["OFF. Nyalakan Clear World untuk mulai."] = "OFF. Enable Clear World to start.",
            ["OFF. Pilih Seed lalu nyalakan Auto Plant."] = "OFF. Select a Seed and enable Auto Plant.",
            ["OFF. Pilih block lalu nyalakan Auto PnB."] = "OFF. Select a block and enable Auto PnB.",
            ["Auto PnB selesai · stok Block habis"] = "Auto PnB complete · Block stock exhausted",
            ["Auto PnB · memastikan stok Block habis"] = "Auto PnB · confirming Block stock is exhausted",
            ["Menunggu PnB tuntas: stok Block dan seluruh hasil PnB harus selesai diambil"] = "Waiting for PnB to finish: all Blocks and PnB drops must be collected",
            ["Block habis; melanjutkan Plant pada petak kosong"] = "Blocks exhausted; continuing to Plant on empty tiles",
            ["Panen matang selesai; menyiapkan PnB dari stok Block"] = "Ripe harvest complete; preparing PnB from Block stock",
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
            ["Dihentikan dengan F8"] = "Stopped with F8",
            ["Dihentikan dengan tombol panik"] = "Stopped with panic key",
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
            ["1. Berdiri di lantai utuh (atau simpan Tempat PnB).\n2. Pilih block dan mode PnB.\n3. Kosongkan petak target sesuai mode: 2 di kiri, 2 di kanan, atau 3 di atas kepala.\n4. Pilih Peran akun (Break only untuk akun kedua di petak yang sama).\n5. Nyalakan Auto PnB."] = "1. Stand on a solid floor (or save a PnB position).\n2. Select a block and PnB mode.\n3. Clear the target tiles for that mode: 2 on the left, 2 on the right, or 2 above.\n4. Choose the account role (Break only for a second account on the same tile).\n5. Enable Auto PnB. It stops when Block stock is exhausted.",
            ["1. Pilih Seed tanaman.\n2. Atur Penyimpanan Seed/Block: tekan Pilih petak, lalu ketuk petak di world.\n3. Nyalakan Auto Plant, Auto Harvest, atau keduanya."] = "1. Select a crop Seed.\n2. Configure Seed/Block Storage: click Select tiles, then tap world tiles.\n3. Enable Auto Plant, Auto Harvest, or both.\n4. Choose Storage movement: Automatic, Respawn, or Walk only. The same choice applies to Auto PnB and Auto Rotation.",
            ["1. Tambahkan nama world (maksimal 10), lihat daftar lewat Lihat list, lalu pilih jumlah world aktif.\n2. Pilih Seed untuk seluruh farm.\n3. Siapkan petak Seed/Block pada tab Auto Rotasi di setiap world. Atur posisi dan mode PnB pada kartu Pengaturan PnB di tab ini.\n4. Nyalakan Auto Rotasi. STOP/F8 menghentikan seluruh rotasi; nyalakan lagi untuk lanjut."] = "1. Add up to 10 worlds, open View list, and choose the active world count.\n2. Select a Seed for all farms.\n3. Configure Seed/Block storage in Auto Rotation in each world. Save the PnB position and choose its mode in PnB settings.\n4. Enable Auto Rotation. STOP/F8 stops the rotation; enable it again to resume.",
            ["1. Pilih desain farm, mulai dari bawah/atas, dan block bangunan (desain Dirt + platform: pilih juga Jenis platform).\n2. (Opsional) atur Penyimpanan Seed/Block: tekan Pilih petak, lalu ketuk petak di world.\n3. (Opsional) tekan Lihat rute Dirt Farm.\n4. Nyalakan Build Dirt Farm.\n\nProgres tersimpan otomatis dan bisa dilanjutkan setelah relog."] = "1. Select a farm design, starting direction and building block (for Dirt + platform, also select a platform type).\n2. Optionally configure Seed/Block Storage: click Select tiles, then tap world tiles.\n3. Optionally click View Dirt Farm route.\n4. Enable Build Dirt Farm.\n\nProgress is saved automatically and can resume after rejoining.",
            ["1. Masuk world yang bisa diedit.\n2. Bawa Dirt untuk pijakan sementara.\n3. Atur Penyimpanan: tekan Pilih petak, lalu ketuk petak di world.\n4. Tekan Cek world, lalu nyalakan Clear World.\n\nNyalakan lagi setelah berhenti untuk lanjut. Aktifkan Next World untuk meneruskan putaran; penyimpanan disiapkan dekat pintu tiap world."] = "1. Enter a world you can edit.\n2. Carry Dirt for temporary footholds.\n3. Configure Storage: click Select tiles, then tap world tiles.\n4. Click Check world, then enable Clear World.\n\nRestart after stopping to resume. Enable Next World to continue the round; storage is prepared near each world entrance.",
            ["1. Masuk world kerja dan berdiri di jalur antar kotak.\n2. Di HL pengecualian tekan Pilih HL, ketuk HL/SL akses masuk yang harus dilewati, lalu Selesai. Pilihan tersimpan per world.\n3. Pilih Mode kerja: Teratur menyapu per baris; Acak maju sedikit melewati kolom block lalu mundur sambil break, diselingi gerak biasa. Dua tile atas-bawah memakai pola gerak yang sama selama lantainya aman. Keduanya menyelesaikan baris saat ini sebelum pindah.\n4. Pastikan area kerja mengizinkan akunmu untuk break, lalu nyalakan Auto Kerja.\n\nTanpa pengecualian, semua area HL/SL berizin dikerjakan. Setelah selesai, Auto Kerja menunggu block baru."] = "1. Enter the work world and stand in a path between boxes.\n2. Under Excluded HL, click Select HL, tap the HL/SL areas to skip, then Done. Selections are saved per world.\n3. Choose Ordered for row sweeps, or Random to step past block columns then break while backing up. Upper/lower tiles share movement while the floor is safe. Both modes finish the current row before moving on.\n4. Check native break permissions, then enable Auto Work.\n\nWithout exclusions, all permitted HL/SL areas are processed. Once finished, Auto Work waits for new blocks.",
            ["1. Nyalakan opsi yang diperlukan; pilihan tersimpan.\n2. Pemain lain: pilih tindakan dan aktifkan kategori pemicunya. Kategori OFF diabaikan. Jeda berakhir setelah semua pemain yang dipantau pergi.\n3. Timer berhenti dihitung sejak sebuah fitur dinyalakan; 0 = mati.\n4. Tombol panik menghentikan semua fitur dan menyembunyikan menu; tekan lagi untuk menampilkannya."] = "1. Enable the options you need; choices are saved.\n2. Other players: choose an action and enable the roles that trigger it. Disabled roles are ignored. Pauses end once all monitored players leave.\n3. The stop timer starts when a feature starts; 0 disables it.\n4. The panic key stops all features and hides the menu; press it again to show the menu.",
            ["Membangun farm bertingkat dari block pilihan (bawaan Dirt): gali lantai bawah sampai bedrock, lalu bangun lantai atas. Saat block habis, skrip tanam/panen Seed block itu dulu lalu lanjut."] = "Build a farm using your selected block (Dirt by default): dig lower floors to bedrock, then build upper floors. When Blocks run out, plant/harvest their Seeds before continuing.",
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
            ["Auto buy pack"] = "Auto buy pack",
            ["Beli pack otomatis pakai gems & drop ke world save yang sama."] = "Automatically buy packs with gems & drop to the same save world.",
            ["Pilih pack"] = "Select pack",
            ["Drop tiap (pack)"] = "Drop every (packs)",
            ["Petak save pack"] = "Pack save tiles",
            ["Status buy pack"] = "Buy pack status",
            ["Save seed & Buy pack"] = "Save seed & Buy pack",
            ["WORLD SAVE BERSAMA"] = "SHARED SAVE WORLD",
            ["SAVE SEED"] = "SAVE SEED",
            ["AUTO BUY PACK"] = "AUTO BUY PACK",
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
            ["File akun rusak · buka Misc > Penyimpanan akun untuk reset aman"] = "Corrupt account file · open Misc > Account storage for safe reset",
            ["File penyimpanan akun terpotong atau rusak (biasanya karena Roblox crash saat menyimpan)."] = "The account storage file was truncated or corrupted (usually after a Roblox crash while saving).",
            ["Buka tab Misc lalu tekan Reset file rusak pada kartu Penyimpanan akun (file lama tetap diarsipkan ke .corrupt.json), atau hapus file tersebut lalu muat ulang skrip."] = "Open the Misc tab and click Reset corrupt file in the Account storage card (the damaged file is archived to .corrupt.json), or delete that file and reload the script.",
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
            if language ~= "en" or L == "" then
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
            card = rgb(25, 25, 25),
            border = rgb(52, 52, 52),
            text = rgb(248, 248, 248),
            muted = rgb(189, 189, 189),
            track = rgb(36, 36, 36),
            idle = rgb(120, 120, 120),
            selected = rgb(49, 49, 49),
            accent = rgb(245, 245, 245),
            soil = rgb(133, 88, 55),
            badge = rgb(32, 32, 32),
            run = rgb(116, 198, 88),
            wait = rgb(238, 180, 66),
            error = rgb(238, 104, 84),
            off = rgb(78, 71, 64),
            warnBg = rgb(52, 43, 24),
            errorBg = rgb(58, 30, 26),
            stop = rgb(156, 56, 42),
            runBg = rgb(42, 84, 33),
        }
        local uiResources = {
            layout = {
                groups = {},
                controls = {},
                fields = {},
                extra = {},
                pins = {},
                advanced = uiOptions.advanced == true,
            },
            head = rgb(17, 17, 17),
            hint = rgb(169, 169, 169),
            dark = rgb(0, 0, 0),
            runText = rgb(201, 231, 185),
            stopEdge = rgb(138, 58, 46),
            white = rgb(255, 255, 255),
            regular = Enum.Font.BuilderSans,
            rows = {},
            heads = {},
            edges = setmetatable({}, { __mode = "k" }),
            pads = setmetatable({}, { __mode = "k" }),
            icons = {
                sprout = "100091687832508",
                box = "101768155599700",
                archive = "122180020814574",
                pin = "84279202219901",
                grid = "81344910161871",
                search = "121018724060431",
                x = "110786993356448",
                replace = "128404082279430",
                square = "86304921356806",
                locate = "84467676590391",
                check = "85262178816537",
                clock = "121808839832144",
                users = "115398113982385",
                hammer = "83545120140895",
                bars = "105389816384108",
                toggle = "90411952142550",
                sliders = "85538382643347",
                shield = "110987169760162",
                gauge = "110273524101447",
                dashed = "136905537847606",
                pickaxe = "105888023317688",
                pie = "113412261630136",
                wall = "112878522258821",
                flag = "78183383236196",
                eye = "100033680381365",
                refresh = "138133190015277",
                footprints = "139192589041315",
                packageSearch = "95465120894145",
                megaphone = "118759541854879",
                send = "127751956873796",
                recycle = "140417023381961",
                trash = "109843431391323",
                shop = "71885477293226",
                gem = "112904952151156",
            },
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
        local K, w = 860, 628
        local B
        window.OnLanguageChanged = function()
            if uiResources.layout.active then
                uiResources.layout.updateHeader()
            end
            if uiResources.layout.placeTabs then uiResources.layout.placeTabs() end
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
        local function C(L, y, I)
            if uiResources.layout.active then
                return
            end
            return R("UIGradient", L, {
                Name = "OriginalFinish",
                Rotation = I or 90,
                Color = ColorSequence.new(Color3.new(1, 1, 1), Color3.new(y, y, y)),
            })
        end
        do
            local function L(L, y, I)
                return ColorSequence.new({
                    ColorSequenceKeypoint.new(0, rgb(255, 255, 255)),
                    ColorSequenceKeypoint.new(0.46, L),
                    ColorSequenceKeypoint.new(0.91, y),
                    ColorSequenceKeypoint.new(1, I),
                })
            end
            local y = {
                primary = L(rgb(242, 250, 241), rgb(227, 242, 223), rgb(216, 233, 211)),
                secondary = L(rgb(230, 233, 231), rgb(178, 186, 183), rgb(148, 155, 153)),
                field = L(rgb(242, 244, 242), rgb(224, 230, 226), rgb(207, 217, 211)),
                shortcut = L(rgb(247, 249, 247), rgb(227, 233, 228), rgb(216, 225, 218)),
                rim = L(rgb(177, 188, 180), rgb(112, 122, 116), rgb(89, 97, 93)),
            }
            uiResources.raised, uiResources.lip = rgb(46, 46, 46), rgb(77, 77, 77)
            uiResources.leaf, uiResources.leafEdge, uiResources.ink =
                rgb(244, 244, 244), rgb(252, 252, 252), rgb(15, 15, 15)
            uiResources.commands = setmetatable({}, { __mode = "k" })
            local I = {
                Warp = { rgb(58, 85, 61), rgb(102, 149, 98), rgb(204, 251, 181) },
                Hapus = { rgb(73, 55, 51), rgb(125, 91, 83), rgb(255, 209, 194) },
            }
            function uiResources.command(L, y)
                local E = I[y]
                if not E then
                    return
                end
                uiResources.commands[L] = y
                L.BackgroundColor3 = uiResources.layout.active and E[1] or theme.track
                uiResources.edges[L].Color = uiResources.layout.active and E[2] or theme.border
                L.TextColor3 = uiResources.layout.active and E[3] or theme.text
            end
            function uiResources.finish(L, I, E, p)
                local c = uiResources.layout.active == true
                local k = R("UIGradient", L, {
                    Name = "R3Finish",
                    Enabled = c,
                    Rotation = I == "shortcut" and 62 or 86,
                    Color = y[I],
                })
                if E then
                    R("UIGradient", E, { Name = "R3Finish", Enabled = c, Rotation = 90, Color = y.rim })
                end
                p = p or L;
                (p:GetPropertyChangedSignal("GuiState")):Connect(function()
                    if not k.Enabled then
                        return
                    end
                    local L = p.GuiState
                    local y = L == Enum.GuiState.Press and -0.32 or L == Enum.GuiState.Hover and 0.22 or 0
                    v(k, { Offset = Vector2.new(0, y) })
                end)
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
            else
                C(E, 0.88)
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
        local function A(L, y, I)
            local E = h(L, UDim2.fromOffset(11, 11), UDim2.new(1, y, 0.5, 0))
            E.AnchorPoint = Vector2.new(1, 0.5);
            (h(E, UDim2.fromOffset(6, 1), UDim2.fromOffset(1, 5), I or theme.muted)).Rotation = 45
            (h(E, UDim2.fromOffset(6, 1), UDim2.fromOffset(5, 5), I or theme.muted)).Rotation = -45
            return E
        end
        local function D(L, y, I)
            local E = I < 20
            local p = E and 2 or 3
            local c = P(L, "", true)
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
                    v(c, { BackgroundColor3 = L and theme.accent or theme.idle })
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
            ResetOnSpawn = false,
            DisplayOrder = 1000,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
            IgnoreGuiInset = false,
        })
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
        C(J, 0.66)
        local q = F(J, Color3.new(1, 1, 1))
        R("UIGradient", q, {
            Name = "OriginalFinish",
            Rotation = 35,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, rgb(76, 76, 76)),
                ColorSequenceKeypoint.new(0.4, theme.border),
                ColorSequenceKeypoint.new(1, theme.border),
            }),
        })
        local O = R("UIScale", J, {})
        local function H(L, y, I, p)
            if tweenService.Create then
                (tweenService:Create(
                    L,
                    TweenInfo.new(I or 0.22, p or Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
                    y
                )):Play()
                return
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
                y.Scale = L.active and math.min(1, ((L.width or K) - 20) / I[1], ((L.height or w) - 20) / I[2])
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
            if uiResources.layout.active then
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
        R("UIGradient", fE, {
            Name = "OriginalFinish",
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.86),
                NumberSequenceKeypoint.new(0.42, 1),
                NumberSequenceKeypoint.new(1, 1),
            }),
        })
        uiResources.layout.logo = V(fE, 28, 14, 12)
        local XE = M(fE, 'Nexora', 18)
        XE.RichText = true
        XE.Position, XE.Size, XE.Font =
            UDim2.fromOffset(50, 0), UDim2.fromOffset(78, 52), Enum.Font.BuilderSansExtraBold
        local GE = M(fE, uiOptions.version, 11, true)
        GE.Position, GE.Size = UDim2.fromOffset(130, 3), UDim2.fromOffset(56, 52)
        local yE = M(fE, "", 16)
        yE.Name, yE.Position, yE.Size, yE.Font =
            "Title", UDim2.fromOffset(204, 0), UDim2.new(1, -600, 1, 0), i.bold
        do
            XE.Font, XE.TextSize, yE.Font, yE.TextSize = i.body, 16, i.body, 15
        end
        local IE = P(fE, "")
        IE.Position, IE.Size = UDim2.new(1, -42, 0, 11), UDim2.fromOffset(30, 30)
        local EE = P(fE, "?") or nil
        if EE then
            EE.Name, EE.Position, EE.Size = "Help", UDim2.new(1, -78, 0, 11), UDim2.fromOffset(30, 30)
            EE.TextColor3, EE.TextSize, EE.Visible = theme.muted, 16, false
        end
        h(IE, UDim2.fromOffset(12, 2), UDim2.fromOffset(9, 14), theme.muted)
        uiResources.layout.rule = h(J, UDim2.new(1, 0, 0, 1), UDim2.fromOffset(0, 52), theme.border)
        uiResources.layout.bottom = h(J, UDim2.new(1, 0, 0, 1), UDim2.new(0, 0, 1, -36), theme.border)
        local kE = {
            Dashboard = "rbxassetid://139929981863901",
            ["Build Dirt Farm"] = "rbxassetid://112878522258821",
            ["Auto PnB"] = "rbxassetid://105888023317688",
            ["Auto Buy Pack"] = "rbxassetid://71885477293226",
            ["Auto Rotasi"] = "rbxassetid://138133190015277",
            ["Auto Plant/Harvest"] = "rbxassetid://100091687832508",
            ["Clear World"] = "rbxassetid://133957773112410",
            ["Auto Kerja"] = "rbxassetid://97261141732706",
            ["Auto Move"] = "rbxassetid://121886242955173",
            ["Auto Fishing"] = "rbxassetid://84467676590391",
            ["Auto Surg"] = "rbxassetid://122331031702148",
            Growscan = "rbxassetid://95465120894145",
            ["Auto Spam"] = "rbxassetid://118759541854879",
            Misc = "rbxassetid://80758916183665",
        }
        local zE = {}
        local aE = {
            {
                tab = "Dashboard",
                page = "DashboardPage",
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
                about = "Panen seluruh farm, kumpulkan hasil, PnB sampai Block habis, tanam kembali, lalu lanjut ke world berikutnya. Setelah world terakhir, ulang dari world pertama.",
                howto = "1. Tambahkan nama world (maksimal 10), lihat daftar lewat Lihat list, lalu pilih jumlah world aktif.\n2. Pilih Seed untuk seluruh farm.\n3. Siapkan petak Seed/Block pada tab Auto Rotasi di setiap world. Atur posisi dan mode PnB pada kartu Pengaturan PnB di tab ini.\n4. Nyalakan Auto Rotasi. STOP/F8 menghentikan seluruh rotasi; nyalakan lagi untuk lanjut.",
            },
            {
                tab = "Build Dirt Farm",
                page = "BuildPage",
                owner = "build",
                settings = "Pengaturan",
                tools = "Alat",
                off = "OFF. Nyalakan Build untuk mulai.",
                about = "Membangun farm bertingkat dari block pilihan (bawaan Dirt): gali lantai bawah sampai bedrock, lalu bangun lantai atas. Saat block habis, skrip tanam/panen Seed block itu dulu lalu lanjut.",
                howto = "1. Pilih desain farm, mulai dari bawah/atas, dan block bangunan (desain Dirt + platform: pilih juga Jenis platform).\n2. (Opsional) atur Penyimpanan Seed/Block: tekan Pilih petak, lalu ketuk petak di world.\n3. (Opsional) tekan Lihat rute Dirt Farm.\n4. Nyalakan Build Dirt Farm.\n\nProgres tersimpan otomatis dan bisa dilanjutkan setelah relog.",
            },
            {
                tab = "Auto PnB",
                page = "AutoFarmPage",
                owner = "autofarm",
                settings = "Block & mode",
                tools = "Tempat PnB",
                off = "OFF. Pilih block lalu nyalakan Auto PnB.",
                about = "Pasang block, pecahkan, ambil drop, lalu ulangi. Seed penuh disimpan di petak simpan Seed; Block diambil dari petak simpan Block saat habis.",
                howto = "1. Berdiri di lantai utuh (atau simpan Tempat PnB).\n2. Pilih block dan mode PnB.\n3. Kosongkan petak target sesuai mode: 2 di kiri, 2 di kanan, atau 3 di atas kepala.\n4. Pilih Peran akun (Break only untuk akun kedua di petak yang sama).\n5. Nyalakan Auto PnB.",
            },
            {
                tab = "Auto Plant/Harvest",
                page = "AutoPlantPage",
                owner = "plant",
                settings = "Tanaman",
                tools = "Alat",
                off = "OFF. Pilih Seed lalu nyalakan Auto Plant.",
                about = "Auto Plant menanam di petak kosong; Auto Harvest memanen pohon matang dan mengambil drop. Bisa dinyalakan bersamaan. Dikerjakan dari baris paling bawah.",
                howto = "1. Pilih Seed tanaman.\n2. Atur Penyimpanan Seed/Block: tekan Pilih petak, lalu ketuk petak di world.\n3. Nyalakan Auto Plant, Auto Harvest, atau keduanya.",
            },
            {
                tab = "Clear World",
                page = "ClearWorldPage",
                owner = "clear",
                settings = "Pengaturan",
                tools = "Alat",
                off = "OFF. Nyalakan Clear World untuk mulai.",
                about = "Menghancurkan semua block depan + background dari baris teratas ke bawah sambil berjalan; Lava di pijakan ditambal Dirt. Tidak menyentuh bedrock, pintu, lock, block khusus dan area tanpa izin.",
                howto = "1. Masuk world yang bisa diedit.\n2. Bawa Dirt untuk pijakan sementara.\n3. Atur Penyimpanan: tekan Pilih petak, lalu ketuk petak di world.\n4. Tekan Cek world, lalu nyalakan Clear World.\n\nNyalakan lagi setelah berhenti untuk lanjut. Aktifkan Next World untuk meneruskan putaran; penyimpanan disiapkan dekat pintu tiap world.",
            },
            {
                tab = "Auto Kerja",
                page = "AutoKerjaPage",
                owner = "kerja",
                settings = "Target",
                tools = "Alat",
                off = "OFF. Nyalakan Auto Kerja untuk mulai.",
                about = "Memecahkan block depan dan background dalam area HL/SL yang mengizinkan break, termasuk Vent. Tandai HL akses masuk sebagai pengecualian agar seluruh areanya dilewati. Lock tetap dilindungi.",
                howto = "1. Masuk world kerja dan berdiri di jalur antar kotak.\n2. Di HL pengecualian tekan Pilih HL, ketuk HL/SL akses masuk yang harus dilewati, lalu Selesai. Pilihan tersimpan per world.\n3. Pilih Mode kerja: Teratur menyapu per baris; Acak maju sedikit melewati kolom block lalu mundur sambil break, diselingi gerak biasa. Dua tile atas-bawah memakai pola gerak yang sama selama lantainya aman. Keduanya menyelesaikan baris saat ini sebelum pindah.\n4. Pastikan area kerja mengizinkan akunmu untuk break, lalu nyalakan Auto Kerja.\n\nTanpa pengecualian, semua area HL/SL berizin dikerjakan. Setelah selesai, Auto Kerja menunggu block baru.",
            },
            {
                tab = "Auto Buy Pack",
                page = "BuyPackPage",
                owner = "pack",
                settings = "Pengaturan",
                tools = "Penyimpanan",
                badge = uiOptions.rotationLocked and "LOCKED" or nil,
                locked = uiOptions.rotationLocked,
                off = "Pilih pack dan petak penyimpanan.",
                about = "Beli satu pack dengan gems, simpan hasilnya, lalu ulangi sampai target.",
                howto = "Masuk world save, pilih pack dan jumlah. Tekan Pilih petak, ketuk Display Box atau petak kosong, lalu Selesai. Tekan Mulai untuk membeli.",
            },
            {
                tab = "Auto Move",
                page = "AutoMovePage",
                owner = "move",
                settings = "Pengaturan",
                tools = "Alat",
                off = "OFF. Isi world asal/tujuan, pilih petaknya, lalu nyalakan Auto Move.",
                about = "Memindahkan item dari petak asal di world asal ke petak tujuan di world tujuan lewat /warp atau door, bolak-balik sesuai batas loop (0 = sampai petak asal kosong).",
                howto = "1. Isi nama world Asal dan Tujuan.\n2. Masuk world asal, tekan Pilih petak pada baris Asal, ketuk petak berisi item (atau Display Box), Selesai.\n3. Masuk world tujuan, tekan Pilih petak pada baris Tujuan, ketuk petak tempat drop, Selesai.\n4. (Opsional) Door to door: nyalakan, lalu di tiap world tekan Pilih door dan ketuk door yang destination-nya ke world lainnya.\n5. (Opsional) Batas loop: isi jumlah kali antar (0/kosong = tanpa batas) untuk mengatur & memperkirakan total block/seed yang dipindah (200/stack per jenis).\n6. Nyalakan Auto Move. Item sejenis yang sudah ada di tas ikut dipindah.\n\nPindah server ditangani Auto rejoin (Misc). Berhenti di world tujuan saat target loop tercapai, petak asal kosong, atau petak tujuan penuh.",
            },
            {
                tab = "Auto Fishing",
                page = "AutoFishingPage",
                owner = "fishing",
                settings = "Pengaturan",
                tools = "Alat",
                off = "Pakai pancing dan pilih bait di tas.",
                about = "Kembali ke daratan pilihan dan memancing di air sekitar.",
                howto = "1. Pakai Fishing Rod.\n2. Pilih bait dan ketuk pijakan di darat dekat air.\n3. Tekan Mulai. Aktifkan Auto rejoin di Misc untuk kembali setelah relog.",
            },
            {
                tab = "Auto Surg",
                page = "AutoSurgPage",
                owner = "surg",
                settings = "Pengaturan",
                tools = "Alat",
                off = "OFF. Siapkan Surg-E/Train-E + 13 tool bedah, lalu nyalakan Auto Surg.",
                about = "Menjalankan operasi Surg-E (4296) dan Train-E (8558) otomatis memakai solver berbasis state pasien & peta usable langsung dari server.",
                howto = "1. Bawa 13 tool bedah (Train-E tetap butuh minimal 1 di tas tapi tidak habis saat gagal/dipakai).\n2. Pilih Target: Otomatis (Surg-E lalu Train-E), Surg-E, atau Train-E.\n3. (Opsional) Pilih petak operasi untuk auto-pasang robot di satu petak. Tanpa petak, Auto Surg mencari robot yang sudah terpasang di world.\n4. Atur Jeda per langkah, Batas loop (0 = sampai habis), dan aksi Jika tool habis.\n5. Nyalakan Auto Surg. Jika terjeda karena tool habis, ambil tool yang kurang lalu nyalakan lagi untuk melanjutkan operasi aktif (atau tekan Menyerah).",
            },
            {
                tab = "Growscan",
                page = "GrowscanPage",
                owner = "growscan",
                settings = "Pengaturan",
                tools = "Alat",
                plain = true,
                off = "",
                howto = "1. Masuk world.\n2. Pilih Mode scan (Semua, Seed ditanam, Terpasang FG/BG, Melayang, atau Display Box).\n3. Tekan Scan untuk menghitung seluruh pohon/seed tertanam (termasuk jumlah matang & tumbuh), block/background terpasang, item melayang (Gems), dan isi Display Box.\n4. Pakai Filter item untuk mencari nama/ID tertentu, atau tekan Lihat list untuk tabel lengkap per kategori.",
            },
            {
                tab = "Auto Spam",
                page = "AutoSpamPage",
                owner = "spam",
                settings = "Pengaturan",
                tools = "Alat",
                plain = true,
                off = "",
                howto = "1. Isi satu pesan per baris. Pesan dikirim berurutan.\n2. Simpan salinan untuk membuat template. Perubahan disimpan ke template aktif.\n3. Pilih posisi dan interval. Auto Colour menambahkan kode warna bergantian. Matikan lewat toggle atau F8.\n\nSimpan di sini mengunci posisi di world ini. Aktifkan Auto rejoin di Misc untuk kembali setelah rejoin. Hapus posisi untuk berjalan bersama fitur lain.",
            },
            {
                tab = "Misc",
                page = "MiscPage",
                owner = "misc",
                settings = "Pengaturan",
                tools = "Alat",
                plain = true,
                off = "",
                howto = "1. Nyalakan opsi yang diperlukan; pilihan tersimpan.\n2. Pemain lain: pilih tindakan dan aktifkan kategori pemicunya. Kategori OFF diabaikan. Jeda berakhir setelah semua pemain yang dipantau pergi.\n3. Timer berhenti dihitung sejak sebuah fitur dinyalakan; 0 = mati.\n4. Tombol panik menghentikan semua fitur dan menyembunyikan menu; tekan lagi untuk menampilkannya.",
            },
        }
        local nE, eE, mE, oE, gE, NE = {}, {}, {}, {}, {}, {}
        local function tE(L, y, I)
            local E = R("ScrollingFrame", y, {
                Position = UDim2.fromOffset(L, 148),
                Size = UDim2.new(0, I or 318, 1, -194),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScrollBarThickness = 3,
                ScrollBarImageColor3 = theme.idle,
                CanvasSize = UDim2.new(),
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
            })
            R("UIListLayout", E, { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder })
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
            C(k, 0.84)
            do
                Z(k, c and 10 or 12)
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
                E = E or uiResources.cardIcons[y]
                if E then
                    local y = uiResources.icon(L, E, 14, theme.muted)
                    y.AnchorPoint, y.Position = Vector2.new(0, 0.5), UDim2.new(0, 14, 0.5, 0)
                end
                local I = M(L, y, 12, true)
                I.Position, I.Size = UDim2.fromOffset(E and 36 or 14, 0), UDim2.new(1, -150, 1, 0)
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
            ["Daftar world farm"] = uiResources.icons.grid,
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
            ["Build Dirt Farm"] = { "Farm", uiResources.icons.hammer },
            ["Auto PnB"] = { "Pasang & pecah", uiResources.icons.pickaxe },
            ["Auto Buy Pack"] = { "Auto Buy Pack", uiResources.icons.shop },
            ["Auto Rotasi"] = { "Rotasi farm", uiResources.icons.refresh },
            ["Auto Plant/Harvest"] = { "Tanam & panen", uiResources.icons.toggle },
            ["Clear World"] = { "Pengaturan", uiResources.icons.sliders },
            ["Auto Kerja"] = { "Kotak kerja", uiResources.icons.box },
        }
        uiResources.headless = { Profil = true, ["Pengguna Nexora"] = true }
        uiResources.dropIcons = {
            ["Pilih bait"] = uiResources.icons.box,
            ["Pilih Block / Seed"] = uiResources.icons.box,
            ["Pilih block"] = uiResources.icons.box,
            ["Block bangunan"] = uiResources.icons.wall,
            ["Pilih Seed (tanam & panen)"] = uiResources.icons.sprout,
            ["Block yang dipecah"] = uiResources.icons.dashed,
            ["Desain farm"] = uiResources.icons.grid,
            ["Peran akun"] = uiResources.icons.users,
            ["Tujuan checkpoint"] = uiResources.icons.flag,
            ["Jenis platform"] = uiResources.icons.square,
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
            return L.itemSprites and I or nil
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
        function uiResources.icon(L, y, I, E)
            return R("ImageLabel", L, {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.fromOffset(I, I),
                Image = y and ("rbxassetid://" .. y) or "",
                ImageColor3 = E or theme.muted,
            })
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
            E.glyph = uiResources.icon(I, y.icon, 16, y.color or theme.muted)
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
        function uiResources.sprite(L, y)
            local I, E = pcall(function()
                return window.ItemSprite and (y ~= nil and window.ItemSprite(y))
            end)
            local p = L.glyph
            if L.over then
                L.over.Visible = false
            end
            if I and (type(E) == "table" and E.image) then
                local y = E.over and 20 or 22
                p.Image, p.ImageRectOffset, p.ImageRectSize = E.image, E.offset, E.size
                p.ImageColor3, p.Size = E.color or uiResources.white, UDim2.fromOffset(y, y)
                if E.over then
                    L.over = L.over or uiResources.icon(L.slot, nil, y, uiResources.white)
                    L.over.AnchorPoint, L.over.Position, L.over.Size = p.AnchorPoint, p.Position, p.Size
                    L.over.Image, L.over.ImageRectOffset, L.over.ImageRectSize =
                        E.over.image, E.over.offset, E.over.size
                    L.over.ImageColor3, L.over.Visible = E.over.color or uiResources.white, true
                end
                return true
            end
            p.Image, p.ImageRectOffset, p.ImageRectSize =
                L.icon and ("rbxassetid://" .. L.icon) or "", Vector2.new(), Vector2.new()
            p.ImageColor3, p.Size = theme.muted, UDim2.fromOffset(16, 16)
            return false
        end
        function uiResources.button(L, y, I, E)
            local p = R("TextButton", L, {
                BackgroundColor3 = uiResources.layout.active and uiResources.raised or theme.track,
                BorderSizePixel = 0,
                AutoButtonColor = not uiResources.layout.active,
                Text = y,
                TextColor3 = theme.text,
                TextSize = 12,
                Font = i.body,
                AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.fromOffset(0, 26),
            })
            Z(p, 8)
            local c = F(p, uiResources.layout.active and uiResources.lip or theme.border)
            uiResources.edges[p] = c
            uiResources.finish(p, E and "primary" or "secondary", c)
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
            local I = h(L, UDim2.fromOffset(0, 26), UDim2.new(1, 0, 0.5, 0))
            I.AnchorPoint, I.AutomaticSize = Vector2.new(1, 0.5), Enum.AutomaticSize.X
            R("UIListLayout", I, {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 4),
                SortOrder = Enum.SortOrder.LayoutOrder,
            })
            local E, p = {}, 0
            for L, y in ipairs(y) do
                local c = uiResources.button(I, y[1], y[3])
                c.Name = "RowAction"
                if uiResources.layout.active then
                    c.TextSize, c.Font = 14, i.bold
                end
                c.LayoutOrder = L
                if y[2] then
                    Q(c.Activated, y[2])
                end
                E[L], p = c, (p + uiResources.width(y[1], y[3])) + 4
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
            local k = h(c, UDim2.fromScale(0, 1), nil, theme.accent)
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
            local E = h(I, UDim2.fromScale(0, 1), nil, theme.accent)
            Z(E, 4)
            return E
        end
        for L, y in ipairs(aE) do
            farmConfig.breathe()
            local E = P(J, y.tab)
            E.Position, E.Size = UDim2.fromOffset(10, 10 + (L - 1) * 42), UDim2.fromOffset(168, 38)
            E.TextXAlignment, E.BackgroundColor3, E.TextSize = Enum.TextXAlignment.Left, theme.base, 15
            E.BackgroundTransparency, E.AutoButtonColor = 1, false
            R("UIPadding", E, { PaddingLeft = UDim.new(0, 36) })
            zE[y.tab] = R("ImageLabel", E, {
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(18, 18),
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, -28, 0.5, 0),
                Image = "",
                ImageColor3 = theme.muted,
            })
            local p = S(E, -15)
            p.Size, p.Position, p.Visible = UDim2.fromOffset(7, 7), UDim2.new(0, -15, 0.5, 5), false
            do
                E.Position, E.Size, E.TextSize =
                    UDim2.fromOffset(10, 10 + (L - 1) * 26), UDim2.fromOffset(168, 25), 13
                zE[y.tab].Size, zE[y.tab].Position = UDim2.fromOffset(16, 16), UDim2.new(0, -26, 0.5, 0)
                p.Position = UDim2.new(1, -16, 0.5, 0)
            end
            nE[y.tab], oE[y.owner], gE[y.tab], NE[y.owner] = E, p, y.owner, y.tab
            if y.badge then
                local L = M(E, y.badge, 10)
                L.AnchorPoint, L.Position, L.Size =
                    Vector2.new(1, 0.5), UDim2.new(1, 45, 0.5, 0), UDim2.fromOffset(40, 16)
                L.Font, L.TextColor3, L.TextXAlignment = i.bold, theme.wait, Enum.TextXAlignment.Center
                L.BackgroundTransparency, L.BackgroundColor3 = 0, theme.warnBg
                Z(L, 4)
            end
            local c = R("Frame", J, {
                Name = y.page,
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                Visible = false,
            })
            local k = y.tab == "Misc"
            local z = tE(12, c, (not k) and 836 or 412)
            local a = (not k) and z or tE(436, c, 412)
            local n = uiResources.tabGroups[y.tab]
            local e = YE(z, n and n[1] or nil, 20, n and n[2])
            if y.plain then
                e.Visible = false
            else
            end
            local m = YE(z, nil, 10, nil, nil, true)
            local o = { tab = y.tab, off = y.off, stops = {}, starts = {} }
            local g = h(m, UDim2.new(1, 0, 0, 34))
            g.LayoutOrder = 1
            o.pill = M(g, s.off, 11, true)
            o.pill.Size, o.pill.Font = UDim2.fromOffset(108, 24), i.bold
            o.pill.BackgroundTransparency, o.pill.BackgroundColor3 = 0, theme.track
            Z(o.pill, 12)
            R("UIPadding", o.pill, { PaddingLeft = UDim.new(0, 26) })
            o.lamp = S(o.pill, -15)
            o.timer = M(g, "", 12, true)
            o.timer.Position, o.timer.Size, o.timer.TextXAlignment =
                UDim2.new(0, 116, 0, 0), UDim2.new(1, -222, 1, 0), Enum.TextXAlignment.Right
            if not y.plain then
                o.stateRow = g
            end
            o.timer.Font = i.mono
            o.message = U(m, y.off, 2, false)
            o.message.TextSize, o.message.Font = 16, i.bold
            o.detail = U(m, "", 3)
            o.detail.Visible = false
            do
                o.pill.Visible, o.timer.Visible = false, false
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
                o.linePad = R("UIPadding", L, { PaddingTop = UDim.new(0, 8) })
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
            o.problem = R("Frame", m, {
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundColor3 = theme.warnBg,
                BorderSizePixel = 0,
                LayoutOrder = 6,
                Visible = false,
            })
            Z(o.problem, 6)
            o.problemEdge = F(o.problem, theme.wait)
            o.problemEdge.Transparency = 0.55
            R("UIPadding", o.problem, {
                PaddingTop = UDim.new(0, 10),
                PaddingBottom = UDim.new(0, 10),
                PaddingLeft = UDim.new(0, 12),
                PaddingRight = UDim.new(0, 12),
            })
            R("UIListLayout", o.problem, { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder })
            o.problemTitle = U(o.problem, "", 1, false)
            o.problemTitle.Font = i.bold
            o.problemReason = U(o.problem, "", 2, false)
            o.problemSolution = U(o.problem, "", 3, false)
            o.problemSolution.Font = i.bold
            o.info = U(m, "", 7, false)
            o.info.BackgroundTransparency, o.info.BackgroundColor3, o.info.Visible = 0, theme.track, false
            Z(o.info, 6)
            R("UIPadding", o.info, {
                PaddingTop = UDim.new(0, 8),
                PaddingBottom = UDim.new(0, 8),
                PaddingLeft = UDim.new(0, 10),
                PaddingRight = UDim.new(0, 10),
            })
            o.statusCard = m
            o.statusStroke = xE[m]
            m.Visible = not y.plain
            mE[y.owner] = o
            local N = not y.plain
            local t = N and e or YE(a, y.settings, 30)
            local x = N and e or YE(a, y.tools, 50)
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
                left = z,
                right = a,
                box = o,
                locked = y.locked,
            }
        end
        -- Keep the original tab buttons and their activation, lock and status handlers.
        do
            local layout = uiResources.layout
            local rail = R("Frame",J,{
                Name="NexoraNavigation", BackgroundColor3=theme.base, BorderSizePixel=0, ZIndex=7,
            })
            local strip = R("ScrollingFrame",rail,{
                Name="Tabs", Active=true, BackgroundTransparency=1, BorderSizePixel=0,
                ScrollingDirection=Enum.ScrollingDirection.X, ScrollBarThickness=0,
                CanvasSize=UDim2.new(), ClipsDescendants=true,
            })
            local positions, outlines, pads = {}, {}, {}
            local span, viewport = 0,0
            local function scroll(x)
                strip.CanvasPosition=Vector2.new(math.clamp(x,0,math.max(0,span-viewport)),0)
            end
            local arrows={}
            for _,dir in ipairs({-1,1}) do
                local button=P(rail,"")
                button.Size=UDim2.fromOffset(34,36)
                button.Position=UDim2.new(dir==1 and 1 or 0,dir==1 and -35 or 1,0,6)
                button.BackgroundTransparency=1
                for _,sign in ipairs({-1,1}) do
                    local line=h(button,UDim2.fromOffset(9,2),UDim2.fromOffset(13,17+sign*3),theme.text)
                    line.Rotation=-dir*sign*45
                end
                Q(button.Activated,function()
                    scroll(strip.CanvasPosition.X+dir*math.max(110,viewport-120))
                end)
                table.insert(arrows,button)
            end
            -- Each path uses a 16-unit grid. Separate strokes avoid font/asset dependencies.
            local shapes={
                Dashboard={{2,2,6,2,6,6,2,6,2,2},{10,2,14,2,14,6,10,6,10,2},{2,10,6,10,6,14,2,14,2,10},{10,10,14,10,14,14,10,14,10,10}},
                ["Auto Rotasi"]={{2,7,2,5,5,2,11,2,14,5},{14,1,14,5,10,5},{14,9,14,11,11,14,5,14,2,11},{2,15,2,11,6,11}},
                ["Build Dirt Farm"]={{1,4,15,4,15,14,1,14,1,4},{1,8,15,8},{5,8,5,14},{11,8,11,14},{8,4,8,8},{3,4,2,2},{12,4,13,2}},
                ["Auto PnB"]={{2,14,11,5},{6,2,10,3,13,6,14,10},{10,4,12,2},{2,5,2,8},{.5,6.5,3.5,6.5},{9,12,9,15,14,15,14,12}},
                ["Auto Plant/Harvest"]={{8,14,8,8,10,4,15,3,14,7,11,9,8,9},{8,11,4,10,2,8,1,5,5,6,8,9},{4,14,12,14}},
                ["Clear World"]={{10,7,15,2},{1,11,6,6,11,11,8,14,4,14,1,11},{4,13,6,11},{12,14,15,14},{2,3,5,3},{3.5,1.5,3.5,4.5}},
                ["Auto Kerja"]={{1,11,2,7,5,4,11,4,14,7,15,11,1,11},{6,7,6,2,10,2,10,7},{2,14,14,14}},
                ["Auto Buy Pack"]={{2,5,14,5,15,14,1,14,2,5},{5,7,5,4,7,2,9,2,11,4,11,7}},
                ["Auto Move"]={{1,4,14,4},{11,1,14,4,11,7},{15,12,2,12},{5,9,2,12,5,15}},
                ["Auto Fishing"]={{2,4,6,7,9,4,12,4,15,8,12,12,9,12,6,9,2,12,2,4},{11,7,11.5,7}},
                ["Auto Surg"]={{6,1,10,1,10,6,15,6,15,10,10,10,10,15,6,15,6,10,1,10,1,6,6,6,6,1}},
                Growscan={{1,6,1,2,5,2},{11,2,15,2,15,6},{1,10,1,14,5,14},{11,14,15,14,15,10},{3,8,13,8}},
                ["Auto Spam"]={{2,2,14,2,14,11,8,11,4,14,4,11,2,11,2,2},{5,6,11,6},{5,8.5,9,8.5}},
                Misc={{1,4,15,4},{5,2,5,6},{1,9,15,9},{11,7,11,11},{1,14,15,14},{6,12,6,15}},
            }
            for _,tab in ipairs(aE) do
                local name=tab.tab
                local button=nE[name]
                button.Parent=strip
                local finish=button:FindFirstChildOfClass("UIGradient")
                if finish then finish:Destroy() end
                button.Name=name
                button.BackgroundTransparency=0
                button:FindFirstChildOfClass("UICorner").CornerRadius=UDim.new(1,0)
                pads[name]=button:FindFirstChildOfClass("UIPadding")
                pads[name].PaddingLeft=UDim.new(0,32)
                outlines[name]=R("UIStroke",button,{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Thickness=1})
                local icon=zE[name]
                icon.Position=UDim2.new(0,-22,.5,0)
                for _,path in ipairs(shapes[name]) do
                    for j=1,#path-2,2 do
                        local x,y=path[j],path[j+1]
                        local dx,dy=path[j+2]-x,path[j+3]-y
                        local stroke=h(icon,UDim2.fromOffset(math.sqrt(dx*dx+dy*dy)+1,1.6),
                            UDim2.fromOffset(x+dx/2,y+dy/2),rgb(244,244,245))
                        stroke.AnchorPoint=Vector2.new(.5,.5)
                        stroke.Rotation=math.deg(math.atan2(dy,dx))
                        Z(stroke,1)
                    end
                end
                oE[tab.owner].Position=UDim2.new(1,2,.5,0)
                Q(button.MouseEnter,function()
                    if window.activeTab~=name then button.BackgroundColor3=rgb(40,40,42) end
                end)
                Q(button.MouseLeave,function()
                    if window.activeTab~=name then button.BackgroundColor3=rgb(24,24,25) end
                end)
            end
            function layout.paintTabs()
                for name,button in pairs(nE) do
                    local on=window.activeTab==name
                    button.BackgroundColor3=on and rgb(57,57,60) or rgb(24,24,25)
                    outlines[name].Color=on and rgb(157,157,162) or rgb(51,51,54)
                    button.AutoButtonColor=false
                end
                local pos=positions[window.activeTab]
                if pos and span>viewport then
                    local x=strip.CanvasPosition.X
                    if pos[1]<x or pos[2]>x+viewport then scroll((pos[1]+pos[2]-viewport)/2) end
                end
            end
            function layout.placeTabs()
                local modern=layout.active
                local narrow=modern and layout.mobile
                local width=narrow and layout.width or K
                local top=modern and (narrow and 48 or 56) or 52
                local height=narrow and 48 or 84
                rail.Position,rail.Size=UDim2.fromOffset(0,top),UDim2.new(1,0,0,height)
                local inset=narrow and 36 or 12
                viewport=width-inset*2
                strip.Position,strip.Size=UDim2.fromOffset(inset,0),UDim2.new(1,-inset*2,1,0)
                for _,arrow in ipairs(arrows) do arrow.Visible=narrow end
                local widths={}
                for index,tab in ipairs(aE) do
                    local button=nE[tab.tab]
                    local ok, measured = pcall(function()
                        return game:GetService("TextService"):GetTextSize(button.Text,13,i.bold,Vector2.new(1000,40)).X
                    end)
                    if not ok or type(measured)~="number" or measured<=0 then measured=#button.Text*7 end
                    widths[index]=math.ceil(measured)+46+(tab.badge and 46 or 0)
                end
                local rows=narrow and 1 or 2
                local split=math.ceil(#aE/rows)
                span=0
                for row=1,rows do
                    local first,last=(row-1)*split+1,math.min(row*split,#aE)
                    local used=6*(last-first)
                    for j=first,last do used+=widths[j] end
                    local extra=narrow and 0 or (viewport-4-used)/(last-first+1)
                    local x=2
                    for j=first,last do
                        local name=aE[j].tab
                        local button=nE[name]
                        local size=widths[j]+extra
                        button.Size=UDim2.fromOffset(size,34)
                        button.Position=UDim2.fromOffset(x,6+38*(row-1))
                        button.TextSize=13
                        button.TextScaled=true
                        button.TextWrapped=false
                        button.TextXAlignment=Enum.TextXAlignment.Center
                        pads[name].PaddingRight=UDim.new(0,aE[j].badge and 51 or 10)
                        positions[name]={x,x+size}
                        x+=size+6
                    end
                    span=math.max(span,x-4)
                end
                strip.CanvasSize=UDim2.fromOffset(span,0)
                if not narrow then scroll(0) end
                layout.paintTabs()
            end
            for _,button in pairs(nE) do
                R("UITextSizeConstraint",button,{MinTextSize=9,MaxTextSize=13})
            end
            layout.placeTabs()
        end
        local TE, rE, sE, iE
        do
            uiResources.buildBar = uiResources.progress(YE(eE["Build Dirt Farm"].left, "Progres farm", 35))
            uiResources.clearBar = uiResources.progress(YE(eE["Clear World"].left, "Progres", 15))
            uiResources.buildBar.left.Text, uiResources.clearBar.left.Text =
                "Memeriksa progres farm...", "Progres belum dihitung"
            uiResources.clearBar.note.Text = "Tekan Cek world atau nyalakan Clear World."
        end
        local bE = M(J, "Siap", 12, true)
        bE.Position, bE.Size = UDim2.new(0, 18, 1, -35), UDim2.new(1, b and -270 or -36, 0, 35)
        bE.TextTruncate = Enum.TextTruncate.AtEnd
        if b then
            local L = h(J, UDim2.fromOffset(236, 35), UDim2.new(1, -250, 1, -35))
            uiResources.layout.hints = L
            R("UIListLayout", L, {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 6),
                SortOrder = Enum.SortOrder.LayoutOrder,
            })
            for y, I in ipairs({ "Right Ctrl", "menu", "F8", "stop semua" }) do
                local E = M(L, I, 11, y % 2 == 0)
                E.AutomaticSize, E.Size, E.LayoutOrder = Enum.AutomaticSize.X, UDim2.fromOffset(0, 20), y
                if y % 2 == 1 then
                    E.BackgroundTransparency, E.BackgroundColor3, E.Font = 0, theme.track, i.bold
                    Z(E, 4)
                    R("UIPadding", E, { PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6) })
                end
            end
        end
        local KE = P(l, "")
        KE.Name, KE.Position, KE.Size, KE.Visible =
            "Restore", UDim2.new(0, 14, 1, -64), UDim2.fromOffset(280, 36), false
        KE.BackgroundColor3 = theme.base
        Z(KE, 8)
        F(KE)
        uiResources.layout.miniMark = V(KE, 20, 8, 8)
        local wE = S(KE, 36)
        local BE = M(KE, "Nexora", 14)
        BE.Position, BE.Size, BE.TextTruncate =
            UDim2.fromOffset(52, 0), UDim2.new(1, -116, 1, 0), Enum.TextTruncate.AtEnd
        local RE = M(KE, "", 12, true)
        RE.Position, RE.Size, RE.TextXAlignment =
            UDim2.new(1, -62, 0, 0), UDim2.fromOffset(52, 36), Enum.TextXAlignment.Right
        RE.Font = i.mono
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
            vE[p] = vE[p] or YE(p.right, "Penyimpanan", 40, nil, "khusus tab ini")
            return vE[p]
        end
        function window.SetVisible(L, y)
            l.Enabled, L.hidden = true, false
            J.Visible, KE.Visible = y, not y
            if uiResources.layout.active and uiResources.layout.saveHud then
                uiResources.layout.saveHud()
            end
        end
        function window.SetHidden(L, y)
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
            if y == "Auto Plant" then
                y = "Auto Plant/Harvest"
            end
            if eE[y] and eE[y].locked then
                L:Notify(y .. " terkunci. Gunakan mode key untuk membukanya.")
                return
            end
            local I = L.activeTab
            L.activeTab = y
            for L, E in pairs(eE) do
                local p = L == y
                local c = p and theme.text
                    or (E.locked and theme.idle)
                    or rgb(227,227,229)
                if p and (not E.page.Visible and I ~= nil) then
                    E.page.Position = UDim2.fromOffset(0, 10)
                    H(E.page, { Position = UDim2.new() }, 0.22)
                end
                E.page.Visible = p
                v(nE[L], { TextColor3 = c })
                nE[L].Font = p and i.bold
                    or (uiResources.layout.active and Enum.Font.BuilderSansMedium or i.body)
            end
            uiResources.layout.paintTabs()
            yE.Text = y
            if y == "Auto PnB" and (uiResources.layout.active and L.refreshSpot) then
                L.refreshSpot()
            end
            if uiResources.layout.active then
                uiResources.layout.updateHeader()
            end
            if EE then
                EE.Visible = uiResources.howto[y] ~= nil
                    or (uiResources.layout.active == true and y == "Dashboard")
            end
            if t then
                t(false)
            end
        end
        function window.Reveal(y)
            if J.Visible or KE.Visible then
                return
            end
            if uiOptions.r3 then
                y:SetLayout(true)
            end
            uiResources.layout.placeTabs()
            do
                for L, y in pairs(eE) do
                    local I = y.box
                    if I.action and (not I.r3Only and (#I.starts == 1 and I.starts[1].row)) then
                        I.starts[1].row.Visible = false
                    end
                end
            end
            if uiResources.layout.active and uiResources.layout.hudState.minimized then
                KE.Visible = true
                return
            end
            J.Visible = true
            local I = O.Scale
            O.Scale = I * 0.94
            J.Position = UDim2.new(0.5, 0, 0.5, 16)
            H(O, { Scale = I }, 0.32, Enum.EasingStyle.Back)
            H(J, { Position = UDim2.fromScale(0.5, 0.5) }, 0.3)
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
                    local n = z and 56 or 46
                    local e = string.lower(
                        (type(I.search) == "string" and I.search or "") .. (" " .. (E .. (" " .. translate(E))))
                    )
                    local m, N = E:match("^(.-) / (.+)$")
                    if m and (N == m .. " Seed" and (t < 440 or #E > 42)) then
                        E = m .. " / Seed"
                    end
                    table.insert(o, { value = I.value, name = E, sub = z, sprite = a, height = n, hay = e })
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
                    if N ~= nil and N ~= c.Value then
                        c:Set(N)
                    end
                end)
                I(K, "Batal", -207, 84, false, w)
                local function C()
                    Q = false
                    for L, y in ipairs(o) do
                        local I = y.value == N and N ~= nil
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
                    local c = I.sprite and 56 or 14
                    if I.sprite then
                        local L = uiResources.slot(p, { icon = n or uiResources.icons.box })
                        L.slot.Position, L.slot.Size = UDim2.new(0, 10, 0.5, 0), UDim2.fromOffset(34, 34)
                        uiResources.sprite(L, I.sprite)
                    else
                        local L = h(p, UDim2.fromOffset(14, 14), UDim2.new(1, -30, 0.5, -7))
                        Z(L, 7)
                        F(L, theme.muted)
                        I.ring = L
                    end
                    I.title = y(p, I.name, c, I.sub and 6 or 0, 42, I.sub and 22 or E, 16, false, true)
                    if I.sub then
                        y(p, I.sub, c, 27, 42, 19, 14, true)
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
                    local I, E = 0, 0
                    for L, p in ipairs(o) do
                        local c = y == "" or p.hay:find(y, 1, true) ~= nil
                        p.button.Visible = c
                        if c then
                            p.button.Position = UDim2.fromOffset(0, I + 1)
                            I += p.height
                            E += 1
                        end
                    end
                    B.CanvasSize, B.CanvasPosition = UDim2.fromOffset(0, I), Vector2.new()
                    B.ScrollBarThickness = I > s and 4 or 0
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
                C()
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
                    uiResources.finish(
                        L,
                        E and "primary" or "secondary",
                        F(L, E and uiResources.leafEdge or uiResources.lip)
                    )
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
            if uiResources.layout.active and window.activeTab == "Dashboard" then
                L = language == "en"
                        and "Choose a shortcut or a tab. Expand a section to edit it. Press ? on a tab for help. Switch layouts in Misc."
                    or "Pilih akses cepat atau tab. Ketuk judul bagian untuk membuka pengaturan. Tekan ? di tiap tab untuk panduan. Ganti tampilan melalui Misc."
            end
            if not L then
                return
            end
            if t then
                t(false)
            end
            if uiResources.layout.active then
                return uiResources.showReport("Cara pakai · " .. window.activeTab, L, { help = true })
            end
            if not uiResources.helpShade then
                local L = R("TextButton", J, {
                    Name = "SeinHelp",
                    Text = "",
                    AutoButtonColor = false,
                    BorderSizePixel = 0,
                    BackgroundColor3 = rgb(0, 0, 0),
                    BackgroundTransparency = 0.45,
                    Size = UDim2.fromScale(1, 1),
                    ZIndex = 20,
                    Visible = false,
                })
                local y = R("Frame", L, {
                    Size = UDim2.fromOffset(460, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    BackgroundColor3 = theme.base,
                    BorderSizePixel = 0,
                    Active = true,
                })
                uiResources.dialog(y, 460, 300)
                Z(y, 14)
                F(y)
                R("UIListLayout", y, { SortOrder = Enum.SortOrder.LayoutOrder })
                local I = h(y, UDim2.new(1, 0, 0, 5), nil, theme.accent)
                I.LayoutOrder = 0
                local E = h(y, UDim2.new(1, 0, 0, 44))
                E.LayoutOrder = 1
                local p = uiResources.icon(E, uiResources.icons.eye, 16, theme.accent)
                p.AnchorPoint, p.Position = Vector2.new(0, 0.5), UDim2.new(0, 14, 0.5, 0)
                uiResources.helpTitle = M(E, "", 14)
                uiResources.helpTitle.Position, uiResources.helpTitle.Size =
                    UDim2.fromOffset(38, 0), UDim2.new(1, -90, 1, 0)
                local c = P(E, "")
                c.Position, c.Size, c.BackgroundTransparency =
                    UDim2.new(1, -42, 0, 6), UDim2.fromOffset(32, 32), 1
                local k = uiResources.icon(c, uiResources.icons.x, 16, theme.muted)
                k.AnchorPoint, k.Position = Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5);
                (h(y, UDim2.new(1, 0, 0, 1), nil, theme.border)).LayoutOrder = 2
                local z = R("Frame", y, {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    LayoutOrder = 3,
                })
                R("UIPadding", z, {
                    PaddingTop = UDim.new(0, 12),
                    PaddingBottom = UDim.new(0, 14),
                    PaddingLeft = UDim.new(0, 14),
                    PaddingRight = UDim.new(0, 14),
                })
                uiResources.helpText = U(z, "", 1)
                uiResources.helpText.TextSize = 13
                uiResources.helpShade = L
                local function a()
                    L.Visible = false
                    if t == a then
                        t = nil
                    end
                end
                uiResources.hideHelp = a
                Q(L.Activated, a)
                Q(c.Activated, a)
            end
            uiResources.helpTitle.Text, uiResources.helpText.Text = "Cara pakai · " .. window.activeTab, L
            uiResources.helpShade.Visible = true
            t = uiResources.hideHelp
        end
        if EE then
            Q(EE.Activated, uiResources.showHelp)
        end
        function window.Notepad(L, y, I, E)
            if t then
                t(false)
            end
            if uiResources.layout.active then
                return uiResources.showReport(y, I, E)
            end
            if not uiResources.notepad then
                local L = R("TextButton", J, {
                    Name = "SeinNotepad",
                    Text = "",
                    AutoButtonColor = false,
                    BorderSizePixel = 0,
                    BackgroundColor3 = rgb(0, 0, 0),
                    BackgroundTransparency = 0.45,
                    Size = UDim2.fromScale(1, 1),
                    ZIndex = 20,
                    Visible = false,
                })
                local y = h(L, UDim2.fromOffset(560, 360), UDim2.fromScale(0.5, 0.5), theme.base)
                y.AnchorPoint, y.Active = Vector2.new(0.5, 0.5), true
                uiResources.dialog(y, 560, 360)
                Z(y, 14)
                F(y)
                Z(h(y, UDim2.new(1, 0, 0, 14), nil, theme.accent), 14)
                h(y, UDim2.new(1, 0, 0, 9), UDim2.fromOffset(0, 5), theme.base)
                local I = uiResources.icon(y, uiResources.icons.eye, 16, theme.accent)
                I.AnchorPoint, I.Position = Vector2.new(0, 0.5), UDim2.new(0, 14, 0, 28)
                local E = M(y, "", 14)
                E.Position, E.Size = UDim2.fromOffset(38, 5), UDim2.new(1, -90, 0, 46)
                E.TextTruncate = Enum.TextTruncate.AtEnd
                local p = P(y, "")
                p.Position, p.Size, p.BackgroundTransparency =
                    UDim2.new(1, -42, 0, 12), UDim2.fromOffset(32, 32), 1
                local k = uiResources.icon(p, uiResources.icons.x, 16, theme.muted)
                k.AnchorPoint, k.Position = Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5)
                h(y, UDim2.new(1, 0, 0, 1), UDim2.fromOffset(0, 51), theme.border)
                local z = R("ScrollingFrame", y, {
                    Name = "Notes",
                    Position = UDim2.fromOffset(14, 63),
                    Size = UDim2.new(1, -28, 1, -116),
                    BackgroundColor3 = theme.card,
                    BorderSizePixel = 0,
                    Active = true,
                    ScrollBarThickness = 5,
                    ScrollBarImageColor3 = theme.muted,
                    CanvasSize = UDim2.new(),
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                })
                Z(z, 8)
                R("UIPadding", z, {
                    PaddingTop = UDim.new(0, 10),
                    PaddingBottom = UDim.new(0, 10),
                    PaddingLeft = UDim.new(0, 12),
                    PaddingRight = UDim.new(0, 12),
                })
                R("UIListLayout", z, { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder })
                local a = U(z, "", 1, false)
                a.Font, a.TextSize, a.TextTruncate = Enum.Font.Code, 13, Enum.TextTruncate.None
                h(y, UDim2.new(1, 0, 0, 1), UDim2.new(0, 0, 1, -53), theme.border)
                local n, e = uiResources.button(y, "Tutup", nil, true)
                n.AnchorPoint, n.Position = Vector2.new(1, 0), UDim2.new(1, -14, 1, -40)
                n.BackgroundColor3, n.TextColor3, e.Color = theme.accent, uiResources.dark, theme.accent
                local m = uiResources.button(y, "Salin")
                m.AnchorPoint, m.Position = Vector2.new(1, 0), UDim2.new(1, -96, 1, -40)
                m.Visible = false
                local function o()
                    L.Visible = false
                    if t == o then
                        t = nil
                    end
                end
                Q(m.Activated, function()
                    local L = uiResources.notepad and uiResources.notepad.rawText
                    if type(L) ~= "string" or L == "" then
                        return
                    end
                    local y = setclipboard or toclipboard
                    if type(y) == "function" and pcall(y, L) then
                        m.Text = translate("Tersalin")
                        task.delay(1.5, function()
                            if window.alive and m.Parent then
                                m.Text = translate("Salin")
                            end
                        end)
                    else
                        window:Notify("Executor tidak mendukung clipboard")
                    end
                end)
                Q(L.Activated, o)
                Q(p.Activated, o)
                Q(n.Activated, o)
                uiResources.notepad = { shade = L, caption = E, content = a, scroll = z, hide = o, copyBtn = m }
            end
            local p = uiResources.notepad
            p.caption.Text = y
            p.entries, p.actions = type(I) == "table" and I or nil, E
            if p.entries then
                p.rows = p.rows or {}
                for L = #p.rows + 1, math.max(10, #p.entries), 1 do
                    local y = L
                    local I = h(p.scroll, UDim2.new(1, 0, 0, 34), nil, theme.card)
                    I.Name, I.LayoutOrder = "WorldNoteRow", y + 1
                    local E = M(I, "", 13)
                    E.Size, E.Font, E.TextTruncate = UDim2.new(1, -154, 1, 0), i.mono, Enum.TextTruncate.AtEnd
                    local c = M(I, "", 11, true)
                    c.Position, c.Size = UDim2.fromOffset(0, 24), UDim2.new(1, -154, 0, 16)
                    c.TextTruncate = Enum.TextTruncate.AtEnd
                    local k = uiResources.button(I, "Hapus")
                    k.AnchorPoint, k.Position, k.Size =
                        Vector2.new(0, 0.5), UDim2.new(1, -142, 0.5, 0), UDim2.fromOffset(64, 26)
                    local z = uiResources.button(I, "Warp")
                    z.AnchorPoint, z.Position, z.Size =
                        Vector2.new(0, 0.5), UDim2.new(1, -68, 0.5, 0), UDim2.fromOffset(64, 26)
                    Q(k.Activated, function()
                        local L = p.entries and p.entries[y]
                        if p.shade.Visible and (L and (p.actions and p.actions.remove)) then
                            p.actions.remove(L.slot)
                        end
                    end)
                    Q(z.Activated, function()
                        local L = p.entries and p.entries[y]
                        if p.shade.Visible and (L and (p.actions and p.actions.warp)) then
                            p.actions.warp(L.slot)
                        end
                    end)
                    p.rows[y] = { row = I, name = E, status = c }
                end
            end
            for L, y in ipairs(p.rows or {}) do
                local I = p.entries and p.entries[L]
                y.row.Visible = I ~= nil
                if I then
                    y.name.Text = string.format("%d. %s%s", L, I.name, I.active and "  (aktif)" or "")
                    y.name.TextColor3 = I.active and theme.accent or theme.text
                    y.row.Size = UDim2.new(1, 0, 0, I.status and 48 or 34)
                    y.name.Position, y.name.Size =
                        UDim2.fromOffset(0, I.status and 3 or 0), UDim2.new(1, -154, 0, I.status and 20 or 34)
                    y.status.Visible, y.status.Text = I.status ~= nil, I.status or ""
                    y.status.TextColor3 = I.ready and theme.accent or theme.wait
                end
            end
            local k = p.entries
                    and (E and E.empty or "Belum ada world farm. Tambahkan nama world di tab Auto Rotasi.")
                or tostring(I or "")
            p.rawText = (not p.entries) and k or nil
            if p.copyBtn then
                p.copyBtn.Visible = p.rawText ~= nil and p.rawText ~= ""
                p.copyBtn.Text = translate("Salin")
            end
            p.content.Visible = not p.entries or #p.entries == 0
            p.content.Text = k
            if p.content.Visible and not p.entries then
                local L, y = k:gsub("\n", "\n")
                local I = math.ceil(16.25)
                local E = (y + 1) * I + 14
                local c, z = pcall(game.GetService, game, "TextService")
                if c and (z and type(z.GetTextSize) == "function") then
                    local L, y = pcall(z.GetTextSize, z, k, 13, Enum.Font.Code, Vector2.new(498, 100000))
                    if L and (y and type(y.Y) == "number") then
                        E = math.max(E, math.ceil(y.Y * 1.18) + 16)
                    end
                end
                p.content.Size = UDim2.new(1, -6, 0, E)
                p.scroll.CanvasSize = UDim2.fromOffset(0, E + 22)
            else
                p.content.Size = UDim2.new(1, 0, 0, 0)
                p.scroll.CanvasSize = UDim2.new()
            end
            p.scroll.CanvasPosition = Vector2.new()
            p.shade.Visible, t = true, p.hide
        end
        window:SelectTab("Dashboard")
        for L, y in ipairs(aE) do
            Q(nE[y.tab].Activated, function()
                if y.locked then
                    window:Notify(y.tab .. " terkunci. Gunakan mode key untuk membukanya.")
                    return
                end
                window:SelectTab(y.tab)
            end)
        end
        Q(uiInputService.InputBegan, function(L, y)
            if not y and L.KeyCode == Enum.KeyCode.RightControl then
                window:SetVisible(not J.Visible)
            end
        end)
        do
            local L = j(fE, J)
            L.constrain = function()
                if not uiResources.layout.active then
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
                if uiResources.layout.active then
                    LE()
                    L.constrain()
                end
            end)
            uiResources.layout.constrain = L.constrain
        end
        function window.Notify(L, y, I)
            bE.Text = y ~= "" and y or "Siap"
            if uiResources.layout.active then
                uiResources.layout.toast(y)
            end
            I = I or gE[L.activeTab]
            for L, E in pairs(mE) do
                if y == "" or L == I then
                    E.info.Text, E.info.Visible = y, y ~= ""
                end
            end
        end
        function x(L)
            local y = L.action
            if not y then
                return
            end
            y.Visible = (uiResources.layout.active or not L.r3Only)
                and (
                    L.live == true
                    or #L.starts == 1
                    or (uiResources.layout.active and (L.primaryToggle ~= nil or L.chooseActivity ~= nil))
                )
            y.Text = L.live and "Stop" or "Mulai"
            local I = uiResources.layout.active
            y.BackgroundColor3 = L.live and theme.stop or (I and uiResources.leaf or theme.accent)
            y.TextColor3 = L.live and theme.text or (I and uiResources.ink or uiResources.dark)
            L.actionEdge.Color = L.live and uiResources.stopEdge or (I and uiResources.leafEdge or theme.accent)
            L.actionIcon.Visible = L.live == true
            if L.play then
                L.play.Visible = I and (not L.live and not L.guide)
            end
            if I and (L.guide and not L.live) then
                y.Text = L.tab == "Clear World"
                        and ((uiResources.layout.mobile or language == "en") and "Cek" or "Cek world")
                    or "Atur"
                L.actionIcon.Visible = true
                L.actionIcon.Image = "rbxassetid://"
                    .. (L.tab == "Clear World" and uiResources.icons.dashed or uiResources.icons.pin)
                L.actionIcon.ImageColor3 = uiResources.ink
                if L.tab ~= "Clear World" then
                    y.BackgroundColor3, L.actionEdge.Color = theme.wait, theme.wait
                end
            else
                L.actionIcon.Image, L.actionIcon.ImageColor3 =
                    "rbxassetid://" .. uiResources.icons.square, theme.text
            end
            L.actionPad.PaddingLeft =
                UDim.new(0, I and (uiResources.layout.mobile and 24) or (L.live or I) and 29 or 11)
        end
        local CE = 0
        function window.SetStatus(L, y, I, E, p, c)
            if os.clock() - CE < 0.2 then
                return
            end
            CE = os.clock()
            E = s[E] and E or "off"
            local k = E == "run" or E == "wait"
            for L, z in pairs(mE) do
                local a = p == nil or p == L
                local n = a and y or z.off
                local e = (p == L or (p == nil and L == "build")) and I or ""
                local m = uiResources.layout.active
                    and (
                        not a
                        or (
                            E == "off"
                            and (y == "Siap. Semua fitur OFF." or y == "OFF" or y == "Siap" or y == "Ready")
                        )
                    )
                if L == "build" and (uiResources.layout.active and uiResources.layout.stockNote) then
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
                if z.message.Text ~= n then
                    z.message.Text = n
                end
                do
                    local L = (a and c) or ""
                    local y = (e ~= "" and L ~= "") and (e .. (" · " .. L)) or (e ~= "" and e or L)
                    if z.detail.Text ~= y then
                        z.detail.Text = y
                    end
                    z.detail.Visible = y ~= ""
                    z.linePad.PaddingTop = UDim.new(0, y ~= "" and 0 or 8)
                    z.lamp.Position = UDim2.fromOffset(
                        uiResources.layout.active and (uiResources.layout.mobile and -1 or 51) or 0,
                        y ~= "" and 9 or 17
                    )
                end
                z.message.TextColor3 = (a and E == "error") and theme.error or theme.text
                local o = a and E or "off"
                z.pill.Text, z.pill.TextColor3 = s[o], o == "off" and theme.muted or theme[o]
                z.lamp.BackgroundColor3 = theme[o]
                do
                    z.statusStroke.Color = (o == "run" and theme.accent)
                        or (o == "wait" and theme.wait)
                        or (o == "error" and theme.error)
                        or theme.border
                    z.statusCard.BackgroundColor3 = o == "run" and theme.runBg
                        or (uiResources.layout.active and theme.base or theme.track)
                    z.detail.TextColor3 = o == "run" and uiResources.runText or theme.muted
                    z.lamp.BackgroundColor3 = o == "off" and uiResources.hint or theme[o]
                end
                if m then
                    local L = z.guide and z.tab ~= "Clear World"
                    z.lamp.BackgroundColor3 = L and theme.wait or theme.accent
                    if L then
                        z.message.TextColor3 = theme.wait
                    end
                end
                z.timer.Text = (a and c) or ""
                z.live = p == L and k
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
            wE.BackgroundColor3, RE.Text =
                theme[E],
                c
                    or (uiResources.layout.active and (uiResources.layout.dashboard and uiResources.layout.dashboard.uptime.Text))
                    or ""
            uiResources.layout.owner, uiResources.layout.status, uiResources.layout.kind = p, y, E
            BE.Text = uiResources.layout.active and (NE[p] or "Nexora")
                or (k and NE[p]) and (NE[p] .. ("  ·  " .. y))
                or y
        end
        local hE
        function window.SetProblem(L, y, I)
            local E = I
                    and table.concat({
                        tostring(y),
                        I.level or "",
                        I.title or "",
                        I.reason or "",
                        I.solution or "",
                    }, "|")
                or ""
            if E == hE then
                return
            end
            hE = E
            for L, E in pairs(mE) do
                local p = I ~= nil and (y == nil or y == L)
                E.problem.Visible = p
                if p then
                    local L = I.level == "error"
                    E.problem.BackgroundColor3 = L and theme.errorBg or theme.warnBg
                    E.problemEdge.Color = L and theme.error or theme.wait
                    E.problemTitle.Text = I.title or "Masalah"
                    E.problemTitle.TextColor3 = L and theme.error or theme.wait
                    E.problemReason.Text = "Penyebab: " .. (I.reason or "-")
                    E.problemSolution.Text = I.solution and ("Solusi: " .. I.solution) or ""
                    E.problemSolution.Visible = I.solution ~= nil
                end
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
                local L, y, E, p = uiResources.button(n.stateRow, "Mulai", uiResources.icons.square, true)
                L.AnchorPoint, L.Position = Vector2.new(1, 0.5), UDim2.new(1, 0, 0.5, 0)
                n.action, n.actionEdge, n.actionIcon, n.actionPad = L, y, E, p
                x(n)
                Q(L.Activated, function()
                    if n.live then
                        n.stopCall()
                    elseif uiResources.layout.active and n.guide then
                        n.guide()
                    elseif uiResources.layout.active and n.chooseActivity then
                        n.chooseActivity()
                    elseif uiResources.layout.active and n.primaryToggle then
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
            if E and not b then
                y = (string.gsub(y, "%s*%(F8%)", ""))
            end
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
            uiResources.layout.privacyButton = p
            function k.Set(L, y, E)
                L.Value = y == true
                c(L.Value)
                if E ~= false then
                    I(L.Value)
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
            local a = E == "left" and z.left or z.right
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
        function window.Section(L, y, I, E, p)
            local k = h(y, UDim2.new(1, 0, 0, 26), nil, uiResources.head)
            k.Name = "SectionStrip"
            k.LayoutOrder = #y:GetChildren() + 1
            uiResources.rows[y] = (uiResources.rows[y] or 0) + 1
            h(k, UDim2.new(1, 0, 0, 1), UDim2.new(), theme.border)
            local z = 14
            local a
            if I and I ~= "" then
                local L = h(k, UDim2.fromOffset(17, 17), UDim2.new(0, 14, 0.5, 0), theme.track)
                L.AnchorPoint = Vector2.new(0, 0.5)
                Z(L, 5)
                a = F(L, theme.border)
                local y = M(L, tostring(I), 10)
                y.Size, y.TextXAlignment, y.Font, y.TextColor3 =
                    UDim2.fromScale(1, 1), Enum.TextXAlignment.Center, i.bold, theme.accent
                window:Literal(y)
                z = 38
            end
            local n = M(k, E, 10, true)
            n.Position, n.Size = UDim2.fromOffset(z, 0), UDim2.new(1, -(z + 190), 1, 0)
            n.Font, n.TextColor3 = i.bold, theme.muted
            local e = M(k, p or "", 11)
            e.AnchorPoint, e.Position, e.Size =
                Vector2.new(1, 0), UDim2.new(1, -14, 0, 0), UDim2.new(0, 190, 1, 0)
            e.TextXAlignment, e.Font, e.TextColor3 = Enum.TextXAlignment.Right, i.body, uiResources.hint
            window:Literal(e)
            return e, a, k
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
            uiResources.styleGuide(E, uiResources.layout.active)
            return E
        end
        function window.Profile(L, y, I, E, p, k)
            do
                local L = uiResources.row(y, 34)
                local z = R("ImageLabel", L, {
                    Name = "Avatar",
                    Size = UDim2.fromOffset(34, 34),
                    BackgroundColor3 = theme.track,
                    BorderSizePixel = 0,
                    Image = I or "",
                })
                Z(z, 17);
                (F(z, theme.accent)).Thickness = 2
                local a = window:Literal(M(L, E, 13))
                a.Position, a.Size, a.TextTruncate =
                    UDim2.fromOffset(46, 0), UDim2.new(1, -46, 0, 18), Enum.TextTruncate.AtEnd
                local n = M(L, "@" .. (p .. (k and (" · " .. k) or "")), 12, true)
                n.Position, n.Size, n.Font, n.TextTruncate =
                    UDim2.fromOffset(46, 18),
                    UDim2.new(1, -46, 0, 16),
                    uiResources.regular,
                    Enum.TextTruncate.AtEnd
                uiResources.layout.display = E
                uiResources.layout.profile = { row = L, name = a, handle = n, avatar = z, card = y }
                return { avatar = z, name = a, handle = n }
            end
        end
        function window.Info(L, y, I, E, p, c)
            local k = p and ((type(p) == "table" and p.icon ~= nil) and p or { color = p }) or nil
            local z = k ~= nil and not k.plain
            local a = 30
            local n = uiResources.row(y, a)
            local e, m = 0, nil
            if k and k.plain then
                local L = uiResources.icon(n, k.icon, 18, k.color or theme.accent)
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
            if y == uiResources.layout.scanResults and I == "Belum ada hasil" then
                uiResources.layout.emptyScan = n
            end
            if I == "Terakhir scan" and c then
                uiResources.layout.scan, uiResources.layout.scanResult = c[1][2], N
            end
            if I and (I ~= "" and (y ~= uiResources.layout.scanResults and (c or #I < 56))) then
                uiResources.remember(
                    y,
                    I,
                    n,
                    { kind = "info", caption = t, value = N, buttons = o, parts = m, used = g }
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
                if L.icon then
                    uiResources.slot(p, { icon = L.icon })
                end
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
                    { kind = "buttons", button = k[1], caption = n, note = a, used = z }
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
            if y == "Auto Spam" then
                uiResources.layout.spam = z
                function z.paintAction()
                    local L = uiResources.layout.spamAction
                    if not L then
                        return
                    end
                    L.Text = z.Value and "Stop" or "Mulai"
                    if uiResources.layout.spamPlay then
                        uiResources.layout.spamPlay.Visible = not z.Value;
                        (L:FindFirstChildOfClass("UIPadding")).PaddingLeft = UDim.new(0, z.Value and 0 or 16)
                    end
                    L.BackgroundColor3, L.TextColor3 =
                        z.Value and theme.stop or uiResources.leaf, z.Value and theme.text or uiResources.ink
                    if uiResources.layout.spamEdge then
                        uiResources.layout.spamEdge.Color = z.Value and uiResources.stopEdge
                            or uiResources.leafEdge
                    end
                end
            end
            function z.Set(L, y, E)
                L.Value = y == true
                n(L.Value)
                if L.paintAction then
                    L.paintAction()
                end
                if L.updateNote and uiResources.layout.active then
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
            local g = z and h(o, UDim2.new(1, 0, 0, 34), UDim2.fromOffset(0, 18)) or o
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
                if uiResources.layout.active then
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
                t.Size = UDim2.new(1, 0, 0, 16)
                x.Position = UDim2.fromOffset(0, 2)
                x.Size = UDim2.new(1, -(N > 0 and N + 8 or 0), 1, -4)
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
                    local I = (y + 1) * (uiResources.layout.active and 18 or 16)
                    local E = uiResources.layout.active
                            and math.max(
                                58,
                                16 * (y + 1) + 18,
                                math.ceil(x.TextBounds.Y / math.max(O.Scale, 0.1)) + 18
                            )
                        or math.max(88, I + 22, math.ceil(x.TextBounds.Y) + 22)
                    g.Size = UDim2.new(1, 0, 0, E)
                    o.Size = UDim2.new(1, 0, 0, E + 34)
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
            local t = uiResources.row(N, 40) or h(N, UDim2.new(1, 0, 0, 50))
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
            local K = h(b, UDim2.fromScale(0, 1), nil, theme.accent)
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
                if uiResources.layout.active and v then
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
            if uiResources.layout.active then
                return uiResources.showChoice(L, y, I, E)
            end
            if not ME.shade then
                ME.shade = R("TextButton", J, {
                    Name = "SeinPicker",
                    Text = "",
                    AutoButtonColor = false,
                    BorderSizePixel = 0,
                    BackgroundColor3 = rgb(0, 0, 0),
                    BackgroundTransparency = 0.45,
                    Size = UDim2.fromScale(1, 1),
                    ZIndex = 20,
                    Visible = false,
                })
                local L = h(ME.shade, UDim2.fromOffset(560, 300), UDim2.fromScale(0.5, 0.5), theme.base)
                L.AnchorPoint, L.Active = Vector2.new(0.5, 0.5), true
                ME.dims = uiResources.dialog(L, 560, 300)
                Z(L, 14)
                F(L)
                local y = h(L, UDim2.new(1, 0, 0, 14), nil, theme.accent)
                Z(y, 14)
                h(L, UDim2.new(1, 0, 0, 9), UDim2.fromOffset(0, 5), theme.base)
                ME.icon = uiResources.icon(L, nil, 16, theme.accent)
                ME.icon.AnchorPoint, ME.icon.Position = Vector2.new(0, 0.5), UDim2.new(0, 14, 0, 28)
                ME.title = M(L, "", 14)
                ME.title.Position, ME.title.Size = UDim2.fromOffset(38, 5), UDim2.new(1, -90, 0, 46)
                ME.title.TextTruncate = Enum.TextTruncate.AtEnd
                local I = P(L, "")
                I.Position, I.Size, I.BackgroundTransparency =
                    UDim2.new(1, -42, 0, 12), UDim2.fromOffset(32, 32), 1
                local E = uiResources.icon(I, uiResources.icons.x, 16, theme.muted)
                E.AnchorPoint, E.Position = Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5)
                h(L, UDim2.new(1, 0, 0, 1), UDim2.fromOffset(0, 51), theme.border)
                ME.find = h(L, UDim2.new(1, -28, 0, 32), UDim2.fromOffset(14, 63), theme.card)
                Z(ME.find, 8)
                F(ME.find)
                local p = uiResources.icon(ME.find, uiResources.icons.search, 14, uiResources.hint)
                p.AnchorPoint, p.Position = Vector2.new(0, 0.5), UDim2.new(0, 10, 0.5, 0)
                ME.search = R("TextBox", ME.find, {
                    Position = UDim2.fromOffset(32, 0),
                    Size = UDim2.new(1, -40, 1, 0),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Text = "",
                    PlaceholderText = "Cari nama...",
                    PlaceholderColor3 = uiResources.hint,
                    TextColor3 = theme.text,
                    Font = uiResources.regular,
                    TextSize = 12,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    ClearTextOnFocus = false,
                })
                ME.grid = R("ScrollingFrame", L, {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ScrollBarThickness = 3,
                    ScrollBarImageColor3 = theme.idle,
                    CanvasSize = UDim2.new(),
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                })
                R("UIGridLayout", ME.grid, {
                    CellSize = UDim2.new(0.5, -4, 0, 56),
                    CellPadding = UDim2.fromOffset(8, 8),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                })
                R("UIPadding", ME.grid, {
                    PaddingTop = UDim.new(0, 1),
                    PaddingLeft = UDim.new(0, 1),
                    PaddingRight = UDim.new(0, 5),
                    PaddingBottom = UDim.new(0, 2),
                })
                h(L, UDim2.new(1, 0, 0, 1), UDim2.new(0, 0, 1, -53), theme.border)
                local c = h(L, UDim2.new(1, -28, 0, 28), UDim2.new(0, 14, 1, -40))
                R("UIListLayout", c, {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 8),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                })
                local k = uiResources.button(c, "Batal")
                k.LayoutOrder = 1
                local z
                ME.use, z = uiResources.button(c, "Pakai", nil, true)
                ME.use.LayoutOrder, ME.use.BackgroundColor3, ME.use.TextColor3, z.Color =
                    2, theme.accent, uiResources.dark, theme.accent
                ME.panel, ME.cards = L, {}
                function ME.close()
                    ME.shade.Visible = false
                    if t == ME.close then
                        t = nil
                    end
                end
                Q(ME.shade.Activated, ME.close)
                Q(I.Activated, ME.close)
                Q(k.Activated, ME.close)
                Q(ME.use.Activated, function()
                    local L, y = ME.control, ME.value
                    ME.close()
                    if L and (y ~= nil and y ~= L.Value) then
                        L:Set(y)
                    end
                end)
                Q(ME.search:GetPropertyChangedSignal("Text"), function()
                    local L = string.lower(ME.search.Text)
                    local y = 0
                    for I, E in ipairs(ME.cards) do
                        local p = E.search or string.lower(E.name)
                        local c = L == "" or string.find(p, L, 1, true) ~= nil
                        E.button.Visible = c
                        if c then
                            y += 1
                        end
                    end
                    local I = math.ceil(y / 2)
                    ME.grid.CanvasSize = UDim2.fromOffset(0, I > 0 and ((I * 64 - 8) + 4) or 0)
                    ME.grid.CanvasPosition = Vector2.new()
                end)
            end
            for L, y in ipairs(ME.cards) do
                y.link:Disconnect()
                y.button:Destroy()
            end
            table.clear(ME.cards)
            ME.control, ME.value = L, L.Value
            local function p()
                local y
                for L, I in ipairs(ME.cards) do
                    local E = I.option.value == ME.value
                    I.button.BackgroundColor3, I.edge.Color =
                        E and theme.selected or theme.card, E and theme.accent or theme.border
                    I.title.Font, I.check.Visible = E and i.body or uiResources.regular, E
                    if E then
                        y = I.name
                    end
                end
                ME.use.Text = y and ("Pakai " .. y) or "Pakai"
                if L.startChoice then
                    ME.use.Text = "Mulai"
                end
            end
            for y, I in ipairs(I) do
                local c, k = string.match(I.label, "^(.-) · (%d+)$")
                c = I.name or c or I.label
                local z = R("TextButton", ME.grid, {
                    Text = "",
                    AutoButtonColor = false,
                    BorderSizePixel = 0,
                    BackgroundColor3 = theme.card,
                    LayoutOrder = y,
                })
                Z(z, 10)
                local a = F(z)
                uiResources.finish(z, "secondary")
                R("UIPadding", z, { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) })
                local n = uiResources.slot(z, { icon = E or uiResources.icons.box })
                uiResources.sprite(n, uiResources.optionSprite(L, I, I.value))
                local e = I.sub or (k and (k .. " di tas")) or nil
                local m = M(z, c, 13)
                m.Position, m.Size, m.TextTruncate =
                    UDim2.fromOffset(40, e and 9 or 18), UDim2.new(1, -66, 0, 18), Enum.TextTruncate.AtEnd
                if e then
                    local L = M(z, e, 11, true)
                    L.Position, L.Size, L.Font, L.TextTruncate =
                        UDim2.fromOffset(40, 28),
                        UDim2.new(1, -66, 0, 15),
                        uiResources.regular,
                        Enum.TextTruncate.AtEnd
                end
                local o = uiResources.icon(z, uiResources.icons.check, 16, theme.accent)
                o.AnchorPoint, o.Position = Vector2.new(1, 0.5), UDim2.new(1, 0, 0.5, 0)
                local g = type(I.search) == "string" and I.search or string.lower(c)
                local N = {
                    button = z,
                    edge = a,
                    option = I,
                    name = c,
                    search = g,
                    title = m,
                    check = o,
                }
                N.link = z.Activated:Connect(function()
                    ME.value = I.value
                    p()
                end)
                table.insert(ME.cards, N)
            end
            local c = #I > 6
            ME.find.Visible, ME.search.Text = c, ""
            ME.search.PlaceholderText = "Cari nama " .. string.lower(y)
            local k = c and 107 or 63
            local z = math.ceil(#I / 2)
            local a = (math.max(math.min(z, 4), 1) * 64 - 8) + (z > 4 and 32 or 0)
            ME.grid.Position, ME.grid.Size = UDim2.fromOffset(14, k), UDim2.new(1, -24, 0, a)
            ME.grid.ScrollBarThickness, ME.grid.ScrollBarImageColor3 = 5, theme.muted
            ME.grid.CanvasSize = UDim2.fromOffset(0, z > 0 and ((z * 64 - 8) + 4) or 0)
            ME.grid.CanvasPosition = Vector2.new()
            ME.dims[2] = ((k + a) + 14) + 53
            ME.panel.Size = UDim2.fromOffset(560, ME.dims[2])
            uiResources.layout.fitDialogs()
            ME.title.Text = "Pilih " .. string.lower(y)
            ME.icon.Image = "rbxassetid://" .. (E or uiResources.icons.box)
            p()
            ME.shade.Visible = true
            ME.panel.Position = UDim2.new(0.5, 0, 0.5, 12)
            H(ME.panel, { Position = UDim2.fromScale(0.5, 0.5) }, 0.2)
            t = ME.close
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
                    I.dims[1], I.dims[2] = 560, 420
                    if not c.active then
                        return
                    end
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
                    local y = language == "en" and "Save" or "Simpan"
                    I.saveBtn.Text = uiResources.layout.active
                            and (language == "en" and "Save selection" or "Simpan pilihan")
                        or string.format("%s (%d)", y, L)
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
                    if uiResources.layout.active and (not I.lastCapped and not I.lastHint) then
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
                        if not uiResources.layout.active then
                            uiResources.finish(p, "secondary")
                        end
                        R("UIPadding", p, { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) })
                        local z = uiResources.slot(p, { icon = L.icon or uiResources.icons.box })
                        uiResources.sprite(z, E.sprite ~= nil and E.sprite or E.value)
                        local a = E.sub
                        local n = uiResources.layout.active
                        local e = M(p, E.name or tostring(E.value), n and 16 or 12)
                        e.Position, e.Size, e.TextTruncate =
                            UDim2.fromOffset(40, n and (a and 7 or 17) or (a and 9 or 18)),
                            UDim2.new(1, -64, 0, 18),
                            Enum.TextTruncate.AtEnd
                        window:Literal(e)
                        if a then
                            local L = M(p, a, n and 14 or 11, true)
                            L.Position, L.Size, L.Font, L.TextTruncate =
                                UDim2.fromOffset(40, n and 26 or 28),
                                UDim2.new(1, -64, 0, n and 19 or 15),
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
                            e.Font = (L or n) and i.bold or uiResources.regular
                            if n then
                                k.Enabled = false
                                p.BackgroundTransparency = L and 0 or 1
                                e.TextColor3 = L and uiResources.leaf or theme.text
                            end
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
                    local p = math.ceil(#E / 2)
                    local k = uiResources.layout.active and #E * 54 + 3 or p > 0 and ((p * 64 - 8) + 6) or 0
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
            I.icon.Image = "rbxassetid://" .. (y.icon or uiResources.icons.recycle)
            I.search.PlaceholderText = y.placeholder or "Cari nama atau ID item..."
            I.search.Text = ""
            if y.copyLabel and type(y.onCopy) == "function" then
                I.copyBtn.Text = y.copyLabel
                I.copyBtn.Visible = true
            else
                I.copyBtn.Visible = false
            end
            local E = (J.AbsoluteSize.X or 0) > 100 and math.min(560, math.max(360, J.AbsoluteSize.X - 24))
                or 560
            local p = (J.AbsoluteSize.Y or 0) > 100 and math.min(430, math.max(300, J.AbsoluteSize.Y - 24))
                or 420
            if not uiResources.layout.active then
                I.panel.Size = UDim2.fromOffset(E, p)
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
            local n = { Value = E, itemSprites = uiResources.itemDrops[y] == true }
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
                local function t()
                    if n.OnOpen then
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
                                i.bold, theme.wait, Enum.TextXAlignment.Center
                            E.BackgroundTransparency, E.BackgroundColor3 = 0, theme.warnBg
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
                    s.Text, s.TextColor3 = #m == 0 and "Belum ada pilihan" or "Pilih...", theme.muted
                    if N then
                        N.badge.Visible = false
                    end
                    local c
                    for L, E in ipairs(m) do
                        if E.value == I then
                            c = E
                            local L, p = string.match(E.label, "^(.-) · (%d+)$")
                            s.Text, s.TextColor3 = (N and (E.name or L)) or E.label, theme.text
                            if uiResources.layout.active and y == "Mulai dari" then
                                s.Text = ({ bottom = "Bawah", top = "Atas" })[I] or s.Text
                            end
                            if N and p then
                                N.badge.Text, N.badge.Visible = p, true
                            end
                        end
                    end
                    if L.compact then
                        local E = c and (c.name or c.label) or "Pilih..."
                        if y == "Mode PnB" then
                            E = ({
                                left2 = "2 di kiri",
                                right2 = "2 di kanan",
                                up2 = "2 di atas",
                                overhead = "4 di atas",
                                world = "Seluruh world",
                            })[I] or E
                        end
                        if L.preview and #E > 22 then
                            local L, y = E:match("^(.-) / (.+)$")
                            if L and y == L .. " Seed" then
                                E = L .. " / Seed"
                            end
                        end
                        L.compact.Text = E
                    end
                    if L.preview then
                        uiResources.sprite(L.preview, uiResources.optionSprite(L, c, I))
                    end
                    if N then
                        uiResources.sprite(N, uiResources.optionSprite(L, c, I))
                    end
                    if k then
                        for L, y in ipairs(k) do
                            local E = y[1] == I
                            x[L].BackgroundColor3, uiResources.edges[x[L]].Color =
                                E and theme.selected or theme.track, E and theme.accent or theme.border
                        end
                    end
                    if E ~= false then
                        p(I)
                    end
                end
                function n.Refresh(L, y, I)
                    m = y
                    L.optionCount = #m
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
            local L = {
                avatar = "iVBORw0KGgoAAAANSUhEUgAAABQAAAAUCAYAAACNiR0NAAABnUlEQVR4AYyUPS8EURSGD0Gh00gUyCb4DzqVQoNCsqJRqIVfQrc1idhQU0iIRCGbKESJZENBolFRIGGeE+/NzJ07kxXPnq/3vLN7Z2f7reZvbHrmt4qqtaShTLbbE9a52TBijDSxcckQoZabU/OxPtTSoA/NLCkYMkSY9f2//Xhm4EXFC3r2NC4YqkncaT4b5HNqQT9FyVALk4MDBtREmBsd9h45fYhNS4aIWWyMDLmWmhxoKNKnjk1Lhoi6718GWiZP9WX6+nDfxxyCoQ62tTRO356+f9yUCJdvn94j5wJEabXLYjCk0BURUy/v79nW4QGpR3LQnAHHQxQFw9b/u9Nwd3XNgJooqKsIhpzDwnHXdacrDXtpLdaCBjFHwS45BEOKFLObJ5Ynpcn3CoZciXcJtxd3BhxDHnqABtipNORudbIfA0BcB48csJM0ZIARQ55fxMCd504COT1AB+TskoN/ZBoMMILzqw9mDl8RvndA7s3sJa9hF4+sbW5IIvQo5ReOrtcNpNEspQ2GiEBLvcZ4JximDGIxmlSPvvgDAAD//yd8kJQAAAAGSURBVAMAvGce2PAXItAAAAAASUVORK5CYII=",
                grass = "iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAABG0lEQVR4AZTPvS5EURQF4E0yjZcQjVYkOoXoNJrxFJrxAkqlal7B1BqJUIhKLRqFRiRCo55GQb6b7J1zuQjJsvb6OWtmFuOPv9nz3sdvlW8DQw/SS24Ha6ANxycbvU89vX7q3iQT2a+BNJXG28uhAPzU2Hj6shrwEJQE7iFOL/MauL8ayUJwdPjS3fmP5+brAQ01sP86jwzcQg8wyPhAb83eUdTA7s5SCBUlx2+j0srna9yI7GFODZxdzGMy2QxFIY1pRRonUteAx48PtyGAr0VjsLK63kVuRw1Mpzd0B2MKhjDTjfV4qWtAmFDKGxvEQ+gNWLUO+VV5fprHbhmmoTeQoUI+UqIxtDfdG2jD9lb8CTVwcHm38F8Y/QQAAP//vlNBRwAAAAZJREFUAwCqjNAhscqlqgAAAABJRU5ErkJggg==",
                chest = "iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAABCElEQVR4AaSRMQvBQRiHX0b5ACYlJZtMyiITi1KMPoAUdt8CJR/AqpQBkyzKJJuUlIUPICs9V3edO/1L1OPee+/3Pq4Tlj8/nqBfyryCcH/vQ8BgpRyRzrgorC70ydgSI+CAQKy9VeeJak5cOCBDlhqMgA3ch3m5zHYyaK7V6tbsyWk8wXz5FOD6rGDX3EoPs3oCrggER4+kADU9YMjGCAimG1fRENpvpgLUus9Klh4YQSt6luMkLov6TcFhtlAToKZ/7MVUhiw9MAI2LgjB7dt7T5BIZdUj8i/Y8JiX096eVbUnIMSrf0NNOF+egBcPwpmXD4F95aDalhhBd3UI/YKWGIFu/Lq+AQAA///jOGtlAAAABklEQVQDAB7fuCHgBA0hAAAAAElFTkSuQmCC",
                pick = "iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAABHUlEQVR4AZySsWoCQRCG51LkGSIhVQpDujQ2KRLSBQKBpEmdIhFfQLARLERbC0FfQAu1UcHOysbGVm2sRB9AbM/7RnZRvFXPg393bmf+b+f29kocT/z5y0eOtF0OBWCs1JuC3n4LCmLNuoLAvIcCJoOW9//zHZSJdKppBQHDhPxuytdkMIQCgnUB8nrneU8vW1AiJgq6jSfkIb/UPHVOAEkEiG4+/oqSyxZtR3RC/iSAwnHmRj7nNZlPhjJciJhuyB0FUIB5Nh1JeXWvbdMNEHZHTsCu+b0RUzMG80nEKBTgMmMw4jyIDwDnmOmC82DeA5xjZleEmdkCopgxGingUjMQBRDI47W0e2sNowwWUEr27b+ODOBAzEWJYqZ2AwAA//9iuiiWAAAABklEQVQDACGCodR6//e+AAAAAElFTkSuQmCC",
                plant = "iVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAABGUlEQVR4AaTQIU4DURSF4TckGJbACgimmiARYFBoEiymbKCyG6ArQKBrSAgIgiIYDIZgSQjsAIMo+S7cl2HaNG3a5O9975xzz7SzVlb8LFWwdbIzaePZCxdYHAw3S2IZUcAEYRY8i+mN79/yWKLATeDy/aj+RBrmLfNrgQsUbe99F4vuiafC/eVuvbxePDbOtSBNItol6VlELstFAYExHHyUdliJEG98/NTIgZZEgQsDwqAl9Dx3Zy1IQzhJbd6cKshw9yWm3p3/Cs73e5NE0F+57pWSmklvUwuY/f5uOTzYCN/i6edXnGngy4X49xUFRIHR6CFkQQfa1c1vicmnyfMRBWe3z40AwRQ0kZoJmrwzosCBuCjyyQ8AAAD//+qWnusAAAAGSURBVAMAr5m0IZ1omqAAAAAASUVORK5CYII=",
                gem = "iVBORw0KGgoAAAANSUhEUgAAAAkAAAAJCAYAAADgkQYQAAAAhklEQVR4AWTNwQkCMRCF4TFgQRZgEfbiRfG2YgN24fZgC8KevViHB91vICHsBl7mzXs/SYnu7C63X1UXR4OUz+EUdBiOYa9gQgKl8B5fI3qwVEBJiMf0MRqYL+2ndygo2/niabZRXtfzZjuO/Epyfb7ECHrKLpclxAgUvjDtcmqQRbEE5H8AAAD//0aMmPMAAAAGSURBVAMA87dLRfebGWMAAAAASUVORK5CYII=",
                farm = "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",
            }
            local y = {}
            function uiResources.art(I, E)
                local p = getcustomasset or getsynasset
                if type(p) ~= "function" or type(isfile) ~= "function" then
                    return
                end
                local function c(L)
                    if not I.Parent or (E == "avatar" and uiResources.layout.lastImage ~= "") then
                        return
                    end
                    I.Image = L
                    I.ImageColor3 = uiResources.white
                    I.Visible = true
                end
                if type(y[E]) == "string" then
                    c(y[E])
                    return
                end
                if y[E] then
                    table.insert(y[E], c)
                    return
                end
                y[E] = { c }
                task.spawn(function()
                    local I, c = pcall(function()
                        local y = "SeinHub Growblox/SeinHub-r3-" .. (E .. ".png")
                        if not isfile(y) then
                            if type(writefile) ~= "function" then
                                return
                            end
                            if makefolder and (isfolder and not isfolder("SeinHub Growblox")) then
                                makefolder("SeinHub Growblox")
                            end
                            local I = L[E]
                            local p = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
                            local c, k, z = 0, 0, {}
                            for L = 1, #I, 1 do
                                local y = p:find(I:sub(L, L), 1, true)
                                if not y then
                                    break
                                end
                                c, k = (c * 64 + y) - 1, k + 6
                                if k >= 8 then
                                    k -= 8
                                    z[#z + 1] = string.char(math.floor(c / 2 ^ k))
                                    c %= 2 ^ k
                                end
                            end
                            writefile(y, table.concat(z))
                        end
                        return p(y)
                    end)
                    local k = y[E]
                    y[E] = I and (type(c) == "string" and c) or nil
                    if y[E] then
                        for L, f in ipairs(k) do
                            f(c)
                        end
                    end
                end)
            end
        end
        local function PE(L)
            local y = R("ImageLabel", L, {
                Name = "Farm",
                BackgroundColor3 = rgb(30, 48, 40),
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 1),
                ScaleType = Enum.ScaleType.Crop,
                Image = "",
            })
            Z(y, 12)
            local I = h(y, UDim2.fromScale(1, 1), nil, rgb(26, 40, 35))
            Z(I, 12)
            R("UIGradient", I, {
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.02),
                    NumberSequenceKeypoint.new(0.32, 0.12),
                    NumberSequenceKeypoint.new(0.84, 1),
                    NumberSequenceKeypoint.new(1, 1),
                }),
            })
            uiResources.art(y, "farm")
            return y
        end
        do
            local y = uiResources.layout
            local I, E = rgb(9, 9, 9), rgb(25, 25, 25)
            local p = {
                base = rgb(0, 0, 0),
                card = E,
                track = rgb(36, 36, 36),
                border = rgb(52, 52, 52),
                text = rgb(248, 248, 248),
                muted = rgb(189, 189, 189),
                idle = rgb(120, 120, 120),
                accent = rgb(245, 245, 245),
                run = rgb(144, 216, 98),
                selected = rgb(49, 49, 49),
                runBg = rgb(41, 60, 36),
                wait = rgb(245, 195, 101),
                off = rgb(88, 98, 91),
                stop = rgb(123, 56, 48),
                warnBg = rgb(63, 51, 30),
                errorBg = rgb(69, 36, 32),
            }
            local z, a, n, e = table.clone(theme), uiResources.head, uiResources.hint, uiResources.dark
            local function m(L)
                local y = {}
                local function I(L)
                    if not L or not L.R then
                        return L
                    end
                    return (math.floor(L.R * 255 + 0.5) * 65536 + math.floor(L.G * 255 + 0.5) * 256)
                        + math.floor(L.B * 255 + 0.5)
                end
                for f, X in pairs(p) do
                    local G = L and X or z[f]
                    y[I(theme[f])], theme[f] = G, G
                end
                y[I(uiResources.head)] = L and rgb(17, 17, 17) or a
                if not L then
                    y[I(uiResources.raised)] = z.track
                    y[I(uiResources.lip)] = z.border
                end
                uiResources.head = y[I(uiResources.head)]
                uiResources.hint, uiResources.dark = L and theme.muted or n, L and theme.base or e
                local function E(L, f)
                    local X = y[I(L[f])]
                    if X then
                        L[f] = X
                    end
                end
                for y, I in ipairs(l:GetDescendants()) do
                    if I:IsA("GuiObject") then
                        E(I, "BackgroundColor3")
                        if I.Name == "IndentGuide" then
                            uiResources.styleGuide(I, L)
                        end
                        if uiResources.edges[I] then
                            I.AutoButtonColor = not L
                            if I.Name == "RowAction" then
                                I.TextSize, I.Font = L and 14 or 12, L and i.bold or i.body
                            end
                            if L and I.BackgroundColor3 == theme.track then
                                I.BackgroundColor3 = uiResources.raised
                            end
                            if uiResources.commands[I] then
                                uiResources.command(I, uiResources.commands[I])
                            end
                        end
                        if I:IsA("TextLabel") or I:IsA("TextButton") or I:IsA("TextBox") then
                            E(I, "TextColor3")
                        end
                        if I:IsA("TextBox") then
                            E(I, "PlaceholderColor3")
                        end
                        if I:IsA("ScrollingFrame") then
                            E(I, "ScrollBarImageColor3")
                        end
                        if I:IsA("ImageLabel") and I.ImageRectSize == Vector2.new() then
                            E(I, "ImageColor3")
                        end
                    elseif I:IsA("UIStroke") then
                        E(I, "Color")
                        if L and (uiResources.edges[I.Parent] == I and I.Color == theme.border) then
                            I.Color = uiResources.lip
                        end
                    elseif I:IsA("UIGradient") and I.Name == "R3Finish" then
                        I.Enabled, I.Offset = L, Vector2.new()
                    end
                end
            end
            local function o(L, I)
                local E = y.saved[L] or {}
                for f, X in pairs(I) do
                    if E[f] == nil then
                        E[f] = L[f]
                    end
                    L[f] = X
                end
                y.saved[L] = E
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
            function window.Appearance(I, E)
                y.appearance = I:Card("Tampilan", "Misc", "left")
                y.appearance.LayoutOrder = 12
                return I:Dropdown(
                    "Tampilan antarmuka",
                    { { value = "r3", label = "R3" }, { value = "legacy", label = "Lama" } },
                    E == "legacy" and "legacy" or "r3",
                    function(y)
                        I:SetLayout(y == "r3")
                        uiOptions.save("InterfaceStyle", y)
                    end,
                    "Misc",
                    y.appearance
                )
            end
            function window.BindDashboard(L, I)
                y.dashboard = I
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
            function window.IsR3(L)
                return y.active == true
            end
            local function B(L, y)
                return L.frame.Parent == y.left or L.frame.Parent == y.right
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
                L.height = B(L, eE["Auto Rotasi"]) and 37 or 39
                o(L.head, { Size = UDim2.new(1, 0, 0, L.height), BackgroundColor3 = rgb(29, 29, 29) })
                o(L.heading, {
                    TextColor3 = p.text,
                    TextSize = 16,
                    Font = i.bold,
                    Size = UDim2.new(1, -231, 1, 0),
                    TextTruncate = Enum.TextTruncate.AtEnd,
                })
                for y, I in ipairs(L.head:GetChildren()) do
                    if I:IsA("ImageLabel") then
                        o(I, { ImageColor3 = p.accent })
                        if L.text == "Farm" or L.text == "Scan world" then
                            o(I, {
                                Image = "rbxassetid://"
                                    .. (L.text == "Farm" and uiResources.icons.grid or uiResources.icons.dashed),
                            })
                        end
                        if L.text == "Daftar world farm" then
                            o(I, { Visible = false })
                            if not L.globe then
                                local y = N(h(L.head, UDim2.fromOffset(13, 13), UDim2.new(0, 15, 0.5, -6)))
                                Z(y, 7)
                                F(y, p.accent)
                                local I = h(y, UDim2.fromOffset(5, 13), UDim2.fromOffset(4, 0))
                                Z(I, 3)
                                F(I, p.accent)
                                h(y, UDim2.fromOffset(13, 1), UDim2.fromOffset(0, 6), p.accent)
                                L.globe = y
                            end
                        end
                    elseif I:IsA("Frame") and I ~= L.globe then
                        L.sill = I
                        o(I, { BackgroundColor3 = rgb(29, 29, 29) })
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
                    L.arrow = A(I, -15)
                    Q(I.Activated, function()
                        v(L, not L.folded)
                        y.updateHeader()
                    end)
                end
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
                if y.active then
                    o(
                        yE,
                        { TextSize = y.mobile and (window.activeTab == "Auto Plant/Harvest" and 16 or 19) or 22 }
                    )
                end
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
                y.modeBox.Visible, y.modeLabel.Visible = L, L and y.mobile == true
                if EE then
                    EE.Visible = L or uiResources.howto[window.activeTab] ~= nil
                end
                y.expand.Text = S() and "Buka semua" or "Ringkas"
                y.language.Text = language:upper()
                y.beginner.Visible, y.advancedButton.Visible = L, L
                y.beginner.BackgroundTransparency = y.advanced and 1 or 0
                y.advancedButton.BackgroundTransparency = y.advanced and 0 or 1
                y.beginner.TextColor3 = y.advanced and theme.muted or theme.accent
                y.advancedButton.TextColor3 = y.advanced and theme.accent or theme.muted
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
            local function aE(L, y, I, E, p)
                local c = H(L, ({ "refresh", "pickaxe", "sprout", "shop" })[y], p, I, E, theme.accent)
                c.ResampleMode = Enum.ResamplerMode.Pixelated
                uiResources.art(c, ({ "grass", "pick", "plant", "chest" })[y])
                return c
            end
            local function mE(L, y, I)
                L.AnchorPoint, L.Position = Vector2.new(1, 0), UDim2.new(1, -y, 0, I)
                return L
            end
            local function oE()
                y.close = t(fE, "×", -47, 34, function()
                    if y.unload then
                        y.unload()
                    end
                end)
                y.close.TextSize = 21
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
                local function E(I)
                    y.advanced = I
                    U()
                    y.updateHeader()
                    if uiOptions.save then
                        uiOptions.save("AdvancedView", I)
                    end
                end
                y.modeBox = N(h(fE, UDim2.fromOffset(190, 36), UDim2.new(1, -407, 0, 10), rgb(20, 20, 20)))
                Z(y.modeBox, 10)
                F(y.modeBox)
                y.modeLabel = N(D(fE, "Mode tampilan", 14, 111, 144, 30, 12, theme.muted))
                y.beginner = t(y.modeBox, "Pemula", -186, 87, function()
                    E(false)
                end)
                y.advancedButton = t(y.modeBox, "Lanjutan", -98, 94, function()
                    E(true)
                end)
                y.beginner.Position, y.beginner.Size = UDim2.fromOffset(4, 4), UDim2.fromOffset(87, 28)
                y.advancedButton.Position, y.advancedButton.Size =
                    UDim2.fromOffset(93, 4), UDim2.fromOffset(93, 28)
                for L, y in ipairs({ y.beginner, y.advancedButton }) do
                    R("UIPadding", y, { PaddingLeft = UDim.new(0, 17) })
                    H(y, L == 1 and "sprout" or "sliders", 13, -8, 7, theme.muted)
                end
                local p = A(y.expand, -5)
                p.Rotation = 180
                local z = A(y.expand, -5)
                R("UIPadding", y.expand, { PaddingLeft = UDim.new(0, 12) })
                p.Position, z.Position = UDim2.fromOffset(7, 11), UDim2.fromOffset(7, 20)
                y.language.Size = UDim2.fromOffset(49, 36)
                y.langRule = N(h(fE, UDim2.fromOffset(1, 19), UDim2.new(1, -144, 0, 18), theme.border))
                R("UIPadding", y.language, { PaddingLeft = UDim.new(0, 16) })
                local a = h(y.language, UDim2.fromOffset(14, 14), UDim2.fromOffset(-14, 11))
                Z(a, 7)
                F(a, theme.muted)
                local n = h(a, UDim2.fromOffset(6, 14), UDim2.fromOffset(4, 0))
                Z(n, 4)
                F(n, theme.muted)
                h(a, UDim2.fromOffset(14, 1), UDim2.fromOffset(0, 7), theme.muted)
                y.helpRing = N(h(EE, UDim2.fromOffset(14, 14), UDim2.fromOffset(8, 8)))
                Z(y.helpRing, 7)
                F(y.helpRing, theme.muted)
                for L, y in ipairs({ y.beginner, y.advancedButton }) do
                    y.BackgroundColor3, y.AutoButtonColor = rgb(65, 65, 65), false
                    uiResources.finish(y, "secondary")
                end
            end
            function y.toast(L)
                y.toastId = (y.toastId or 0) + 1
                local I = y.toastId
                bE.Visible = L ~= ""
                if bE.Visible then
                    task.delay(4, function()
                        if window.alive and (y.active and y.toastId == I) then
                            bE.Visible = false
                        end
                    end)
                end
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
                o(yE, {
                    TextSize = 19,
                    Font = Enum.Font.BuilderSansExtraBold,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                })
                o(IE, { Position = UDim2.new(1, -87, 0, 13), BackgroundTransparency = 1 })
                o(EE, { Position = UDim2.new(1, -129, 0, 13), BackgroundTransparency = 1 })
                o(y.bottom, { Visible = false })
                if y.hints then
                    o(y.hints, { Visible = false })
                end
                o(bE, {
                    Visible = false,
                    BackgroundTransparency = 0,
                    BackgroundColor3 = theme.track,
                    ZIndex = 12,
                    Position = UDim2.new(0, 16, 1, -47),
                    Size = UDim2.new(1, -32, 0, 34),
                    TextXAlignment = Enum.TextXAlignment.Center,
                })
                o(EE, { TextSize = 12 })
                for L, y in pairs(eE) do
                    local I = y.left:FindFirstChildOfClass("UIListLayout")
                    if I then
                        o(I, { Padding = UDim.new(0, 8) })
                    end
                    local E = y.left:FindFirstChildOfClass("UIPadding")
                    if E then
                        o(E, { PaddingRight = UDim.new(0, 4), PaddingBottom = UDim.new(0, 10) })
                    end
                end
                if y.exit then
                    o(y.exit, { Visible = false })
                end
                if y.privacy and y.appearance then
                    o(y.privacy, { Parent = y.appearance, Size = UDim2.new(1, 0, 0, 40), LayoutOrder = 50 })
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
                }
                function y.saveHud()
                    if not y.active or not y.hud then
                        return
                    end
                    local I = y.hudState
                    I.minimized, I.folded = KE.Visible, not y.hud.Visible
                    if uiOptions.save then
                        uiOptions.save("MiniHudState", table.clone(I))
                    end
                end
            end
            local function tE(L)
                if not y.active or not y.hud then
                    return
                end
                local I = u.ViewportSize
                local E = y.hud.Visible and 212 or 60
                local p = l.AbsoluteSize
                local c = p.X > 100 and p.X or I.X
                local k = p.Y > 100 and p.Y or I.Y
                local z = math.min(y.maxZoom(I), c / 308, k / 212)
                y.hudScale.Scale = z
                KE.Size = UDim2.fromOffset(308, E)
                local a = y.hudState
                local n, e = 308 * z, E * z
                if L then
                    local L = KE.Position
                    if c > n then
                        a.x = math.clamp((c * L.X.Scale + L.X.Offset) / (c - n), 0, 1)
                    end
                    if k > e then
                        a.y = math.clamp((k * L.Y.Scale + L.Y.Offset) / (k - e), 0, 1)
                    end
                end
                KE.Position = UDim2.new(a.x, -a.x * n, a.y, -a.y * e)
            end
            local function xE()
                if not y.hud then
                    y.hudScale = R("UIScale", KE, { Scale = 1 })
                    y.hud = N(h(KE, UDim2.fromOffset(308, 154), UDim2.fromOffset(0, 58)))
                    y.hud.Name = "HudDetails"
                    local L = N(h(KE, UDim2.fromOffset(17, 32), UDim2.fromOffset(14, 14)))
                    for y = 0, 5, 1 do
                        local I = h(
                            L,
                            UDim2.fromOffset(3, 3),
                            UDim2.fromOffset(5 + (y % 2) * 4, 10 + math.floor(y / 2) * 5),
                            theme.text
                        )
                        Z(I, 2)
                    end
                    FE.constrain = function()
                        tE(true)
                    end
                    FE.onDrop = y.saveHud
                    y.foldHud = t(KE, "", 0, 32, function()
                        y.hud.Visible = not y.hud.Visible
                        y.hudArrow.Rotation = y.hud.Visible and 180 or 0
                        RE.Visible = y.hud.Visible
                        tE()
                        y.saveHud()
                    end)
                    y.foldHud.Name = "HudFold"
                    y.foldHud.Position, y.foldHud.Size = UDim2.fromOffset(222, 14), UDim2.fromOffset(32, 32)
                    y.hudArrow = A(y.foldHud, -10)
                    local I = t(KE, "", 0, 32, function()
                        window:SetVisible(true)
                    end)
                    I.Name = "HudExpand"
                    I.Position, I.Size = UDim2.fromOffset(262, 14), UDim2.fromOffset(32, 32)
                    for L, y in ipairs({ 0, 180 }) do
                        local E = h(I, UDim2.fromOffset(16, 16), UDim2.fromOffset(8, 8))
                        E.Rotation = y
                        h(E, UDim2.fromOffset(6, 2), UDim2.fromOffset(9, 1), theme.muted)
                        h(E, UDim2.fromOffset(2, 6), UDim2.fromOffset(13, 1), theme.muted);
                        (h(E, UDim2.fromOffset(8, 2), UDim2.fromOffset(8, 4), theme.muted)).Rotation = -45
                    end
                    H(y.hud, "pin", 16, 14, 3)
                    y.location = window:Literal(D(y.hud, "", 39, 0, 164, 23, 13, theme.muted))
                    y.running = D(y.hud, "", 232, 0, 62, 23, 13, theme.accent, i.bold)
                    y.running.Name = "HudStatus"
                    y.running.TextXAlignment, y.running.BackgroundTransparency = Enum.TextXAlignment.Center, 0
                    Z(y.running, 7)
                    y.hudHint = D(y.hud, "", 14, 31, 211, 20, 13, theme.text)
                    y.hudPercent = D(y.hud, "", 226, 31, 68, 20, 13, theme.text, i.bold)
                    y.hudPercent.TextXAlignment = Enum.TextXAlignment.Right
                    local E = h(y.hud, UDim2.fromOffset(280, 7), UDim2.fromOffset(14, 57), rgb(58, 64, 59))
                    Z(E, 4)
                    y.hudFill = h(E, UDim2.fromScale(0, 1), nil, theme.accent)
                    Z(y.hudFill, 4)
                    local p = H(y.hud, "gem", 16, 14, 76, rgb(76, 229, 247))
                    p.ResampleMode = Enum.ResamplerMode.Pixelated
                    uiResources.art(p, "gem")
                    y.balance = D(y.hud, "", 38, 73, 157, 23, 15, theme.text, i.bold)
                    H(y.hud, "clock", 16, 216, 76)
                    local k = t(y.hud, "Buka menu", 0, 136, function()
                        window:SetVisible(true)
                    end)
                    local z = t(y.hud, "Berhenti", 0, 136, function()
                        if y.dashboard and y.dashboard.stop then
                            y.dashboard.stop()
                        end
                    end)
                    for L, y in ipairs({ k, z }) do
                        y.Font, y.TextSize = i.bold, 16
                        y.Name = L == 1 and "HudOpen" or "HudStop"
                        y.Size, y.Position =
                            UDim2.fromOffset(136, 34), UDim2.fromOffset(L == 1 and 14 or 158, 106)
                        y.BackgroundTransparency = 0
                        y.BackgroundColor3 = L == 1 and theme.track or rgb(66, 40, 36)
                        y.TextColor3 = L == 1 and theme.text or rgb(255, 181, 164);
                        (y:FindFirstChildOfClass("UICorner")).CornerRadius = UDim.new(0, 8)
                        F(y, L == 1 and rgb(66, 73, 67) or rgb(109, 65, 58))
                    end
                    H(z, "square", 16, 9, 9, rgb(255, 173, 159))
                    R("UIPadding", z, { PaddingLeft = UDim.new(0, 20) })
                end
                y.hud.Visible = not y.hudState.folded
                y.hudArrow.Rotation = y.hud.Visible and 180 or 0
                o(KE, {
                    Size = UDim2.fromOffset(308, 212),
                    Position = UDim2.new(0.5, -154, 0.5, -106),
                    AutoButtonColor = false,
                })
                for L, y in ipairs(KE:GetChildren()) do
                    if y:IsA("UICorner") then
                        o(y, { CornerRadius = UDim.new(0, 17) })
                    elseif y:IsA("UIGradient") then
                        o(y, { Enabled = false })
                    elseif y:IsA("UIStroke") then
                        o(y, { Color = rgb(66, 73, 67) })
                    end
                end
                o(y.miniMark, { Position = UDim2.fromOffset(39, 18), Size = UDim2.fromOffset(25, 25) })
                o(wE, { Visible = false })
                o(BE, {
                    Position = UDim2.fromOffset(72, 19),
                    Size = UDim2.fromOffset(142, 22),
                    Font = i.bold,
                    TextSize = 19,
                })
                o(RE, {
                    Visible = y.hud.Visible,
                    Position = UDim2.fromOffset(234, 131),
                    Size = UDim2.fromOffset(60, 22),
                    TextSize = 15,
                    Font = i.body,
                })
                tE()
            end
            local function WE(L)
                local I = j(L, 0, 404, 0, 61, theme.base)
                I.Name = "SessionStats"
                y.stats, y.cells, y.metrics = {}, {}, I
                local E = { "Lama sesi", "Gems didapat", "Ping", "Online" }
                for L, E in ipairs(E) do
                    local p = h(I, UDim2.new(0.25, 0, 0, 37), UDim2.new((L - 1) / 4, 0, 0, 12))
                    if L > 1 then
                        h(p, UDim2.new(0, 1, 1, 0), nil, theme.border)
                    end
                    local c = H(
                        p,
                        ({ "clock", "gem", "bars", "users" })[L],
                        13,
                        15,
                        2,
                        L == 2 and rgb(76, 229, 247) or theme.muted
                    )
                    if L == 2 then
                        c.ResampleMode = Enum.ResamplerMode.Pixelated
                        uiResources.art(c, "gem")
                    end
                    local k = D(p, E, 33, 0, -36, 16, 12, theme.muted)
                    if L == 2 then
                        y.gemCaption = k
                    end
                    y.stats[L] = D(p, "—", 15, 17, -19, 21, 15, L == 2 and theme.accent or theme.text, i.bold)
                    y.cells[L] = p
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
                y.gemCaption.Text = I:sub(1, 1) == "-" and "Selisih gems sesi" or "Gems didapat"
                y.stats[4].Text = L.online and L.online.Text or "—"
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
                y.balance.Text, y.location.Text = I:gsub("%d+", TE), L.world.Text
                if RE.Text == "" or y.kind == "off" then
                    RE.Text = L.uptime.Text
                end
                y.running.Text, y.running.TextColor3, y.running.BackgroundColor3 =
                    y.tag.Text, y.tag.TextColor3, y.tag.BackgroundColor3
                local z = y.kind == "wait" and 86 or 62
                y.running.Position, y.running.Size = UDim2.fromOffset(294 - z, 0), UDim2.fromOffset(z, 23)
                local a, n = y.status or window:Translate("Siap"), nil
                if p and (p.harvestTarget and (p.harvested and p.harvestTarget > 0)) then
                    n = p.harvested / p.harvestTarget
                elseif y.owner == "build" or y.owner == "clear" then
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
                y.hudPercent.Text = language == "id" and e:gsub("%.", ",") or e
                y.hudHint.Text = a:gsub("[\r\n]+", " ")
                y.hudHint.Size = UDim2.fromOffset(n and 211 or 280, 20)
                y.hudFill.Size = UDim2.fromScale(math.clamp(n or 0, 0, 1), 1)
                if not n and (not y.owner and y.farmData) then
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
                y.fill.Size = UDim2.fromScale(math.clamp(n or 0, 0, 1), 1)
            end
            local function sE()
                local I, p = y.profile, y.dashboard
                if not I or not p then
                    return
                end
                if not y.home then
                    local k = N(h(eE.Dashboard.left, UDim2.new(1, 0, 0, 465)))
                    k.Name, k.LayoutOrder, y.home = "DashboardR3", 4, k
                    y.farm = PE(k)
                    y.farm.Size = UDim2.new(1, 0, 0, 107)
                    local z = j(y.farm, 20, 23, 62, 62, theme.selected);
                    (z:FindFirstChildOfClass("UICorner")).CornerRadius = UDim.new(1, 0)
                    local a = z:FindFirstChildOfClass("UIStroke")
                    a.Color, a.Thickness = theme.accent, 2
                    y.picture = H(z, "users", 58, 2, 2, theme.accent)
                    Z(y.picture, 29)
                    local n = h(z, UDim2.fromOffset(12, 12), UDim2.new(1, -14, 1, -17), theme.accent)
                    Z(n, 6);
                    (F(n, theme.base)).Thickness = 2
                    y.greeting = window:Literal(
                        D(y.farm, "", 97, 26, -110, 30, 22, theme.text, Enum.Font.BuilderSansExtraBold)
                    )
                    y.whereIcon = H(y.farm, "pin", 14, 97, 63, theme.text)
                    y.where = window:Literal(D(y.farm, "", 117, 59, -127, 21, 13, theme.text, i.bold))
                    y.avatarFrame = z
                    local e = h(k, UDim2.new(1, 0, 0, 44), UDim2.fromOffset(0, 107))
                    y.license = e
                    local m = uiOptions.license and "Premium"
                        or ({ premium = "Premium", developer = "Developer", free = "Free", key = "Key" })[uiOptions.tier]
                        or "Nexora"
                    if m == "Premium" then
                        local L = h(e, UDim2.fromOffset(14, 12), UDim2.fromOffset(0, 16))
                        for y, I in ipairs({
                            { 0, 2, 2, 7, -16 },
                            { 3, 4, 4, 2, 36 },
                            { 5, 3, 6, 2, -60 },
                            { 9, 3, 6, 2, 60 },
                            { 11, 4, 4, 2, -36 },
                            { 13, 2, 2, 7, 16 },
                            { 7, 7, 11, 1, 0 },
                            { 7, 10, 10, 1, 0 },
                        }) do
                            local E =
                                h(L, UDim2.fromOffset(I[3], I[4]), UDim2.fromOffset(I[1], I[2] + 1), theme.wait)
                            E.AnchorPoint, E.Rotation = Vector2.new(0.5, 0.5), I[5]
                        end
                    else
                        H(e, "shield", 15, 0, 14, theme.wait)
                    end
                    local o = m == "Premium" and 82 or 106
                    D(e, m, 19, 10, o - 19, 24, 13, theme.wait, i.bold)
                    y.validity = window:Literal(D(e, "", o, 10, -o - 92, 24, 13, theme.muted))
                    y.validity.Name = "LicenseValidity"
                    local g = t(e, "Lisensi", -85, 85, function()
                        window:Notepad(
                            window:Translate("Sesi dan akun"),
                            table.concat({
                                "Nexora " .. (uiOptions.version .. ("  ·  " .. m)),
                                uiOptions.license and y.licenseText(true) or "",
                                I.handle.Text,
                                "",
                                "World  ·  " .. p.world.Text,
                                window:Translate("Lama sesi") .. ("  ·  " .. p.uptime.Text),
                                window:Translate("Fitur aktif")
                                    .. ("  ·  " .. (p.feature and p.feature.Text or "—")),
                                window:Translate("Perangkat")
                                    .. ("  ·  " .. (p.device and p.device.Text or "—")),
                                "Executor  ·  " .. tostring(p.executor or "—"),
                                "Right Ctrl  ·  Menu     F8  ·  Stop",
                            }, "\n")
                        )
                    end)
                    g.TextColor3, g.Position, g.Size =
                        theme.accent, UDim2.new(1, -88, 0, 6), UDim2.fromOffset(88, 32);
                    (A(g, 1, theme.accent)).Rotation = -90
                    local x = j(k, 0, 151, 0, 115, E)
                    x.Name, y.sessionCard = "Session", x
                    y.badge = h(x, UDim2.fromOffset(42, 42), UDim2.fromOffset(17, 16), theme.selected)
                    Z(y.badge, 10)
                    y.featureIcon = H(y.badge, "refresh", 22, 10, 10, theme.accent)
                    y.activity = D(x, "", 71, 14, -222, 23, 18, theme.text, Enum.Font.BuilderSansExtraBold)
                    y.tag = D(x, "", 176, 15, 71, 23, 11, theme.accent, i.bold)
                    y.tag.BackgroundTransparency, y.tag.TextXAlignment = 0, Enum.TextXAlignment.Center
                    Z(y.tag, 6)
                    Q(y.activity:GetPropertyChangedSignal("TextBounds"), function()
                        if not y.active then
                            return
                        end
                        local L = y.mobile
                        local I =
                            math.clamp(y.activity.TextBounds.X / math.max(O.Scale, 0.1), 48, L and 119 or 185)
                        y.tag.Position = UDim2.fromOffset(((L and 12 or 71) + I) + 9, 15)
                    end)
                    y.summary = D(x, "", 71, 39, -230, 18, 13, theme.muted)
                    local Y = t(x, "Buka fitur", -133, 116, function()
                        window:SelectTab(y.current or "Auto Rotasi")
                    end)
                    y.go = Y
                    Y.Font = Enum.Font.BuilderSansExtraBold
                    Y.BackgroundTransparency, Y.BackgroundColor3, Y.TextColor3 =
                        0, uiResources.leaf, uiResources.ink
                    Y.Position, Y.Size = UDim2.new(1, -133, 0, 19), UDim2.fromOffset(116, 35)
                    R("UIPadding", Y, { PaddingLeft = UDim.new(0, 18) })
                    local s = h(Y, UDim2.fromOffset(10, 12), UDim2.new(0, -3, 0.5, -6))
                    for L = 0, 4, 1 do
                        h(s, UDim2.fromOffset(2, 12 - L * 2), UDim2.fromOffset(L * 2, L), uiResources.ink)
                    end
                    uiResources.finish(Y, "primary", F(Y, uiResources.leafEdge))
                    y.progressHint = D(x, "", 17, 69, -106, 20, 12)
                    y.percent = mE(D(x, "", 0, 0, 76, 20, 12, theme.text, i.bold), 17, 69)
                    y.percent.TextXAlignment = Enum.TextXAlignment.Right
                    local b = h(x, UDim2.new(1, -34, 0, 7), UDim2.fromOffset(17, 94), rgb(62, 68, 63))
                    Z(b, 4)
                    y.fill = h(b, UDim2.fromScale(0, 1), nil, theme.accent)
                    Z(y.fill, 4)
                    local K = h(k, UDim2.new(1, 0, 0, 109), UDim2.fromOffset(0, 281))
                    y.quick, y.tiles, y.tileArt = K, {}, {}
                    D(K, "Akses cepat", 0, 0, -157, 25, 14, theme.text, i.bold)
                    local w = t(K, "Panduan pemula", -147, 147, function()
                        uiResources.showHelp()
                    end)
                    w.Position, w.Size, w.TextColor3 =
                        UDim2.new(1, -147, 0, 0), UDim2.fromOffset(147, 25), theme.accent
                    w.TextXAlignment = Enum.TextXAlignment.Right
                    local B = h(w, UDim2.fromOffset(14, 10), UDim2.fromOffset(21, 8))
                    Z(B, 2)
                    F(B, theme.accent)
                    h(B, UDim2.fromOffset(1, 11), UDim2.fromOffset(7, 0), theme.accent)
                    w.TextXAlignment = Enum.TextXAlignment.Right
                    for L, I in ipairs({ "Auto Rotasi", "Auto PnB", "Auto Plant/Harvest", "Auto Buy Pack" }) do
                        local E = P(K, "")
                        E.BackgroundColor3, E.AutoButtonColor, E.Name = rgb(35, 35, 35), false, "Quick" .. L;
                        (E:FindFirstChildOfClass("UICorner")).CornerRadius = UDim.new(0, 11)
                        uiResources.finish(E, "shortcut", F(E, rgb(70, 80, 72)))
                        local p = aE(E, L, 13, 12, 26)
                        local k = A(E, -13)
                        k.Position, k.Rotation = UDim2.new(1, -13, 0, 19), -135
                        h(k, UDim2.fromOffset(1, 9), UDim2.fromOffset(5, -1), theme.muted)
                        local z = D(
                            E,
                            I,
                            12,
                            45,
                            -16,
                            21,
                            13,
                            eE[I].locked and theme.wait or theme.text,
                            Enum.Font.BuilderSansExtraBold
                        )
                        y.tileArt[L] = { image = p, title = z, arrow = k }
                        Q(E.Activated, function()
                            window:SelectTab(I)
                        end)
                        y.tiles[L] = E
                    end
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
            function y.licenseText(y)
                local I = uiOptions.license
                if not I then
                    return uiOptions.version .. "  ·  Roblox"
                end
                local E = language == "en"
                local p = E and "Permanent" or "Permanen"
                if I.expires > 0 then
                    local L = I.expires - os.time()
                    if L <= 0 then
                        p = E and "Expired" or "Kedaluwarsa"
                    else
                        local y = L >= 86400 and 86400 or L >= 3600 and 3600 or 60
                        local I = math.ceil(L / y)
                        local c = y == 86400 and (E and "day" or "hari")
                            or y == 3600 and (E and "hour" or "jam")
                            or (E and "minute" or "menit")
                        p = E and (I .. (" " .. (c .. ((I == 1 and "" or "s") .. " left"))))
                            or ("Sisa " .. (I .. (" " .. c)))
                    end
                end
                if I.limit > 0 then
                    local L = I.device and (E and "device" or "perangkat") or "slot"
                    p = p
                        .. (
                            " · "
                            .. (
                                I.used
                                .. ("/" .. (I.limit .. (" " .. (L .. (E and (I.limit > 1 and "s") or "")))))
                            )
                        )
                end
                if y and I.expires > 0 then
                    p = p
                        .. (
                            "\n"
                            .. (
                                (E and "Expires" or "Berakhir")
                                .. (" · " .. (os.date("!%d-%m-%Y %H:%M", I.expires + 25200) .. " WIB"))
                            )
                        )
                end
                return p
            end
            function window.UpdateHome(I)
                if not y.active or not y.home then
                    return
                end
                local E = y.licenseText(false)
                if y.validity.Text ~= E then
                    y.validity.Text = E
                end
                local p, z = y.dashboard, y.profile
                if y.lastImage ~= z.avatar.Image then
                    y.lastImage = z.avatar.Image
                    y.greeted = nil
                    y.picture.ResampleMode = y.lastImage == "" and Enum.ResamplerMode.Pixelated
                        or Enum.ResamplerMode.Default
                    y.picture.Image, y.picture.ImageColor3 = y.lastImage, uiResources.white
                    if y.lastImage == "" then
                        y.picture.Image = "rbxassetid://" .. uiResources.icons.users
                        uiResources.art(y.picture, "avatar")
                    end
                end
                y.current = NE[y.owner] or (uiOptions.rotationLocked and "Auto PnB" or "Auto Rotasi")
                y.featureIcon.Image = kE[y.current] or kE.Dashboard
                y.activity.Text = y.current
                local a = y.kind or "off"
                y.tag.Text = ((language == "en" and {
                    off = "Idle",
                    run = "Running",
                    wait = "Waiting",
                    error = "Error",
                } or { off = "Siap", run = "Berjalan", wait = "Menunggu", error = "Error" }))[a] or s[a]
                y.tag.TextColor3 = a == "wait" and theme.wait
                    or a == "error" and theme.error
                    or a == "run" and theme.accent
                    or theme.muted
                y.tag.BackgroundColor3 = a == "wait" and theme.warnBg
                    or a == "error" and theme.errorBg
                    or a == "run" and theme.selected
                    or theme.track
                if y.surgNote then
                    y.surgNote.Text = y.owner == "surg" and (a ~= "off" and y.tag.Text) or translate("Nonaktif")
                end
                local n = y.activity.TextBounds and y.activity.TextBounds.X / math.max(O.Scale, 0.1) or 0
                if n <= 0 then
                    n = #y.current * 9
                end
                local e = y.mobile
                local m = math.clamp(n, 48, e and 119 or 185)
                y.tag.Position = UDim2.fromOffset(((e and 12 or 71) + m) + 9, 15)
                y.tag.Size = UDim2.fromOffset(a == "off" and 48 or e and 66 or 76, 23)
                y.activity.Size = UDim2.fromOffset(e and 119 or 185, 23)
                y.where.Text = p.world.Text .. ("   ·   " .. window:Translate("Terhubung"))
                y.summary.Text = y.owner and y.status
                    or (
                        y.farmData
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
                if y.greeted ~= language then
                    y.greeted = language
                    local L = y.lastImage == "" and "******" or y.display
                    y.greeting.Text = (language == "en" and "Hello, " or "Halo, ") .. (L .. "!")
                end
            end
            local function iE()
                local L = y.controls["Auto Rotasi"]
                if not L or not L["Pilih Block / Seed"] or not L["Mode panen"] or not L["Mode PnB"] then
                    return
                end
                if not y.crops then
                    local I = N(h(eE["Auto Rotasi"].left, UDim2.new(1, 0, 0, 72), nil, E))
                    y.crops, I.LayoutOrder = I, 11
                    y.cropCells = {}
                    y.cropTitle = D(I, "Pengaturan farm", 36, 4, -48, 32, 14, theme.text, i.bold)
                    y.cropIcon = H(I, "sprout", 16, 12, 12, theme.accent)
                    y.cropRule = h(I, UDim2.new(1, 0, 0, 1), UDim2.fromOffset(0, 39), theme.border)
                    Z(I, 10)
                    F(I)
                    for E, p in ipairs({ "Pilih Block / Seed", "Mode panen", "Mode PnB" }) do
                        local c = L[p]
                        local k = P(I, "")
                        k.Position, k.Size =
                            UDim2.new((E - 1) / 3, 9, 0, 29), UDim2.new(0.33333333333333331, -16, 0, 32)
                        k.BackgroundColor3, k.AutoButtonColor = rgb(24, 24, 24), false
                        uiResources.finish(k, "field", F(k, rgb(76, 86, 78)))
                        local z = M(k, ({ "Block dan seed", "Panen", "PnB" })[E], 16)
                        z.Position, z.Size, z.Font = UDim2.fromOffset(0, -25), UDim2.new(1, 0, 0, 24), i.bold
                        local a = M(k, "", 15)
                        a.Font = i.bold
                        local n = E == 1 and 39 or 9
                        a.Position, a.Size, a.TextTruncate =
                            UDim2.fromOffset(n, 0), UDim2.new(1, -n - 22, 1, 0), Enum.TextTruncate.AtEnd
                        local e = A(k, -9)
                        e.Rotation = E == 1 and -90 or 0
                        c.compact = a
                        y.cropCells[E] = { field = k, caption = z }
                        if E == 1 then
                            c.preview = uiResources.slot(k, { icon = uiResources.icons.box })
                            c.preview.slot.Position = UDim2.new(0, 1, 0.5, 0)
                        end
                        c:Set(c.Value, false)
                        Q(k.Activated, c.Open)
                    end
                end
                for y, I in ipairs({ "Pilih Block / Seed", "Mode panen", "Mode PnB" }) do
                    o(L[I].row, { Visible = false })
                end
            end
            local function QE(L, y)
                local I = N(h(L, UDim2.fromOffset(38, 38), UDim2.new(0, 0, 0.5, -19), theme.selected))
                Z(I, 10)
                local E = uiResources.icon(I, nil, 21, theme.accent)
                E.Image, E.Position, E.AnchorPoint = kE[y], UDim2.fromScale(0.5, 0.5), Vector2.new(0.5, 0.5)
                if y == "Growscan" then
                    E.Image = "rbxassetid://" .. uiResources.icons.dashed
                elseif y == "Misc" then
                    E.Image = "rbxassetid://" .. uiResources.icons.sliders
                end
                local p = ({
                    ["Auto Rotasi"] = "grass",
                    ["Build Dirt Farm"] = "grass",
                    ["Auto PnB"] = "pick",
                    ["Clear World"] = "pick",
                    ["Auto Plant/Harvest"] = "plant",
                    ["Auto Buy Pack"] = "chest",
                })[y]
                if p then
                    E.Size, E.ResampleMode = UDim2.fromOffset(26, 26), Enum.ResamplerMode.Pixelated
                    uiResources.art(E, p)
                end
                return I
            end
            local function ZE()
                for L, I in pairs(eE) do
                    local E = I.box
                    if E.stateRow then
                        if L == "Auto Plant/Harvest" and not E.chooseActivity then
                            local p = y.rows[I.feature]
                            local k = p and p["Auto Plant"]
                            local z = p and p["Auto Harvest"]
                            if k and z then
                                E.chooseActivity = function()
                                    local I = { startChoice = true }
                                    function I.Set(I, p)
                                        if y.active and (not E.live and window.activeTab == L) then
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
                                    E.r3Only = true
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
                        if not E.badgeReady then
                            E.badge = QE(E.stateRow, L)
                            E.badgeReady = true
                        end
                        o(
                            E.message.Parent,
                            { Position = UDim2.fromOffset(64, 0), Size = UDim2.new(1, -176, 0, 0) }
                        )
                        o(E.statusCard, { BackgroundTransparency = 1 })
                        o(E.statusStroke, { Enabled = false })
                        local p = E.statusCard:FindFirstChildOfClass("UIPadding")
                        o(p, {
                            PaddingLeft = UDim.new(0, 0),
                            PaddingRight = UDim.new(0, 0),
                            PaddingTop = UDim.new(0, 7),
                            PaddingBottom = UDim.new(0, 7),
                        })
                        o(E.message, { TextSize = 18, Font = i.bold })
                        o(E.detail, { TextSize = 14 })
                        o(E.lamp, { AnchorPoint = Vector2.new(0, 0.5) })
                        if E.action then
                            o(E.action, {
                                AutomaticSize = Enum.AutomaticSize.None,
                                Size = UDim2.fromOffset(100, 34),
                                Font = Enum.Font.BuilderSansExtraBold,
                                TextSize = 15,
                            })
                            if not E.play then
                                E.play = h(E.action, UDim2.fromOffset(10, 12), UDim2.new(0, -5, 0.5, -6))
                                for L = 0, 4, 1 do
                                    h(
                                        E.play,
                                        UDim2.fromOffset(2, 12 - 2 * L),
                                        UDim2.fromOffset(L * 2, L),
                                        uiResources.ink
                                    )
                                end
                            end
                        end
                        if L == "Auto Rotasi" and (y.worldCount and y.worldList) then
                            o(y.worldCount, { Parent = y.worldList, LayoutOrder = 90 })
                        end
                        local k = y.controls[L]
                        if k and (k["Gerakan penyimpanan"] and vE[I]) then
                            o(k["Gerakan penyimpanan"].row, { Parent = vE[I], LayoutOrder = 92 })
                        end
                    elseif L ~= "Dashboard" and not I.bar then
                        local E = N(h(I.page, UDim2.new(1, -218, 0, 45)))
                        I.bar = E
                        I.badge = QE(E, L)
                        local p = M(
                            E,
                            L == "Misc" and "Pengaturan umum" or L == "Growscan" and "Siap memindai" or L,
                            18
                        )
                        p.Position, p.Size, p.Font = UDim2.fromOffset(51, 2), UDim2.new(1, -212, 0, 20), i.bold
                        local c = M(E, "", 14, true)
                        if L ~= "Misc" then
                            I.dot = h(E, UDim2.fromOffset(8, 8), UDim2.fromOffset(50, 9), theme.accent)
                            Z(I.dot, 4)
                        end
                        I.caption, I.hint = p, c
                        c.Position, c.Size, c.TextTruncate =
                            UDim2.fromOffset(51, 23), UDim2.new(1, -212, 0, 19), Enum.TextTruncate.AtEnd
                        local k = t(E, "", -130, 130, function()
                            if L == "Misc" then
                                if y.unload then
                                    y.unload()
                                end
                            elseif L == "Growscan" then
                                if y.scan then
                                    y.scan()
                                end
                            elseif y.spam then
                                y.spam:Set(not y.spam.Value)
                            end
                        end)
                        I.primary = k
                        k.BackgroundTransparency, k.Position =
                            0, UDim2.new(1, L == "Misc" and -116 or -99, 0, 5)
                        k.Size = UDim2.fromOffset(L == "Misc" and 116 or 99, 34)
                        k.Font, k.TextSize = i.bold, 15
                        k.BackgroundColor3, k.TextColor3 = uiResources.leaf, uiResources.ink
                        if L == "Misc" then
                            k.Text, k.BackgroundColor3, k.TextColor3 = "Tutup script", theme.track, theme.text
                            c.Text = "Tampilan dan preferensi akun"
                        elseif L == "Growscan" then
                            k.Text, k.Visible = "Scan", y.scan ~= nil
                            local L = uiResources.icon(k, uiResources.icons.dashed, 16, uiResources.ink)
                            R("UIPadding", k, { PaddingLeft = UDim.new(0, 18) })
                            L.Position = UDim2.new(0, 0, 0.5, -8)
                            c.Text = "Cari item lewat kategori, nama, atau ID."
                        else
                            p.Text = "Pratinjau chat"
                            y.spamAction, k.Visible = k, y.spam ~= nil
                            R("UIPadding", k, { PaddingLeft = UDim.new(0, 16) })
                            y.spamPlay = h(k, UDim2.fromOffset(10, 12), UDim2.new(0, -3, 0.5, -6))
                            for L = 0, 4, 1 do
                                h(
                                    y.spamPlay,
                                    UDim2.fromOffset(2, 12 - 2 * L),
                                    UDim2.fromOffset(L * 2, L),
                                    uiResources.ink
                                )
                            end
                            c.Text = "Satu pesan per baris"
                        end
                        if L == "Misc" then
                            k.BackgroundColor3 = uiResources.raised
                            uiResources.finish(k, "secondary", F(k, uiResources.lip))
                        else
                            local I = F(k, uiResources.leafEdge)
                            uiResources.finish(k, "primary", I)
                            if L == "Auto Spam" then
                                y.spamEdge = I
                            end
                        end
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
                    h(p, UDim2.new(1, 0, 0, 1), nil, rgb(54, 58, 55))
                    return p
                end
                local function N(L, y, I, E, c)
                    local k = P(L, y)
                    k.TextSize, k.Font, k.Size, k.AutoButtonColor = 14, i.bold, UDim2.fromOffset(I, 28), false
                    k.AnchorPoint = Vector2.new(0, 0.5)
                    if c then
                        k.BackgroundTransparency, k.TextColor3 = 1, p.muted
                    else
                        k.BackgroundColor3 = rgb(51, 57, 53)
                        uiResources.finish(k, "secondary", F(k, rgb(73, 81, 75)))
                    end
                    Q(k.Activated, E)
                    return k
                end
                local t = g(2, 24, "WorldLegend")
                D(t, "World", 13, 1, 145, 23, 12, p.muted)
                local x = D(t, "Petak seed / block", 0, 1, 190, 23, 12, p.muted)
                local T = D(t, "Posisi PnB", 0, 1, 115, 23, 12, p.muted)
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
                        I.BackgroundColor3 = rgb(74, 52, 47)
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
                    local I = H(y, "check", 13, 12, 12, p.accent)
                    local E =
                        window:Literal(D(y, "", 35, 0, 100, 38, 14, p.text, Enum.Font.BuilderSansExtraBold))
                    local k = N(y, "", 163, function()
                        w(L, "storage")
                    end)
                    local n = N(y, "", 110, function()
                        w(L, "pnb")
                    end)
                    local function e(L, y)
                        R("UIPadding", L, { PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 3) })
                        local I = H(L, y, 13, -10, 7, p.muted)
                        I.AnchorPoint = Vector2.new(0, 0.5)
                        I.Position = UDim2.new(0, -10, 0.5, 0)
                        return I
                    end
                    local m = e(k, "archive")
                    local t = e(n, "pin")
                    local x = N(y, "Warp", 52, function()
                        z.warp(L)
                    end)
                    uiResources.edges[x] = x:FindFirstChildOfClass("UIStroke")
                    x.TextColor3, x.BackgroundColor3 = rgb(208, 250, 187), rgb(50, 74, 49)
                    local Y = N(y, "", 27, function()
                        z.up(L)
                        o()
                    end, true)
                    Y.Name = "MoveUp"
                    (A(Y, -8, p.muted)).Rotation = 180
                    local T = N(y, "Hapus", 28, function()
                        z.remove(L)
                        o()
                    end, true)
                    T.BackgroundColor3, T.TextTransparency = rgb(74, 52, 47), 1
                    H(T, "x", 16, 6, 6, rgb(206, 171, 167))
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
                local B = g(32, 38, "ManageWorlds")
                local C = N(B, "Tambah world", 116, function()
                    e = not e
                    o()
                end, true)
                C.TextColor3, C.Position = p.accent, UDim2.new(0, 12, 0.5, 0)
                R("UIPadding", C, { PaddingLeft = UDim.new(0, 14) })
                h(C, UDim2.fromOffset(10, 2), UDim2.new(0, -12, 0.5, -1), p.accent)
                h(C, UDim2.fromOffset(2, 10), UDim2.new(0, -8, 0.5, -5), p.accent)
                local M = N(B, "Lihat list", 78, function()
                    if z.all then
                        z.all()
                    end
                end, true)
                M.Position = UDim2.new(0, 136, 0.5, 0)
                local U = mE(D(B, "World aktif", 0, 0, 99, 38, 12, p.muted), 101, 0)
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
                d.Position = UDim2.new(1, -92, 0.5, 0)
                R("UIPadding", d, { PaddingRight = UDim.new(0, 13) })
                A(d, -3, p.muted)
                local V = g(34, 46, "AddFarm")
                local S = R("TextBox", V, {
                    Position = UDim2.fromOffset(12, 7),
                    Size = UDim2.new(1, -144, 0, 32),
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
                l.Position, l.BackgroundColor3, l.TextColor3 =
                    UDim2.new(1, -121, 0.5, 0), uiResources.leaf, uiResources.ink
                local function J(L, y)
                    L.TextColor3 = y and p.text or p.wait
                    L.BackgroundColor3 = y and rgb(51, 57, 53) or rgb(69, 57, 37)
                end
                o = function()
                    local L, I = y.active == true, y.mobile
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
                            k.mark.ImageColor3 = not N and p.muted or L and p.accent or p.wait
                            k.mark.Image = "rbxassetid://"
                                .. (L and uiResources.icons.check or uiResources.icons.pin)
                            k.title.Text, k.title.TextColor3 = a, N and p.text or p.muted
                            k.store.Text = (n == "—" and e == "—") and "Simpan · Atur" or n .. (" / " .. e)
                            k.spot.Text = m == "—" and "PnB · Atur" or "(" .. (m .. ")")
                            J(k.store, n ~= "—" and e ~= "—")
                            J(k.spot, m ~= "—")
                            k.archive.ImageColor3 = (n == "—" or e == "—") and p.wait or p.muted
                            k.pin.ImageColor3 = m == "—" and p.wait or p.muted
                            k.spot.Visible = not Y
                            k.up.Visible = y > 1
                            k.row.Size = UDim2.new(1, 0, 0, I and 80 or 38)
                            k.title.Size = UDim2.new(1, I and -165 or (Y and -363 or -438), 0, 38)
                            local t = 19
                            k.warp.Position = UDim2.new(1, -121, 0, t)
                            k.up.Position = UDim2.new(1, -65, 0, t)
                            k.remove.Position = UDim2.new(1, -36, 0, t)
                            k.store.Position = I and UDim2.fromOffset(11, 56)
                                or UDim2.new(1, Y and -322 or -400, 0, 19)
                            k.store.Size = I and UDim2.new(Y and 1 or 0.55, Y and -22 or -14, 0, 32)
                                or UDim2.fromOffset(Y and 190 or 157, 28)
                            k.spot.Position = I and UDim2.new(0.55, 4, 0, 56) or UDim2.new(1, -235, 0, 19)
                            k.spot.Size = I and UDim2.new(0.45, -15, 0, 32) or UDim2.fromOffset(106, 28)
                        end
                    end
                    m, y.ready, y.missing, y.filled = c, o, g, c
                    t.Visible, B.Visible, V.Visible = L and (not I and c > 0), L, L and (e or c == 0)
                    x.Position, T.Position = UDim2.new(1, Y and -322 or -416, 0, 1), UDim2.new(1, -239, 0, 1)
                    T.Visible = not Y
                    C.Visible, M.Visible = c < 10, c > 0
                    M.Position = UDim2.new(0, I and (c == 10 and 8) or 136, 0.5, 0)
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
                    local I = y.missing and (y.missing.index - 1) * (y.mobile and 80 or 38) or m * 38
                    eE["Auto Rotasi"].left.CanvasPosition = Vector2.new(0, I)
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
                    "Pilih pola kerja dan area lock yang perlu dilewati.",
                    "Choose a pattern and locks to skip.",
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
                    "Pilih pola dan lock yang dilewati.",
                    "Choose a pattern and locks to skip.",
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
                if E == "Auto Rotasi" and y.farmData then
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
            local function UE(L)
                if not y.active then
                    return
                end
                local I = L == eE.Dashboard
                local E = y.mobile and (I and 12 or 9) or (I and 20 or 16)
                local p = E
                local c = L.left
                local k = y.mobile and 96 or 140
                local z = I and (y.mobile and 154 or 158) or k + 62
                local a = L.box
                if L.bar then
                    L.bar.Position, L.bar.Size =
                        UDim2.fromOffset(E + 1, k + 9), UDim2.new(1, (-E - p) - 2, 0, 44)
                    L.badge.Visible = not y.mobile
                    local I = y.mobile and 0 or L.dot and 64 or 51
                    if L.dot then
                        L.dot.Visible = true
                        L.dot.Position = UDim2.fromOffset(y.mobile and 0 or 50, 9)
                        if y.mobile then
                            I = 13
                        end
                    end
                    L.caption.Position, L.hint.Position = UDim2.fromOffset(I, 2), UDim2.fromOffset(I, 23)
                    local c = L == eE.Misc and (y.mobile and 100 or 117) or y.mobile and 78 or 99
                    L.primary.TextSize = y.mobile and 14 or 15
                    L.primary.Size, L.primary.Position = UDim2.fromOffset(c, 34), UDim2.new(1, -c, 0, 5)
                    L.caption.Size, L.hint.Size =
                        UDim2.new(1, (-I - c) - 8, 0, 20), UDim2.new(1, (-I - c) - 8, 0, 19)
                elseif a.stateRow then
                    local I = a.statusCard
                    local n = not a.problem.Visible and not a.info.Visible
                    local e = math.ceil(I.AbsoluteSize.Y / math.max(O.Scale, 0.1))
                    local m = y.mobile and 11 or 62
                    a.badge.Visible = not y.mobile
                    o(a.message.Parent, {
                        Position = UDim2.fromOffset(m, 0),
                        Size = UDim2.new(1, -m - (y.mobile and 88 or 121), 0, 0),
                    })
                    if a.action then
                        local L = a.tab == "Auto Rotasi" or a.tab == "Auto PnB" or a.tab == "Clear World"
                        local I = y.mobile and (L and 72 or a.tab == "Auto Buy Pack" and 73 or 78) or 99
                        o(a.action, {
                            Size = UDim2.fromOffset(I, 34),
                            TextSize = (y.mobile or a.tab == "Clear World") and 14 or 15,
                        })
                        if a.play then
                            a.play.Position = UDim2.new(0, y.mobile and -13 or -6, 0.5, -6)
                        end
                    end
                    if n and e < y.height * 0.36 then
                        if I.Parent ~= L.page then
                            o(I, { Parent = L.page })
                        end
                        o(
                            I,
                            { Position = UDim2.fromOffset(E + 1, k + 7), Size = UDim2.new(1, (-E - p) - 2, 0, 0) }
                        )
                        z = math.max(z, (k + e) + 10)
                    else
                        if I.Parent ~= c then
                            o(I, { Parent = c, Size = UDim2.new(1, 0, 0, 0) })
                        end
                        z = k + 8
                    end
                end
                o(c, {
                    Position = UDim2.fromOffset(E - 1, z - 1),
                    Size = UDim2.new(1, (-E - p) + 5, 1, -9 - z),
                    ScrollBarThickness = 2,
                })
            end
            local function dE(L)
                if not y.home then
                    return
                end
                local I = L
                local E = I and 2 or 4
                y.home.Size = UDim2.new(1, 0, 0, L and 633 or 465)
                local p, c = 1, 0
                y.farm.Size = UDim2.new(p, c, 0, L and 116 or 107)
                y.license.Size = UDim2.new(p, c, 0, 44)
                y.sessionCard.Size = UDim2.new(p, c, 0, L and 113 or 115)
                y.fill.Parent.Position = UDim2.new(0, 17, 1, -21)
                y.progressHint.Position = UDim2.new(0, 17, 1, -46)
                y.percent.Position = UDim2.new(1, -17, 1, -46)
                y.license.Position = UDim2.fromOffset(0, L and 120 or 107)
                y.sessionCard.Position = UDim2.fromOffset(0, L and 168 or 151)
                y.avatarFrame.Position = UDim2.fromOffset(I and 12 or 20, L and 35 or 23)
                local k = L and math.floor(((y.width - 24) * 82) / 116 + 0.5) or 384
                k = math.clamp(k, 1, 384)
                y.farm.ImageRectOffset = Vector2.new(math.floor((384 - k) * 0.79 + 0.5), 0)
                y.farm.ImageRectSize = Vector2.new(k, 82)
                y.farm.ResampleMode = Enum.ResamplerMode.Pixelated
                y.avatarFrame.Size = UDim2.fromOffset(I and 46 or 62, I and 46 or 62)
                y.picture.Size = UDim2.new(1, -4, 1, -4)
                local z = I and 68 or 97
                y.greeting.Position, y.greeting.TextSize = UDim2.fromOffset(z, L and 31 or 25), I and 20 or 26
                y.whereIcon.Position, y.where.Position = UDim2.fromOffset(z, 64), UDim2.fromOffset(z + 19, 60)
                y.badge.Visible = not I
                local a = I and 12 or 71
                y.activity.Position, y.summary.Position = UDim2.fromOffset(a, 14), UDim2.fromOffset(a, 39)
                y.activity.Size, y.summary.Size = UDim2.new(1, -a - 137, 0, 23), UDim2.new(1, -a - 123, 0, 18)
                y.go.Position = UDim2.new(1, L and -112 or -133, 0, 19)
                y.go.Size = UDim2.fromOffset(L and 100 or 116, 35)
                y.quick.Position = UDim2.fromOffset(0, L and 300 or 281)
                y.quick.Size = UDim2.new(p, c, 0, L and 195 or 109)
                y.metrics.Position = UDim2.fromOffset(0, L and 515 or 404)
                y.metrics.Size = UDim2.new(p, c, 0, L and 112 or 61)
                for I, p in ipairs(y.tiles) do
                    local c = (I - 1) % E
                    local k = math.floor((I - 1) / E)
                    local z = L and 8 or 10
                    local a = L and 78 or 76
                    p.Size = UDim2.new(1 / E, -z + z / E, 0, a)
                    p.Position = UDim2.new(c / E, (c * z) / E, 0, 33 + k * (a + z))
                    local n = y.tileArt[I]
                    n.arrow.Visible = true
                    n.image.Position = UDim2.fromOffset(13, 12)
                    n.image.Size = UDim2.fromOffset(26, 26)
                    n.title.Position = UDim2.fromOffset(12, 45)
                    n.title.Size = UDim2.new(1, -16, 0, 21)
                    y.cells[I].Size, y.cells[I].Position =
                        UDim2.new(1 / E, 0, 0, 37), UDim2.new(c / E, 0, 0, 12 + k * 49)
                end
            end
            function y.resize(L)
                tE()
                local I = L.X < 740 and L.X < L.Y
                y.mobile = I
                local E = I
                local p = I and 18 or 24
                local k = I and math.clamp(L.X - p, 372, 700) or K
                local z = math.clamp(math.min((L.X - p) / k, (L.Y - p) / w), 0.1, y.maxZoom(L))
                y.width = k
                y.height = I and math.clamp(math.floor((L.Y - p) / z + 0.5), w, 1100) or w
                O.Scale = z
                local a = E and 48 or 56
                o(J, { Size = UDim2.fromOffset(k, y.height) })
                if y.constrain then
                    y.constrain()
                end
                o(fE, { Size = UDim2.new(1, 0, 0, a) })
                o(y.rule, { Position = UDim2.fromOffset(0, a - 1) })
                o(yE, {
                    Position = UDim2.fromOffset(E and 45 or 203, 0),
                    Size = UDim2.new(1, I and -238 or -539, 1, 0),
                    TextSize = I and (window.activeTab == "Auto Plant/Harvest" and 16 or 19) or 22,
                })
                o(y.logo, { Visible = true, Position = UDim2.fromOffset(E and 10 or 16,E and 10 or 14) })
                o(XE, { Visible = true, TextSize = E and 19 or 23, Position = UDim2.fromOffset(E and 43 or 52,0), Size = UDim2.fromOffset(88,a) })
                o(yE, { Visible = not E })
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
                y.modeBox.Position = I and UDim2.new(1, -201, 0, 108) or UDim2.new(1, -407, 0, 10)
                y.modeLabel.Visible = I and window.activeTab == "Dashboard"
                y.placeTabs()
                if y.sizeFields then
                    y.sizeFields(I)
                end
                if uiResources.clearBar.summary then
                    uiResources.clearBar.summary.TextWrapped = I
                    uiResources.clearBar.summary.Size = UDim2.new(1, 0, 0, I and 35 or 20)
                end
                for L, y in ipairs(y.groups) do
                    local E = y.text == "Save seed terpisah"
                    local p = y.text == "Auto Recycle / Trash" or y.text == "Bahan" or y.text == "Penyimpanan"
                    o(y.heading, {
                        Size = UDim2.new(1, I and (E and -154 or p and -201 or -174) or -250, 1, 0),
                        TextSize = I and 14 or 17,
                        Font = Enum.Font.BuilderSansExtraBold,
                    })
                    for L, c in ipairs(y.head:GetChildren()) do
                        if c:IsA("TextLabel") and c ~= y.heading then
                            o(c, {
                                Size = UDim2.new(0, I and (E and 76 or p and 123 or 96) or 175, 1, 0),
                                TextSize = I and 12 or 14,
                            })
                        end
                    end
                end
                for L, f in pairs(eE) do
                    UE(f)
                end
                if y.crops then
                    y.crops.Size = UDim2.new(1, 0, 0, I and 191 or 73)
                    local L = { { 12, 0, 0.358 }, { 22, 0.358, 0.324 }, { 32, 0.682, 0.318 } }
                    for E, p in ipairs(y.cropCells) do
                        local c = L[E]
                        p.field.Position = I and UDim2.new(0.4, 0, 0, 49 + (E - 1) * 50)
                            or UDim2.new(c[2], c[1] - c[2] * 44, 0, 29)
                        p.field.Size = I and UDim2.new(0.6, -12, 0, 31) or UDim2.new(c[3], -c[3] * 44, 0, 31)
                        p.caption.Parent = y.crops
                        p.caption.Position = I and UDim2.fromOffset(12, 52 + (E - 1) * 50)
                            or UDim2.new(c[2], c[1] - c[2] * 44, 0, 4)
                        p.caption.Size = I and UDim2.new(0.4, -18, 0, 24) or UDim2.new(c[3], -c[3] * 44, 0, 24)
                    end
                    y.cropTitle.Visible, y.cropIcon.Visible, y.cropRule.Visible = I, I, I
                end
                if y.pair then
                    y.pair.Size = UDim2.new(1, 0, 0, I and 96 or 48)
                    for L, y in ipairs(y.pairFields) do
                        o(y.row, {
                            Position = I and UDim2.fromOffset(0, (L - 1) * 48)
                                or UDim2.fromScale((L - 1) * 0.5, 0),
                            Size = UDim2.new(I and 1 or 0.5, 0, 0, 48),
                        })
                    end
                end
                dE(I)
                if ME.multi then
                    ME.multi.arrange()
                end
                b()
                window:UpdateHome()
                y.updateHeader()
                y.fitDialogs()
            end
            local function VE(L, y)
                local I = L.row
                local E = y and 34 or 48
                local p = y and 0.65 or L.title == "Pilih block" and 0.65 or 0.414
                L.r3Width = p
                local c = L.title
                if c == "Pilih Seed (tanam & panen)" then
                    c = "Pilih seed"
                end
                if c == "Tombol panik (stop + sembunyikan menu)" then
                    c = "Tombol panik"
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
                    L.box = N(h(I, UDim2.new(), nil, rgb(34, 34, 34)))
                    Z(L.box, 7)
                    if not L.tap then
                        L.tap = N(uiResources.tap(I))
                        Q(L.tap.Activated, L.open)
                    end
                    uiResources.finish(L.box, "field", F(L.box, rgb(76, 86, 78)), L.tap)
                    A(L.box, -9)
                end
                o(L.tap, { ZIndex = 3 })
                L.box.Size, L.box.Position = UDim2.new(p, 0, 0, 31), UDim2.new(k, 0, 0.5, -15)
                local z = L.slot and 39 or 10
                if L.slot then
                    o(L.slot.slot, {
                        Parent = L.box,
                        Position = UDim2.new(0, 2, 0.5, 0),
                        Size = UDim2.fromOffset(27, 27),
                    })
                end
                o(L.value, {
                    Parent = L.box,
                    Position = UDim2.fromOffset(z, 0),
                    Size = UDim2.new(1, -z - 25, 1, 0),
                    TextSize = 15,
                    Font = i.bold,
                })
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
                elseif (L.kind == "button" or L.kind == "buttons") and I then
                    local E = L.kind == "buttons" and 40 or 0
                    local p = (-L.used - E) - 16
                    o(y, { Size = UDim2.new(1, 0, 0, L.note and 53 or 44) })
                    o(I, {
                        Position = UDim2.fromOffset(E, 0),
                        Size = UDim2.new(1, p, L.note and 0 or 1, L.note and 19 or 0),
                    })
                    if L.note then
                        o(L.note, {
                            Position = UDim2.fromOffset(E, 20),
                            Size = UDim2.new(1, p, 0, 18),
                            TextSize = 14,
                            TextColor3 = theme.muted,
                        })
                    end
                elseif L.kind == "info" and I then
                    o(y, { Size = UDim2.new(1, 0, 0, 53) })
                    local E = L.title == "Item terpilih" and (L.parts and 40) or 0
                    if L.parts and E == 0 then
                        o(L.parts.slot, { Visible = false })
                    end
                    for L, y in ipairs(y:GetChildren()) do
                        if y:IsA("ImageLabel") then
                            o(y, { Visible = false })
                        end
                    end
                    o(I, {
                        Position = UDim2.fromOffset(E, 1),
                        Size = UDim2.new(1, (-L.used - E) - 6, 0, 18),
                    })
                    o(L.value, {
                        Position = UDim2.fromOffset(E, 21),
                        Size = UDim2.new(1, (-L.used - E) - 6, 0, 17),
                        TextColor3 = theme.muted,
                        TextSize = 14,
                    })
                end
            end
            function y.sizeFields(L)
                for y, I in pairs(y.rows) do
                    for y, I in pairs(I) do
                        if not I.row.Parent then
                            continue
                        end
                        if I.r3Width and (I.box and I.value.Parent == I.box) then
                            local y = L
                                    and (I.title == "Gerakan penyimpanan" and 0.56 or math.max(I.r3Width, 0.61))
                                or I.r3Width
                            I.box.Size, I.box.Position =
                                UDim2.new(y, 0, 0, L and 33 or 31), UDim2.new(1 - y, 0, 0.5, L and -16 or -15)
                            o(I.caption, { Size = UDim2.new(1 - y, -6, 1, 0), TextSize = L and 14 or 15 })
                            o(I.value, { TextSize = L and 14 or 15, TextWrapped = L and not I.slot })
                        elseif I.kind == "input" and (I.caption and not I.stacked) then
                            o(I.caption, { TextSize = L and 14 or 15, TextWrapped = L })
                        elseif I.kind == "slider" and I.track then
                            o(
                                I.value,
                                { Size = UDim2.new(L and 0.2 or 0.12, -7, 1, 0), TextSize = L and 14 or 15 }
                            )
                            o(I.track, {
                                Size = UDim2.new(L and 0.4 or 0.48, -10, 0, 26),
                                Position = UDim2.new(L and 0.6 or 0.52, 10, 0.5, -13),
                            })
                            if I.title == "Kirim setiap (detik)" then
                                o(I.row, { Size = UDim2.new(1, 0, 0, L and 64 or 46) })
                                o(
                                    I.caption,
                                    { Size = L and UDim2.new(1, -92, 0, 28) or UDim2.new(0.4, -4, 1, 0) }
                                )
                                o(I.value, {
                                    Position = L and UDim2.new(1, -86, 0, 0) or UDim2.fromScale(0.4, 0),
                                    Size = L and UDim2.fromOffset(86, 28) or UDim2.new(0.12, -7, 1, 0),
                                })
                                if L then
                                    o(
                                        I.track,
                                        { Size = UDim2.new(1, -16, 0, 26), Position = UDim2.fromOffset(8, 30) }
                                    )
                                end
                            end
                        elseif I.kind == "info" and (I.caption and (I.value and I.value.Parent == I.row)) then
                            o(I.value, {
                                TextWrapped = L,
                                TextSize = L and 13 or 14,
                                Size = UDim2.new(
                                    1,
                                    (-I.used - (I.title == "Item terpilih" and (I.parts and 40) or 0)) - 6,
                                    0,
                                    L and 32 or 17
                                ),
                            })
                            o(I.row, { Size = UDim2.new(1, 0, 0, L and 58 or 53) })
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
                local p = E:FindFirstChild("R3Note")
                if not p then
                    for I, E in ipairs(E:GetChildren()) do
                        if E:IsA("TextLabel") and E ~= y.byFrame[L].heading then
                            o(E, { Visible = false })
                        end
                    end
                    p = N(mE(D(E, "", 0, 0, 175, 36, 14, theme.muted), 39, 0))
                    p.Name, p.TextXAlignment = "R3Note", Enum.TextXAlignment.Right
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
                if y.added then
                    for L, y in pairs(y.added) do
                        y.Visible = true
                    end
                    return
                end
                y.added, y.byTab, y.byFrame = {}, {}, {}
                local function L(L, I, E, p)
                    local c = YE(eE[L].left, I, p, uiResources.icons[E])
                    table.insert(y.added, c)
                    return c
                end
                L("Build Dirt Farm", "Bahan", "box", 24)
                L("Auto Plant/Harvest", "Panen", "sprout", 25)
                L("Clear World", "World selesai", "check", 45)
                L("Growscan", "Webhook Discord", "send", 80)
                L("Auto Move", "Perjalanan", "send", 24)
                L("Auto Move", "World tujuan", "pin", 27)
                L("Auto Surg", "Auto Surg", "bars", 22)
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
            local function qE(L, I, E)
                if not I or not E then
                    return
                end
                if not y.pair then
                    y.pair = N(h(L, UDim2.new(1, 0, 0, 48)))
                    y.pair.LayoutOrder = 14
                    h(y.pair, UDim2.new(1, 0, 0, 1), nil, theme.border)
                    h(y.pair, UDim2.new(0, 1, 1, 0), UDim2.fromScale(0.5, 0), theme.border)
                end
                y.pairFields = { I, E }
                for L, I in ipairs(y.pairFields) do
                    VE(I, true)
                    o(I.row, {
                        Parent = y.pair,
                        Position = UDim2.fromScale((L - 1) * 0.5, 0),
                        Size = UDim2.new(0.5, 0, 1, 0),
                    })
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
                if y.active and y.spotNote then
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
                        if not y.active then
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
                            local y = m.value.Text:match("^%d%d:%d%d:%d%d") or "—"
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
                    if L.Parent and L ~= y.worldList then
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
                    local E = lE(I, "Farm", "Desain farm", 20)
                    local p = lE(I, "Bahan", nil, 25)
                    y.stockNote = JE(p, "")
                    DE(E, "Block bangunan", p, 10)
                    DE(E, "Jenis platform", p, 11)
                    DE(E, "Seed per tanam", p, 12)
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
                    local E = lE(I, "Pasang & pecah", "Block dan mode", 20)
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
                        local I = DE(E, "Mode PnB", E, 14)
                        local p = DE(E, "Peran akun", E, 15)
                        qE(E, I, p)
                        local c = DE(E, "Simpan tempat ini", E, 17)
                        DE(E, "Tutup Steam Door BFG", E, 18)
                        if c and (c.note and c.caption) then
                            o(c.caption, { Text = "Tempat PnB" })
                            o(c.note, { Text = y.spotText or "Belum diatur" })
                            y.spotNote = c.note
                            o(c.button, { Text = "Simpan di sini" })
                        end
                    end
                    lE(I, "Auto Recycle / Trash", nil, 25, true)
                    L(I, false)
                end
                do
                    local y = "Auto Plant/Harvest"
                    local I = lE(y, "Tanam & panen", "Tanaman", 20)
                    local E = lE(y, "Panen", nil, 25, true)
                    DE(I, "Pilih Seed (tanam & panen)", I, 4)
                    DE(I, "Auto Plant", I, 6)
                    DE(I, "Auto Harvest", I, 8)
                    DE(I, "Mode panen", E, 4)
                    DE(I, "Jika Fuel Pack habis", E, 6)
                    L(y, true)
                end
                do
                    local I = "Clear World"
                    local E = lE(I, "Pengaturan")
                    local p = lE(I, "World selesai", nil, 45)
                    local c = lE(I, "Next World", nil, 50, true)
                    OE(c, "Lanjut ke world berikutnya")
                    local k = lE(I, "Progres", nil, 15)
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
                            DE(c, f, p, L)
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
                    else
                        o(p, { Visible = false })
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
                    local p = AE(y, "Mode kerja")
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
                    local k = lE(L, "Auto Put Block", nil, 25, true)
                    DE(k, "Auto Put Block", k, 1)
                    OE(k, "Auto Put Block")
                    OE(lE(L, "Multi world", nil, 30, true), "Multi world (auto next)")
                end
                do
                    local L = "Growscan"
                    local I = lE(L, "Scan world", nil, 20)
                    local E = lE(L, "Hasil scan", nil, 25)
                    local p = lE(L, "Webhook Discord", nil, 30, true)
                    DE(I, "Webhook Discord", p, 10)
                    DE(I, "Ringkasan world", E, 1)
                    local c = AE(I, "Terakhir scan")
                    if y.emptyScan and (y.emptyScan.Parent and AE(I, "Ringkasan world")) then
                        o(y.emptyScan, { Visible = false })
                    end
                    if c and (c.buttons and (c.buttons[1] and y.scan)) then
                        o(c.buttons[1], { Visible = false })
                        o(c.value, { Size = UDim2.new(1, c.buttons[2] and -115 or 0, 0, 18) })
                    end
                end
                do
                    local y = "Auto Buy Pack"
                    local I = lE(y, y, "Pembelian", 20)
                    jE(lE(y, "Biaya pembelian"), I, 25)
                    L(y, false)
                end
                do
                    local L = "Auto Move"
                    local y = lE(L, "Daftar world", "World asal", 20)
                    local I = lE(L, "Perjalanan", nil, 24)
                    local E = lE(L, "World tujuan", nil, 27)
                    for L, I in pairs({ Asal = "World asal", Tujuan = "World tujuan" }) do
                        local E = AE(y, L)
                        if E then
                            o(E.caption, { Text = I })
                        end
                    end
                    DE(y, "Door to door", I, 2)
                    for L, f in ipairs({ "Tujuan", "Petak tujuan", "Door tujuan" }) do
                        DE(y, f, E, L)
                    end
                    lE(L, "Batas loop", nil, 40, true)
                    if #eE[L].box.starts == 1 and eE[L].box.action then
                        o(eE[L].feature, { Visible = false })
                    end
                end
                do
                    local L = "Auto Surg"
                    local I = eE[L].feature
                    local E = lE(L, L, nil, 20)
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
                    local I = lE(L, "Daftar pesan", "Pesan dan interval", 12)
                    local E = lE(L, "Auto Spam")
                    local p = lE(L, "Status", nil, 50, true)
                    if I and E then
                        DE(E, "Kirim setiap (detik)", I, 24)
                        if y.spam and y.spamAction then
                            o(y.spam.row, { Visible = false })
                        end
                        jE(E, I, 25)
                        local L = AE(I, "Pratinjau berikutnya")
                        local c = AE(p, "Status")
                        if L and (c and (c.buttons and c.buttons[1])) then
                            o(c.buttons[1].Parent, { Parent = L.row })
                            o(L.value, { Size = UDim2.new(1, -c.used - 16, 0, 18), TextColor3 = theme.accent })
                            o(L.caption, { Size = UDim2.new(1, -c.used - 16, 0, 18) })
                            o(c.value, { Size = UDim2.new(1, 0, 0, 18) })
                            local y = AE(p, "Terkirim")
                            local I = JE(p, "")
                            if I and (y and not c.sync) then
                                c.sync = function()
                                    I.Text = c.value.Text ~= "OFF" and c.value.Text
                                        or ((language == "en" and "Sent · " or "Terkirim · ") .. y.value.Text)
                                end
                                Q(c.value:GetPropertyChangedSignal("Text"), c.sync)
                                Q(y.value:GetPropertyChangedSignal("Text"), c.sync)
                            end
                            if c.sync then
                                c.sync()
                            end
                        else
                            DE(p, "Status", I, 36)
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
                    if y.privacy and I then
                        o(y.privacy, { Parent = I, LayoutOrder = 7, Size = UDim2.new(1, 0, 0, 43) })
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
                    lE(L, "Auto Recycle / Trash", nil, 20, true)
                    local E = lE(L, "Penyimpanan", nil, 30, true)
                    if E then
                        DE(eE[L].feature, "Gerakan penyimpanan", E, 30)
                        DE(E, "Tampilkan petak di world", E, 35)
                        JE(E, "Drop block dan seed")
                    end
                    local p = lE(L, "Save seed terpisah", "Save Seed dan Auto Buy Pack", 40, true)
                    local c = p and AE(p, "World save seed")
                    if c then
                        o(c.caption, { Text = "World save" })
                    end
                    local k = lE(L, "Rotasi farm", "Pengaturan farm", 50, true)
                    local z = lE(L, "Pengaturan PnB")
                    if k and z then
                        jE(z, k, 30)
                    end
                    y.saveNote = JE(p, "")
                end
            end
            local function uE()
                for L, y in ipairs(J:GetDescendants()) do
                    if y:IsA("UIGradient") and y.Name == "OriginalFinish" then
                        o(y, { Enabled = false })
                    end
                end
                o(J, { BackgroundColor3 = theme.base })
                o(J:FindFirstChildOfClass("UICorner"), { CornerRadius = UDim.new(0, 17) })
                o(q, { Color = theme.border })
                y.mountGroups()
                gE()
                ZE()
                local L = eE.Misc
                for y, I in ipairs(L.right:GetChildren()) do
                    if I:IsA("Frame") then
                        o(I, { Parent = L.left, LayoutOrder = I.LayoutOrder + 50 })
                    end
                end
                o(L.right, { Visible = false })
                for L, y in ipairs(y.groups) do
                    d(y)
                    if y.text == "Save seed terpisah" then
                        o(y.heading, { Text = "World save & Save Seed" })
                    end
                    if y.text == "Pasang & pecah" then
                        o(y.heading, { Text = "Block & mode" })
                    end
                    if y.text == "Daftar pesan" then
                        o(y.frame, { LayoutOrder = 14 })
                    end
                    if y.text == "Rotasi farm" then
                        o(y.frame, { LayoutOrder = 60 })
                    end
                    if y.text == "Daftar world farm" then
                        o(y.frame, { LayoutOrder = 13 })
                    end
                    if y.text == "Auto Recycle / Trash" then
                        o(y.frame, { LayoutOrder = 25 })
                    end
                end
                iE()
                y.compose()
                U()
                xE()
                sE()
                for L, I in pairs(eE) do
                    local E = I.box
                    if E.stateRow and not y.pins[E] then
                        y.pins[E] = true
                        local function L()
                            if y.active and y.height then
                                UE(I)
                            end
                        end
                        Q(E.statusCard:GetPropertyChangedSignal("AbsoluteSize"), L)
                        Q(E.problem:GetPropertyChangedSignal("Visible"), L)
                        Q(E.info:GetPropertyChangedSignal("Visible"), L)
                    end
                end
            end
            function window.SetLayout(L, I)
                if L:IsR3() == I then
                    return
                end
                y.active = I
                if not I and y.hudScale then
                    y.hudScale.Scale = 1
                end
                m(I)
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
                if I then
                    y.saved = {}
                    y.height = nil
                    if not y.close then
                        oE()
                    end
                    for L, y in ipairs(y.extra) do
                        y.Visible = true
                    end
                    uE()
                    L:UpdateHome()
                else
                    for L, y in ipairs(y.extra) do
                        y.Visible = false
                    end
                    for L, f in pairs(y.saved) do
                        for f, X in pairs(f) do
                            L[f] = X
                        end
                    end
                    y.greeted = nil
                    y.saved = nil
                end
                for L, y in pairs(eE) do
                    local E = y.box
                    E.lamp.Position = UDim2.fromOffset(I and 49 or 0, E.detail.Visible and 9 or 17)
                    x(E)
                end
                if I and y.spam then
                    y.spam.paintAction()
                end
                if not I then
                    for L, y in pairs(y.added or {}) do
                        y.Visible = false
                    end
                end
                b()
                LE()
                y.placeTabs()
                L:SelectTab(L.activeTab)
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
