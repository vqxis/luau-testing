local roblox = require("@lune/roblox")

local env = {}
_G.getgenv = function() return env end
_G.identifyexecutor = function() return "LuneMock", "1.0" end
_G.hookfunction = function(old, new) return old end
_G.newcclosure = function(fn) return fn end

local game = roblox.Instance.new("DataModel")
_G.game = game
_G.workspace = game:GetService("Workspace")
_G.task = require("@lune/task")

print("[Mock] Roblox & Executor environment loaded.")
