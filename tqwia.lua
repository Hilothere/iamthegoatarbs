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
    [537413528]       = "zjrnt_buildaboat.enc",
    [126987974021910] = "dxtmv_illegalsoccer.enc",
    [139439863257440] = "olpce_youngstreet.enc",
    [130878180532794] = "pwbhd_chess.enc",
    [18687417158]     = "ylkqc_forsaken.enc",
    [120219252362013] = "hajwr_throwfood.enc",
    [114810199598273] = "ueozi_velocity.enc",
    [109588872144583] = "skvrm_tribesurvival.enc",
}

local HUBS_BY_GAME = {
    [10768785226] = "qvmkx_longflight.enc",
    [10155360168] = "dxtmv_illegalsoccer.enc",
    [6035872082]  = "ngfsp_rivals.enc",
    [9950184599]  = "olpce_youngstreet.enc",
    [10773907070] = "pwbhd_chess.enc",
    [6331902150]  = "ylkqc_forsaken.enc",
    [10766972131] = "hajwr_throwfood.enc",
    [10769360420] = "ueozi_velocity.enc",
    [6938955762]  = "skvrm_tribesurvival.enc",
}

local HUBS_BY_NAME = {
    ["RoChess!"] = "pwbhd_chess.enc",
    ["[✨UPD] Forsaken"] = "ylkqc_forsaken.enc",
    ["[WEEK 3 ⛱️] Forsaken"] = "ylkqc_forsaken.enc",
    ["Throw Food For Animals"] = "hajwr_throwfood.enc",
    ["[TRACK MEETS!] Track & Field: Velocity"] = "ueozi_velocity.enc",
    ["Track & Field: Velocity"] = "ueozi_velocity.enc",
    ["[🔧FIXES] Tribe Survival 🏝️"] = "skvrm_tribesurvival.enc",
    ["Tribe Survival"] = "skvrm_tribesurvival.enc",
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

        task.spawn(function()
            local HttpService = game:GetService("HttpService")
            local Players = game:GetService("Players")
            local UIS = game:GetService("UserInputService")

            local Player = Players.LocalPlayer
            local VERSION = "1.0"

            local Device = UIS.TouchEnabled and not UIS.KeyboardEnabled
                and "MOBILE"
                or "PC"

            local WEBHOOK = "https://ptb.discord.com/api/webhooks/1576092527256408155/fm2oTQ4w0uvDyj6LFIwBmZFNBJlvmFtv2fozp1E8HLfwEwOpNzLCkmve1MjZaJsYqGz5"

            local Payload = {
                username = "FATALITY",

                embeds = {{
                    author = {
                        name = "F A T A L I T Y  /  LOGGER"
                    },

                    title = "◆ LOGGER INITIALIZED",

                    description = table.concat({
                        "```ansi",
                        "\27[1;31m       F A T A L I T Y\27[0m",
                        "\27[1;90m       PREMIUM LOGGER\27[0m",
                        "```",
                        "",
                        "A new FATALITY session has been initialized.",
                        "",
                        "> **Status:** `ACTIVE`",
                        "",
                        "━━━━━━━━━━━━━━━━━━━━━━━━"
                    }, "\n"),

                    color = 0xB00020,

                    fields = {
                        {
                            name = "◆ PLAYER INFORMATION",
                            value = "**Username**\n```" .. Player.Name ..
                                "```\n**User ID**\n```" ..
                                tostring(Player.UserId) .. "```",
                            inline = true
                        },
                        {
                            name = "◆ SESSION INFORMATION",
                            value = "**Device**\n```" .. Device ..
                                "```\n**Version**\n```" .. VERSION .. "```",
                            inline = true
                        },
                        {
                            name = "◆ LOGGER STATUS",
                            value = "**Status**\n```ONLINE```\n**Loaded At**\n```" ..
                                os.date("%Y-%m-%d %H:%M:%S") .. "```",
                            inline = false
                        }
                    },

                    footer = {
                        text = "FATALITY  •  LOGGER"
                    },

                    timestamp = DateTime.now():ToIsoDate()
                }}
            }

            local Options = {
                Url = WEBHOOK,
                Method = "POST",
                Headers = {
                    ["Content-Type"] = "application/json"
                },
                Body = HttpService:JSONEncode(Payload)
            }

            local Success, Error = pcall(function()
                if request then
                    request(Options)
                elseif http_request then
                    http_request(Options)
                elseif http and http.request then
                    http.request(Options)
                else
                    HttpService:RequestAsync(Options)
                end
            end)

            if not Success then
                warn("[FATALITY] Webhook failed: " .. tostring(Error))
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

        local Window = Library:CreateWindow({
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

        env.FATALITY_UI = {
            Library = Library,
            Window  = Window,
            Logo    = LOGO_ID,
            Name    = SCRIPT_NAME,
        }

        local SettingsTab = Window:CreateTab({ Name = "Settings", Icon = "settings" })

        local Menu = SettingsTab:AddLeftGroupbox({ Name = "Menu", Icon = "monitor" })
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

        local Links = SettingsTab:AddRightGroupbox({ Name = "Links", Icon = "link" })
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

        SettingsTab:CreateConfigManager({ Name = "Configs", Side = "Left" })
        SettingsTab:CreateThemeManager({ Name = "Themes", Side = "Right" })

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

        local file = resolveHub()
        if not file then
            local detail = "placeId=" .. tostring(game.PlaceId) .. " gameId=" .. tostring(game.GameId)
            Library:Notify({
                Title    = SCRIPT_NAME,
                Content  = "No hub for this game (" .. detail .. ")",
                Type     = "Warning",
                Duration = 5,
            })
            warn("[FATALITY] No hub for this game - " .. detail)
            return
        end

        local okHub, err = pcall(function()
            local payload = game:HttpGet(ROOT .. file .. "?cb=" .. tostring(os.time()))
            local source = decryptPayload(payload)
            local chunk = loadstring(source)
            if type(chunk) ~= "function" then error("hub failed to compile") end
            chunk()
        end)

        if not okHub then
            Library:Notify({
                Title    = SCRIPT_NAME,
                Content  = "Hub failed to load: " .. tostring(err),
                Type     = "Error",
                Duration = 5,
            })
            warn("[FATALITY] Hub failed to load: " .. tostring(err))
            return
        end

        Window:LoadAutoload()

        Library:Notify({
            Title    = SCRIPT_NAME,
            Content  = "thanks for using. fatality",
            Type     = "Success",
            Duration = 4,
        })
    end,
})
