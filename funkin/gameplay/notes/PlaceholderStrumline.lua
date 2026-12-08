-- todo: once FlxSprite and FlxCamera is implemented, remove this and reimplement the strums

local FlxG = require "interspecies-flixel.FlxG"

---@class FunkinPlaceholderStrumline : class
local PlaceholderStrumline = class("PlaceholderStrumline")

---@param song any
---@param pos string
function PlaceholderStrumline:init(song, pos)
    self.mustHit = true
    self.spacing = 112
    self.songPosition = 0
    self.hitHindow = 500
    self.misses = 0
    self.theMultiplierIDontKnowTheNameOfRhythmically = 0.45

    self.x = 0
    self.y = 50

    self.scrollSpeed = 1
    self.notes = {}

    self.pressKeys = {
        "left",
        "down",
        "up",
        "right",
    }

    self.keys = {
        [self.pressKeys[1]]    = self.pressKeys[1],
        [self.pressKeys[2]]    = self.pressKeys[2],
        [self.pressKeys[3]]    = self.pressKeys[3],
        [self.pressKeys[4]]    = self.pressKeys[4],

        ["a"]                  = self.pressKeys[1],
        ["s"]                  = self.pressKeys[2],
        ["w"]                  = self.pressKeys[3],
        ["d"]                  = self.pressKeys[4],
    }

    self.down = {
        [self.pressKeys[1]]    = false,
        [self.pressKeys[2]]    = false,
        [self.pressKeys[3]]    = false,
        [self.pressKeys[4]]    = false,
    }

    self.pressed = {
        [self.pressKeys[1]]    = false,
        [self.pressKeys[2]]    = false,
        [self.pressKeys[3]]    = false,
        [self.pressKeys[4]]    = false,
    }

    self.released = {
        [self.pressKeys[1]]    = false,
        [self.pressKeys[2]]    = false,
        [self.pressKeys[3]]    = false,
        [self.pressKeys[4]]    = false,
    }

    self.holdingNotes = {}
    self.removeHoldingNotes = {}

    self.missedNotes = {}

    self:load(song, pos)
end

---@param data any
---@param pos string
function PlaceholderStrumline:load(data, pos)
    local chart = data.chart

    local speed = chart.speed
    self.scrollSpeed = speed

    local notes = chart.notes
    local characterNotes = notes[pos]
    self.notes = characterNotes
end

function PlaceholderStrumline:updateDown()
    for key, pressKey in pairs(self.keys) do
        local down = love.keyboard.isDown(key)
        if down then
            self.down[pressKey] = down
        end
    end
end

function PlaceholderStrumline:updatePressed()
    for key, pressKey in pairs(self.keys) do
        local pressed = love.keyboard.isPressed(key)
        if pressed then
            self.pressed[pressKey] = pressed
        end
    end
end

function PlaceholderStrumline:updateReleased()
    for key, releaseKey in pairs(self.keys) do
        local released = love.keyboard.isReleased(key)
        if released then
            self.released[releaseKey] = released
        end
    end
end

function PlaceholderStrumline:miss()
    self.misses = self.misses + 1
end

---@param key string
function PlaceholderStrumline:missPress(key)
    self:miss()
end

function PlaceholderStrumline:missNote(note)
    self:miss()
end

function PlaceholderStrumline:tryPressNoteAtLine(lane)
    local closestNote
    local closestTime = math.huge

    local position = self.songPosition
    local hitWindow = self.hitHindow

    for _, note in pairs(self.notes) do
        if note.lane ~= lane then goto continue end

        local pressed = note.pressed
        if pressed then goto continue end

        local mustHit = note.mustHit
        if mustHit ~= nil and mustHit ~= self.mustHit then goto continue end

        local time = note.time
        if time < position - hitWindow then goto continue end
        if time > position + hitWindow then goto continue end
        if time > closestTime then goto continue end

        closestNote = note
        closestTime = time

        ::continue::
    end

    return closestNote
end

function PlaceholderStrumline:press()
    for key, pressed in pairs(self.pressed) do
        if not pressed then goto continue end

        local lane = table.indexOf(self.pressKeys, key)
        local note = self:tryPressNoteAtLine(lane)

        if not note then
            self:missPress(key)
        else
            note.pressed = true

            local length = note.length
            if length and length ~= 0 then
                table.insert(self.holdingNotes, note)
            end
        end

        ::continue::
    end
end

function PlaceholderStrumline:release()
    for key, released in pairs(self.released) do
        if not released then goto continue end

        local lane = table.indexOf(self.pressKeys, key)

        local holdingNotes = self.holdingNotes
        local position = self.songPosition
        local hitWindow = self.hitHindow

        local removeNotes = self.removeHoldingNotes
        for _, note in pairs(holdingNotes) do
            if note.lane ~= lane then goto skipnote end

            local pressed = note.pressed
            if not pressed then goto skipnote end

            local length = note.length
            if not length or length == 0 then
                table.insert(removeNotes, note)
                goto skipnote
            end

            local time = note.time
            local target = time + length

            local hit = false
            if target <= position + hitWindow then hit = true end

            table.insert(removeNotes, note)

            if hit then
                -- bleh
            else
                note.length = 0
                self:missNote()
            end

            ::skipnote::
        end

        ::continue::
    end
end

function PlaceholderStrumline:processInput()
    self:press()
    self:release()
end

function PlaceholderStrumline:processMissedNotes()
    for _, note in pairs(self.notes) do
        local pressed = note.pressed
        if pressed then goto continue end

        local time = note.time
        local missedNote = self.missedNotes[time]
        if missedNote then goto continue end

        local position = self.songPosition
        local hitWindow = self.hitHindow

        if time > position - hitWindow then goto continue end

        self.missedNotes[time] = note
        self:missNote(note)

        ::continue::
    end
end

function PlaceholderStrumline:clearDown()
    for key, _ in pairs(self.down) do
        self.down[key] = false
    end
end

function PlaceholderStrumline:clearPressed()
    for key, _ in pairs(self.pressed) do
        self.pressed[key] = false
    end
end

function PlaceholderStrumline:clearReleased()
    for key, _ in pairs(self.released) do
        self.released[key] = false
    end
end

function PlaceholderStrumline:clearHoldingNotes()
    local holdingNotes = self.holdingNotes
    local removeHoldingNotes = self.removeHoldingNotes
    for _, note in pairs(removeHoldingNotes) do
        local i = table.indexOf(holdingNotes, note)
        table.remove(holdingNotes, i)
    end
end

function PlaceholderStrumline:update(dt)
    self:clearDown()
    self:clearPressed()
    self:clearReleased()

    self:updateDown()
    self:updatePressed()
    self:updateReleased()

    self:processInput()
    self:clearHoldingNotes()

    self:processMissedNotes()
end

function PlaceholderStrumline:drawStrum()
    for i = 0, 3 do
        local keyIndex = i + 1
        local key = self.pressKeys[keyIndex]
        local pressed = self.down[key]

        local mode = "line"
        if pressed then
            mode = "fill"
        end

        local x = self.x + (i * self.spacing)
        local y = self.y

        local w = 96
        local h = 96

        love.graphics.rectangle(mode, x, y, w, h)
    end
end

---@param note any
---@param nY number
function PlaceholderStrumline:drawHoldNote(note, nY)
    local length = note.length
    if length <= 0 then return end

    local lane = note.lane - 1
    local length = length * (self.theMultiplierIDontKnowTheNameOfRhythmically * self.scrollSpeed)
    love.graphics.setColor(1, 1, 1, 0.5)

    local x = self.x + (lane * self.spacing)
    local y = math.max(0, self.y + nY)

    local pressed = note.pressed
    if pressed then
        y = self.y + math.max(0, nY)
    end

    local w = 96
    local h = (nY >= 0 and length or math.max(0, nY + length))
    
    love.graphics.rectangle("fill", x, y, w, h)
end

---@param note any
---@param nY number
function PlaceholderStrumline:drawTapNote(note, nY)
    local pressed = note.pressed
    if pressed and nY <= 0 then return end

    local lane = note.lane - 1

    local x = self.x + (lane * self.spacing)
    local y = self.y + nY

    local w = 96
    local h = 96

    love.graphics.rectangle("fill", x, y, w, h)
end

function PlaceholderStrumline:drawNote(note)
    love.graphics.setColor(1, 1, 1, 1)
    
    local time = note.time
    local y = (time - self.songPosition) * (self.theMultiplierIDontKnowTheNameOfRhythmically * self.scrollSpeed)
    if y < FlxG.height then
        self:drawHoldNote(note, y)
        self:drawTapNote(note, y)
    end
end

function PlaceholderStrumline:drawNotes()
    for _, note in pairs(self.notes) do
        self:drawNote(note)
    end
end

function PlaceholderStrumline:draw()
    self:drawStrum()
    self:drawNotes()
end

return PlaceholderStrumline