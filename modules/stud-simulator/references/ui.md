# UI gaya stud simulator

## Bahasa visual
- Permukaan: gradasi warna + tekstur stud tile 40px (transparansi 0.5) + outline gelap 3px + bibir bawah 5px + garis dalam terang.
- Font tebal (FredokaOne / Montserrat Heavy), teks putih, stroke hitam.
- Jendela: header 72px berwarna + garis diagonal + ikon miring -8°, tombol X merah, badan gelap rgb(50,50,65) bertekstur.

## Tata letak (layar mendatar HP)
- Kiri tengah: menu 2 kolom, tile 82x84, jarak 13x11.
- Atas tengah: tombol pil 108x50 (ikon kiri, teks kanan).
- Kiri bawah: uang `$154.6K` dengan ikon.  Kanan tengah: VIP / gamepass.
- Bawah tengah: bar kapasitas tas.
- UIScale = clamp(min(viewport)/600, 0.82, 1.2).
- Tombol toko/upgrade yang punya NPC dibuka lewat ProximityPrompt, bukan menu.

## Aset (Image ID)
| Nama | ID |
|---|---|
| Tekstur stud | 6927295847 |
| Tekstur badan jendela | 112234904981076 |
| Garis header | 107162305967952 |
| Glow | 131090264316783 |
| Sprite sheet ikon (8 kolom, 128px) | 80802791043649 |

Indeks ikon (mulai 0): gift rebirth book backpack wheel calendar gear teleport potion_purple potion_green
potion_orange star crown magnet cash coin sword gem lock question tree wave bomb fire rainbow volcano crate
trash trade upgrade bag home flag trophy face key check cross plus search.
`ImageRectOffset = (i%8*128, i//8*128)`, `ImageRectSize = (128,128)`.

Kredit (wajib dicantumkan di game): UI style UIverse, ikon oleh @gvesster.
Aset pihak ketiga bisa gagal dimuat; cek Output.
