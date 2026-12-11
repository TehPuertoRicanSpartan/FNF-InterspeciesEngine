local FlxGroup = require "interspecies-flixel.group.FlxGroup"

---@class FlxState : FlxGroup
local FlxState = FlxGroup:extend("FlxState")

function FlxState:create() end

function FlxState:switchTo(state)
    return true -- TODO
end

return FlxState