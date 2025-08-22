local composer = require("composer")
local scene = composer.newScene()

function scene:create(event)
    local sceneGroup = self.view

    -- Полупрозрачный фон
    local overlayBackground = display.newRect(sceneGroup, display.contentCenterX, display.contentCenterY, display.contentWidth, display.contentHeight)
    overlayBackground:setFillColor(0, 0, 0, 0.7)

    -- Текст с поздравлением
    local winText = display.newText({
        parent = sceneGroup,
        text = "Ура! Вы собрали бургер!",
        x = display.contentCenterX,
        y = display.contentCenterY - 50,
        width = display.contentWidth - 40,
        font = native.systemFontBold,
        fontSize = 24,
        align = "center"
    })
    winText:setFillColor(1, 1, 1)

    -- Кнопка "Следующий уровень"
    local nextLevelButton = display.newText({
        parent = sceneGroup,
        text = "Следующий уровень",
        x = display.contentCenterX,
        y = display.contentCenterY + 50,
        width = 200,
        font = native.systemFontBold,
        fontSize = 24,
        align = "center"
    })
    nextLevelButton:setFillColor(0, 0.5, 1)
    nextLevelButton:addEventListener("tap", function()
        composer.gotoScene("Scene5", {effect = "fade", time = 500})
    end)
end

scene:addEventListener("create", scene)

return scene
