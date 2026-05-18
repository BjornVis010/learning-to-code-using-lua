-- main 3 functions
function love.load()
    anim8 = require 'libraries/anim8' -- import animations
    sti = require 'libraries/sti' -- import maps
    camera = require 'libraries/camera' -- import camera

    love.graphics.setDefaultFilter("nearest", "nearest") -- makes sprite less blurry
    gameMap = sti('maps/test_map.lua')
    cam = camera()

    player = {} -- create table for player
    player.x = 400
    player.y = 200
    player.speed = 5
    player.spriteSheet = love.graphics.newImage('sprites/player-sheet.png')
    player.grid = anim8.newGrid( 12, 18, player.spriteSheet:getWidth(), player.spriteSheet:getHeight())

    player.animations = {}

    player.animations.down = anim8.newAnimation( player.grid('1-4', 1), 0.2 )
    player.animations.left = anim8.newAnimation( player.grid('1-4', 2), 0.2 )
    player.animations.right = anim8.newAnimation( player.grid('1-4', 3), 0.2 )
    player.animations.up = anim8.newAnimation( player.grid('1-4', 4), 0.2 )

    player.anim = player.animations.down

    background = love.graphics.newImage('sprites/grass_background.png')
end

function love.update(dt)
    local isMoving = false
    
    if love.keyboard.isDown("right") or love.keyboard.isDown("d") then
        player.x = player.x + player.speed
        player.anim = player.animations.right
        isMoving = true
    end
    if love.keyboard.isDown("left") or love.keyboard.isDown("a") then
        player.x = player.x - player.speed
        player.anim = player.animations.left
        isMoving = true
    end
    if love.keyboard.isDown("up") or love.keyboard.isDown("w") then
        player.y = player.y - player.speed
        player.anim = player.animations.up
        isMoving = true
    end
    if love.keyboard.isDown("down") or love.keyboard.isDown("s") then
        player.y = player.y + player.speed
        player.anim = player.animations.down
        isMoving = true
    end

    if isMoving == false then
        player.anim:gotoFrame(2)
    end

    player.anim:update(dt)

    cam:lookAt(player.x, player.y)
    local w = love.graphics.getWidth()
    local h = love.graphics.getHeight()

    if cam.x < w/2 then --left border
        cam.x = w/2
    end
    if cam.y < h/2 then -- top border
        cam.y = h/2
    end

    local mapW = gameMap.width * gameMap.tilewidth
    local mapH = gameMap.height * gameMap.tileheight

    if cam.x > (mapW - w/2) then -- right border
        cam.x = (mapW - w/2)
    end
    if cam.y > (mapH - h/2) then -- bottom border
        cam.y = (mapH - h/2)
    end
end

function love.draw()
    love.window.getFullscreen()
    cam:attach()
        gameMap:drawLayer(gameMap.layers["ground"])
        gameMap:drawLayer(gameMap.layers["trees"])
        gameMap:drawLayer(gameMap.layers["bridges"])
        player.anim:draw(player.spriteSheet, player.x, player.y, nil, 5, nil, 6, 9)
    cam:detach()
end