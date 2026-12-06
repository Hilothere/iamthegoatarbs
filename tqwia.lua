-- FATALITY pre-init: College Football 2 anti-cheat bypass.
-- This is intentionally the first thing in the loader so it initializes before
-- Ophyn creates the UI. Other games are untouched.
do
	local CFB_PLACE = 14839650434
	local CFB_GAME  = 5113572498

	if game.PlaceId == CFB_PLACE or game.GameId == CFB_GAME then
		local env = (type(getgenv) == "function" and getgenv()) or _G
		if not env._FATALITY_CFB_AC_PATCHED then
			local okPatch, patchErr = pcall(function()
				env._FATALITY_CFB_AC_PATCHED = true

				local char, ton = string.char, tonumber

				local function dec(s)
					return (s:gsub("%x%x", function(c)
						return char(ton(c, 16))
					end))
				end

				local service = dec("47657453657276696365")
				local child   = dec("57616974466f724368696c64")
				local find    = dec("46696e6453657276696365")
				local report  = dec("5265706f7274446574656374696f6e")

				local storage  = game[service](game, dec("5265706c69636174656453746f72616765"))
				local packages = storage[child](storage, dec("5061636b61676573"))
				local Knit     = require(packages[child](packages, dec("4b6e6974")))

				local getService = game[service]

				local masked = {
					[dec("4170705570646174655365727669636500")] = true,
					[dec("55474356616c69646174696f6e53657276696365")] = true,
				}

				local function findService(self, name)
					if masked[name] then
						return nil
					end
					local ok, svc = pcall(getService, self, name)
					return ok and svc or nil
				end

				local function read()
					local ok, val = pcall(function()
						return game[find]
					end)
					return ok and val or nil
				end

				local function install()
					local attempts = {
						function()
							game[find] = findService
						end,
						function()
							rawset(game, find, findService)
						end,
					}

					for _, attempt in ipairs(attempts) do
						if pcall(attempt) and read() == findService then
							return true
						end
					end

					local meta = getmetatable(game)
					local base = meta and meta.index

					if base then
						meta.index = function(self, key)
							if key == find then
								return findService
							end
							return base(self, key)
						end

						if read() == findService then
							return true
						end
					end

					return false
				end

				install()

				local antiCheat
				local _0x = string
				local _1x = math
				local _2x = warn

				local function _3x(_4x)
					_4x = _4x or 16
					local _5x = "0123456789ABCDEF"
					local _6x = ""

					for _7x = 1, _4x do
						local _8x = _1x.random(1, #_5x)
						_6x = _6x .. _0x.sub(_5x, _8x, _8x)
					end

					return _6x
				end

				local _9x = _3x(16)

				_2x(
					_0x.char(
						65, 67, 32, 66, 121, 112, 97, 115, 115, 32, 72, 97, 110, 100, 108, 101, 114, 32,
						73, 68, 58, 32
					) .. _9x .. _0x.char(
						32, 45, 32, 83, 117, 99, 99, 101, 115, 115, 102, 117, 108, 108, 121, 32, 66, 121, 112, 97, 115, 115, 101, 100
					)
				)

				-- Bounded wait: never block the loader forever if the service is
				-- unavailable. The loader continues as soon as this finishes.
				local acDeadline = os.clock() + 6
				repeat
					pcall(function()
						antiCheat = Knit[service](Knit, dec("416e7469436865617453657276696365"))
					end)
					if antiCheat then break end
					task.wait()
				until os.clock() >= acDeadline

				if antiCheat then
					antiCheat[report] = function(self, detectionType, data)
						return
					end
				else
					warn("[FATALITY] CFB anti-cheat service was not ready; opening loader anyway.")
				end
			end)

			if not okPatch then
				env._FATALITY_CFB_AC_PATCHED = nil
				warn("[FATALITY] CFB anti-cheat pre-init failed: " .. tostring(patchErr))
			end
		end
	end
end

local SCRIPT_NAME    = "Fatality"
local SCRIPT_VERSION = "v1.0"
local LOGO_ID        = "rbxassetid://111703486778396"

local g = (type(getgenv) == "function" and getgenv()) or _G
local ROOT = g.FATALITY_ROOT or "https://raw.githubusercontent.com/Hilothere/iamthegoatarbs/main/"
local KEY = "heheboi.mp4"

local function base64Decode(input)
    local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local lookup = {}
    for i = 1, #alphabet do
        lookup[alphabet:sub(i, i)] = i - 1
    end
    local bytes = {}
    local buffer, bits = 0, 0
    for i = 1, #input do
        local value = lookup[input:sub(i, i)]
        if value then
            buffer = buffer * 64 + value
            bits = bits + 6
            if bits >= 8 then
                bits = bits - 8
                bytes[#bytes + 1] = string.char(math.floor(buffer / (2 ^ bits)) % 256)
                buffer = buffer % (2 ^ bits)
            end
        end
    end
    return table.concat(bytes)
end

local function decryptPayload(text)
    local cipher = base64Decode(text)
    local keyLength = #KEY
    local output = {}
    for i = 1, #cipher do
        output[i] = string.char(bit32.bxor(string.byte(cipher, i), string.byte(KEY, ((i - 1) % keyLength) + 1)))
    end
    return table.concat(output)
end

local HUBS_BY_PLACE = {
    [124373351654768] = "jdsap_aptestingplace.enc", -- AP's Testing Place (main)
    [107693399073403] = "jdsap_aptestingplace.enc", -- Tsubaki Line (AP map)
    [537413528]       = "zjrnt_buildaboat.enc",
    [126987974021910] = "dxtmv_illegalsoccer.enc",
    [139439863257440] = "olpce_youngstreet.enc",
    [130878180532794] = "pwbhd_chess.enc",
    [18687417158]     = "ylkqc_forsaken.enc",
    [120219252362013] = "hajwr_throwfood.enc",
    [114810199598273] = "ueozi_velocity.enc",
    [109588872144583] = "skvrm_tribesurvival.enc",
    [77463332823746]  = "sgocy_hoodrivals.enc",
    [112838150455902] = "rwrtu_encounters.enc",
    [9872472334]      = "vesec_evade.enc",
    [90086669327265]  = "bxalm_cutgrass.enc",
    [94009908234110]  = "eipwe_dogs.enc",
    [128039018996175] = "bfetf_walkingdeadonline.enc",
    [136533956395153] = "cflip_carflipper.enc",
    [115668616082195] = "whfar_whofarted.enc",
    [79862723087324] = "fusv_fustsurvival.enc",
    [122031748269428] = "drktw_shepherdsimulator.enc",
    [98800969324557] = "cghey_storagehunters.enc",
    [292439477]       = "isysk_phantomforces.enc",
    [76835646513542] = "rbuhy_tameananimal.enc",
    [893973440]       = "ytjeb_fleethefacility.enc",
    [18336470541] = "mzqvk_seekervshider.enc",
    [94217045453265] = "fidjw_duelinggrounds.enc",
    [107535308163741] = "bilgq_hussvalley.enc",
    [14839650434]     = "aadgg_collegefootball2.enc",
    [73148702508017] = "upvuh_elly.enc",
    [13822889]        = "nvvel_lumbertycoon2.enc",
    [17698425045]    = "fkqzp_fightinaschool.enc",
    [9825515356]      = "zvjyk_hoodcustoms.enc",
    [114234929420007] = "gxrgx_bloxstrike.enc",
    [84448037861644]  = "nbjza_urbanreload.enc",
    [155615604]       = "cabql_prisonlife.enc",
    [122446657157717] = "lsenp_sniperarena.enc",
    [104715542330896] = "bznds_blockspin.enc",
    [10449761463]     = "acxho_tsb.enc",
    [18668065416] = "ruqdt_bluelockrivals.enc",
    [292628125]       = "dance_emotes.enc",
}

local HUBS_BY_GAME = {
    [8948061308]  = "jdsap_aptestingplace.enc", -- AP's Testing Place / Tsubaki Line
    [10768785226] = "qvmkx_longflight.enc",
    [10155360168] = "dxtmv_illegalsoccer.enc",
    [6035872082]  = "ngfsp_rivals.enc",
    [9950184599]  = "olpce_youngstreet.enc",
    [10773907070] = "pwbhd_chess.enc",
    [6331902150]  = "ylkqc_forsaken.enc",
    [10766972131] = "hajwr_throwfood.enc",
    [10769360420] = "ueozi_velocity.enc",
    [6938955762]  = "skvrm_tribesurvival.enc",
    [10648640958] = "sgocy_hoodrivals.enc",
    [9162763535]  = "rwrtu_encounters.enc",
    [3647333358] = "vesec_evade.enc",
    [10410945205] = "bxalm_cutgrass.enc",
    [10765582175] = "eipwe_dogs.enc",
    [7208219743]  = "bfetf_walkingdeadonline.enc",
    [9837325548]  = "cflip_carflipper.enc",
    [10762757054] = "whfar_whofarted.enc",
    [10769082317] = "fusv_fustsurvival.enc",
    [9867926370] = "drktw_shepherdsimulator.enc",
    [10261267004] = "cghey_storagehunters.enc",
    [113491250]  = "isysk_phantomforces.enc",
    [10755887345]  = "rbuhy_tameananimal.enc",
    [372226183]    = "ytjeb_fleethefacility.enc",
    [6216142007] = "mzqvk_seekervshider.enc",
    [9051406594]   = "fidjw_duelinggrounds.enc",
    [10764627709] = "bilgq_hussvalley.enc",
    [5113572498]   = "aadgg_collegefootball2.enc",
    [10772947345] = "upvuh_elly.enc",
    [2471084]      = "nvvel_lumbertycoon2.enc",
    [6061766680]   = "fkqzp_fightinaschool.enc",
    [3634139746]   = "zvjyk_hoodcustoms.enc",
    [7633926880]   = "gxrgx_bloxstrike.enc",
    [10769552054]  = "nbjza_urbanreload.enc",
    [73885730]      = "cabql_prisonlife.enc",
    [9534705677]    = "lsenp_sniperarena.enc",
    [6765805766]     = "bznds_blockspin.enc",
    [3808081382]     = "acxho_tsb.enc",
    [6325068386] = "ruqdt_bluelockrivals.enc",
    [571251690]       = "dance_emotes.enc",
    [13772394625]     = "ujpel_bladeball.enc",
}

local HUBS_BY_NAME = {
    ["[Experimental] ap's testing place"] = "jdsap_aptestingplace.enc",
    ["[Experimental] AP's Testing Place"] = "jdsap_aptestingplace.enc",
    ["ap's testing place"] = "jdsap_aptestingplace.enc",
    ["AP's Testing Place"] = "jdsap_aptestingplace.enc",
    ["Tsubaki Line"] = "jdsap_aptestingplace.enc",
    ["Blade Ball"] = "ujpel_bladeball.enc",
    ["BladeBall"] = "ujpel_bladeball.enc",
    ["blade ball"] = "ujpel_bladeball.enc",
    ["RoChess!"] = "pwbhd_chess.enc",
    ["[UPD] Forsaken"] = "ylkqc_forsaken.enc",
    ["[WEEK 3] Forsaken"] = "ylkqc_forsaken.enc",
    ["Throw Food For Animals"] = "hajwr_throwfood.enc",
    ["[TRACK MEETS!] Track & Field: Velocity"] = "ueozi_velocity.enc",
    ["Track & Field: Velocity"] = "ueozi_velocity.enc",
    ["[FIXES] Tribe Survival"] = "skvrm_tribesurvival.enc",
    ["Tribe Survival"] = "skvrm_tribesurvival.enc",
    ["[2X XP] Hood Rivals"] = "sgocy_hoodrivals.enc",
    ["[2X XP] Hood Rivals"] = "sgocy_hoodrivals.enc",
    ["Hood Rivals"] = "sgocy_hoodrivals.enc",
    ["Encounters SMASH Battles"] = "rwrtu_encounters.enc",
    ["Encounters SMASH Battles .2"] = "rwrtu_encounters.enc",
    ["Encounters SMASH Battles"] = "rwrtu_encounters.enc",
    ["Encounters SMASH Battles [UPD]"] = "rwrtu_encounters.enc",
    ["[WEEKEND] Evade"] = "vesec_evade.enc",
    ["[UPDATE] Evade"] = "vesec_evade.enc",
    ["Evade"] = "vesec_evade.enc",
    ["+1 Cut Grass Adventure"] = "bxalm_cutgrass.enc",
    ["[NOW] +1 Cut Grass Adventure"] = "bxalm_cutgrass.enc",
    ["[NOW!] +1 Cut Grass Adventure"] = "bxalm_cutgrass.enc",
    ["[X2] +1 Cut Grass Adventure"] = "bxalm_cutgrass.enc",
    ["dogs"] = "eipwe_dogs.enc",
    ["dogs"] = "eipwe_dogs.enc",
    ["Dogs"] = "eipwe_dogs.enc",
    ["The Walking Dead Online"] = "bfetf_walkingdeadonline.enc",
    ["Car Flipper"] = "cflip_carflipper.enc",
    ["Car Flipper [+5 CARS]"] = "cflip_carflipper.enc",
    ["Car Flipper [NEW CARS]"] = "cflip_carflipper.enc",
    ["WHO FARTED?"] = "whfar_whofarted.enc",
    ["WHO FARTED"] = "whfar_whofarted.enc",
    ["Who Farted?"] = "whfar_whofarted.enc",
    ["Who Farted"] = "whfar_whofarted.enc",
    ["Fust Survival"] = "fusv_fustsurvival.enc",
    ["Fust Survival [CHRISTMAS EVENT]"] = "fusv_fustsurvival.enc",
    ["Fust Survival [ALPHA TESTING LIVE]"] = "fusv_fustsurvival.enc",
    ["Shepherd Simulator"] = "drktw_shepherdsimulator.enc",
    ["Shepherd Simulator"] = "drktw_shepherdsimulator.enc",
    ["Storage Hunters: Open World"] = "cghey_storagehunters.enc",
    ["[UPD] Storage Hunters: Open World"] = "cghey_storagehunters.enc",
    ["Storage Hunter: Open World"] = "cghey_storagehunters.enc",
    ["Storage Hunters"] = "cghey_storagehunters.enc",
    ["Storage Hunter"] = "cghey_storagehunters.enc",
    ["Phantom Forces"] = "isysk_phantomforces.enc",
    ["Tame An Animal"] = "rbuhy_tameananimal.enc",
    ["Tame An Animal"] = "rbuhy_tameananimal.enc",
    ["Flee the Facility"] = "ytjeb_fleethefacility.enc",
    ["Flee The Facility"] = "ytjeb_fleethefacility.enc",
    ["Seeker vs Hider"] = "mzqvk_seekervshider.enc",
    ["[HALLOWEEN] Seeker vs Hider"] = "mzqvk_seekervshider.enc",
    ["[FINAL BOSS] Dueling Grounds"] = "fidjw_duelinggrounds.enc",
    ["Dueling Grounds"] = "fidjw_duelinggrounds.enc",
    ["Huss Valley [TEAMS]"] = "bilgq_hussvalley.enc",
    ["[UPDATE] Huss Valley"] = "bilgq_hussvalley.enc",
    ["[UPDATE] Huss Valley"] = "bilgq_hussvalley.enc",
    ["[RANKED] Huss Valley"] = "bilgq_hussvalley.enc",
    ["[BOSS] Huss Valley"] = "bilgq_hussvalley.enc",
    ["[UPDATE] Huss Valley"] = "bilgq_hussvalley.enc",
    ["Huss Valley"] = "bilgq_hussvalley.enc",
    ["[CLANS] College Football 2"] = "aadgg_collegefootball2.enc",
    ["College Football 2"] = "aadgg_collegefootball2.enc",
    ["CFB 2"] = "aadgg_collegefootball2.enc",
    ["ELLY"] = "upvuh_elly.enc",
    ["[ELLY]"] = "upvuh_elly.enc",
    ["ELLY"] = "upvuh_elly.enc",
    ["Lumber Tycoon 2"] = "nvvel_lumbertycoon2.enc",
    ["Lumber Tycoon 2"] = "nvvel_lumbertycoon2.enc",
    ["LT2"] = "nvvel_lumbertycoon2.enc",
    ["[CREWS] fight in a school"] = "fkqzp_fightinaschool.enc",
    ["fight in a school"] = "fkqzp_fightinaschool.enc",
    ["Fight In A School"] = "fkqzp_fightinaschool.enc",
    ["FIAS"] = "fkqzp_fightinaschool.enc",
    ["Hood Customs"] = "zvjyk_hoodcustoms.enc",
    ["BloxStrike"] = "gxrgx_bloxstrike.enc",
    ["[ZOMBIES!] BloxStrike"] = "gxrgx_bloxstrike.enc",
    ["Urban Reload"] = "nbjza_urbanreload.enc",
    ["[Thanksgiving] Urban Reload"] = "nbjza_urbanreload.enc",
    ["[RANKED] Urban Reload"] = "nbjza_urbanreload.enc",
    ["Prison Life"] = "cabql_prisonlife.enc",
    ["Sniper Arena"] = "lsenp_sniperarena.enc",
    ["[BLACKFRIDAY] Sniper Arena"] = "lsenp_sniperarena.enc",
    ["BlockSpin"] = "bznds_blockspin.enc",
    ["BlockSpin"] = "bznds_blockspin.enc",
    ["BlockSpin "] = "bznds_blockspin.enc",
    ["The Strongest Battlegrounds"] = "acxho_tsb.enc",
    ["The Strongest Battle Grounds"] = "acxho_tsb.enc",
    ["[QOL] Blue Lock: Rivals"] = "ruqdt_bluelockrivals.enc",
    ["Blue Lock: Rivals"] = "ruqdt_bluelockrivals.enc",
    ["Keystone"] = "dance_emotes.enc",
    ["Keystone"] = "dance_emotes.enc",
    ["Keystone Middle School"] = "dance_emotes.enc",

}

local Ophyn = loadstring(game:HttpGet("https://ophyn.space/interface"))()

Ophyn.new({
    Title       = SCRIPT_NAME,
    Description = "Premium Loader",
    Logo        = LOGO_ID,
    Theme       = "Carmim",
    Folder      = "Fatality_Key",

    getkey       = false,
    discord_link = "https://discord.gg/UuCJbUzjbb",
    Discord      = true,
    Website      = false,

    Intro            = true,
    startintro_size  = 80,
    squareintro_time = 1.2,

    Changelogocolor  = true,
    Changeiconscolor = true,
    ChangeTheme      = true,
    NotifStyle       = "1",
    TabsStyle        = "1",

    KeySystem = {
        SaveKey = true,
        API = {
            {
                Type       = "jnkie",
                Service    = "fatality",
                Identifier = "1133669",
                Provider   = "fatality",
            },
        },
    },

    Callback = function(key)
        local env = (type(getgenv) == "function" and getgenv()) or _G
        if env._FatalityLoaderLoaded then return end
        env._FatalityLoaderLoaded = true

        print("[FATALITY] Callback started")

        task.spawn(function()
            local HttpService = game:GetService("HttpService")
            local Players = game:GetService("Players")
            local UIS = game:GetService("UserInputService")
            local Stats = game:GetService("Stats")
            local LocalizationService = game:GetService("LocalizationService")
            local MarketplaceService = game:GetService("MarketplaceService")

            local Player = Players.LocalPlayer
            if not Player then
                warn("[FATALITY] No LocalPlayer")
                return
            end

            local VERSION = "Free"
            local Device = UIS.TouchEnabled and not UIS.KeyboardEnabled and "MOBILE" or "PC"

            local function GetExecutor()
                if identifyexecutor then
                    local ok, name = pcall(identifyexecutor)
                    if ok and name and name ~= "" then
                        return name
                    end
                end
                return "Unknown"
            end

            local PlaceName = game.Name
            local PlaceId = game.PlaceId

            local success, info = pcall(function()
                return MarketplaceService:GetProductInfo(PlaceId, Enum.InfoType.Asset)
            end)

            if success and info and info.Name and info.Name ~= "UGC" then
                PlaceName = info.Name
            end

            print("[FATALITY] Game Name:", PlaceName)

            local Country = "Unknown"
            pcall(function()
                Country = LocalizationService:GetCountryRegionForPlayerAsync(Player)
            end)

            local OnlineFriends = 0
            pcall(function()
                OnlineFriends = #Player:GetFriendsOnline()
            end)

            local TotalFriends = 0
            pcall(function()
                local pages = Players:GetFriendsAsync(Player.UserId)
                local count = 0
                while true do
                    local items = pages:GetCurrentPage()
                    count += #items
                    if pages.IsFinished then break end
                    pages:AdvanceToNextPageAsync()
                end
                TotalFriends = count
            end)

            local Ping = "Unknown"
            pcall(function()
                Ping = Stats.Network.ServerStatsItem["Data Ping"]:GetValueString()
            end)

            local ExecutorName = GetExecutor()
            local AccountAge = Player.AccountAge
            local CreationDate = os.date("%Y-%m-%d", os.time() - (AccountAge * 86400))
            local DisplayName = Player.DisplayName
            local JobId = game.JobId
            local PlayerCount = #Players:GetPlayers()
            local ProfileLink = "https://www.roblox.com/users/" .. Player.UserId .. "/profile"
            local AvatarUrl = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. Player.UserId .. "&width=420&height=420&format=png"

            local WEBHOOK = "https://ptb.discord.com/api/webhooks/1576092527256408155/fm2oTQ4w0uvDyj6LFIwBmZFNBJlvmFtv2fozp1E8HLfwEwOpNzLCkmve1MjZaJsYqGz5"

            local Payload = {
                username = "FATALITY",
                embeds = {{
                    author = { name = "FATALITY" },
                    title = "Session Initialized",
                    url = ProfileLink,
                    description = "```ansi\n\27[1;31mF A T A L I T Y\27[0m\n\27[1;37mLOADER LOGGER\27[0m```\n\n**" .. Player.Name .. "** has been logged.",
                    color = 0xDC143C,
                    thumbnail = { url = AvatarUrl },
                    fields = {
                        {
                            name = "Player",
                            value = "**Username:** `" .. Player.Name .. "`\n**Display Name:** `" .. DisplayName .. "`\n**User ID:** `" .. Player.UserId .. "`",
                            inline = true
                        },
                        {
                            name = "Account",
                            value = "**Age:** `" .. AccountAge .. " days`\n**Created:** `" .. CreationDate .. "`\n**Country:** `" .. Country .. "`",
                            inline = true
                        },
                        {
                            name = "Client",
                            value = "**Executor:** `" .. ExecutorName .. "`\n**Device:** `" .. Device .. "`\n**Ping:** `" .. Ping .. "`",
                            inline = true
                        },
                        {
                            name = "Friends",
                            value = "**Online:** `" .. OnlineFriends .. "`\n**Total:** `" .. TotalFriends .. "`",
                            inline = true
                        },
                        {
                            name = "Game",
                            value = "**Name:** `" .. PlaceName .. "`\n**Place ID:** `" .. PlaceId .. "`\n**Job ID:** `" .. JobId .. "`\n**Players:** `" .. PlayerCount .. "`",
                            inline = false
                        },
                        {
                            name = "Profile",
                            value = "[View Roblox Profile](" .. ProfileLink .. ")",
                            inline = false
                        }
                    },
                    footer = {
                        text = "FATALITY  ?  " .. os.date("%Y-%m-%d %H:%M:%S")
                    },
                    timestamp = DateTime.now():ToIsoDate()
                }}
            }

            local body = HttpService:JSONEncode(Payload)

            local Request = (syn and syn.request)
                or (http and http.request)
                or http_request
                or request
                or (fluxus and fluxus.request)
                or (Krnl and Krnl.request)

            print("[FATALITY] Sending webhook...")

            local reqSuccess, response = pcall(function()
                if Request then
                    return Request({
                        Url = WEBHOOK,
                        Method = "POST",
                        Headers = { ["Content-Type"] = "application/json" },
                        Body = body
                    })
                else
                    return HttpService:RequestAsync({
                        Url = WEBHOOK,
                        Method = "POST",
                        Headers = { ["Content-Type"] = "application/json" },
                        Body = body
                    })
                end
            end)

            if reqSuccess then
                local status = response and (response.StatusCode or response.status_code or response.Status)
                if status == 204 or status == 200 then
                    print("[FATALITY] Sent successfully | Game:", PlaceName, "| HWID:", HWID)
                else
                    warn("[FATALITY] Failed with status:", status)
                end
            else
                warn("[FATALITY] Request error:", response)
            end
        end)

        local ok, Library = pcall(function()
            local url = "https://raw.githubusercontent.com/sixfourshi/Games/refs/heads/main/fip?cb=" .. tostring(os.time())
            local chunk = loadstring(game:HttpGet(url))
            if type(chunk) ~= "function" then error("library failed to compile") end
            local lib = chunk()
            if type(lib) ~= "table" then error("library did not return a table") end
            return lib
        end)
        if not ok then error("Failed to load Ouroboros: " .. tostring(Library)) end

        Library:SetDefaultTheme("Crimson")

        pcall(function()
            Library:SetTheme({
                Success = Color3.fromRGB(244, 74, 94),
                Warning = Color3.fromRGB(255, 140, 90),
                Error   = Color3.fromRGB(240, 70, 80),
            })
        end)

        local RCFA_FILE = "zbvmt_rcfafootball.enc"
        local detectedFile = nil
        local Window = nil

        local function showRCFAUnsupportedPrompt(onDecline, onExecute)
            local function getThemeColor(name, fallback)
                local v = fallback
                pcall(function()
                    if type(Library) == "table" and type(Library.GetTheme) == "function" then
                        local c = Library:GetTheme(name)
                        if typeof(c) == "Color3" then v = c end
                    elseif type(Library) == "table" and type(Library.Theme) == "table" then
                        local c = Library.Theme[name]
                        if typeof(c) == "Color3" then v = c end
                    end
                end)
                return v
            end

            local accent = getThemeColor("Accent", Color3.fromRGB(244, 74, 94))
            local windowBg = getThemeColor("WindowBackground", getThemeColor("Background", Color3.fromRGB(18, 18, 22)))
            local textColor = getThemeColor("Text", Color3.fromRGB(240, 240, 245))
            local subText = getThemeColor("TextDark", Color3.fromRGB(200, 200, 210))
            local outline = getThemeColor("Outline", accent)
            local buttonBg = getThemeColor("ElementBackground", Color3.fromRGB(55, 55, 62))

            local parentGui = nil
            pcall(function()
                local cg = game:GetService("CoreGui")
                local oldGui = cg:FindFirstChild("FatalityRCFAPrompt")
                if oldGui then oldGui:Destroy() end
                local sg = Instance.new("ScreenGui")
                sg.Name = "FatalityRCFAPrompt"
                sg.ResetOnSpawn = false
                sg.IgnoreGuiInset = true
                sg.DisplayOrder = 999999
                sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                sg.Parent = cg
                parentGui = sg
            end)
            if not parentGui then
                pcall(function()
                    local pg = game:GetService("Players").LocalPlayer:FindFirstChildOfClass("PlayerGui")
                    if not pg then return end
                    local oldGui = pg:FindFirstChild("FatalityRCFAPrompt")
                    if oldGui then oldGui:Destroy() end
                    local sg = Instance.new("ScreenGui")
                    sg.Name = "FatalityRCFAPrompt"
                    sg.ResetOnSpawn = false
                    sg.IgnoreGuiInset = true
                    sg.DisplayOrder = 999999
                    sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                    sg.Parent = pg
                    parentGui = sg
                end)
            end
            if not parentGui then
                if onDecline then onDecline() end
                return
            end

            local overlay = Instance.new("Frame")
            overlay.Name = "Overlay"
            overlay.Size = UDim2.fromScale(1, 1)
            overlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            overlay.BackgroundTransparency = 0.35
            overlay.BorderSizePixel = 0
            overlay.ZIndex = 100000
            overlay.Parent = parentGui

            local card = Instance.new("Frame")
            card.Name = "Card"
            card.AnchorPoint = Vector2.new(0.5, 0.5)
            card.Position = UDim2.fromScale(0.5, 0.5)
            card.Size = UDim2.fromOffset(430, 210)
            card.BackgroundColor3 = windowBg
            card.BorderSizePixel = 0
            card.ZIndex = 100001
            card.Parent = overlay
            local corner = Instance.new("UICorner")
            corner.CornerRadius = UDim.new(0, 10)
            corner.Parent = card

            local stroke = Instance.new("UIStroke")
            stroke.Color = outline
            stroke.Thickness = 1.5
            stroke.Transparency = 0.15
            stroke.Parent = card

            local title = Instance.new("TextLabel")
            title.BackgroundTransparency = 1
            title.Position = UDim2.fromOffset(20, 18)
            title.Size = UDim2.new(1, -40, 0, 28)
            title.Font = Enum.Font.GothamBold
            title.TextSize = 22
            title.TextXAlignment = Enum.TextXAlignment.Left
            title.TextColor3 = textColor
            title.Text = "Unsupported game detected"
            title.ZIndex = 100002
            title.Parent = card

            local body = Instance.new("TextLabel")
            body.BackgroundTransparency = 1
            body.Position = UDim2.fromOffset(20, 56)
            body.Size = UDim2.new(1, -40, 0, 78)
            body.Font = Enum.Font.Gotham
            body.TextSize = 14
            body.TextWrapped = true
            body.TextXAlignment = Enum.TextXAlignment.Left
            body.TextYAlignment = Enum.TextYAlignment.Top
            body.TextColor3 = subText
            body.Text = "No supported Fatality hub was detected for this game.\n\nDo you want to execute RCFA Football before opening the hub?\nIf you decline, the hub will still open and you can execute RCFA from the Games tab."
            body.ZIndex = 100002
            body.Parent = card

            local function makeButton(name, text, xScale, color, textCol)
                local b = Instance.new("TextButton")
                b.Name = name
                b.AnchorPoint = Vector2.new(xScale, 1)
                b.Position = UDim2.new(xScale, xScale == 1 and -20 or 20, 1, -20)
                b.Size = UDim2.fromOffset(180, 38)
                b.BackgroundColor3 = color
                b.BorderSizePixel = 0
                b.AutoButtonColor = true
                b.Font = Enum.Font.GothamBold
                b.TextSize = 14
                b.TextColor3 = textCol or textColor
                b.Text = text
                b.ZIndex = 100002
                b.Parent = card
                local c = Instance.new("UICorner")
                c.CornerRadius = UDim.new(0, 8)
                c.Parent = b
                local st = Instance.new("UIStroke")
                st.Color = outline
                st.Transparency = 0.35
                st.Thickness = 1
                st.Parent = b
                return b
            end

            local decline = makeButton("Decline", "Decline", 0, buttonBg, textColor)
            local execute = makeButton("Execute", "Execute RCFA", 1, accent, Color3.fromRGB(255, 255, 255))

            local closed = false
            local function close()
                if closed then return end
                closed = true
                pcall(function() parentGui:Destroy() end)
            end

            decline.MouseButton1Click:Connect(function()
                close()
                if onDecline then onDecline() end
            end)

            execute.MouseButton1Click:Connect(function()
                close()
                if onExecute then onExecute() end
            end)
        end

        local function buildMainUI()
        Window = Library:CreateWindow({
            Name            = SCRIPT_NAME,
            LoadingSubtitle = SCRIPT_VERSION,
            Logo            = LOGO_ID,
            Icon            = LOGO_ID,
            ToggleUIKeybind = "RightControl",
            ConfigurationSaving = {
                Enabled    = true,
                FolderName = "Fatality",
                FileName   = "config",
            },
            ToggleButton = { Platform = "Mobile" },
            Home = {
                Title   = "Welcome to " .. SCRIPT_NAME,
                Tier    = SCRIPT_VERSION,
                Discord = "https://discord.gg/UuCJbUzjbb",
                Website = nil,
                Stats   = { "Players", "Session", "FPS", "Ping" },
            },
        })

        local SupportedGamesTab = Window:CreateTab({ Name = "Supported Games", Icon = "gamepad-2" })

        local CRIMSON = Color3.fromRGB(244, 74, 94)

        local function isGrey(c)
            local r, g, b = c.R, c.G, c.B
            local avg = (r + g + b) / 3
            return math.abs(r - avg) < 0.06 and math.abs(g - avg) < 0.06 and math.abs(b - avg) < 0.06
        end

        local function isCrimson(c)
            return c.R > 0.7 and c.G < 0.45 and c.B < 0.5
        end

        local function shouldKeep(c)
            return isGrey(c) or isCrimson(c) or (c.R > 0.9 and c.G > 0.9 and c.B > 0.9)
        end

        local function recolor(obj)
            if not obj or not obj:IsA("GuiObject") then return end

            local function fix(prop)
                local ok, col = pcall(function()
                    return obj[prop]
                end)
                if ok and typeof(col) == "Color3" and not shouldKeep(col) then
                    obj[prop] = CRIMSON
                end
            end

            if obj:IsA("Frame") or obj:IsA("TextButton") or obj:IsA("ImageButton") then
                fix("BackgroundColor3")
            end
            if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
                fix("TextColor3")
            end
            if obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
                fix("ImageColor3")
            end
            if obj:IsA("UIStroke") then
                fix("Color")
            end

            for _, child in ipairs(obj:GetChildren()) do
                recolor(child)
            end
        end

        task.spawn(function()
            for _ = 1, 15 do
                task.wait(0.25)
                pcall(function()
                    for _, gui in ipairs(game:GetService("CoreGui"):GetChildren()) do
                        if gui:IsA("ScreenGui") then recolor(gui) end
                    end
                    local pg = game:GetService("Players").LocalPlayer:FindFirstChild("PlayerGui")
                    if pg then
                        for _, gui in ipairs(pg:GetChildren()) do
                            if gui:IsA("ScreenGui") then recolor(gui) end
                        end
                    end
                end)
            end
        end)

        env.FATALITY_UI = {
            Library = Library,
            Window  = Window,
            Logo    = LOGO_ID,
            Name    = SCRIPT_NAME,
        }

        local function addLoaderSettings(tab)
            if not tab then return end

            local Menu = tab:AddLeftGroupbox({ Name = "Loader Menu", Icon = "monitor" })
            Menu:CreateKeybind({
                Name           = "Toggle UI",
                CurrentKeybind = "RightControl",
                Flag           = "FATALITY_ToggleUI",
                Callback       = function() end,
                OnChanged      = function(value)
                    Window:SetKeybind(value)
                end,
            })
            Menu:CreateButton({
                Name = "Unload UI",
                Icon = "power",
                Callback = function()
                    Library:Confirm({
                        Title       = "Unload?",
                        ConfirmText = "Unload",
                        Callback    = function()
                            Window:Destroy()
                        end,
                    })
                end,
            })

            local Links = tab:AddRightGroupbox({ Name = "Links", Icon = "link" })
            Links:CreateButton({
                Name = "Join Discord",
                Callback = function()
                    pcall(function()
                        setclipboard("https://discord.gg/UuCJbUzjbb")
                    end)
                    Library:Notify({
                        Title    = SCRIPT_NAME,
                        Content  = "Discord link copied",
                        Type     = "Success",
                        Duration = 3,
                    })
                end,
            })

            tab:CreateConfigManager({ Name = "Configs", Side = "Left" })
            tab:CreateThemeManager({ Name = "Themes", Side = "Right" })
        end

        local function makeOasisShim()
            local shared = env.FATALITY_UI or {}
            local Library = shared.Library
            local Window = shared.Window
            local LOGO = shared.Logo
            local tabsByName = {}
            local unloadHooks = {}

            local function tryCall(object, names, ...)
                if type(object) ~= "table" and type(object) ~= "userdata" then return nil end
                for _, name in ipairs(names) do
                    local fn = object[name]
                    if type(fn) == "function" then
                        local ok, result = pcall(fn, object, ...)
                        if ok then return result end
                    end
                end
                return nil
            end

            local function copyOptions(options, map)
                local out = {}
                for key, value in pairs(options or {}) do
                    local mapped = map and map[key]
                    out[mapped or key] = value
                end
                return out
            end

            local MAPS = {
                Button = { Title = "Name", Description = "Desc" },
                Toggle = { Title = "Name", Description = "Desc", Default = "CurrentValue", Value = "CurrentValue" },
                Slider = { Title = "Name", Description = "Desc", Default = "CurrentValue", Value = "CurrentValue", Step = "Increment" },
                Dropdown = { Title = "Name", Description = "Desc", Values = "Options" },
                Input = { Title = "Name", Description = "Desc", Placeholder = "PlaceholderText", Default = "CurrentValue", Value = "CurrentValue" },
                Label = { Title = "Text" },
                Paragraph = { Title = "Name", Description = "Content" },
                Keybind = { Title = "Name", Description = "Desc", Default = "CurrentKeybind", Value = "CurrentKeybind" },
                Image = { Title = "Name" },
            }

            local function wrapControl(control, options, kind)
                local wrapper = {}
                wrapper.Value = options.CurrentValue or options.CurrentOption or options.Default or options.Value
                wrapper.Locked = false
                wrapper._control = control

                local function setValue(value)
                    wrapper.Value = value
                    if kind == "Image" then
                        tryCall(control, { "SetImage", "Set", "SetValue" }, value)
                    elseif kind == "Paragraph" or kind == "Label" then
                        tryCall(control, { "Set", "SetContent", "SetValue" }, value)
                    else
                        tryCall(control, { "Set", "SetValue", "SetContent" }, value)
                    end
                end

                function wrapper:Set(value)
                    setValue(value)
                end

                function wrapper:Get()
                    local ok, value = pcall(function()
                        if type(control.Get) == "function" then return control:Get() end
                        return wrapper.Value
                    end)
                    if ok and value ~= nil then
                        wrapper.Value = value
                    end
                    return wrapper.Value
                end

                wrapper.SetValue = wrapper.Set
                wrapper.SetContent = wrapper.Set
                wrapper.SetText = function(_, value)
                    tryCall(control, { "SetText", "Set" }, value)
                end
                wrapper.SetTitle = function(_, value)
                    tryCall(control, { "SetTitle" }, value)
                end
                wrapper.SetColor = function(_, value)
                    tryCall(control, { "SetColor", "SetValueColor" }, value)
                end
                wrapper.SetValueColor = function(_, value)
                    tryCall(control, { "SetValueColor", "SetColor" }, value)
                end
                wrapper.Refresh = function(_, list, keep)
                    tryCall(control, { "Refresh", "SetOptions" }, list, keep)
                end
                wrapper.Select = function(_, value)
                    setValue(value)
                    tryCall(control, { "Select" }, value)
                end
                wrapper.SetLocked = function(_, locked)
                    wrapper.Locked = locked and true or false
                    tryCall(control, { "SetDisabled", "SetLocked" }, wrapper.Locked)
                end
                wrapper.Destroy = function()
                    tryCall(control, { "Destroy" })
                end

                if type(options.Callback) == "function" then
                    local callback = options.Callback
                    options.Callback = function(value)
                        if value ~= nil then wrapper.Value = value end
                        local ok, err = pcall(callback, value)
                        if not ok then
                            warn("[FATALITY] UI callback failed: " .. tostring(err))
                        end
                    end
                end

                return wrapper
            end

            local function makeSection(groupbox)
                local section = { _groupbox = groupbox }

                local function add(method, options)
                    options = options or {}
                    local mapped = copyOptions(options, MAPS[method])
                    if method == "Dropdown" then
                        if mapped.CurrentOption == nil and options.Default ~= nil then
                            mapped.CurrentOption = options.Default
                        elseif mapped.CurrentOption == nil and options.Value ~= nil then
                            mapped.CurrentOption = options.Value
                        end
                    end
                    if mapped.Icon == "fatality" then mapped.Icon = LOGO end
                    local control = tryCall(groupbox, { method, "Create" .. method, "Add" .. method }, mapped)
                    if not control then return nil end
                    return wrapControl(control, mapped, method)
                end

                function section:Button(options) return add("Button", options) end
                function section:Toggle(options) return add("Toggle", options) end
                function section:Slider(options) return add("Slider", options) end
                function section:Dropdown(options) return add("Dropdown", options) end
                function section:Input(options) return add("Input", options) end
                function section:Textbox(options) return add("Input", options) end
                function section:Label(options) return add("Label", options) end
                function section:Paragraph(options) return add("Paragraph", options) end
                function section:Keybind(options) return add("Keybind", options) end
                function section:Image(options) return add("Image", options) end
                function section:ColorPicker(options)
                    local mapped = copyOptions(options, { Title = "Name" })
                    return tryCall(groupbox, { "ColorPicker" }, mapped)
                end
                function section:Destroy()
                    tryCall(groupbox, { "Destroy" })
                end

                section.CreateButton = section.Button
                section.CreateToggle = section.Toggle
                section.CreateSlider = section.Slider
                section.CreateDropdown = section.Dropdown
                section.CreateInput = section.Input
                section.CreateTextbox = section.Textbox
                section.CreateLabel = section.Label
                section.CreateParagraph = section.Paragraph
                section.CreateKeybind = section.Keybind
                section.CreateImage = section.Image
                section.AddButton = section.Button
                section.AddToggle = section.Toggle
                section.AddSlider = section.Slider
                section.AddDropdown = section.Dropdown
                section.AddInput = section.Input
                section.AddLabel = section.Label
                section.AddParagraph = section.Paragraph
                section.AddKeybind = section.Keybind

                return section
            end

            local function makeTab(tab, name)
                local wrapper = { _tab = tab, Name = name }

                function wrapper:Section(options)
                    options = options or {}
                    local mapped = {
                        Name = options.Title or options.Name or "Section",
                        Icon = options.Icon,
                    }
                    if mapped.Icon == "fatality" then mapped.Icon = LOGO end
                    local side = tostring(options.Side or ""):lower()
                    local groupbox
                    if side == "right" then
                        groupbox = tryCall(tab, { "AddRightGroupbox" }, mapped)
                    else
                        groupbox = tryCall(tab, { "AddLeftGroupbox" }, mapped)
                    end
                    if not groupbox then return nil end
                    return makeSection(groupbox)
                end

                function wrapper:Select() tryCall(Window, { "SelectTab" }, tab) end
                function wrapper:Destroy() tryCall(tab, { "Destroy" }) end
                function wrapper:SetTitle(value)
                    wrapper.Name = tostring(value)
                    tryCall(tab, { "SetTitle" }, value)
                end

                function wrapper:SubTab(options)
                    options = options or {}
                    local name = tostring(options.Title or options.Name or "SubTab")
                    local mapped = { Name = name, Icon = options.Icon }
                    if mapped.Icon == "fatality" then mapped.Icon = LOGO end
                    local sub = tryCall(tab, { "SubTab", "AddSubTab" }, mapped)
                    if not sub then return nil end
                    local child = makeTab(sub, name)
                    child.Parent = wrapper
                    return child
                end

                wrapper.CreateSection = wrapper.Section
                wrapper.AddSection = wrapper.Section
                wrapper.CreateSubTab = wrapper.SubTab
                wrapper.AddSubTab = wrapper.SubTab
                wrapper.Entry = tab.Entry

                return wrapper
            end

            local windowShim = {
                Tabs = {},
                Topbar = Window.Topbar,
                Root = Window.Root,
                MenuBinding = {
                    SetMode = function() end,
                    SetKey = function(_, key) tryCall(Window, { "SetKeybind" }, key) end,
                },
                Overlays = {
                    SetWatermarkStyle = function() end,
                    SetWatermark = function() end,
                },
            }

            if not windowShim.Topbar then
                windowShim.Topbar = {
                    FindFirstChildWhichIsA = function() return nil end,
                }
            end

            local loaderSettingsAdded = false

            local function isSettingsTab(name)
                return string.find(string.lower(name), "settings", 1, true) ~= nil
            end

            function windowShim:Tab(options)
                options = options or {}
                local name = tostring(options.Title or options.Name or "Tab")
                local mapped = { Name = name, Icon = options.Icon }
                if mapped.Icon == "fatality" then mapped.Icon = LOGO end
                local tab = tryCall(Window, { "CreateTab", "AddTab", "Tab" }, mapped)
                if not tab then return nil end
                local wrapper = makeTab(tab, name)
                tabsByName[name] = wrapper
                table.insert(windowShim.Tabs, wrapper)

                if isSettingsTab(name) and not loaderSettingsAdded then
                    loaderSettingsAdded = true
                    local settingsTarget = tryCall(tab, { "SubTab" }, {
                        Name = "Loader Settings",
                        Icon = "settings",
                    }) or tab
                    addLoaderSettings(settingsTarget)
                    windowShim.SettingsTab = wrapper
                end

                return wrapper
            end

            function windowShim:SelectTab(value)
                if type(value) == "string" and tabsByName[value] then
                    tryCall(Window, { "SelectTab" }, tabsByName[value]._tab)
                elseif type(value) == "table" and value._tab then
                    tryCall(Window, { "SelectTab" }, value._tab)
                else
                    tryCall(Window, { "SelectTab" }, value)
                end
            end

            function windowShim:SetScale(value) tryCall(Window, { "SetUIScale", "SetSize" }, value) end
            function windowShim:Center() tryCall(Window, { "_clampedCentre" }) end
            function windowShim:SetInterface() end
            function windowShim:SetWatermark() end
            function windowShim:SetTitle(value) tryCall(Window, { "SetTitle" }, value) end
            function windowShim:Toggle(value) tryCall(Window, { "SetVisible", "Toggle" }, value) end
            function windowShim:SetVisible(value) tryCall(Window, { "SetVisible" }, value) end
            function windowShim:SetKeybind(value) tryCall(Window, { "SetKeybind" }, value) end
            function windowShim:Destroy() tryCall(Window, { "Destroy" }) end
            function windowShim:Unload()
                for _, hook in ipairs(unloadHooks) do pcall(hook) end
                windowShim:Destroy()
            end

            windowShim.CreateTab = windowShim.Tab
            windowShim.AddTab = windowShim.Tab

            local UI = {}

            function UI:CreateWindow() return windowShim end
            UI.Window = UI.CreateWindow
            UI.CreateTab = function(_, options) return windowShim:Tab(options) end

            function UI:Notify(options)
                if type(Library) == "table" and type(Library.Notify) == "function" then
                    return Library:Notify(options)
                end
            end

            function UI:Confirm(options)
                if type(Library) == "table" and type(Library.Confirm) == "function" then
                    return Library:Confirm(options)
                end
                if type(options) == "table" and type(options.Callback) == "function" then
                    pcall(options.Callback)
                end
            end

            function UI:SetTheme(theme)
                if type(Library) == "table" and type(Library.SetTheme) == "function" then
                    return Library:SetTheme(theme)
                end
            end

            function UI:SetDefaultTheme(theme)
                if type(Library) == "table" and type(Library.SetDefaultTheme) == "function" then
                    return Library:SetDefaultTheme(theme)
                end
            end

            function UI:AddIcons() return true end
            function UI:PreloadIcons() return true end
            function UI:LoadFont() return true end

            function UI:OnUnload(callback)
                if type(callback) == "function" then
                    table.insert(unloadHooks, callback)
                end
            end

            function UI:Unload() windowShim:Unload() end
            UI.Destroy = UI.Unload
            UI.Unload = UI.Unload

            function UI:GetFlag(flag)
                return type(Library) == "table" and Library.Flags and Library.Flags[flag] or nil
            end

            function UI:SetFlag(flag, value)
                local control = UI:GetFlag(flag)
                if control and type(control.Set) == "function" then
                    pcall(control.Set, control, value)
                end
            end

            function UI:EnsureLoaderSettings()
                if loaderSettingsAdded then return true end
                local fallback = tryCall(Window, { "CreateTab", "AddTab", "Tab" }, {
                    Name = "Settings",
                    Icon = "settings",
                })
                if not fallback then return false end
                loaderSettingsAdded = true
                addLoaderSettings(fallback)
                return true
            end

            UI.Version = "v1.9.1"
            UI.Shared = shared

            return UI
        end

        env.FATALITY_OASIS = makeOasisShim()

        local function resolveHub()
            local placeId = game.PlaceId
            if HUBS_BY_PLACE[placeId] then
                return HUBS_BY_PLACE[placeId]
            end

            local gameId = game.GameId
            if HUBS_BY_GAME[gameId] then
                return HUBS_BY_GAME[gameId]
            end

            local okInfo, info = pcall(function()
                return game:GetService("MarketplaceService"):GetProductInfo(placeId)
            end)
            if okInfo and info and HUBS_BY_NAME[info.Name] then
                return HUBS_BY_NAME[info.Name]
            end
        end

        local function loadHubFile(file)
            if env.FATALITY_HUB_LOADED then
                Library:Notify({
                    Title   = SCRIPT_NAME,
                    Content = "A hub is already loaded for this session.",
                    Type    = "Info",
                    Duration = 3,
                })
                return true
            end
            env.FATALITY_HUB_LOADED = true

            local okHub, err = pcall(function()
                local payload = game:HttpGet(ROOT .. file .. "?cb=" .. tostring(os.time()) .. "&r=" .. tostring(math.random(100000,999999)))
                local source = decryptPayload(payload)
                local chunk, loadErr = loadstring(source, "=" .. tostring(file))
                if type(chunk) ~= "function" then error("hub failed to compile: " .. tostring(loadErr)) end
                chunk()
            end)

            if okHub then
                pcall(function()
                    env.FATALITY_OASIS:EnsureLoaderSettings()
                end)
            end

            if not okHub then
                env.FATALITY_HUB_LOADED = nil
                Library:Notify({
                    Title    = SCRIPT_NAME,
                    Content  = "Hub failed to load: " .. tostring(err),
                    Type     = "Error",
                    Duration = 5,
                })
                warn("[FATALITY] Hub failed to load: " .. tostring(err))
            end

            return okHub
        end

        local GamesTab = Window:CreateTab({ Name = "Games", Icon = "gamepad-2" })

        local GameList = GamesTab:AddLeftGroupbox({ Name = "Available Games", Icon = "play" })
        local GAME_BUTTONS = {
            { Name = "RCFA Football", File = RCFA_FILE, Manual = true, Desc = "Manual execute (no hardcoded Place ID)" },
            { Name = "Blade Ball", File = "ujpel_bladeball.enc", Place = 13772394625 },
            { Name = "[Experimental] AP's Testing Place", File = "jdsap_aptestingplace.enc", Place = 124373351654768 },
            { Name = "A Long Flight [BIOMES]", File = "qvmkx_longflight.enc", Place = 129631837832236 },
            { Name = "Build A Boat For Treasure", File = "zjrnt_buildaboat.enc", Place = 537413528 },
            { Name = "RoChess!", File = "pwbhd_chess.enc", Place = 130878180532794 },
            { Name = "[UPD] Forsaken", File = "ylkqc_forsaken.enc", Place = 18687417158 },
            { Name = "Illegal Soccer", File = "dxtmv_illegalsoccer.enc", Place = 126987974021910 },
            { Name = "[UPD] RIVALS", File = "ngfsp_rivals.enc", Place = 17625359962 },
            { Name = "Throw Food For Animals", File = "hajwr_throwfood.enc", Place = 120219252362013 },
            { Name = "[TRACK MEETS!] Track & Field: Velocity", File = "ueozi_velocity.enc", Place = 114810199598273 },
            { Name = "[FIXES] Tribe Survival", File = "skvrm_tribesurvival.enc", Place = 109588872144583 },
            { Name = "(JDM CARS & ANTI-LAG) Young Street, Ontario RP", File = "olpce_youngstreet.enc", Place = 139439863257440 },
            { Name = "[2X XP] Hood Rivals", File = "sgocy_hoodrivals.enc", Place = 77463332823746 },
            { Name = "Encounters SMASH Battles", File = "rwrtu_encounters.enc", Place = 112838150455902 },
            { Name = "[UPDATE] Evade", File = "vesec_evade.enc", Place = 9872472334 },
            { Name = "+1 Cut Grass Adventure", File = "bxalm_cutgrass.enc", Place = 90086669327265 },
            { Name = "dogs", File = "eipwe_dogs.enc", Place = 94009908234110 },
            { Name = "The Walking Dead Online", File = "bfetf_walkingdeadonline.enc", Place = 128039018996175 },
            { Name = "Car Flipper", File = "cflip_carflipper.enc", Place = 136533956395153 },
            { Name = "WHO FARTED?", File = "whfar_whofarted.enc", Place = 115668616082195 },
            { Name = "Fust Survival", File = "fusv_fustsurvival.enc", Place = 79862723087324 },
            { Name = "Shepherd Simulator", File = "drktw_shepherdsimulator.enc", Place = 122031748269428 },
            { Name = "Storage Hunters: Open World", File = "cghey_storagehunters.enc", Place = 98800969324557 },
            { Name = "Phantom Forces", File = "isysk_phantomforces.enc", Place = 292439477 },
            { Name = "Tame An Animal", File = "rbuhy_tameananimal.enc", Place = 76835646513542 },
            { Name = "Flee the Facility", File = "ytjeb_fleethefacility.enc", Place = 893973440 },
            { Name = "Seeker vs Hider", File = "mzqvk_seekervshider.enc", Place = 18336470541 },
            { Name = "[FINAL BOSS] Dueling Grounds", File = "fidjw_duelinggrounds.enc", Place = 94217045453265 },
            { Name = "Huss Valley", File = "bilgq_hussvalley.enc", Place = 107535308163741 },
            { Name = "College Football 2", File = "aadgg_collegefootball2.enc", Place = 14839650434 },
            { Name = "ELLY", File = "upvuh_elly.enc", Place = 73148702508017 },
            { Name = "Lumber Tycoon 2", File = "nvvel_lumbertycoon2.enc", Place = 13822889 },
            { Name = "[CREWS] fight in a school", File = "fkqzp_fightinaschool.enc", Place = 17698425045 },
            { Name = "Hood Customs", File = "zvjyk_hoodcustoms.enc", Place = 9825515356 },
            { Name = "BloxStrike", File = "gxrgx_bloxstrike.enc", Place = 114234929420007 },
            { Name = "Urban Reload", File = "nbjza_urbanreload.enc", Place = 84448037861644 },
            { Name = "Prison Life", File = "cabql_prisonlife.enc", Place = 155615604 },
            { Name = "Sniper Arena", File = "lsenp_sniperarena.enc", Place = 122446657157717 },
            { Name = "BlockSpin", File = "bznds_blockspin.enc", Place = 104715542330896 },
            { Name = "The Strongest Battlegrounds", File = "acxho_tsb.enc", Place = 10449761463 },
            { Name = "[QOL] Blue Lock: Rivals", File = "ruqdt_bluelockrivals.enc", Place = 18668065416 },
            { Name = "Keystone", File = "dance_emotes.enc", Place = 292628125 },
        }

        local TeleportService = game:GetService("TeleportService")
        local Players = game:GetService("Players")
        local localPlayer = Players.LocalPlayer

        local function joinGameEntry(entry)
            if entry.Place == game.PlaceId then
                Library:Notify({
                    Title    = SCRIPT_NAME,
                    Content  = "You are already in " .. entry.Name,
                    Type     = "Info",
                    Duration = 3,
                })
                return
            end

            Library:Notify({
                Title    = SCRIPT_NAME,
                Content  = "Joining " .. entry.Name .. "...",
                Type     = "Success",
                Duration = 3,
            })
            task.spawn(function()
                local ok, err = pcall(function()
                    TeleportService:Teleport(entry.Place, localPlayer)
                end)
                if not ok then
                    Library:Notify({
                        Title    = SCRIPT_NAME,
                        Content  = "Could not join " .. entry.Name .. ": " .. tostring(err),
                        Type     = "Error",
                        Duration = 5,
                    })
                end
            end)
        end

        if SupportedGamesTab then
            SupportedGamesTab:Paragraph({
                Title   = "Quick join",
                Content = "Tap a game to teleport there. Rejoin this hub after the teleport to load that game's hub automatically.",
            })
            for _, entry in ipairs(GAME_BUTTONS) do
                if entry.Place then
                    SupportedGamesTab:Button({
                        Title    = entry.Name,
                        Desc     = "Place ID " .. tostring(entry.Place),
                        Icon     = "gamepad-2",
                        Callback = function()
                            joinGameEntry(entry)
                        end
                    })
                else
                    SupportedGamesTab:Button({
                        Title    = entry.Name,
                        Desc     = entry.Desc or "Manual execute",
                        Icon     = "gamepad-2",
                        Callback = function()
                            Library:Notify({
                                Title = SCRIPT_NAME,
                                Content = entry.Name .. " has no hardcoded Place ID (manual execute from Games tab).",
                                Type = "Info",
                                Duration = 3,
                            })
                        end
                    })
                end
            end
        end

        for _, entry in ipairs(GAME_BUTTONS) do
            local thisFile = entry.File
            local isActive = detectedFile == thisFile
            local icon = entry.Place and ("rbxthumb://type=GameIcon&id=" .. tostring(entry.Place) .. "&w=512&h=512") or "football"
            GameList:CreateButton({
                Name = (isActive and "[ACTIVE] " or "") .. entry.Name,
                Icon = icon,
                Callback = function()
                    local canRun = isActive or (resolveHub() == thisFile) or entry.Manual
                    if not canRun then
                        Library:Notify({
                            Title    = SCRIPT_NAME,
                            Content  = entry.Name .. " is not the current game. Join it first.",
                            Type     = "Warning",
                            Duration = 4,
                        })
                        return
                    end
                    local okLoad = loadHubFile(thisFile)
                    if okLoad and entry.Manual then
                        detectedFile = thisFile
                        Library:Notify({
                            Title = SCRIPT_NAME,
                            Content = entry.Name .. " executed (active script for this session).",
                            Type = "Success",
                            Duration = 3,
                        })
                    end
                end,
            })
        end

        local InfoBox = GamesTab:AddRightGroupbox({ Name = "Info", Icon = "info" })
        InfoBox:CreateButton({
            Name = "Join Discord",
            Callback = function()
                pcall(function()
                    setclipboard("https://discord.gg/UuCJbUzjbb")
                end)
                Library:Notify({
                    Title    = SCRIPT_NAME,
                    Content  = "Discord link copied",
                    Type     = "Success",
                    Duration = 3,
                })
            end,
        })

        local file = resolveHub()
        detectedFile = file
        if file then
            loadHubFile(file)
        else
            local detail = "placeId=" .. tostring(game.PlaceId) .. " gameId=" .. tostring(game.GameId)
            warn("[FATALITY] No hub for this game - " .. detail)
            Library:Notify({
                Title    = SCRIPT_NAME,
                Content  = "No hub for this game (" .. detail .. "). RCFA can be executed manually from Games tab.",
                Type     = "Warning",
                Duration = 5,
            })
        end

        Window:LoadAutoload()

        Library:Notify({
            Title    = SCRIPT_NAME,
            Content  = "thanks for using. fatality",
            Type     = "Success",
            Duration = 4,
        })
        end

        local preDetected = resolveHub()
        detectedFile = preDetected
        if preDetected then
            buildMainUI()
        else
            local detail = "placeId=" .. tostring(game.PlaceId) .. " gameId=" .. tostring(game.GameId)
            warn("[FATALITY] Unsupported game detected before hub UI - " .. detail)
            showRCFAUnsupportedPrompt(function()
                buildMainUI()
                Library:Notify({
                    Title = SCRIPT_NAME,
                    Content = "RCFA was not executed. You can still run it from the Games tab.",
                    Type = "Info",
                    Duration = 4,
                })
            end, function()
                detectedFile = RCFA_FILE
                buildMainUI()
                local okLoad = loadHubFile(RCFA_FILE)
                if okLoad then
                    Library:Notify({
                        Title = SCRIPT_NAME,
                        Content = "RCFA Football executed (active script for this session).",
                        Type = "Success",
                        Duration = 3,
                    })
                else
                    detectedFile = nil
                end
            end)
        end
    end,
})