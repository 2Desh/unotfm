function clearTrafficDisplay()
	if ROUND and ROUND.trafficImages then
		for _, v in pairs(ROUND.trafficImages) do
			tfm.exec.removeImage(v)
		end
	end
	if ROUND then
		ROUND.trafficImages = {}
	end
end

function showTrafficDisplay(p)
	if not p then
		clearTrafficDisplay()
	end
	if not ROUND or not ROUND.traffic then
		return
	end
	ROUND.trafficImages = ROUND.trafficImages or {}
	table.insert(ROUND.trafficImages, tfm.exec.addImage(IMG.misc[ROUND.traffic], "!1000", 265, 195, p))
end

function oddeven(n)
	if ROUND.gameMode.hell and ROUND.accumulated then
		ROUND.accumulated = nil
		addBlockPoint(ROUND.chair[n].owner)
	end
	if ROUND.traffic == "even" then
		ROUND.traffic = "odd"
	elseif ROUND.traffic == "odd" then
		ROUND.traffic = "even"
	else
		ROUND.traffic = math.random() > 0.5 and "odd" or "even"
	end
	showTrafficDisplay()
	if ROUND.colorTrafficList and showColorTrafficDisplay then
		showColorTrafficDisplay()
	end
	ROUND.chair[n].action = {
		name = "ODDEVEN",
	}
	local text = {odd = "FORBIDEN_ODD", even = "FORBIDEN_EVEN"}
	for i, v in pairs(tfm.get.room.playerList) do
		ui.addTextArea(71, "<p align='center'><font color='#ffffff' size='20px'>"..translate(i, text[ROUND.traffic]), i, 150, 245, 500, nil, 1, 1, 0.7, false)
	end
	if ROUND.traffic == "odd" then
		explosion(13, 290, 220, 15, 15)
		explosion(9, 290, 270, 15, 15)
	else
		explosion(9, 290, 220, 15, 15)
		explosion(13, 290, 270, 15, 15)
	end
	addFunctionTimer(function()
		ROUND.chair[n].action = false
		ui.removeTextArea(71)
		passTurn()
		updateShadow(n)
	end, 4000)
end