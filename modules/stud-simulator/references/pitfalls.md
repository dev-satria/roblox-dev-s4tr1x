# Jebakan saat menulis .rbxlx dari luar Studio
- TextSize = `float`, bukan `int` (publish gagal).
- TextScaled=true wajib disertai TextWrapped=true dan TextSize, kalau tidak teks jadi kecil.
- Gambar: `<Content name="ImageContent"><uri>rbxassetid://..</uri></Content>`.
- Referent harus unik saat menggabungkan file; SharedStrings ikut digabung.
- UI statis: script jangan mengisi ulang properti instance yang sudah ada (editan pengguna tertimpa).
- Menambah elemen di tengah UI yang dikenali lewat urutan akan menggeser semua: pakai nama, bukan urutan.
- Teleport ke Model pakai `GetPivot()`, bukan `.CFrame`.
- Hotbar penuh: Tool baru masuk inventory, bukan hilang.
