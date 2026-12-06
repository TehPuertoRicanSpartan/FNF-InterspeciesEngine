local FlxG = require "interspecies-flixel.FlxG"
local FlxState = require "interspecies-flixel.FlxState"
local Paths = require "funkin.backend.util.Paths"

local ScriptedState = FlxState:extend()

function ScriptedState:create()
    love.audio.stop()
    self.image = Paths.image("menus/menuBG")
    self.font = love.graphics.newFont(64)
    print("hello from the assets folder!")
end

function ScriptedState:draw()
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.clear(1, 0, 0)

    love.graphics.setColor(0.2, 0, 0.3, 0.4)
    love.graphics.draw(self.image, (FlxG.width / 2) - (self.image:getWidth() / 2), (FlxG.height / 2) - (self.image:getHeight() / 2))

    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.setFont(self.font)
    love.graphics.print("literally a softcoded state\ntesting the scripting system", 50, 50)
end

return ScriptedState