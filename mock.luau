local roblox = require("@lune/roblox")
local task = require("@lune/task")

local game = roblox.Instance.new("DataModel")
local workspace = game:GetService("Workspace")
local players = game:GetService("Players")

-- Create mock player & character for cits561
local localPlayer = roblox.Instance.new("Player")
localPlayer.Name = "cits561"
localPlayer.Parent = players

local character = roblox.Instance.new("Model")
character.Name = "cits561"
local hrp = roblox.Instance.new("Part")
hrp.Name = "HumanoidRootPart"
hrp.Parent = character
local humanoid = roblox.Instance.new("Humanoid")
humanoid.Parent = character
character.Parent = workspace
localPlayer.Character = character

local env = {}

local globals = {
    game = game,
    workspace = workspace,
    task = task,
    Instance = roblox.Instance,
    Vector3 = roblox.Vector3,
    CFrame = roblox.CFrame,
    Color3 = roblox.Color3,
    UDim2 = roblox.UDim2,
    Enum = roblox.Enum,
    getgenv = function() return env end,
    identifyexecutor = function() return "LuneMock", "1.0" end,
    hookfunction = function(old, new) return old end,
    newcclosure = function(fn) return fn end,
}

return function(targetEnv)
    if targetEnv then
        for k, v in pairs(globals) do
            targetEnv[k] = v
        end
    end
    print("[Mock] Roblox & Executor environment loaded (Player: cits561).")
    return globals
end
