LUAGUI_NAME = "Gummi 1 Hit"
LUAGUI_AUTH = "KSX"
LUAGUI_DESC = "Gummi 1 Hit"

--- Version Check
IsEpicGLVersion = 0x3B3379
IsSteamGLVersion = IsEpicGLVersion-0x1108
IsSteamJPVersion = IsEpicGLVersion-0x1158

-------------------------------------------------------------------------
function _OnInit()
	if ENGINE_TYPE == "BACKEND" then
	epicgames = 0
	stmgames = 0
	stmjpgames = 0
	end
end
-------------------------------------------------------------------------
function _OnFrame()
	if ReadLong(IsEpicGLVersion) == 0x7265737563697065 and epicgames == 0 then
		epicgames = 1
		ConsolePrint("Gummi 1 Hit (EPIC GL) - installed")
	end
	if ReadLong(IsSteamGLVersion) == 0x7265737563697065 and stmgames == 0 then
		stmgames = 1
		ConsolePrint("Gummi 1 Hit (Steam GL) - installed")
	end
	if ReadLong(IsSteamJPVersion) == 0x7265737563697065 and stmjpgames == 0 then
		stmjpgames = 1
		ConsolePrint("Gummi 1 Hit (Steam JP) - installed")
	end

---------- Epic Games Version
if epicgames == 1 then
Gummionehit = 0x244284
GummiOneHIT()
end

---------- Steam Version
if stmgames == 1 then
Gummionehit = 0x2463F4
GummiOneHIT()
end

---------- Steam JP Version
if stmjpgames == 1 then
Gummionehit = 0x246174
GummiOneHIT()
end
end

function GummiOneHIT()
WriteArray(Gummionehit, {0x90, 0x90, 0x90, 0x90, 0x90, 0x90})
end