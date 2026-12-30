window.create("LANGUAGE", function(player, var)
	local x = 200
	local y = 95
	local width = 400
	local height = 215
	-- janela
	ui.addTextArea(100, "", player, x, y, width, height, 0x573926, 0x573926, alpha, true)
	ui.addTextArea(101, "", player, x+1, y+1, width-2, height-2, 0x8a583c, 0x8a583c, alpha, true)
	ui.addTextArea(102, "", player, x+3, y+3, width-6, height-6, 0x2b1f19, 0x2b1f19, alpha, true)
	ui.addTextArea(103, "", player, x+4, y+4, width-8, height-8, 0xc191c, 0xc191c, alpha, true)
	ui.addTextArea(104, "", player, x+5, y+5, width-10, height-10, 0x2d5a61, 0x2d5a61, alpha, true)
	ui.addTextArea(105, "", player, x+5, y+6, width-10, height-12, 0x142b2e, 0x142b2e, alpha, true)
	-- botão voltar
	ui.addTextArea(106, "", player, x+8, y+height-22, width-16, 13, 0x7a8d93, 0x7a8d93, alpha, true)
	ui.addTextArea(107, "", player, x+9, y+height-21, width-16, 13, 0xe1619, 0xe1619, alpha, true)
	ui.addTextArea(108, "", player, x+9, y+height-21, width-17, 12, 0x314e57, 0x314e57, alpha, true)
	ui.addTextArea(109, "<p align='center'>"..translate(player, "BACK"), player, x+9, y+height-24, width-17, nil, 0x314e57, 0x314e57, 0, true)
	ui.addTextArea(120, "<p align='right'><a href='event:options'> ", player, x+9, y+height-24, width-17, nil, 0, 0, 0, true)
	-- título da janela
	ui.addTextArea(119, "<p align='center'><font size='25px'><j><b>"..translate(player, "SET_LANGUAGE"), player, x+10, y+10, width-20, nil, 0, 0, 0, true)
	-- bordas
	local imageId = {}
	table.insert(imageId, tfm.exec.addImage("155cbe97a3f.png", "&1", x-7, (y+height)-22, player))
	table.insert(imageId, tfm.exec.addImage("155cbe99c72.png", "&1", x-7, y-7, player))
	table.insert(imageId, tfm.exec.addImage("155cbe9bc9b.png", "&1", (x+width)-20, (y+height)-22, player))
	table.insert(imageId, tfm.exec.addImage("155cbea943a.png", "&1", (x+width)-20, y-7, player))
	return {100,101,102,103,104,105,106,107,108,109,119,120}, imageId
end,
function(p, var)
	local x = 200
	local y = 95
	local text = {}
	local imageId = {}
	local current = (PLAYER[p] and PLAYER[p].language) or "auto"
	local languages = {
		{code = "auto", name = "Auto"},
		{code = "en", name = "English"},
		{code = "ru", name = "Русский"},
		{code = "br", name = "Português"},
		{code = "fr", name = "Français"},
		{code = "es", name = "Español"},
		{code = "pl", name = "Polski"},
		{code = "hu", name = "Magyar"},
		{code = "tr", name = "Türkçe"},
		{code = "cn", name = "中文"},
	}
	for idx, lang in ipairs(languages) do
		local row = math.ceil(idx / 2)
		local col = (idx - 1) % 2
		local colX = x + 22 + col * 190
		local rowY = y + 36 + row * 24
		if IMG.flag[lang.code] then
			table.insert(imageId, tfm.exec.addImage(IMG.flag[lang.code], "&10", colX, rowY + 3, p))
		end
		local color = current == lang.code and "#2ECF73" or "#FFFFFF"
		local t = string.format("<font color='%s'><b><a href='event:setlanguage %s'>%s</a></b></font>", color, lang.code, lang.name)
		ui.addTextArea(200 + idx, t, p, colX + 24, rowY, 160, nil, 0, 0, 0, true)
		table.insert(text, 200 + idx)
	end
	return text, imageId
end)
