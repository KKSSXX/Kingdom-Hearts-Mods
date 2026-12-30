LUAGUI_NAME = "Title Screen AMV Timer"
LUAGUI_AUTH = "KSX"
LUAGUI_DESC = "Title Screen AMV Timer"

IsEpicGLVersion = 0x616149
IsSteamGLVersion = 0x6116C1
IsSteamJPVersion = 0x611671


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
		ConsolePrint("Title Screen AMV Timer (EPIC GL) - installed")
	end
	
	if ReadLong(IsSteamGLVersion) == 0x7265737563697065 and stmgames == 0 then
		stmgames = 1
		ConsolePrint("Title Screen AMV Timer (Steam GL) - installed")
	end
	
	if ReadLong(IsSteamJPVersion) == 0x7265737563697065 and stmjpgames == 0 then
		stmjpgames = 1
		ConsolePrint("Title Screen AMV Timer (Steam JP) - installed")
	end

---------- Epic Games Version
if epicgames == 1 then
WriteFloat(0x65A930, 999999999) --- Default 3600
end

---------- Steam Version
if stmgames == 1 then
WriteFloat(0x65AA40, 999999999) --- Default 3600
end

---------- Steam JP Version
if stmjpgames == 1 then
WriteFloat(0x65A9D0, 999999999) --- Default 3600
end

end
