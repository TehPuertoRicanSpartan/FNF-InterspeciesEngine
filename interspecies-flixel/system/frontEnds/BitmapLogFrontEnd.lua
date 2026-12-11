local BitmapLog = require "interspecies-flixel.system.debug.log.BitmapLog"

---@class BitmapLogFrontEnd
local BitmapLogFrontEnd = {}

---@type BitmapLog
BitmapLogFrontEnd.window = BitmapLog()

---@param data any
---@param name string?
function BitmapLogFrontEnd:add(data, name)
    name = name or ""
end

function BitmapLogFrontEnd:clear()
end

---@param index integer
function BitmapLogFrontEnd:clearAt(index)
end

function BitmapLogFrontEnd:viewCache()
end

return BitmapLogFrontEnd