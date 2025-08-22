local composer = require("composer")
local physics = require("physics")
local scene = composer.newScene()
local widget = require("widget")

-- Переменные
local player
local foodItems = {}
local collectedItems = 0
local totalItems
local map, camera

-- Границы карты
local mapWidth, mapHeight = 650, 500

local function push1()
    physics.start()
    -- Останавливаем физику перед переходом на другую сцену
    scene:destroy(event)
    -- Переключаемся на сцену "Scene1" с эффектом "fade" и временем 500 мс
    composer.gotoScene("Scene1", {effect = "fade", time = 500})
end

-- Функция для завершения уровня
local function checkWinCondition()
    if collectedItems == totalItems then
        composer.showOverlay("WinOverlay6", {isModal = true, effect = "fade", time = 500})
    end
end

-- Обработчик столкновений
local function onCollision(self, event)
    if event.phase == "began" and event.other and event.other.isFood then
        -- Удаляем еду
        display.remove(event.other)
        for i = #foodItems, 1, -1 do
            if foodItems[i] == event.other then
                table.remove(foodItems, i)
                break
            end
        end
        -- Увеличиваем счетчик
        collectedItems = collectedItems + 1
        checkWinCondition()
    end
end

-- Создание сцены
function scene:create(event)
    local sceneGroup = self.view
    physics.start()
    physics.setGravity(0, 0)

    -- Создаем карту
    map = display.newImageRect(sceneGroup, "bigmap.png", mapWidth, mapHeight)
    map.x, map.y = display.contentCenterX, display.contentCenterY

    local ButtonGoHome = widget.newButton{
        defaultFile = "gohome.png",
        width = 70,
        height = 50,
        x = -70,
        y = 35,
        onEvent = push1
    }
    sceneGroup:insert(ButtonGoHome)

    -- Создаем игрока
    player = display.newImageRect(sceneGroup, "boss2.png", 50, 50)
    player.x, player.y = display.contentCenterX, display.contentCenterY
    physics.addBody(player, "dynamic", {radius = 25, isSensor = true})
    player.collision = onCollision
    player:addEventListener("collision")

    -- Создаем еду
    local foodImages = {"burg2.png", "hotdog.png", "pizza.png", "pepsi.png"}
    totalItems = math.random(7, 10)

    for i = 1, totalItems do
        local food = display.newImageRect(sceneGroup, foodImages[math.random(1, #foodImages)], 30, 30)
        food.x = math.random(30, mapWidth - 100)
        food.y = math.random(30, mapHeight - 100)
        physics.addBody(food, "static", {radius = 15, isSensor = true})
        food.isFood = true
        table.insert(foodItems, food)
    end

    -- Настраиваем камеру
    camera = display.newGroup()
    camera:insert(map)
    camera:insert(player)
    for _, item in ipairs(foodItems) do
        camera:insert(item)
    end
    sceneGroup:insert(camera)

    
end

-- Перемещение игрока
local function movePlayer(event)
    local key = event.keyName
    local speed = 10

    if event.phase == "down" then
        if key == "w" then
            player:setLinearVelocity(0, -speed * 10)
        elseif key == "s" then
            player:setLinearVelocity(0, speed * 10)
        elseif key == "a" then
            player:setLinearVelocity(-speed * 10, 0)
        elseif key == "d" then
            player:setLinearVelocity(speed * 10, 0)
        end
    elseif event.phase == "up" then
        player:setLinearVelocity(0, 0)
    end
    return true
end

-- Ограничение движения игрока
local function restrictPlayerMovement()
    if player.x < -50 then
        player.x = -50
    elseif player.x > mapWidth - 100 then
        player.x = mapWidth - 100
    end

    if player.y < -50 then
        player.y = -50
    elseif player.y > mapHeight - 100 then
        player.y = mapHeight - 100
    end
end

-- Фокус камеры
local function updateCamera()
    local x, y = player.x, player.y
    camera.x = display.contentCenterX - x
    camera.y = display.contentCenterY - y
end

-- Показ сцены
function scene:show(event)
    if event.phase == "did" then

        Runtime:addEventListener("enterFrame", updateCamera)
        Runtime:addEventListener("enterFrame", restrictPlayerMovement)
        Runtime:addEventListener("key", movePlayer)
        -- Показываем стартовый оверлей
        composer.showOverlay("Overlay5", {isModal = true, effect = "fade", time = 500})
    end
end

-- Скрытие сцены
function scene:hide(event)
    if event.phase == "will" then
        Runtime:removeEventListener("enterFrame", updateCamera)
        Runtime:removeEventListener("enterFrame", restrictPlayerMovement)
        Runtime:removeEventListener("key", movePlayer)
    end
end

-- Уничтожение сцены
function scene:destroy(event)
    physics.stop()
    for i = #foodItems, 1, -1 do
        display.remove(foodItems[i])
        foodItems[i] = nil
    end
    foodItems = {}
end

scene:addEventListener("create", scene)
scene:addEventListener("show", scene)
scene:addEventListener("hide", scene)
scene:addEventListener("destroy", scene)

return scene