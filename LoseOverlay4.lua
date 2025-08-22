local composer = require("composer")
local scene = composer.newScene()

function scene:create(event)
    local sceneGroup = self.view

    -- Полупрозрачный фон
    local overlayBackground = display.newRect(sceneGroup, display.contentCenterX, display.contentCenterY, display.contentWidth, display.contentHeight)
    overlayBackground:setFillColor(0, 0, 0, 0.7)

    -- Сообщение о проигрыше
    local loseText = display.newText({
        parent = sceneGroup,
        text = "Вы проиграли!",
        x = display.contentCenterX,
        y = display.contentCenterY - 50,
        width = display.contentWidth - 40,
        font = native.systemFontBold,
        fontSize = 24,
        align = "center"
    })
    loseText:setFillColor(1, 0, 0)

    -- Кнопка перезапуска
    local restartButton = display.newText({
        parent = sceneGroup,
        text = "Перезапуск",
        x = display.contentCenterX,
        y = display.contentCenterY + 50,
        width = 200,
        font = native.systemFontBold,
        fontSize = 24,
        align = "center"
    })
    restartButton:setFillColor(0, 0.5, 1)

    -- Обработчик нажатия на кнопку перезапуска
    local function onRestart()
        composer.hideOverlay("fade", 400)
        composer.removeScene("Scene4") -- Удаляем сцену
        composer.gotoScene("Scene4", { effect = "fade", time = 500 }) -- Загружаем её заново
    end
    restartButton:addEventListener("tap", onRestart)
end

scene:addEventListener("create", scene)

return scene
