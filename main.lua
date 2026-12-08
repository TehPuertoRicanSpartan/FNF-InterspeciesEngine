require "src.overrides"

_G.class = require "lib.30log"
_G.funkin = require "funkin"

KEYBOARD = require "src.keyboard"

function love.load()
    funkin.load()
end

function love.keypressed(key)
    KEYBOARD:keypressed(key)
end

function love.keyreleased(key)
    KEYBOARD:keyreleased(key)
end

function love.update(dt)
    funkin.update(dt)
    KEYBOARD:update()
end

function love.draw()
    funkin.draw()

    -- love.graphics.reset()
    -- love.graphics.print(
    --     "Lua Memory: " ..
    --     math.floor(collectgarbage("count")) .. " KB",
    --     30, 200
    -- )

    -- local memory = collectgarbage("count")
    -- love.graphics.print(
    --     string.format("Lua Memory: %.2f MB", memory / 1024),
    --     30, 220
    -- )
end

function love.errorhandler(msg)
    return funkin.errorhandler(msg)
end