
---
--- Checks whether a certain key was just pressed. Compact version of love.keypressed designed to work on update().
---
---
---@overload fun(key: love.KeyConstant, ...):boolean
---@param key love.KeyConstant The key to check.
---@return boolean down True if the key was just pressed, false if not.
function love.keyboard.isPressed(key, ...)
    if KEYBOARD:isPressed(key) then
        return true
    end

    for i = 1, select("#", ...) do
        key = select(i, ...)
        if KEYBOARD:isPressed(key) then
            return true
        end
    end

    return false
end

---
--- Checks whether a certain key was just released. Compact version of love.keyreleased designed to work on update().
---
---
---@overload fun(key: love.KeyConstant, ...):boolean
---@param key love.KeyConstant The key to check.
---@return boolean down True if the key was just released, false if not.
function love.keyboard.isReleased(key, ...)
    if KEYBOARD:isReleased(key) then
        return true
    end

    for i = 1, select("#", ...) do
        key = select(i, ...)
        if KEYBOARD:isReleased(key) then
            return true
        end
    end

    return false
end