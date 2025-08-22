local composer = require("composer")
local scene = composer.newScene()

-- Переменные уровня
local plate
local clickCount = 0
local stageClicks = {20, 50, 70}  -- Общее количество кликов для перехода на этап
local currentStage = 1
local clickCounterText
local background

-- Функция смены изображения
local function changePlateImage()
    local images = {
        "plate_dirt.png",   -- Грязная тарелка
        "plate.png",        -- Тарелка в процессе чистки
        "plate_clean.png",  -- Чистая тарелка
    }

    if plate then
        plate:removeSelf()
    end

    plate = display.newImageRect(scene.view, images[currentStage], 150, 150)
    plate.x = display.contentCenterX
    plate.y = display.contentCenterY

    -- Добавляем обработчик кликов для новой картинки
    plate:addEventListener("tap", onPlateTap)
end

-- Функция обновления текстового счетчика
local function updateClickCounter()
    clickCounterText.text = "Clicks: " .. clickCount
end

-- Функция обработки кликов по тарелке
function onPlateTap(event)
    clickCount = clickCount + 1
    updateClickCounter()

    -- Проверяем текущий этап
    if clickCount >= stageClicks[currentStage] then
        currentStage = currentStage + 1

        if currentStage > #stageClicks then
            -- Победа, показать оверлей
            composer.showOverlay("WinOverlay5", {isModal = true, effect = "fade", time = 500})
        else
            changePlateImage()
        end
    end

    return true
end

-- Создание интерфейса
function scene:create(event)
    local sceneGroup = self.view
    display.setDefault("background", 0.9, 0.9, 0.9)  -- Светлый фон

    -- Фон
    background = display.newRect(sceneGroup, display.contentCenterX, display.contentCenterY, display.contentWidth, display.contentHeight)
    background:setFillColor(0.9, 0.9, 0.9)

    -- Создаем текстовый счетчик
    clickCounterText = display.newText({
        parent = sceneGroup,
        text = "Clicks: " .. clickCount,  -- Изначально 0
        x = display.contentWidth - 70,
        y = 30,
        font = native.systemFont,
        fontSize = 20,
    })
    clickCounterText:setFillColor(0, 0, 0)  -- Черный цвет текста

    -- Устанавливаем начальное изображение
    changePlateImage()
end

-- Инициализация сцены
function scene:show(event)
    if event.phase == "did" then
        -- Сбрасываем состояние уровня
        clickCount = 0
        currentStage = 1
        updateClickCounter()
        changePlateImage()
    end
end

-- Скрытие сцены
function scene:hide(event)
    if event.phase == "will" then
        -- Удаляем обработчики событий
        if plate then
            plate:removeEventListener("tap", onPlateTap)
        end
    end
end

-- Очистка ресурсов
function scene:destroy(event)
    if plate then
        plate:removeSelf()
        plate = nil
    end
    if clickCounterText then
        clickCounterText:removeSelf()
        clickCounterText = nil
    end
    if background then
        background:removeSelf()
        background = nil
    end
end

scene:addEventListener("create", scene)
scene:addEventListener("show", scene)
scene:addEventListener("hide", scene)
scene:addEventListener("destroy", scene)

return scene
