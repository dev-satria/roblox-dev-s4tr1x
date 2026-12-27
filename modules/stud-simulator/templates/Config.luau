return {
	GamePasses = {
		{ key = "VIP", id = 0, title = "VIP Pass", desc = "2x money, 2x speed, tag, area VIP" },
		{ key = "Cash2x", id = 0, title = "2x Cash", desc = "Uang jual jadi dua kali" },
	},
	Roles = { OWNER = Color3.fromRGB(255, 80, 80), ADMIN = Color3.fromRGB(80, 180, 255), VIP = Color3.fromRGB(255, 200, 40) },
	Rarity = { -- nama, peluang %, pengali, warna
		{ "Common", 55, 1, Color3.fromRGB(210, 210, 210) },
		{ "Uncommon", 25, 2, Color3.fromRGB(90, 220, 100) },
		{ "Rare", 12, 4, Color3.fromRGB(70, 150, 255) },
		{ "Epik", 5, 10, Color3.fromRGB(180, 90, 255) },
		{ "Legendary", 2.2, 25, Color3.fromRGB(255, 190, 40) },
		{ "Mystical", 0.7, 75, Color3.fromRGB(255, 80, 200) },
		{ "Secret", 0.1, 300, Color3.fromRGB(255, 60, 60) },
	},
}
