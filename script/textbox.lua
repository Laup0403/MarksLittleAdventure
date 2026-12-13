local utf8 = require("utf8")
local textbox = {}
textbox.visible = false
textbox.sprite = love.graphics.newImage('assets/ui/textbox.png')
textbox.text = {}
textbox.choice = {}

local textSpeed = 0.03
local readState = "ready"
local inputBuffer = 0
local bufferTime = 0.3

function textbox:output(newname, newtext, afterCall)
    textbox.visible = true
    table.insert(textbox.text, { n = newname, t = newtext, c = false, after = afterCall, index = 0, timer = 0 })
end

function textbox:ask(newname, newtext, ifYes, ifNo)
    textbox.visible = true
    table.insert(textbox.text, { n = newname, t = newtext, c = true, yes = ifYes, no = ifNo, index = 0, timer = 0 })
end

function textbox:draw()
    if textbox.visible and textbox.text[1] ~= nil then
        local text = textbox.text[1]
        Player.canMove = false

        if text.n and text.t then
            love.graphics.setColor(1, 1, 1)
            love.graphics.draw(textbox.sprite)

            love.graphics.setColor(0, 0, 0)
            if text.n ~= "" then
                love.graphics.print(">" .. text.n, 310, 430, 0, 2, 2)
            end

            local visibleText = text.t
            if text.index <= 0 then
                visibleText = ""
            else
                local totalChars = utf8.len(text.t) or #text.t
                if text.index < totalChars then
                    local nextOffset = utf8.offset(text.t, text.index + 1)
                    if nextOffset then
                        visibleText = string.sub(text.t, 1, nextOffset - 1)
                    end
                end
            end
            love.graphics.print(visibleText, 300, 460, 0, 4, 4)

            love.graphics.setColor(1, 1, 1)
        end

        if readState == "ready" then
        end
    end
end

function textbox:input(btn)
    if not textbox.visible or textbox.text[1] == nil or inputBuffer > 0 then
        return
    elseif textbox.visible then
        local text = textbox.text[1]

        if readState == "reading" then
            if btn1Clicked then
                text.index = #text.t
                readState = "ready"
                inputBuffer = bufferTime
            end
        elseif readState == "ready" then
            -- Choice
            if text.c == true then
                if btn == 2 then
                    text.no()
                elseif btn1Clicked then
                    text.yes()
                else
                    return
                end
            end

            if text.c ~= true then
                if not btn1Clicked then
                    return
                end
                btn1Clicked = false
                inputBuffer = bufferTime
                if text.after then text.after() end
            end

            table.remove(textbox.text, 1)

            if #textbox.text == 0 then
                textbox.visible = false
                Player.canMove = true
            end
        end
    end
end

function textbox:update(dt)
    if not textbox.visible or textbox.text[1] == nil then
        return
    end

    local text = textbox.text[1]

    if text.index < #text.t then
        readState = "reading"
        text.timer = text.timer + dt

        if text.timer >= textSpeed then
            text.timer = 0
            text.index = text.index + 1

            local byteStart = utf8.offset(text.t, text.index) or 1
            local byteEnd = utf8.offset(text.t, text.index + 1)

            local c = byteEnd and string.sub(text.t, byteStart, byteEnd - 1) or string.sub(text.t, byteStart)

            if c == "," then
                text.timer = -0.1
            elseif c == "." or c == "?" or c == "!" then
                text.timer = -0.3
            end
        end
    else
        readState = "ready"
    end

    if inputBuffer > 0 then
        inputBuffer = inputBuffer - dt
    end
end

return textbox
