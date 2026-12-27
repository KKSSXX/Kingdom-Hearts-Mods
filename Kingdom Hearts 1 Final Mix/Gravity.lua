LUAGUI_NAME = "Gravity"
LUAGUI_AUTH = "KSX"
LUAGUI_DESC = "Gravity"

Gravity = 0.01 --- Default: 0.4846938848
NegativeGravity = -0.01 -- Default: -0.4846938848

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
		ConsolePrint("Gravity (EPIC GL) - installed")
	end
	if ReadLong(IsSteamGLVersion) == 0x7265737563697065 and stmgames == 0 then
		stmgames = 1
		ConsolePrint("Gravity (Steam GL) - installed")
	end
	if ReadLong(IsSteamJPVersion) == 0x7265737563697065 and stmjpgames == 0 then
		stmjpgames = 1
		ConsolePrint("Gravity (Steam JP) - installed")
	end

---------- Epic Games Version
if epicgames == 1 then
WriteFloat(0x3EAB54, Gravity)
WriteFloat(0x3F0514, NegativeGravity)
end

---------- Steam Version
if stmgames == 1 then
WriteFloat(0x3E9D14, Gravity)
WriteFloat(0x3EF6D4, NegativeGravity)
end

---------- Steam JP Version
if stmjpgames == 1 then
WriteFloat(0x3E9CA4, Gravity)
WriteFloat(0x3EF664, NegativeGravity)
end
end