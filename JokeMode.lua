local Plr = game:GetService("Players").LocalPlayer
local latestroom = game.ReplicatedStorage.GameData.LatestRoom
local caption = require(Plr.PlayerGui.MainUI.Initiator.Main_Game).caption
-- start of code
local function Killem()
    local Character = Plr.Character or Plr.CharacterAdded:Wait()
    Character:WaitForChild("Humanoid"):TakeDamage(999)
end
print("Joke Mode Version 0.1 Executed Successfully!")
caption("Joke Mode Version 0.1 Executed Successfully!", true)
-- obviously smites you if the room aint room 0
if latestroom.Value ~= 0 then
    game.ReplicatedStorage.GameStats["Player_"..Plr.Name].Total.DeathCause.Value = "Execute At Door 1 Bro"
    Killem()
end
-- Deepth
task.spawn(function()
    while true do
        task.wait(60)
        latestroom.Changed:Wait()

        loadstring(game:HttpGet("https://raw.githubusercontent.com/ala22221/Entities/refs/heads/main/Deepth.lua"))()
    end
end)
-- A-59
task.spawn(function()
    while true do
        task.wait(120)
        latestroom.Changed:Wait()

        loadstring(game:HttpGet("https://raw.githubusercontent.com/ala22221/Entities/refs/heads/main/A-59.lua"))()
    end
end)
-- Gareed
task.spawn(function()
    while true do
        task.wait(180)
        latestroom.Changed:Wait()

        loadstring(game:HttpGet("https://raw.githubusercontent.com/ala22221/Entities/refs/heads/main/Gareed.lua"))()
    end
end)
-- Door Lurkah
task.spawn(function()
    while true do
        task.wait(240)
        latestroom.Changed:Wait()

        loadstring(game:HttpGet("https://raw.githubusercontent.com/ala22221/Entities/refs/heads/main/DoorLurkah.lua"))()
    end
end)

-- hey skids the code for this shit is simple asf
