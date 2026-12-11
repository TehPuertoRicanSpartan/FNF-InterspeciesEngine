---@diagnostic disable: lowercase-global
local FlxG = require "interspecies-flixel.FlxG"

function create()
    print("being created...")
end

function createPost()
    print("hello, world! i'm created!")
    print(love.math.random(1, 100))
    print("game size: " .. FlxG.width .. "x" .. FlxG.height)
    print("ps1 graphics, pixel art, retro visuals to invoke a feeling of nostalgia. unconventional game design; it's something conventional that's twisted around into an abstract idea of a video game. it doesn't feel like something that exists, but because it doesn't exist means that it does exist. these games do not have a specific type or genre, they just have a style that encapsulates the entire collection. for a lack of a better name, i've opted to call them TRANS GAMES.")
end

function updatePost()
    if love.keyboard.isDown("lshift") then
        FlxG.switchState((modrequire "states.ScriptedState")())
    end
end