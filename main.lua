require 'script.helper'
require 'script.gamemanager'

function love.load()
    Push = require 'lib.push'
    Camera = require 'lib.camera'
    Wf = require 'lib.windfield'
    Player = require 'script.player'
    Map = require 'script.map'
    Textbox = require 'script.textbox'
    Anim8 = require 'lib.anim8'
    Music = require 'script.music'

    setupGraphic()

    state = "intro"

    Cam = Camera()

    Map:change('assets/maps/chapter1.lua')
    Map:spawnColliders()
    chapter = 1

    Player:spawnOnMap("Bed")
end

function love.update(dt)
    if state == "intro" then
        IntroState()
    elseif state == "ingame" then
        Player:move(dt)

        Cam:lookAt(Player.x, Player.y)

        checkArea()

        Textbox:update(dt)
    elseif state == "end" then
        endState()
    end

    if interact then
        love.mouse.setCursor(cursorInteract)
    else
        love.mouse.setCursor(cursor)
    end

    btn1Clicked = false
end

function love.draw()
    Push:start()

    if state == "intro" then
        love.graphics.setColor(1, 1, 1)
        love.graphics.rectangle("fill", 0, 0, 1280, 720)
        if introImg then love.graphics.draw(introImg, 0, 0) end
    elseif state == "ingame" then
        Cam:attach()

        Map:draw()

        Player:draw()

        drawArea()

        Cam:detach()

        Textbox:draw()

        chapter7draw()

        love.graphics.setColor(0, 0, 0)

        drawLevel()
    elseif state == "end" then
        love.graphics.setColor(0, 0, 0)
        love.graphics.rectangle("fill", 0, 0, 1280, 720)
        love.graphics.setColor(1, 1, 1)
        love.graphics.rectangle("line", 0, 0, 1280, 720)
        love.graphics.print("The End?", (1280 / 2) - (font:getWidth("The End?") * 4),
            (720 / 2) - (font:getHeight("The End?") * 4), 0, 8, 8)
        love.graphics.print("(Sorry I didn't have enough time to make a good ending)",
            (1280 / 2) - (font:getWidth("(Sorry I didn't have enough time to make a good ending)") * 1), 600, 0, 2, 2)
    end

    love.graphics.setColor(1, 1, 1)
    Push:finish()
end

function love.mousereleased(_, _, btn)
    if btn == 1 then
        btn1Clicked = true
    end

    Textbox:input(btn)
end

function love.resize(w, h)
    Push:resize(w, h)
end
