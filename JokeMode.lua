local Plr = game.Players.LocalPlayer
local latestroom = game.ReplicatedStorage.GameData.LatestRoom.Value
local captionuimodule = require(game:GetService("Players").LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game)
-- start of code!
local function Killem()
  Plr.Character.Humanoid:TakeDamage(NaN)
end
print("Joke Mode Version 0.1 Executed Successfully!")
captionuimodule.caption("Joke Mode Version 0.1 Executed Successfully!", true)
if latestroom > 0 then
  Killem()
-- deepth spawn
while true do
  wait(60)
  latestroom.Changed:Wait()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/ala22221/Entities/refs/heads/main/Deepth.lua"))()
else
  warn("Something went wrong!")
  captionuimodule.caption("Something went wrong!", true)
end
-- a-59 spawn
while true do
  wait(120)
  latestroom.Changed:Wait()
  loadstring(game:HttpGet("https://raw.githubusercontent.com/ala22221/Entities/refs/heads/main/A-59.lua"))()
else
  warn("Something went wrong!")
  captionuimodule.caption("Something went wrong!", true)
end
-- hey skid, did ya know the code for this shit is simple
