-- Flow Hub (v2.3.5) — Luau Module Loader (build 65f3c53b)
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local HubConfig = {
    Title = "Flow Hub",
    Version = "v2.3.5",
    BuildHash = "65f3c53b",
    AutoFarm = true,
    EspBoxes = true,
    SafeTeleportSpeed = 186,
}

local function InitializeModule()
    if not game:IsLoaded() then
        game.Loaded:Wait()
    end
    local lp = Players.LocalPlayer
    if lp and HubConfig.AutoFarm then
        RunService.Heartbeat:Connect(function() end)
    end
end

InitializeModule()
return HubConfig
