---@class AssetFrontEnd : class
local AssetFrontEnd = class("AssetFrontEnd")

function AssetFrontEnd:init()
    self.directory = "assets"
    self.parentDirectory = ""

    self.cache = {}
end

AssetFrontEnd.defaultSoundExtension = ".mp3"

---@param id string
---@param type FlxAssetType?
function AssetFrontEnd:exists(id, type)
end

---@param id string
---@param type FlxAssetType
---@param useCache boolean
---@param logStyle any
function AssetFrontEnd:getAsset(id, type, useCache, logStyle)
end

return AssetFrontEnd