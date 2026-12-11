-- this is for softcoding scripts ONLY! any hardcoded prints will be shown in LOVE2D's console
local Paths = require "funkin.backend.util.Paths"
local FlxMath = require "interspecies-flixel.math.FlxMath"

---@class FunkinScriptConsole : class
local ScriptConsole = class()

local font = love.graphics.newFont(Paths.getFile("fonts/DOSGothic.ttf"), 16)

function ScriptConsole:init()
    self.__messages = {}
    self.__canvas = love.graphics.newCanvas(1280, 720)
    self.__canvas:setFilter("nearest")

    self.gap = 8
    self.visible = false

    self.lines = {}
    self.firstLine = 1
    self.maxLines = 10

    self.accum = 0
    self.rate = 0.075

    self:reset()
end

function ScriptConsole:update(dt)
    if love.keyboard.isDown("pageup") then
        self.accum = self.accum + dt
        while self.accum >= self.rate do
            self.accum = self.accum - self.rate
            self.firstLine = FlxMath.bound(self.firstLine - 1, 1, math.max(1, #self.lines - self.maxLines + 1))
            self:reset()
        end
    elseif love.keyboard.isDown("pagedown") then
        self.accum = self.accum + dt
        while self.accum >= self.rate do
            self.accum = self.accum - self.rate
            self.firstLine = FlxMath.bound(self.firstLine + 1, 1, math.max(1, #self.lines - self.maxLines + 1))
            self:reset()
        end
    else
        self.accum = 0
    end
end

function ScriptConsole:print(msg)
    local _, wrap = font:getWrap(msg, self.__canvas:getWidth() - self.gap - 3)

    local index = table.indexOf(self.__messages, msg)
    if index ~= 0 then
        self.__messages[index] = self.__messages[index]
    else
        table.insert(self.__messages, msg)
        for i = 1, #wrap do
            self.lines[#self.lines + 1] = wrap[i]
        end

        if #self.lines > self.maxLines then
            self.firstLine = #self.lines - self.maxLines + 1
        end
    end
    self:reset()
end

function ScriptConsole:reset()
    love.graphics.setCanvas(self.__canvas)
    love.graphics.clear()
    love.graphics.push()
        love.graphics.translate(0, (self.__canvas:getHeight() - (font:getHeight() * self.maxLines)) - self.gap)
        love.graphics.setColor(0, 0, 0.75, 1)
        love.graphics.rectangle("fill", self.gap, 0, self.__canvas:getWidth() - (self.gap * 2), font:getHeight() * self.maxLines)

        for i = self.firstLine, math.min(#self.lines, self.firstLine + self.maxLines - 1) do
            if i > 0 then
                local msg = self.lines[i]
                local yPos = font:getHeight() * (i - self.firstLine)

                love.graphics.setColor(0, 0, 0, 0.5)
                love.graphics.print(msg, font, (self.gap + 3) + 1, yPos + 1)
                love.graphics.setColor(1, 1, 1, 1)
                love.graphics.print(msg, font, self.gap + 3, yPos)
            end
        end
    love.graphics.pop()
    love.graphics.setCanvas()
end

function ScriptConsole:draw()
    if not self.visible then return end
    love.graphics.push()
        love.graphics.setColor(1, 1, 1, 0.5)
        love.graphics.draw(self.__canvas)
    love.graphics.pop()
end

return ScriptConsole