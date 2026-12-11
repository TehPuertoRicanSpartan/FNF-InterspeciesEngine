---@class BitmapLog : class
local BitmapLog = class("BitmapLog")

BitmapLog.zoom = 1

function BitmapLog:init()
end

---@param bitmap any
---@param data string
function BitmapLog:add(bitmap, data)
    data = data or ""
end

function BitmapLog:clear()
end

---@param index integer
function BitmapLog:clearAt(index)
end

function BitmapLog:destroy()
end

function BitmapLog:has(bitmap)
end

function BitmapLog:remove(bitmap)
end

return BitmapLog