local FlxVersion = require "interspecies-flixel.system.FlxVersion"

local AssetFrontEnd = require "interspecies-flixel.system.frontEnds.AssetFrontEnd"
local BitmapLogFrontEnd = require "interspecies-flixel.system.frontEnds.BitmapLogFrontEnd"
local CameraFrontEnd = require "interspecies-flixel.system.frontEnds.CameraFrontEnd"

---@class FlxG : class
local FlxG = class("FlxG")

---@type FlxVersion
FlxG.VERSION = FlxVersion(1, 0, 0)

FlxG.animationTimeScale = 1

---@type AssetFrontEnd
FlxG.assets = AssetFrontEnd(FlxG)

FlxG.autoPause = true

---@type BitmapLogFrontEnd
FlxG.bitmapLog = BitmapLogFrontEnd

---@type CameraFrontEnd
FlxG.cameras = CameraFrontEnd

FlxG.state = nil
---@param game FlxGame
---@param width number
---@param height number
function FlxG:setup(game, width, height)
    ---@type FlxGame
    self.game = game

    self.width = width
    self.height = height

    self.cameras:init(self)
    -- self.cameras:reset()

    ---@type FlxCamera
    self.camera = self.cameras.list[1]
    print(self.game)
end

return FlxG