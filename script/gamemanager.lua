local catFeeded = false
local catFood = false
local oma = {
    s = love.graphics.newImage("assets/groaßmutta.png"),
    getroffen = false,
    spoken = false,
    away = false,
    away2 = false,
    x = 0,
    y = 0,
}
local frau = {
    s = love.graphics.newImage("assets/Frau.png"),
    r = 0,
    spoken = false
}
local ocarina = false
local spawnUnicorn = false
unicorn = false
local sunflowerseeds = false
local photo = {
    show = false,
    shown = false,
    o = 0,
    s = love.graphics.newImage('assets/MarkufEInhorn.png')
}

local function chapter1()
    if Player.area == "Stairs" then
        Player.speed = 500
        if Player.x <= 300 then
            chapter = 2
            if level == 1 then level = 2 end
            Map:change('assets/maps/chapter2.lua')
            Player:spawnOnMap("Stairs")
        end
    else
        Player.speed = 800
    end

    if Player.area == "Bed" then
        Interact()
        if TextReady() then
            Textbox:output("", "You've just woken up.")
        end
    elseif Player.area == "Locker" then
        Interact()
        if TextReady() then
            Textbox:output("", "Its a Locker.")
            Textbox:ask("", "Do you want to change\nyour outfit?\nYes (Btn 1) No (Btn 2)", function()
                Textbox:output("", "You just have one outift.")
            end, function()
                Textbox:output("", "Ok")
            end)
        end
    end
end

local function chapter2()
    if Player.area == "Stairs" then
        Player.speed = 500
        if Player.x >= 1500 and Player.x <= 1700 then
            chapter = 1
            Map:change('assets/maps/chapter1.lua')
            Player:spawnOnMap("Stairs")
        elseif Player.x <= 1900 and Player.x >= 1700 then
            chapter = 3
            Map:change('assets/maps/chapter3.lua')
            Player:spawnOnMap("Stairs")
        end
    else
        Player.speed = 800
    end

    if Player.area == "Door" then
        Interact()
        if TextReady() then
            if catFeeded then
                if level == 3 then level = 4 end
                chapter = 4
                Map:change('assets/maps/chapter4.lua')
                Player:spawnOnMap("House")
                Music.bruder:stop()
                Music.hans:play()
            else
                Textbox:output("Mark", "Wait I need to feed\nthe cat!")
            end
        end
    elseif Player.area == "Cat" then
        Interact()
        if TextReady() then
            Music.katze:play()
            if catFeeded then
                Textbox:output("", "He's happy to see you")
            elseif catFood then
                Textbox:output("", "You give him the corn.",
                    function()
                        Player.image = love.graphics.newImage('assets/player/normal.png')
                    end)
                Textbox:output("", "He's happy now,\nbut probrably just\ngetting fatter")
                catFeeded = true
            else
                Textbox:output("", "It's Amadeus Big Chungus\nBernhard von\nHintertupfingen the 3. !")
                Textbox:output("", "He tells you the cat food\nis in the basement,\neven though he can't talk")
            end
        end
    end
end

local function chapter3()
    if Player.area == "Stairs" then
        Player.speed = 500
        if Player.x >= 1700 then
            chapter = 2
            Map:change('assets/maps/chapter2.lua')
            Player:spawnOnMap("Basement")
        end
    else
        Player.speed = 1000
    end

    if Player.area == "Shelf" then
        Interact()
        if TextReady() then
            Textbox:output("", "It's a shelf.")
            Textbox:output("", "There is cat food on the\ntop, but you are too small\nto reach it.")
        end
    elseif Player.area == "Dogbowl" then
        Interact()
        if TextReady() then
            Textbox:output("", "These are many dog bowls.")
            Textbox:output("", "Every one of them has\nthe same colour exept one.")
            Textbox:output("", "I'm sure this has a very\ndeep meaning.")
        end
    elseif Player.area == "Corn" then
        Interact()
        if TextReady() then
            if catFood then
                Textbox:output("", "It's still corn")
            else
                Textbox:output("", "This a box of hotcorn.")
                Textbox:output("", "It will work as cat food.\nYou take it",
                    function()
                        Player.image = love.graphics.newImage('assets/player/corn.png'); level = 3
                    end)
                catFood = true
            end
        end
    end
end

local function chapter4()
    if Player.y >= 3810 then
        chapter = 5
        if level == 5 then level = 6 end
        Map:change('assets/maps/chapter5.lua')
        Player:spawnOnMap("Woods")
    end

    if Player.area == "House" then
        Interact()
        if TextReady() then
            chapter = 2
            Map:change('assets/maps/chapter2.lua')
            Player:spawnOnMap("Door")
            Music.hans:stop()
            Music.bruder:play()
        end
    elseif Player.area == "Picnic" then
        Interact()
        if TextReady() then
            Textbox:output("", "That is definitely\na picnic blanket")
        end
    elseif Player.area == "Sunflowerseeds" then
        Interact()
        if TextReady() then
            if sunflowerseeds then
                Textbox:output("", "You already have some!")
                Textbox:output("", "You can't just take all!")
                Textbox:output("", "What if someone else wants\nsome sunflowerseeds?")
            else
                Textbox:output("", "No...")
                Textbox:output("", "It cant be...")
                Textbox:output("", "Are these...\nSUNFLOWERSEEDS!?")
                Textbox:output("", "You take some with you.")
                Textbox:output("", "They are practically\nif you are hungry\nor something")
                sunflowerseeds = true
            end
        end
    end

    if Player.x >= 3500 and not oma.getroffen then
        oma.getroffen = true
        Player.canMove = false
        oma.x = Player.x + 140
        oma.y = Player.y - 800
    elseif oma.getroffen and not oma.spoken then
        if oma.y <= Player.y - 250 then
            oma.y = oma.y + 1
        else
            oma.spoken = true
            Textbox:output("Groaßmutta", "Excuse me, Buab", function() Player.angle = 7.55 * math.pi end)
            Textbox:ask("Groaßmutta", "Do you know Hennings?\nOf Course (Btn 1)\nNah (Btn 2)",
                function()
                    Textbox:output("Groaßmutta", "Could you order him nice\ngreetings from\nGroaßmutta, please?");
                    Textbox:ask("", "Sure (Btn 1)\nNah go away\nold Lady (Btn 2)", function()
                        Textbox:output("Groaßmutta", "Great thanks sweetie!", function() oma.away = true end)
                    end, function()
                        Textbox:output("Groaßmutta", "That's exactly what\nI do now\nyou ###### ######",
                            function() oma.away = true end)
                    end)
                end,
                function()
                    Textbox:output("Groaßmutta", "Ok but if you see him,")
                    Textbox:output("Groaßmutta", "could you order him nice\ngreetings from\nGroaßmutta, please?")
                    Textbox:ask("", "Sure (Btn 1)\nNah go away\nold Lady (Btn 2)", function()
                        Textbox:output("Groaßmutta", "Great thanks sweetie!", function() oma.away = true end)
                    end, function()
                        Textbox:output("Groaßmutta", "That's exactly what\nI do now\nyou ###### ######",
                            function() oma.away = true end)
                    end)
                end)
        end
    elseif oma.getroffen and oma.spoken and oma.away and not oma.away2 then
        if oma.y <= Player.y + 700 then
            oma.y = oma.y + 1
            Player.canMove = false
        else
            Player.canMove = true
            oma.away2 = true
            if level == 4 then level = 5 end
        end
    end
end

local function chapter4draw()
    if oma.getroffen then
        if not oma.away2 then
            love.graphics.draw(oma.s, oma.x, oma.y, 2.55 * math.pi, 0.5, 0.5)
        end
    end
end

local function chapter5()
    if Player.y >= 6850 then
        Map:change('assets/maps/chapter7.lua')
        Player:spawnOnMap("Town")
        chapter = 7
    elseif Player.y <= 100 then
        chapter = 4
        Map:change('assets/maps/chapter4.lua')
        Player:spawnOnMap("Town")
    end

    if Player.area == "Shop" then
        Interact()
        if TextReady() then
            if frau.spoken or ocarina then
                chapter = 6
                Map:change('assets/maps/chapter6.lua')
                Player:spawnOnMap("Door")
                Music.hans:stop()
                Music.bruder:play()
            else
                Textbox:output("", "On the door is written,\nthat the shop opens\nat 10 o' clock")
            end
        end
    elseif Player.area == "House" then
        Interact()
        if TextReady() then
            Textbox:output("", "It's locked")
        end
    elseif Player.area == "Fountain" then
        Interact()
        if TextReady() then
            Textbox:output("", "It's a fountain")
            Textbox:ask("", "Do you want to swim in it?\n\nYes (btn 1) No (btn 2)", function()
                Textbox:output("", "You forgot you swimming\ntrunks")
            end, function()
                Textbox:output("", "Ok")
            end)
        end
    elseif Player.area == "Frau" then
        Interact()
        if TextReady() then
            if not frau.spoken and not ocarina then
                Textbox:ask("Dörte", "Do you want to cross\nthe rainbow?\nYes (btn 1) No (btn 2)",
                    function()
                        Textbox:output("Dörte", "Then you need an unicorn")
                        Textbox:output("Dörte", "Or a twocorn would\nwork well too.")
                        Textbox:output("Mark", "And how do I get one?")
                        Textbox:output("Dörte", "You need an ocarina\nto summon it.")
                        Textbox:output("Mark", "And how do I get one?")
                        Textbox:output("Dörte", "There is one on sale\nin the shop\nright now.", function() level = 7 end)
                        frau.spoken = true
                    end, function()
                        Textbox:output("Dörte", "Oh ok")
                    end
                )
            elseif not ocarina then
                Textbox:output("Dörte", "You need an ocarina.")
            elseif not frau.spoken and ocarina and not unicorn then
                Textbox:output("Mark", "What do I need to do now?")
                Textbox:output("Dörte", "You must press SHIFT")
            else
                Textbox:output("Dörte", "Great you made it.\nGood luck on whatever\nyou were doing!")
            end
        end
    end

    if ocarina and not spawnUnicorn and not unicorn and (love.keyboard.isDown("lshift") or love.keyboard.isDown("rshift")) then
        spawnUnicorn = true
        Player.angle = 0
        Player.legs.unicorn = true
        Player.legs.angle = 0
        Player.canMove = false
        Player.legs.x = Player.x - 1000
    end

    if spawnUnicorn then
        Player.canMove = false
        if Player.legs.x <= Player.x then
            Player.legs.x = Player.legs.x + 5
        else
            Music.einhorn:play()
            local ox, oy = Player.x, Player.y
            Player.legs.x = Player.x
            unicorn = true
            spawnUnicorn = false
            Player.canMove = true
            world:destroy()
            world = nil
            world = Wf.newWorld(0, 0)
            world:addCollisionClass("Wall")
            world:addCollisionClass("Area")
            world:addCollisionClass("Player", { ignores = { "Area" } })
            Map:spawnColliders()
            Player:spawn(ox, oy)
            level = 9
        end
    end

    frau.r = math.atan2(Player.y - 5288, Player.x - 2650)
end

local function chapter5draw()
    if chapter == 5 then
        ox = frau.s:getWidth() / 2
        oy = frau.s:getHeight() / 2
        love.graphics.draw(frau.s, 2650, 5288, frau.r, 0.5, 0.5, ox, oy)
    end
end

local function chapter6()
    if Player.area == "Shopkeeper" then
        Interact()
        Cam:lookAt(Player.x, Player.y - 250)
        if TextReady() then
            if ocarina then
                Textbox:output("Shopkeeper", "I have nothing to sell")
            else
                Textbox:output("Shopkeeper", "What do you want?")
                Textbox:ask("", "Can I have an ocarina?\n (Btn 1) / Gimme that\nocarina fat man (Btn 2)", function()
                    Textbox:output("Shopkeeper", "Sure, but what do I get?")
                    Textbox:output("Mark", "I don't have much.")
                    Textbox:output("Shopkeeper", "Bro you must have\nsomething. Gimme your\nshirt or something")
                    Textbox:output("Mark", "Ok")
                    Textbox:output("", "You lost your shirt and\ngot an ocarina",
                        function()
                            Player.image = love.graphics.newImage('assets/player/ocarina.png'); ocarina = true; level = 8; frau.spoken = false
                        end)
                end, function()
                    Textbox:output("Shopkeeper", "Get your ass out of\nmy shop!!!")
                end)
            end
        end
    elseif Player.area == "Door" then
        chapter = 5
        Map:change('assets/maps/chapter5.lua')
        Player:spawnOnMap("Shop")
        Music.bruder:stop()
        Music.hans:play()
    end
end

function chapter7draw()
    if chapter == 7 then
        if Player.y <= -100 then
            chapter = 5
            Map:change('assets/maps/chapter5.lua')
            Player:spawnOnMap("Rainbow")
        end

        if Player.y >= 6000 and not photo.shown then
            if not waited then
                love.timer.sleep(4.0)
                waited = true
            end
            Player.canMove = false
            if photo.o < 1 and not photo.show then
                photo.o = photo.o + 0.005
            elseif not photo.show then
                Music.kohler:play()
                love.timer.sleep(3.0)
                photo.show = true
            elseif photo.o > 0 then
                photo.o = photo.o - 0.005
            else
                photo.shown = true
                Player.canMove = true
                level = 10
            end

            love.graphics.setColor(1, 1, 1, photo.o)
            love.graphics.draw(photo.s, 0, 0)
            love.graphics.setColor(1, 1, 1, 1)
        elseif Player.y >= 10790 then
            Player.canMove = false
            level = 11
            Textbox:output("Groaßmutta", "Not so fast, Buab", function()
                state = "end"; Music.hans:stop(); Music.theo:play()
            end)
        end
    end
end

function checkArea()
    if chapter == 1 then
        chapter1()
    elseif chapter == 2 then
        chapter2()
    elseif chapter == 3 then
        chapter3()
    elseif chapter == 4 then
        chapter4()
    elseif chapter == 5 then
        chapter5()
    elseif chapter == 6 then
        chapter6()
    end
end

function endState()
    if TextReady() then
        love.quit()
    end
end

intro = 0
introImg = nil
function IntroState()
    if TextReady() then
        if intro == 0 then
            introImg = love.graphics.newImage('assets/Traum1.png')
            intro = 1
        elseif intro == 1 then
            introImg = love.graphics.newImage('assets/Traum2.png')
            intro = 2
        elseif intro == 2 then
            introImg = love.graphics.newImage('assets/Traum3.png')
            intro = 3
        elseif intro == 3 then
            state = "ingame"
            Music.bruder:play()
        end
    end
end

function drawArea()
    chapter4draw()
    chapter5draw()
end
