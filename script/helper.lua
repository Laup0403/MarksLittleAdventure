function setupGraphic()
    -- Resolution with Push
    local gw, gh = 1280, 720
    local ww, wh = love.window.getDesktopDimensions()

    Push:setupScreen(gw, gh, ww, wh, {
        fullscreen = false,
        resizable = true,
        pixelperfect = false
    })
    Push:setBorderColor { 0, 0, 0 }

    -- Cursor
    cursor = love.mouse.newCursor("assets/ui/cursor.png", 50, 50)
    cursorInteract = love.mouse.newCursor("assets/ui/cursorInteract.png", 50, 50)
    interact = false
    btn1Clicked = false

    -- Font
    font = love.graphics.newFont('assets/ui/KiwiSoda.ttf', 16)
    font:setFilter("nearest", "nearest")
    font:setLineHeight(1)
    love.graphics.setFont(font)

    -- load level
    levelBg = love.graphics.newImage('assets/ui/level.png')
    level = 1
end

function drawLevel()
    love.graphics.setColor(1, 1, 1)

    love.graphics.draw(levelBg)

    love.graphics.setColor(0, 0, 0)

    local text = level .. "/10"

    love.graphics.print(text, 1260 - (font:getWidth(text) * 4), 15, 0, 4, 4)

    love.graphics.setColor(1, 1, 1)
end

--- Handle Interaction ---
function Interact()
    interact = true
end

function NotInteract()
    interact = false
end

function TextReady()
    return btn1Clicked and (not Textbox.text[1])
end
