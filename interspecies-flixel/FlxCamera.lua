-- TODO: finish this, then work on FlxSprite

---@type Camera
local camera = require "lib.camera"
local FlxBasic = require "interspecies-flixel.FlxBasic"

---@class FlxCamera : FlxBasic
local FlxCamera = FlxBasic:extend("FlxCamera")

FlxCamera.alpha = 1
FlxCamera.angle = 0
FlxCamera.antialiasing = false

---@type FlxG
local FlxG

---@param game FlxG
---@param x number?
---@param y number?
---@param w number?
---@param h number?
---@param zoom number?
---@param options table?
function FlxCamera:init(game, x, y, w, h, zoom, options)
    options = options or {}

    FlxG = game
    x = options.x or x or 0
    y = options.y or y or 0
    w = options.w or w or 0
    h = options.h or h or 0
    zoom = options.zoom or zoom or 0

    FlxCamera.super.init(self)

    self.x, self.y = x, y
    self.width = w <= 0 and FlxG.width or w
    self.height = h <= 0 and FlxG.height or h

    self.zoom = options.zoom or zoom

    local alpha = options.alpha or 0
    local angle = options.angle or 0
    local antialiasing = (options.antialiasing ~= nil and options.antialiasing) or false
    local bgColor = (options.bgColor ~= nil and options.bgColor) or FlxG.cameras.bgColor

    self.alpha = alpha

    self.angle = angle

    self.antialiasing = antialiasing

    self.bgColor = bgColor

    self.camera = camera(
        x,
        y,
        zoom,
        math.rad(angle)
    )
end


function FlxCamera:containsRect(rect)
    return
end

---@param camera FlxCamera
function FlxCamera:copyFrom(camera)
    self.bounds = camera.bounds
    self.focusObject = camera.focusObject
    self.deadzone = camera.deadzone

    return self
end

return FlxCamera