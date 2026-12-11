-- this is NOT the unused chart converter from ludum dare, it's actually being used for parsing legacy and codename charts into the engine's new charting format
-- 👍

local requireFormat = function(f) return require("funkin.backend.chartparser.formats." .. f) end
local json = require "lib.json"

---@type FunkinChartParserLegacy
local Legacy = requireFormat("Legacy")

---@type FunkinChartParserCodename
local Codename = requireFormat("Codename")

---@class FunkinChartParser
local ChartParser = {}

---@param chartData table
function ChartParser._parseInterspeciesChart(chartData)
    return chartData
end

---@param chartData table
---@param song string
---@param difficulty string
function ChartParser._parseCodenameChart(chartData, song, difficulty)
    local meta = json.decode(love.filesystem.read(Paths.getPath("songs/" .. song .. "/data/meta.json", "file")))
    return Codename.parse(chartData, meta)
end

---@param chartData table
---@param song string
---@param difficulty string
function ChartParser._parseLegacyChart(chartData, song, difficulty)
    local eventString = love.filesystem.read(Paths.getPath("songs/" .. song .. "/data/events.json", "file"))
    local eventData = eventString and json.decode(eventString) or chartData

    return Legacy.parse(chartData, eventData)
end

---@param song string
---@param difficulty string
---@return table|nil
function ChartParser.parseSong(song, difficulty)
    local chartString = love.filesystem.read(Paths.getPath("songs/" .. song .. "/data/" .. difficulty .. ".json", "file"))
    local chartData = json.decode(chartString)

    local charts = {
        ["interspeciesFormat"] = ChartParser._parseInterspeciesChart,
        ["codenameChart"] = ChartParser._parseCodenameChart,
    }

    -- Look for parsers and parse if found
    for chartName, chartFunc in pairs(charts) do
        if chartData[chartName] then
            return chartFunc(chartData, song, difficulty) -- passing 'difficulty' here is intentional, maybe for future parsers
        end
    end

    -- If not, try parsing legacy chart
    return ChartParser._parseLegacyChart(chartData, song, difficulty)
end

return ChartParser