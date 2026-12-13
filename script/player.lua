local player = {}
player.image = love.graphics.newImage("assets/player/normal.png")
player.legs = {}
player.legs.sprite = love.graphics.newImage("assets/player/beine.png")
player.legs.u = love.graphics.newImage("assets/Einhörnchen.png")
player.legs.unicorn = false

function player:spawn(x, y)
    player.x = x
    player.y = y
    player.angle = 0
    player.speed = 800
    player.canMove = true
    player.area = ""
    player.collider = world:newCircleCollider(400, 250, 50)
    player.collider:setCollisionClass("Player")
    player.collider:setPosition(x, y)
    player.legs.x = 0
    player.legs.y = 0
    player.legs.angle = 0
    player.legs.grid = Anim8.newGrid(500, 333, player.legs.sprite:getWidth(), player.legs.sprite:getHeight())
    player.legs.idle = Anim8.newAnimation(player.legs.grid(7, 1), 10)
    player.legs.walk = Anim8.newAnimation(player.legs.grid('7-4', 1, '5-6', 1, 7, 1, '3-1', 1, '2-3', 1), 0.05)
    player.legs.anim = player.legs.idle
end

function player:move(dt)
    if player.canMove then
        --- Move the collider ---

        local vx, vy = 0, 0

        if love.keyboard.isDown("d") then
            vx = vx + 1
        end
        if love.keyboard.isDown("a") then
            vx = vx - 1
        end
        if love.keyboard.isDown("s") then
            vy = vx + 1
        end
        if love.keyboard.isDown("w") then
            vy = vx - 1
        end

        -- normalize
        local length = math.sqrt(vx * vx + vy * vy)

        if length > 0 then
            vx = (vx / length) * player.speed
            vy = (vy / length) * player.speed
        end

        if player.collider.setLinearVelocity then
            player.collider:setLinearVelocity(vx, vy)
        end

        --- Set position to collider positon ---

        world:update(dt)

        player.x = player.collider:getX()
        player.y = player.collider:getY()

        --- Rotate Player to mouse ---

        local mouseX, mouseY = Cam:mousePosition()
        player.angle = math.atan2(mouseY - player.y, mouseX - player.x)

        --- Animate Legs ---

        self.legs.x = self.x
        self.legs.y = self.y

        if length > 0 then
            player.legs.anim = player.legs.walk
            player.legs.angle = math.atan2(vy, vx)
        else
            player.legs.anim = player.legs.idle
        end
    else
        player.legs.anim = player.legs.idle
    end

    player.legs.anim:update(dt)

    player:checkArea()
end

function player:checkArea()
    if self.collider:enter("Area") then
        local data = self.collider:getEnterCollisionData("Area")
        local area = data.collider:getObject()
        if area and area.name then
            self.area = area.name
        end
    end

    if self.collider:exit("Area") then
        self.area = ""
        NotInteract()
    end
end

function player:draw()
    if not self.legs.unicorn then
        local ox = self.legs.sprite:getWidth() / 14
        local oy = self.legs.sprite:getHeight() / 2

        self.legs.anim:draw(self.legs.sprite, self.legs.x, self.legs.y, self.legs.angle, 0.5, 0.5, ox, oy)
    else
        local ox = self.legs.u:getWidth() / 2
        local oy = self.legs.u:getHeight() / 2

        love.graphics.draw(self.legs.u, self.legs.x, self.legs.y, self.legs.angle, 0.5, 0.5, ox, oy)
    end

    ox = self.image:getWidth() / 2
    oy = self.image:getHeight() / 2
    love.graphics.draw(self.image, self.x, self.y, self.angle, 0.5, 0.5, ox, oy)
end

function player:spawnOnMap(pointName)
    if Map.map.layers["Player"] then
        for _, point in pairs(Map.map.layers["Player"].objects) do
            if point.name == pointName then
                player.collider:setPosition(point.x, point.y)
                break
            end
        end
    else
        player.collider:setPosition(0, 0)
    end
end

return player
