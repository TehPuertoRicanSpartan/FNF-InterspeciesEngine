local FlxColor = require "interspecies-flixel.util.FlxColor"
local FlxSignal = require "interspecies-flixel.util.FlxSignal"
local FlxCamera = require "interspecies-flixel.FlxCamera"

---@class CameraFrontEnd
local CameraFrontEnd = {}

---@class FlxColor
CameraFrontEnd.bgColor = FlxColor

---@class FlxSignal
CameraFrontEnd.cameraAdded = FlxSignal()

---@class FlxSignal
CameraFrontEnd.cameraRemoved = FlxSignal()

---@type FlxCamera[]
CameraFrontEnd.list = {}

---@type FlxCamera[]
CameraFrontEnd.defaults = {}

CameraFrontEnd.useBufferLocking = false

---@type FlxG
local FlxG

---@param game FlxG
function CameraFrontEnd:init(game)
    FlxG = game
end

---@param NewCamera FlxCamera
---@param DefaultDrawTarget boolean?
function CameraFrontEnd:add(NewCamera, DefaultDrawTarget)
    DefaultDrawTarget = (DefaultDrawTarget == nil and true) or DefaultDrawTarget

    local game = FlxG.game
    game:addChildAt(NewCamera.flashSprite, game:getChildIndex(game._inputContainer))

    table.insert(self.list, NewCamera)

    if DefaultDrawTarget then
        table.insert(self.defaults, NewCamera)
    end

    NewCamera.ID = #self.list - 1
    self.cameraAdded:dispatch(NewCamera)

    return NewCamera
end

---@param Color FlxColor
---@param Duration number
---@param FadeIn boolean?
---@param OnComplete function
---@param Force boolean?
function CameraFrontEnd:fade(Color, Duration, FadeIn, OnComplete, Force)
    Color = Color or FlxColor.BLACK
    Duration = Duration or 1
    FadeIn = (FadeIn == nil and false) or FadeIn
    Force = (Force == nil and false) or Force
end

---@param Color FlxColor
---@param Duration number
---@param OnComplete function
---@param Force boolean
function CameraFrontEnd:flash(Color, Duration, OnComplete, Force)
end

---@param newCamera FlxCamera
---@param position integer
---@param defaultDrawTarget boolean?
function CameraFrontEnd:insert(newCamera, position, defaultDrawTarget)
    defaultDrawTarget = (defaultDrawTarget == nil and true) or defaultDrawTarget

    local list = self.list
    local len = #list

    if position < 0 then
        position = len + position
    elseif position >= len then
        return self:add(newCamera, defaultDrawTarget)
    end

    local childIndex = FlxG.game:getChildIndex(list[position].flashSprite)
    FlxG.game:addChildAt(newCamera.flashSprite, childIndex)

    table.insert(list, position, newCamera)
    if defaultDrawTarget then
        table.insert(self.defaults, newCamera)
    end

    for i = position, len do
        list[i].ID = i
    end

    self.cameraAdded:dispatch(newCamera)
    return newCamera
end

---@param Camera FlxCamera
---@param Destroy boolean?
function CameraFrontEnd:remove(Camera, Destroy)
    Destroy = (Destroy == nil and true) or Destroy

    local index = table.indexOf(self.list, Camera)

    if camera and index then
        table.remove(self.list, i)
    else
        FlxG.log:warn("FlxG.cameras.remove(): The camera you attempted to remove is not a part of the game.")
        return
    end

    if FlxG.renderTile then
        for i = 0, #self.list do
            self.list[i].ID = i
        end
    end

    if Destroy then
        Camera:destroy()
    end

    self.cameraRemoved:dispatch(Camera)
end

---@param NewCamera FlxCamera?
function CameraFrontEnd:reset(NewCamera)
    FlxG.camera = nil

    for _,camera in ipairs(self.list) do
        self:remove(camera)
    end

    if not NewCamera then
        NewCamera = FlxCamera(FlxG)
    end

    FlxG.camera = self:add(NewCamera)
    NewCamera.ID = 0

    FlxCamera._defaultCameras = self.defaults
end

return CameraFrontEnd