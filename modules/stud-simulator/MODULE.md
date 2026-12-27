
# Stud Simulator

Baca HANYA referensi yang dibutuhkan (hemat token):

| Tugas | Baca | Kode siap pakai |
|---|---|---|
| UI / HUD / shop / admin panel | references/ui.md | templates/UIKit.luau |
| Jenis surface / stud | references/surfaces.md | templates/StudBuild.luau |
| Bangunan / map | references/building.md | templates/StudBuild.luau, examples/stud_house.rbxmx |
| Simulator (collect, jual, rarity, VIP) | references/simulator.md | templates/Config.luau, NumberFormat.luau |
| Mengedit file place langsung | references/pitfalls.md | tools/check_place.py |

## Aturan kerja
1. Minta file game terbaru; jangan menimpa editan pengguna. Tanya file mana yang dipakai bila ada beberapa.
2. Ubah hanya yang diminta. Jangan menghapus fitur tanpa memberi tahu.
3. UI harus berupa objek di StarterGui (bisa diedit di Studio). Script hanya logika.
4. Script rapi: ReplicatedStorage/Modules (ModuleScript: Config, CodeModules = kode redeem, NumberFormat, AdminConfig); ServerScriptService/{Admin,Data,Gameplay}.
5. Server memvalidasi uang, pembelian, admin. Client tidak dipercaya.
6. Tanpa neon menyilaukan dan tanpa bloom kecuali diminta.
7. Sebelum menyerahkan file: jalankan tools/check_place.py. Bilang jujur kalau belum playtest.
8. Periksa model kiriman pengguna: waspadai require(angka), getfenv, loadstring, HttpService.
