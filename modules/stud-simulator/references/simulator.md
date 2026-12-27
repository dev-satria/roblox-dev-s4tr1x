# Sistem simulator

Loop: pegang Grabber -> ProximityPrompt "Collect" -> stud jadi Tool (RewardValue) -> jual di NPC -> upgrade / rebirth.
Uang TIDAK bertambah saat collect.

- Stud: satu assembly (part terbesar jadi induk, sisanya WeldConstraint). Prompt + Billboard di part induk,
  `ExtentsOffsetWorldSpace = (0,1,0)`. Billboard 2 baris: nama, rarity berwarna.
- Rarity (% / pengali): Common 55/1, Uncommon 25/2, Rare 12/4, Epik 5/10, Legendary 2.2/25, Mystical 0.7/75, Secret 0.1/300.
- Angka: NumberFormat (K .. Tv). OrderedDataStore hanya integer 64-bit: simpan `floor(log10(v+1)*1e14)`.
- Simpan data: pcall; kalau load gagal jangan save.
- VIP lewat game pass: 2x uang, 2x speed, tag, area VIP. Jangan beri gratis ke owner kecuali untuk tes.
- Role: OWNER > ADMIN > VIP (tag kepala, chat, leaderstats).
- Admin: cek izin di server; spawn admin memakai spawner yang sama supaya rarity dan billboard konsisten.
- Kode redeem di ReplicatedStorage bisa dibaca exploiter; kode rahasia taruh di ServerScriptService.
