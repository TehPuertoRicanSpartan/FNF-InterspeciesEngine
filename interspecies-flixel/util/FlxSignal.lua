---@class FlxSignal : class
local FlxSignal = class("FlxSignal")

function FlxSignal:init()
    self.listeners = {}
end

function FlxSignal:dispatch(...)
    for k, v in pairs(self.listeners) do
        v.func(...)
        if v.once then
            table.remove(self.listeners, k)
        end
    end
end

---@param func function
---@param once boolean?
function FlxSignal:_add(func, once)
    once = (once == nil and false) or once

    table.insert(self.listeners, {
        func = func,
        once = once,
    })
end

-- note: i think it's better if the user gets to decide which to use according to convenience, sometimes less characters looks cleaner and i personally like this more.
-- (yes, it's technically a wrapper but im gonna leave it like this)

---@param func function
---@param once boolean?
function FlxSignal:add(func, once)
    once = (once == nil and false) or once

    self:_add(func, once)
end

---@param func function
function FlxSignal:addOnce(func)
    self:_add(func, true)
end

return FlxSignal