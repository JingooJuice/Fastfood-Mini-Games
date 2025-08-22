local composer = require("composer")
local scene = composer.newScene()

local physics = require("physics")
physics.start()
physics.setGravity(0, 0)

-- Переменные уровня
local player
local enemies = {}
local bullets = {}
local lives = 3 -- Инициализация начальных значений
local score = 0
local scoreToWin = 100
local gameIsActive = true
local enemySpawnTimer

-- Текст для отображения жизней и очков
local livesText, scoreText

-- Функция управления сценами
local function goToHomeScene()
    composer.gotoScene("home", { effect = "fade", time = 500 })
end

-- Параметры врагов
local enemySpawnInterval = 2500  -- Интервал спавна в миллисекундах
local enemySpeed = 0.7           -- Скорость врагов

-- Функция для удаления врагов
local function removeEnemy(enemy)
    for i = #enemies, 1, -1 do
        if enemies[i] == enemy then
            table.remove(enemies, i)
            break
        end
    end
    display.remove(enemy)
end

-- Функция для удаления пуль
local function removeBullet(bullet)
    for i = #bullets, 1, -1 do
        if bullets[i] == bullet then
            table.remove(bullets, i)
            break
        end
    end
    display.remove(bullet)
end

-- Функция для очистки объектов
local function clearAllObjects()
    for i = #enemies, 1, -1 do
        removeEnemy(enemies[i])
    end
    for i = #bullets, 1, -1 do
        removeBullet(bullets[i])
    end
end

-- Обновленная функция создания врагов
local function createEnemy()
    if not gameIsActive then return end
    local enemy = display.newImageRect("bos.png", 40, 40)
    enemy.x = math.random(50, display.contentWidth - 50)
    enemy.y = -60
    physics.addBody(enemy, "dynamic", { isSensor = true })
    table.insert(enemies, enemy)

    -- Обработка столкновения врагов с игроком
    local function onEnemyCollision(self, event)
        if event.phase == "began" then
            if not gameIsActive then return end
            if event.other == player then
                lives = lives - 1
                if livesText then
                    livesText.text = "Lives: " .. lives
                end
                removeEnemy(self)
                if lives <= 0 then
                    gameIsActive = false
                    clearAllObjects() -- Удаляем всех врагов при проигрыше
                    composer.showOverlay("LoseOverlay4", { isModal = true, effect = "fade", time = 500 })
                end
            elseif event.other.isBullet then
                score = score + 10
                if scoreText then
                    scoreText.text = "Score: " .. score
                end
                removeEnemy(self)
                removeBullet(event.other)
                if score >= scoreToWin then
                    gameIsActive = false
                    composer.showOverlay("WinOverlay4", { isModal = true, effect = "fade", time = 500 })
                end
            end
        end
    end
    enemy.collision = onEnemyCollision
    enemy:addEventListener("collision")
end

-- Обновленная функция движения врагов
local function moveEnemies()
    if not gameIsActive then return end
    for i = #enemies, 1, -1 do
        local enemy = enemies[i]
        if enemy and enemy.y then
            enemy.y = enemy.y + enemySpeed
            if enemy.y > display.contentHeight then
                removeEnemy(enemy)
            end
        end
    end
end

-- Функция движения игрока
local function movePlayer()
    if gameIsActive and player.moveDirection then
        player.x = player.x + (player.moveDirection * 5)
        if player.x < 0 then
            player.x = 0
        elseif player.x > display.contentWidth then
            player.x = display.contentWidth
        end
    end
end

-- Создание интерфейса
function scene:create(event)
    local sceneGroup = self.view
    display.setDefault("background", 0, 0, 0)

    -- Фон
    local background = display.newImageRect(sceneGroup, "Pol.png", display.contentWidth, display.contentHeight)
    background.x = display.contentCenterX
    background.y = display.contentCenterY

    -- Игрок
    player = display.newImageRect(sceneGroup, "PP.png", 50, 50)
    player.x = display.contentCenterX
    player.y = display.contentHeight - 50
    physics.addBody(player, "static", { density = 1, friction = 0.3, bounce = 0.2 })

    -- Текст жизней и очков
    livesText = display.newText(sceneGroup, "Lives: " .. lives, 100, 50, native.systemFont, 24)
    scoreText = display.newText(sceneGroup, "Score: " .. score, display.contentWidth - 100, 50, native.systemFont, 24)
end

-- Обработка клавиш
local function onKeyEvent(event)
    if gameIsActive then
        if event.phase == "down" then
            if event.keyName == "left" then
                player.moveDirection = -1
            elseif event.keyName == "right" then
                player.moveDirection = 1
            elseif event.keyName == "space" then
                -- Выстрел
                local bullet = display.newImageRect("Bulet.png", 10, 20)
                bullet.x = player.x
                bullet.y = player.y - 50
                physics.addBody(bullet, "dynamic", { isSensor = true })
                bullet.gravityScale = 0
                bullet:setLinearVelocity(0, -500)
                table.insert(bullets, bullet)
                bullet.isBullet = true
            end
        elseif event.phase == "up" and (event.keyName == "left" or event.keyName == "right") then
            player.moveDirection = nil
        end
    end
    return true
end

-- Сброс переменных уровня
local function resetLevelVariables()
    lives = 3
    score = 0
    gameIsActive = true
    if livesText then livesText.text = "Lives: " .. lives end
    if scoreText then scoreText.text = "Score: " .. score end
end

-- Инициализация сцены
function scene:show(event)
    if event.phase == "did" then
        resetLevelVariables()
        Runtime:addEventListener("key", onKeyEvent)
        Runtime:addEventListener("enterFrame", moveEnemies)
        Runtime:addEventListener("enterFrame", movePlayer)
        enemySpawnTimer = timer.performWithDelay(enemySpawnInterval, createEnemy, 0)
    end
end

-- Скрытие сцены
function scene:hide(event)
    if event.phase == "will" then
        Runtime:removeEventListener("key", onKeyEvent)
        Runtime:removeEventListener("enterFrame", moveEnemies)
        Runtime:removeEventListener("enterFrame", movePlayer)
        if enemySpawnTimer then
            timer.cancel(enemySpawnTimer)
            enemySpawnTimer = nil
        end
        clearAllObjects()
    end
end

-- Очистка ресурсов сцены
function scene:destroy(event)
    physics.stop()
end

scene:addEventListener("create", scene)
scene:addEventListener("show", scene)
scene:addEventListener("hide", scene)
scene:addEventListener("destroy", scene)

return scene
