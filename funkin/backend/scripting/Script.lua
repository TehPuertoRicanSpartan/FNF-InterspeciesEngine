local FlxG = require "interspecies-flixel.FlxG"

---@class FunkinScript : class
local Script = class("Script")

Script.__loadedSoftcodedModules = {}

function Script:init(file, autoExecute)
    if autoExecute == nil then autoExecute = true end

    self.env = {}

    setmetatable(self.env, {__index = _G}) -- the "love" module is in there too!
    self.env.print = function(...)
        local i = debug.getinfo(2, "Sl")
        local l = (i and i.currentline > 0) and i.currentline or "?"

        local args = {...}
        for _, v in ipairs(args) do
            v = tostring(v)
        end

        local msg = file .. ":" .. l .. ": " .. table.concat(args, "\t")
        funkin.scriptConsole:print(msg)
    end
    self.env.modrequire = function(p)
        local filename = p:gsub("%.", "/")
        if self.__loadedSoftcodedModules[p] == nil then
            self.__loadedSoftcodedModules[p] = Script(Paths.getFile("scripts/" .. filename .. ".lua"), false).chunk()
        end
        return self.__loadedSoftcodedModules[p]
    end
    self.env.game = FlxG.state

    local s, chunk, e = pcall(love.filesystem.load, file)
    if not s then print(chunk) return end
    if not chunk then print(e) return end

    setfenv(chunk, self.env)
    self.chunk = chunk
    if autoExecute then chunk() end
end

function Script:set(var, val)
    self.env[var] = val
end

local function getValuesFromPcall(s, ...)
    if not s then
        print(...)
        return
    end
    return ...
end

function Script:call(f, ...)
    local callback = self.env[f]
    if type(callback) == "function" then
        return getValuesFromPcall(pcall(callback, ...))
    end
end

function Script.clearLoadedModules()
    Script.__loadedSoftcodedModules = {}
end

return Script