local SUF = { "", "K", "M", "B", "T", "Qa", "Qi", "Sx", "Sp", "Oc", "No", "Dc", "Ud", "Dd", "Td", "Qad", "Qid", "Sxd", "Spd", "Ocd", "Nod", "Vg", "Uv", "Dv", "Tv" }
return function(n)
	local i = 1
	while n >= 999.9999999 and i < #SUF do n /= 1000; i += 1 end
	local t = string.format("%.1f", math.floor(n * 10 + 1e-6) / 10):gsub("%.0$", "")
	return t .. SUF[i]
end
