# Building stud (dipelajari dari examples/stud_house.rbxmx)

Rumah contoh: 33.5 x 19.8 x 32.4 studs, ±126 part, semua Studs di semua sisi.

| Bagian | Warna RGB | Ukuran khas |
|---|---|---|
| Dinding (blok besar) | 255,255,204 | 18.3 x 8.5 x 7.6 |
| Rangka / lis kayu | 90,76,66 | tipis 0.3–0.6, panjang 6–9 (paling banyak) |
| Pondasi bata selang-seling | 75,77,91 dan 163,162,165 | ±1.35x1.1x1 dan 0.9x1.1x1.4, variasi 0.01–0.05 |
| Atap pelana | 163,75,75 | lempeng panjang 20.3, tebal 0.6–0.7 + WedgePart |
| Jendela | 184,111,55 | panel tipis 2.4x0.7x0.1 |

Resep:
1. Massa utama 2–3 blok besar, lalu bingkai semua tepi dengan lis gelap yang menonjol 0.3.
2. Pondasi bata kecil bergantian dua warna, ukuran sedikit acak agar tidak rata.
3. Atap lebih lebar dari dinding (overhang ±1) dengan list tepi.
4. Jendela menjorok ke dalam, diberi kusen.
5. Kontras: dinding terang, rangka gelap, atap warna hangat.
6. Contoh asli memakai Neon di jendela; ganti Plastic kalau silau.

Map: Anchored semua, kelompokkan per Model, zona dipisah gerbang. Kalau memperbesar map, skalakan
posisi DAN ukuran, lalu cek ulang NPC, toko, teleport, area spawn, dan ID simpan berbasis posisi.
