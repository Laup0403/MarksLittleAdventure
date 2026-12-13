local sti = require 'lib.sti'
local map = {}

function map:change(file)
    map.map = sti(file)
    if world then
        world:destroy()
        world = nil
    end
    world = Wf.newWorld(0, 0)
    world:addCollisionClass("Wall")
    world:addCollisionClass("Area")
    world:addCollisionClass("Player", { ignores = { "Area" } })
    map:spawnColliders()
    Player:spawn(0, 0)
end

function map:draw()
    for _, layer in ipairs(self.map.layers) do
        if layer.type ~= "objectgroup" then
            self.map:drawLayer(self.map.layers[layer.name])
        end
    end
end

function map:spawnColliders()
    walls = {}
    if map.map.layers["Colliders"] then
        for i, obj in pairs(map.map.layers["Colliders"].objects) do
            local wall = world:newRectangleCollider(obj.x, obj.y, obj.width, obj.height)
            wall:setType('static')
            wall:setCollisionClass("Wall")
            table.insert(walls, wall)
        end
    end
    if not unicorn and map.map.layers["Rainbow"] then
        for i, obj in pairs(map.map.layers["Rainbow"].objects) do
            local wall = world:newRectangleCollider(obj.x, obj.y, obj.width, obj.height)
            wall:setType('static')
            wall:setCollisionClass("Wall")
            table.insert(walls, wall)
        end
    end
    if map.map.layers["Areas"] then
        for i, obj in pairs(map.map.layers["Areas"].objects) do
            if obj.x and obj.y and obj.width and obj.height and obj.name then
                local area = world:newRectangleCollider(obj.x, obj.y, obj.width, obj.height)
                area:setType('static')
                area:setCollisionClass("Area")
                area:setObject({ name = obj.name })
                table.insert(walls, area)
            end
        end
    end
end

function map:clear(list)
    if not list then
        return
    end

    for i = #list, 1, -1 do
        local col = list[i]
        if col and col.destroy then
            col:destroy()
        end
        list[i] = nil
    end
end

return map
