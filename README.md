# roblox-dev-s4tr1x

Skill pengembangan game Roblox untuk AI coding agent, disusun dan dimodifikasi oleh **s4tr1x**.
Isinya teks, script, dan file contoh, jadi bisa diperiksa dulu sebelum dipakai.

## Pasang

```bash
git clone https://github.com/dev-satria/roblox-dev-s4tr1x ~/.claude/skills/roblox-dev-s4tr1x
```

Untuk AI lain: beri akses ke repo ini, lalu minta membaca `SKILL.md` terlebih dahulu.

## Contoh perintah

- "Pakai roblox-dev-s4tr1x, buatkan UI shop gaya stud di StarterGui."
- "Perbaiki file .rbxlx ini: collect stud harus masuk Backpack."
- "Bangun toko stud seperti contoh rumah."
- "Buatkan efek ledakan untuk skill ultimate."

## Isi

| Modul | Fungsi | Yang dipelajari |
|---|---|---|
| `roblox-game-pipeline` | Game dari ide sampai rilis | tahapan, ekonomi, QA, launch |
| `studify` | Building gaya stud | material, surface, grid, z-fighting |
| `roblox-ui-maker` | UI, HUD, shop | gaya, pola layout, verifikasi |
| `stud-simulator` | Simulator dan edit file place | UI StarterGui, rarity, VIP, jebakan XML |
| `roblox-vfx` | Efek visual | partikel, timing, tekstur |

Mulai dari [`SKILL.md`](SKILL.md): ada peta modul, urutan belajar, dan aturan bersama.

## Kebutuhan

Sebagian alur di modul pipeline, UI, dan VFX memakai Roblox Studio MCP, Python, atau Node.
Tanpa itu, modul tetap bisa dipakai sebagai panduan. Pengecek file:

```bash
python modules/stud-simulator/tools/check_place.py game.rbxlx
```

## Lisensi dan kredit

- Kode dan dokumen: MIT (`LICENSE`), berdasarkan karya pihak lain yang dicatat di `CREDITS.md` dan `LICENSES/`.
- `Basic_UI_Pack.rbxmx` **bukan** bagian dari lisensi MIT repo ini. Ikon oleh AlgerDev: gratis untuk game
  pribadi dan komersial, tidak boleh dijual ulang secara terpisah. HUD kit di dalamnya oleh UIverse.
- Aset UI gaya UIverse dan ikon @gvesster yang dirujuk di `stud-simulator` wajib dikreditkan di game.
