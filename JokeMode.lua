
local Plr = game:GetService("Players").LocalPlayer
local latestroom = game.ReplicatedStorage.GameData.LatestRoom
local caption = require(Plr.PlayerGui.MainUI.Initiator.Main_Game).caption

-- start of code
local function Killem()
    Plr.Character.Humanoid:TakeDamage(math.huge)
end

print("Joke Mode Version 0.1 Executed Successfully!")
caption("Joke Mode Version 0.1 Executed Successfully!", true)

if latestroom.Value >= 1 then
    Killem()
    game:GetService("ReplicatedStorage").GameStats["Player_".. game.Players.LocalPlayer.Name].Total.DeathCause.Value = "Execute At Door 1!"

    -- depth spawn
    task.spawn(function()
        while true do
            task.wait(60)
            latestroom.Changed:Wait()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/ala22221/Entities/refs/heads/main/Deepth.lua"))()
        end
    end)

    -- a59 spawn
    while true do
        task.wait(120)
        latestroom.Changed:Wait()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/ala22221/Entities/refs/heads/main/A-59.lua"))()
    end
else
    warn("Something went wrong!")
    caption("Something went wrong!", true)
end

-- hey skids the code for this shit is simple asf
