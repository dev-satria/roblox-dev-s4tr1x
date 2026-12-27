---
name: roblox-dev-s4tr1x
description: "Skill lengkap pengembangan game Roblox oleh s4tr1x: pipeline game (ide, ekonomi, sistem, QA, rilis), building gaya stud, UI/HUD/shop/menu, game simulator stud, edit file .rbxl/.rbxlx/.rbxmx, dan VFX. Pakai untuk SEMUA permintaan Roblox atau Luau: membuat, melanjutkan, atau memperbaiki game, map, model, UI, efek, atau bertanya langkah berikutnya."
---

# Roblox Dev s4tr1x

File ini adalah pengarah. Jangan baca semua modul: pilih satu, baca `MODULE.md`-nya,
lalu hanya referensi yang dibutuhkan.

## Pilih modul

| Permintaan | Baca pertama | Lalu pelajari sesuai kebutuhan |
|---|---|---|
| Membuat game dari nol, "lanjut apa?" | `modules/roblox-game-pipeline/MODULE.md` | `references/rules.md`, `references/gotchas.md`, `templates/GAME.md` |
| Map, rumah, prop, pemandangan | `modules/studify/MODULE.md` | `references/style-notes.md`, `references/INDEX.md` |
| UI: HUD, shop, menu, popup, loading | `modules/roblox-ui-maker/MODULE.md` | `LESSONS.md`, `STYLE.md`, `PATTERNS.md`, `templates/` |
| Simulator stud, atau edit file place | `modules/stud-simulator/MODULE.md` | `references/{ui,surfaces,building,simulator,pitfalls}.md` |
| Efek: hit, slash, ledakan, aura, trail | `modules/roblox-vfx/MODULE.md` | `LESSONS.md`, `references/vfx-design.md`, `references/vfx-craft.md` |

Path `references/`, `templates/`, dan `scripts/` di dalam modul dihitung dari folder modul itu (`SK`).

## Urutan belajar (baru pertama kali memakai skill ini)

1. File ini: aturan bersama di bawah.
2. `modules/stud-simulator/MODULE.md` dan `references/pitfalls.md`: kesalahan yang paling sering merusak file.
3. `modules/studify/MODULE.md`: aturan gaya stud (material, surface, grid, z-fighting).
4. `modules/roblox-ui-maker/LESSONS.md`: aturan UI.
5. Modul lain hanya saat tugasnya datang.

Sesudah membaca, AI harus bisa: membuat UI yang bisa diedit di StarterGui, membangun dengan surface stud
yang benar, menulis script yang divalidasi server, dan memeriksa file sebelum diserahkan.

## Aset contoh

| File | Isi | Cara pakai |
|---|---|---|
| `modules/roblox-ui-maker/templates/Basic_UI_Pack.rbxmx` | 20 ikon UI (AlgerDev): `Templates`, `AssetIds`, `DemoGallery`, dan `UIverse Main HUD Kit` | Ambil ID dari `AssetIds`, salin dari `Templates` |
| `modules/stud-simulator/examples/surfaces.rbxmx` | Blok Studs, Inlet, Universal, Weld, Glue | Acuan surface |
| `modules/stud-simulator/examples/stud_house.rbxmx` | Rumah stud contoh | Acuan proporsi dan warna |

File `.rbxmx` besar (Basic_UI_Pack sekitar 5,7 MB): JANGAN dibaca utuh ke konteks. Parse dengan script
dan ambil bagian yang perlu saja.

## Aturan bersama

1. Ikuti permintaan dan referensi pengguna lebih dulu daripada default skill.
2. Kerjakan file game terbaru; jangan menimpa editan pengguna atau menghapus fitur tanpa memberi tahu.
3. UI berupa objek di StarterGui yang bisa diedit; script hanya logika.
4. Server memvalidasi uang, pembelian, dan izin admin.
5. Default gaya stud: Plastic, pola surface di semua sisi, tanpa neon menyilaukan.
6. Efek memakai partikel, bukan objek 3D. Tanpa emoji di UI.
7. Periksa model kiriman pengguna (`require(angka)`, `getfenv`, `loadstring`, HttpService).
8. Verifikasi sebelum menyerahkan. Kalau belum playtest, katakan belum.
9. Tanya dulu sebelum hal yang memakan biaya (Robux, upload) atau bersifat publik.

## Kalau aturan antar modul berbeda

- Simulator stud atau edit file tanpa koneksi Studio: `stud-simulator` menang.
- Surface: pakai MaterialVariant bila ada di `MaterialService` (studify); kalau tidak ada, pakai SurfaceType.
- UI: alur HTML dulu (ui-maker) dipakai bila alatnya tersedia; kalau tidak, buat objek langsung dari `UIKit.luau`.
- Ikon: pakai pack milik pengguna (termasuk Basic_UI_Pack) sebelum mencari yang lain.

Kredit dan lisensi: lihat `CREDITS.md`.

## Link repo dan clone

- link repo: https://github.com/dev-satria/roblox-dev-s4tr1x.
