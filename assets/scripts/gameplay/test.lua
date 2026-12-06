local FlxG = require "interspecies-flixel.FlxG"

function create()
    print("being created...")
end

function createPost()
    print("hello, world! i'm created!")
    print(love.math.random(1, 100))
    print("game size: " .. FlxG.width .. "x" .. FlxG.height)
end

function updatePost()
    if love.keyboard.isDown("lshift") then
        FlxG.switchState((modrequire "states.ScriptedState")())
    end
end