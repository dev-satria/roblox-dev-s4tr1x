-- UIKit gaya stud. Jalankan di Command Bar / plugin untuk MEMBUAT objek di StarterGui,
-- lalu logika ditulis di LocalScript terpisah (cari objek lewat nama).
local Kit = {}
local rgb, white, black = Color3.fromRGB, Color3.new(1, 1, 1), Color3.new(0, 0, 0)
local STUD, SHEET = "rbxassetid://6927295847", "rbxassetid://80802791043649"
Kit.Theme = {
	gold = { rgb(255, 240, 150), rgb(255, 160, 0) }, green = { rgb(150, 255, 110), rgb(30, 175, 60) },
	red = { rgb(255, 110, 110), rgb(200, 20, 30) }, blue = { rgb(104, 218, 255), rgb(20, 90, 210) },
	purple = { rgb(200, 150, 255), rgb(110, 40, 200) }, grey = { rgb(200, 205, 215), rgb(110, 115, 130) },
}
local function make(class, props, parent)
	local o = Instance.new(class)
	for k, v in props do o[k] = v end
	o.Parent = parent
	return o
end
local function stroke(o, t, color)
	make("UIStroke", { Thickness = t, Color = color, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, o)
end

function Kit.label(parent, text, size, pos, max)
	local l = make("TextLabel", { Text = text, Size = size, Position = pos or UDim2.new(), BackgroundTransparency = 1,
		Font = Enum.Font.FredokaOne, TextColor3 = white, TextSize = max or 24, TextScaled = true, TextWrapped = true, ZIndex = 3 }, parent)
	make("UITextSizeConstraint", { MaxTextSize = max or 24 }, l)
	make("UIStroke", { Thickness = 2, Color = black }, l)
	return l
end

function Kit.button(parent, name, text, theme, size, pos)
	local top, bottom = theme[1], theme[2]
	local b = make("TextButton", { Name = name, Size = size, Position = pos or UDim2.new(), Text = "", AutoButtonColor = false,
		BackgroundColor3 = bottom:Lerp(black, 0.55), BorderSizePixel = 0 }, parent)
	stroke(b, 3, black)
	local face = make("ImageLabel", { Name = "Face", Size = UDim2.new(1, 0, 1, -5), Image = STUD, ImageTransparency = 0.5,
		ScaleType = Enum.ScaleType.Tile, TileSize = UDim2.fromOffset(40, 40), BackgroundColor3 = white, BorderSizePixel = 0 }, b)
	make("UIGradient", { Color = ColorSequence.new(top, bottom), Rotation = 90 }, face)
	Kit.label(face, text, UDim2.new(1, -10, 1, -10), UDim2.fromOffset(5, 5), 22).Name = "Caption"
	return b
end

function Kit.icon(parent, index, size, pos)
	return make("ImageLabel", { Image = SHEET, ImageRectOffset = Vector2.new(index % 8 * 128, index // 8 * 128),
		ImageRectSize = Vector2.new(128, 128), Size = size, Position = pos, AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Fit, ZIndex = 2 }, parent)
end

function Kit.window(gui, name, title, theme, w, h)
	local f = make("Frame", { Name = name, Size = UDim2.fromOffset(w, h), Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = rgb(50, 50, 65), BorderSizePixel = 0, Visible = false }, gui)
	stroke(f, 4, black)
	local head = Kit.button(f, "Header", title, theme, UDim2.new(1, 0, 0, 68))
	Kit.button(head, "Close", "X", Kit.Theme.red, UDim2.fromOffset(52, 52), UDim2.new(1, -60, 0, 8)).ZIndex = 4
	local body = make("ScrollingFrame", { Name = "Body", Size = UDim2.new(1, -20, 1, -88), Position = UDim2.fromOffset(10, 78),
		BackgroundTransparency = 1, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, BorderSizePixel = 0 }, f)
	make("UIListLayout", { Padding = UDim.new(0, 10) }, body)
	return f
end

return Kit
