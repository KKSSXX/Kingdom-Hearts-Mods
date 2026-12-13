LUAGUI_NAME = "Remove Room Character Requirements"
LUAGUI_AUTH = "KSX"
LUAGUI_DESC = "Remove Room Character Requirements"

IsEpicGLVersion = 0x68D229
IsSteamGLVersion = 0x68D451
IsSteamJPVersion = 0x68C401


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
		ConsolePrint("Remove Room Character Requirements (EPIC GL) - installed")
	end
	
	if ReadLong(IsSteamGLVersion) == 0x7265737563697065 and stmgames == 0 then
		stmgames = 1
		ConsolePrint("Remove Room Character Requirements (Steam GL) - installed")
	end
	
	if ReadLong(IsSteamJPVersion) == 0x7265737563697065 and stmjpgames == 0 then
		stmjpgames = 1
		ConsolePrint("Remove Room Character Requirements (Steam JP) - installed")
	end

---------- Epic Games Version
if epicgames == 1 then
WriteByte(0x30F86A, 0xEB)
end

---------- Steam Version
if stmgames == 1 then
WriteByte(0x30FB4A, 0xEB)
end

---------- Steam JP Version
if stmjpgames == 1 then
WriteByte(0x30FB4A, 0xEB)
end

end