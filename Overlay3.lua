local composer = require("composer")
local scene = composer.newScene()

function scene:create(event)
    local sceneGroup = self.view

    -- Полупрозрачный фон
    local overlayBackground = display.newRect(sceneGroup, display.contentCenterX, display.contentCenterY, display.contentWidth, display.contentHeight)
    overlayBackground:setFillColor(0, 0, 0, 0.9)

    -- Текст с инструкцией
    local instructionText = display.newText({
        parent = sceneGroup,
        text = "ДЕНЬ 7",
        x = display.contentCenterX,
        y = display.contentCenterY - 100,
        width = display.contentWidth - 40,
        font = native.systemFontBold,
        fontSize = 24,
        align = "center"
    })
    instructionText:setFillColor(1, 1, 1)

    local instructionText = display.newText({
        parent = sceneGroup,
        text = "Задача: собери такой же бургер",
        x = display.contentCenterX,
        y = display.contentCenterY - 50,
        width = display.contentWidth - 40,
        font = native.systemFontBold,
        fontSize = 24,
        align = "center"
    })
    instructionText:setFillColor(1, 1, 1)

    -- Картинка бургера
    local burgerImage = display.newImageRect(sceneGroup, "burg3.png", 100, 70)
    burgerImage.x = display.contentCenterX
    burgerImage.y = display.contentCenterY + 20

    -- Кнопка "Начать"
    local startButton = display.newText({
        parent = sceneGroup,
        text = "Начать",
        x = display.contentCenterX,
        y = display.contentCenterY + 100,
        width = 200,
        font = native.systemFontBold,
        fontSize = 24,
        align = "center"
    })
    startButton:setFillColor(0, 0.5, 1)
    startButton:addEventListener("tap", function()
        composer.hideOverlay("fade", 500)
    end)
end

scene:addEventListener("create", scene)

return scene
