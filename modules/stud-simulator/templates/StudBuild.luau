-- ModuleScript / Command Bar: blok stud dan rumah sederhana bergaya contoh.
local S = {}
local FACES = { "Top", "Bottom", "Front", "Back", "Left", "Right" }
local rgb = Color3.fromRGB
local WALL, TRIM, ROOF, STONE, GLASS = rgb(255, 255, 204), rgb(90, 76, 66), rgb(163, 75, 75), rgb(75, 77, 91), rgb(184, 111, 55)

function S.part(parent, size, cf, color, surface, class)
	local p = Instance.new(class or "Part")
	p.Size, p.CFrame, p.Color, p.Anchored = size, cf, color, true
	p.Material = Enum.Material.Plastic
	for _, face in FACES do p[face .. "Surface"] = surface or Enum.SurfaceType.Studs end
	p.Parent = parent
	return p
end

-- cf = titik tengah lantai, depan rumah menghadap -Z
function S.house(cf, w, h, d, parent)
	w, h, d = w or 18, h or 9, d or 16
	local m = Instance.new("Model")
	m.Name = "Stud House"
	local function add(x, y, z, sx, sy, sz, color, class, rot)
		return S.part(m, Vector3.new(sx, sy, sz), cf * CFrame.new(x, y, z) * CFrame.Angles(0, rot or 0, 0), color, nil, class)
	end
	add(0, 1 + h / 2, 0, w, h, d, WALL)
	for x = -w / 2 + 0.7, w / 2 - 0.6, 1.4 do
		for _, z in { -d / 2, d / 2 } do add(x, 0.55, z, 1.35, 1.1, 1.1, (math.floor(x) % 2 == 0) and STONE or rgb(163, 162, 165)) end
	end
	for z = -d / 2 + 1.4, d / 2 - 1.3, 1.4 do
		for _, x in { -w / 2, w / 2 } do add(x, 0.55, z, 1.1, 1.1, 1.35, STONE) end
	end
	for _, x in { -w / 2, w / 2 } do
		for _, z in { -d / 2, d / 2 } do add(x, 1 + h / 2, z, 0.6, h, 0.6, TRIM) end
	end
	for _, z in { -d / 2, d / 2 } do add(0, 1 + h, z, w + 0.6, 0.5, 0.6, TRIM) end
	add(0, 3.5, -d / 2 - 0.15, 3.5, 5, 0.3, TRIM)
	for _, x in { -w / 3, w / 3 } do
		add(x, 5, -d / 2 - 0.1, 3, 2.8, 0.2, TRIM)
		add(x, 5, -d / 2 - 0.22, 2.4, 2.2, 0.1, GLASS)
	end
	local rh, rd = h * 0.7, d / 2 + 1
	add(0, 1 + h + rh / 2, -rd / 2, w + 2, rh, rd, ROOF, "WedgePart")
	add(0, 1 + h + rh / 2, rd / 2, w + 2, rh, rd, ROOF, "WedgePart", math.pi)
	m.Parent = parent or workspace
	return m
end

return S
