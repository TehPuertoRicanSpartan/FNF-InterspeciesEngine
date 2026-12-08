local keyboard = {
    ---@type table<love.KeyConstant, boolean>
    pressed = {},

    ---@type table<love.KeyConstant, boolean>
    released = {}
}

function keyboard:getPressed()
    return self.pressed
end

function keyboard:getReleased()
    return self.released
end

---@param key love.KeyConstant
function keyboard:keypressed(key)
    local pressed = self:getPressed()
    pressed[key] = true
end

---@param key love.KeyConstant
function keyboard:keyreleased(key)
    local released = self:getReleased()
    released[key] = true
end

---@param key love.KeyConstant
function keyboard:isPressed(key)
    local pressed = self:getPressed()
    return pressed[key] == true
end

---@param key love.KeyConstant
function keyboard:isReleased(key)
    local released = self:getReleased()
    return released[key] == true
end

function keyboard:updatePresses()
    local pressed = self:getPressed()
    for key in pairs(pressed) do
        pressed[key] = nil
    end
end

function keyboard:updateReleases()
    local released = self:getReleased()
    for key in pairs(released) do
        released[key] = nil
    end
end

function keyboard:update()
    self:updatePresses()
    self:updateReleases()
end

return keyboard