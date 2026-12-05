LUAGUI_NAME = "Jump High"
LUAGUI_AUTH = "KSX"
LUAGUI_DESC = "Jump High"

JumpHigh = 80 -- Default 28
HiJumpHigh = 60 -- Default 32.5

IsEpicGLVersion = 0x616149
IsSteamGLVersion = 0x6116C1
IsSteamJPVersion = 0x611671

function _OnInit()
	if ENGINE_TYPE == "BACKEND" then
	epicgames = 0
	stmgames = 0
	stmjpgames = 0
	end
end

function _OnFrame()
	if ReadLong(IsEpicGLVersion) == 0x7265737563697065 and epicgames == 0 then
		epicgames = 1
		ConsolePrint("Jump High (EPIC GL) - installed")
	end
	
	if ReadLong(IsSteamGLVersion) == 0x7265737563697065 and stmgames == 0 then
		stmgames = 1
		ConsolePrint("Jump High (Steam GL) - installed")
	end
	
	if ReadLong(IsSteamJPVersion) == 0x7265737563697065 and stmjpgames == 0 then
		stmjpgames = 1
		ConsolePrint("Jump High (Steam JP) - installed")
	end

if epicgames == 1 then
WriteFloat(0x7C5B7C, JumpHigh)
WriteFloat(0x7C5B80, HiJumpHigh)
end

---------- Steam Version
if stmgames == 1 then
WriteFloat(0x7C5B7C, JumpHigh)
WriteFloat(0x7C5B80, HiJumpHigh)
end

---------- Steam JP Version
if stmjpgames == 1 then
WriteFloat(0x7C5B7C, JumpHigh)
WriteFloat(0x7C5B80, HiJumpHigh)
end


end
