# Jenis surface (examples/surfaces.rbxmx)

| Blok | Enum.SurfaceType | Token XML | Warna contoh (RGB) | Pakai untuk |
|---|---|---|---|---|
| Studs | Studs | 3 | 163,162,165 | default gaya stud: lantai, dinding, prop |
| Inlet | Inlet | 4 | 245,205,48 | sisi bawah, alas, pola berlubang |
| Universal | Universal | 5 | 13,105,172 | stud + inlet, blok koleksi |
| Weld | Weld | 2 | 75,151,75 | rumput / panel bertekstur |
| Glue | Glue | 1 | 196,40,28 | aksen, atap |

Ukuran contoh 6x2x6. Aturan:
- Set **keenam** sisi (Top, Bottom, Front, Back, Left, Right); jangan mengandalkan default.
- Material Plastic. Material lain menutupi pola surface.
- Di XML: `<token name="TopSurface">3</token>`.
- Smooth = 0 untuk kaca / tanda.
