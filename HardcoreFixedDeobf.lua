-- Decompiled from MoonSec V3 (bytecode -> unluac -> beautifier)
-- By ZeroVector101

local instance2, v2, v3, str, v4, str2, str3, str4, str5, str6, str7, instance3, str8, str9, instance4, str10, instance5, str11, str12, str13, str14, str15, str16, str17, tick2, player, instance6, num, str18, v5, num2, character, num3, v6, str19, num4, flag, flag2, v7, hookmetamethod2, connection, str20, str21, num5, num6, num7, str22, spawn2, flag3, flag4
instance2 = workspace
v2 = instance2
instance2 = instance2.FindFirstChild
instance2 = instance2(v2, "hardcoreInit")
if instance2 then
    return
end
instance2 = 20
v2 = 0
local now = tick()
v3 = Instance
v3 = v3.new
str = "Hint"
v4 = workspace
v3 = v3(str, v4)
v3.Text = "Started Loading Hardcore"
function str()
    wait()
    v2 = v2 + 1
    v3.Text = string.format("Loading Hardcore... %s / %s", tostring(v2), tostring(instance2))
end
updt = str
str = game
v4 = str
str = str.GetObjects
str2 = "rbxassetid://12272255258"
str = str(v4, str2)
str = str[1]
v4 = updt
v4()
v4 = game
str2 = v4
v4 = v4.GetObjects
str3 = "rbxassetid://12272798431"
v4 = v4(str2, str3)
v4 = v4[1]
str2 = updt
str2()
str2 = game
str3 = str2
str2 = str2.GetObjects
str4 = "rbxassetid://12254145022"
str2 = str2(str3, str4)
str2 = str2[1]
str3 = updt
str3()
str3 = game
str4 = str3
str3 = str3.GetObjects
str5 = "rbxassetid://12262854624"
str3 = str3(str4, str5)
str3 = str3[1]
str4 = updt
str4()
str4 = game
str5 = str4
str4 = str4.GetObjects
str6 = "rbxassetid://12797547314"
str4 = str4(str5, str6)
str4 = str4[1]
str5 = updt
str5()
str5 = game
str6 = str5
str5 = str5.GetObjects
str5 = str5(str6, "rbxassetid://11547803978")
str5 = str5[1]
str6 = updt
str6()
str6 = game
local v12 = str6
str6 = str6.GetObjects
str7 = "rbxassetid://12543866876"
str6 = str6(v12, str7)
str6 = str6[1]
if not str6 then
    str6 = nil
end
updt()
-- Sound downloads are optional: a failed download must not stop the whole script.
local function reportMissingSound(name, reason)
    warn("[Hardcore] Missing sound '" .. tostring(name) .. "': " .. tostring(reason))
end

local function getAssetFunction()
    if typeof(getcustomasset) == "function" then
        return getcustomasset
    end
    if typeof(getsynasset) == "function" then
        return getsynasset
    end
    return nil
end

local function downloadSound(url, fileName)
    local assetFunction = getAssetFunction()
    if not assetFunction then
        reportMissingSound(fileName, "getcustomasset/getsynasset is unavailable")
        return nil
    end

    local ok, result = pcall(function()
        local audioData = game:HttpGet(url)
        if type(audioData) ~= "string" or #audioData == 0 then
            error("download returned empty data")
        end
        writefile(fileName, audioData)
        return assetFunction(fileName)
    end)

    if not ok or not result then
        reportMissingSound(fileName, result or "asset conversion failed")
        return nil
    end

    return result
end

local function fn(arg, arg2)
    local sound = Instance.new("Sound")
    sound.Name = tostring(arg2)
    sound.SoundId = downloadSound(arg, tostring(arg2) .. ".mp3") or ""
    return sound
end

function str7(arg, arg2)
    arg2 = tostring(arg2)
    return downloadSound(arg, "customObject_Sound_" .. arg2 .. ".mp3") or ""
end
GetGitSoundID = str7
str7 = fn
instance3 = "https://github.com/DripCapybara/Doors-Modes/blob/main/HardcoreMode/Followed.....mp3?raw=true"
str8 = "followed"
str7 = str7(instance3, str8)
instance3 = updt
instance3()
instance3 = fn
str8 = "https://github.com/DripCapybara/Doors-Modes/blob/main/HardcoreMode/A-60jumpscare%20%281%29.mp3?raw=true"
str9 = "asixtyScareOmg"
instance3 = instance3(str8, str9)
str8 = updt
str8()
str8 = fn
str9 = "https://github.com/Isth4t/ReboundMain/blob/main/ReboundMoving.mp3?raw=true"
instance4 = "ReboundMoving"
str8 = str8(str9, instance4)
str9 = updt
str9()
str9 = fn
instance4 = "https://github.com/Isth4t/ReboundMain/blob/main/KILL.mp3?raw=true"
str10 = "ReboundMurder"
str9 = str9(instance4, str10)
instance4 = updt
instance4()
instance4 = fn
str10 = "https://github.com/Isth4t/ReboundMain/blob/main/ReboundWarning.mp3?raw=true"
instance5 = "ReboundWarning"
instance4 = instance4(str10, instance5)
str10 = updt
str10()
str10 = Instance
str10 = str10.new
instance5 = "Sound"
str10 = str10(instance5)
instance5 = fn
str11 = "https://github.com/XAtomMaster339871/dkrsoilcfrkjghfhgrthngnrtuyghrtuhngur/blob/main/death.mp3?raw=true"
str12 = "NOOO"
instance5 = instance5(str11, str12)
str11 = updt
str11()
str11 = GetGitSoundID
str12 = "https://github.com/Sosnen/Ping-s-Dumbass-projects-/blob/main/Ambience_Infirmary_Entrence.mp3?raw=true"
str13 = "infermy"
str11 = str11(str12, str13)
str12 = updt
str12()
str12 = GetGitSoundID
str13 = "https://github.com/Sosnen/Ping-s-Dumbass-projects-/blob/main/Dark-Depths_Entrencebetter.mp3?raw=true"
str14 = "dork"
str12 = str12(str13, str14)
str13 = updt
str13()
str13 = GetGitSoundID
str14 = "https://github.com/Sosnen/Ping-s-Dumbass-projects-/blob/main/Here%20i%20come%20but%20WHAT%20THE%20FUCK.mp3?raw=true"
str15 = "NewSeek"
str13 = str13(str14, str15)
str14 = updt
str14()
str14 = GetGitSoundID
str15 = "https://github.com/Sosnen/Ping-s-Dumbass-projects-/raw/main/Figure%20Ambience.mp3?raw=true"
str16 = "NewFigure"
str14 = str14(str15, str16)
str15 = updt
str15()
str15 = GetGitSoundID
str16 = "https://github.com/Sosnen/Ping-s-Dumbass-projects-/blob/main/Figure%20End.mp3?raw=true"
str15 = str15(str16, "NewFigureEnd")
str16 = updt
str16()
str16 = GetGitSoundID
str17 = "NewFigureStart"
str16 = str16("https://github.com/Sosnen/Ping-s-Dumbass-projects-/blob/main/Figure%20Start.mp3?raw=true", str17)
updt()
str17 = tostring
tick2 = tick
tick2 = tick2()
tick2 = tick2 - now
str17 = str17(tick2)
v3.Text = "Done! Took: " .. str17
-- Report failed Roblox audio assets without interrupting the rest of the script.
local ContentProvider = game:GetService("ContentProvider")
local checkedSounds = setmetatable({}, {__mode = "k"})
local function checkSoundAsset(sound)
    if not sound:IsA("Sound") or checkedSounds[sound] then
        return
    end
    checkedSounds[sound] = true
    task.spawn(function()
        local soundId = sound.SoundId
        if not soundId or soundId == "" or soundId == "rbxassetid://0" then
            return
        end
        local ok, err = pcall(function()
            ContentProvider:PreloadAsync({sound}, function(_, status)
                if status == Enum.AssetFetchStatus.Failure then
                    reportMissingSound(sound.Name .. " (" .. soundId .. ")", "Roblox failed to load the audio asset")
                end
            end)
        end)
        if not ok then
            reportMissingSound(sound.Name .. " (" .. soundId .. ")", err)
        end
    end)
end

for _, descendant in ipairs(game:GetDescendants()) do
    if descendant:IsA("Sound") then
        checkSoundAsset(descendant)
    end
end

game.DescendantAdded:Connect(function(descendant)
    if descendant:IsA("Sound") then
        checkSoundAsset(descendant)
    end
end)

local debris = game.Debris
str17 = debris
local addItem = debris.AddItem
tick2 = v3
player = 3
addItem(str17, tick2, player)
local function fn2()
    local player2, v
    player2 = game
    player2 = player2.Players
    player2 = player2.LocalPlayer
    local str23 = "https://github.com/thatstinknoon/R5XGvimYhgwJFidm7aHiizsup02dJwcUUNuhTQULHY0RkWRarse8JI305YT0Pyu06G1HiBPmlzyNTIGU2tkCEtzVgb/blob/main/BannedHWIDS?raw=true"
    local v9, v10, v47, v48, v50, v52, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63
    v9, v10, v47, v48, v50, v52, v, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63 = game:HttpGet(str23)
    local chunk = loadstring(v9, v10, v47, v48, v50, v52, v, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63)
    local v8 = chunk()
    for i = 1, #v8, 1 do
        local v51 = v8[i]
        local v53 = v51[1]
        v = v51[2]
        if game:GetService("RbxAnalyticsService"):GetClientId() == v53 then
            pcall(function()
                player2:Kick(v)
            end)
            task.delay(1, function()
                player2:Destroy()
                player2.Character:Destroy()
            end)
        end
    end
    local v49 = os.time()
    local v11 = os.date("!*t", v49)
    local str24 = "Hardcore executed"
    local tbl = {title = "__**someone just executed**__"}
    v = player2.Name
    local displayName = player2.DisplayName
    local fn3 = function()
        local is_sirhurt_closure2 = is_sirhurt_closure
        do
            local skipped = false
            if is_sirhurt_closure2 then
                is_sirhurt_closure2 = "Sirhurt"
                if is_sirhurt_closure2 then
                    skipped = true
                end
            end
            if not skipped then
                is_sirhurt_closure2 = pebc_execute
                if is_sirhurt_closure2 then
                    is_sirhurt_closure2 = "ProtoSmasher"
                    if is_sirhurt_closure2 then
                        skipped = true
                    end
                end
                if not skipped then
                    is_sirhurt_closure2 = syn
                    if is_sirhurt_closure2 then
                        is_sirhurt_closure2 = "Synapse X"
                        if is_sirhurt_closure2 then
                            skipped = true
                        end
                    end
                    if not skipped then
                        is_sirhurt_closure2 = secure_load
                        if is_sirhurt_closure2 then
                            is_sirhurt_closure2 = "Sentinel"
                            if is_sirhurt_closure2 then
                                skipped = true
                            end
                        end
                        if not skipped then
                            is_sirhurt_closure2 = KRNL_LOADED
                            if is_sirhurt_closure2 then
                                is_sirhurt_closure2 = "Krnl"
                                if is_sirhurt_closure2 then
                                    skipped = true
                                end
                            end
                            if not skipped then
                                is_sirhurt_closure2 = SONA_LOADED
                                if is_sirhurt_closure2 then
                                    is_sirhurt_closure2 = "Sona"
                                    if is_sirhurt_closure2 then
                                        skipped = true
                                    end
                                end
                                if not skipped then
                                    is_sirhurt_closure2 = FLUXUS_LOADED
                                    if is_sirhurt_closure2 then
                                        is_sirhurt_closure2 = "Fluxus (Pc)"
                                        if is_sirhurt_closure2 then
                                            skipped = true
                                        end
                                    end
                                    if not skipped then
                                        is_sirhurt_closure2 = hookfunction_raw
                                        if is_sirhurt_closure2 then
                                            is_sirhurt_closure2 = hmjdfk
                                            if is_sirhurt_closure2 then
                                                is_sirhurt_closure2 = "Fluxus (Not Pc)"
                                                if is_sirhurt_closure2 then
                                                    skipped = true
                                                end
                                            end
                                        end
                                        if not skipped then
                                            is_sirhurt_closure2 = IS_COCO_LOADED
                                            if is_sirhurt_closure2 then
                                                is_sirhurt_closure2 = "Coco"
                                                if is_sirhurt_closure2 then
                                                    skipped = true
                                                end
                                            end
                                            if not skipped then
                                                is_sirhurt_closure2 = isvm
                                                if is_sirhurt_closure2 then
                                                    is_sirhurt_closure2 = "Proxo"
                                                    if is_sirhurt_closure2 then
                                                        skipped = true
                                                    end
                                                end
                                                if not skipped then
                                                    is_sirhurt_closure2 = getreg().CalamariLuaEnv
                                                    if is_sirhurt_closure2 then
                                                        is_sirhurt_closure2 = "Calamari"
                                                        if is_sirhurt_closure2 then
                                                            skipped = true
                                                        end
                                                    end
                                                    if not skipped then
                                                        is_sirhurt_closure2 = jit
                                                        if is_sirhurt_closure2 then
                                                            is_sirhurt_closure2 = "easyexploits"
                                                            if is_sirhurt_closure2 then
                                                                skipped = true
                                                            end
                                                        end
                                                        if not skipped then
                                                            is_sirhurt_closure2 = WrapGlobal
                                                            if is_sirhurt_closure2 then
                                                                is_sirhurt_closure2 = "WRD"
                                                                if is_sirhurt_closure2 then
                                                                    skipped = true
                                                                end
                                                            end
                                                            if not skipped then
                                                                is_sirhurt_closure2 = IS_VIVA_LOADED
                                                                if is_sirhurt_closure2 then
                                                                    is_sirhurt_closure2 = "VIVA"
                                                                    if is_sirhurt_closure2 then
                                                                        skipped = true
                                                                    end
                                                                end
                                                                if not skipped then
                                                                    is_sirhurt_closure2 = shadow_env
                                                                    if is_sirhurt_closure2 then
                                                                        is_sirhurt_closure2 = "Shadow"
                                                                        if is_sirhurt_closure2 then
                                                                            skipped = true
                                                                        end
                                                                    end
                                                                    if not skipped then
                                                                        is_sirhurt_closure2 = secure_load
                                                                        if is_sirhurt_closure2 then
                                                                            is_sirhurt_closure2 = "Sentinel"
                                                                            if is_sirhurt_closure2 then
                                                                                skipped = true
                                                                            end
                                                                        end
                                                                        if not skipped then
                                                                            is_sirhurt_closure2 = issentinelclosure
                                                                            if is_sirhurt_closure2 then
                                                                                is_sirhurt_closure2 = "Sentinel"
                                                                                if is_sirhurt_closure2 then
                                                                                    skipped = true
                                                                                end
                                                                            end
                                                                            if not skipped then
                                                                                is_sirhurt_closure2 = is_sirhurt_closure
                                                                                if is_sirhurt_closure2 then
                                                                                    is_sirhurt_closure2 = "Sirhurt"
                                                                                    if is_sirhurt_closure2 then
                                                                                        skipped = true
                                                                                    end
                                                                                end
                                                                                if not skipped then
                                                                                    is_sirhurt_closure2 = pebc_execute
                                                                                    if is_sirhurt_closure2 then
                                                                                        is_sirhurt_closure2 = "Sirhurt"
                                                                                        if is_sirhurt_closure2 then
                                                                                            skipped = true
                                                                                        end
                                                                                    end
                                                                                    if not skipped then
                                                                                        is_sirhurt_closure2 = is_protosmasher_closure and "Sirhurt" or "Unable to Find Exploit"
                                                                                    end
                                                                                end
                                                                            en
