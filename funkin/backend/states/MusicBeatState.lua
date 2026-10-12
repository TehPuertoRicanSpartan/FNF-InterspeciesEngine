local FlxState = require "interspecies-flixel.FlxState"
local Conductor = require "funkin.backend.conductor"

---@class FunkinMusicBeatState : FlxState
local MusicBeatState = FlxState:extend()

function MusicBeatState:init()
    ---@type FunkinConductor
    self.conductor = Conductor()
    self.curDecStep = 0
    self.curStep = 0
    self.curDecBeat = 0
    self.curBeat = 0
    self.curDecSection = 0
    self.curSection = 0
end

function MusicBeatState:update(dt)
    local oldStep = self.curStep
    local oldBeat = self.curBeat
    local oldSection = self.curSection

    if self.conductor.currentChange.bpm > 0 then
        self.conductor.bpm = self.conductor.currentChange.bpm
    end
    if self.conductor.currentChange.sig ~= nil then
        self.conductor.timeSignature = self.conductor.currentChange.timeSignature
    end

    -- Conductor's set_bpm and set_timeSignature doesn't work for some reason
    self.conductor:updateValues()

    self:updateStep()
    self:updateBeat()
    self:updateSection()

    if oldStep < self.curStep then self:stepHit() end
    if oldBeat < self.curBeat then self:beatHit() end
    if oldSection < self.curSection then self:sectionHit() end

    MusicBeatState.super.update(self, dt)
end

local floor = math.floor
function MusicBeatState:updateSection()
    self.curDecSection = ((self.conductor.currentChange.stepTime / 4) / self.conductor.timeSignature[1]) + ((self.conductor.songPosition - self.conductor.currentChange.songTime) / self.conductor.sectionLength)
    self.curSection = floor(self.curDecSection)
end

function MusicBeatState:updateBeat()
    self.curDecBeat = (self.conductor.currentChange.stepTime / 4) + ((self.conductor.songPosition - self.conductor.currentChange.songTime) / self.conductor.crochet)
    self.curBeat = floor(self.curDecBeat)
end

function MusicBeatState:updateStep()
    self.curDecStep = self.conductor.currentChange.stepTime + ((self.conductor.songPosition - self.conductor.currentChange.songTime) / self.conductor.stepCrochet)
    self.curStep = floor(self.curDecStep)
end

function MusicBeatState:stepHit() end
function MusicBeatState:beatHit() end
function MusicBeatState:sectionHit() end

return MusicBeatState