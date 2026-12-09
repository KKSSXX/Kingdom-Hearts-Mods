LUAGUI_NAME = "Gummi Ship 1 Hit Kill"
LUAGUI_AUTH = "KSX"
LUAGUI_DESC = "Gummi Ship 1 Hit Kill"

epiccheck = 0x585B61
stmcheck = 0x585E59
stmjpcheck = 0x585E09

function _OnInit()
	if ENGINE_TYPE == "BACKEND" then
	IsEpicGame = 0
	IsSteamGame = 0
	IsSteamJPGame = 0
	end
end

function _OnFrame()	

			if ReadLong(epiccheck) == 0x7265737563697065 and IsEpicGame == 0 then
				IsEpicGame = 1
				ConsolePrint("Gummi Ship 1 Hit Kill (EPIC GL) - installed")
			end
			
			if ReadLong(stmcheck) == 0x7265737563697065 and IsSteamGame == 0 then
				IsSteamGame = 1
				ConsolePrint("Gummi Ship 1 Hit Kill (Steam GL) - installed")
			end
			
			if ReadLong(stmjpcheck) == 0x7265737563697065 and IsSteamJPGame == 0 then
				IsSteamJPGame = 1
				ConsolePrint("Gummi Ship 1 Hit Kill (Steam JP) - installed")
			end
		
			if IsEpicGame == 1 then
					WriteShort(0x213942, 0x9090)
					WriteShort(0x2139D9, 0x9090)
			end
			
			if IsSteamGame == 1 then
					WriteShort(0x214292, 0x9090)
					WriteShort(0x214329, 0x9090)
			end
	
			if IsSteamJPGame == 1 then
					WriteShort(0x214012, 0x9090)
					WriteShort(0x2140A9, 0x9090)
			end
end
